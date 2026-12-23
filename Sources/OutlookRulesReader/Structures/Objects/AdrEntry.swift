//
//  AdrEntry.swift
//  
//
//  Created by Hugh Bellamy on 03/02/2021.
//

import DataStream
import Foundation
import MAPI

/// A serialized MAPI `ADRENTRY` whose `SPropValue` array has its pointers replaced by offsets (spec §8.4).
internal struct AdrEntry {
    /// A single property, retaining everything needed to write it back byte-for-byte.
    struct Property {
        var type: PropertyType
        var id: UInt16
        var alignPad: UInt32
        var valueHigh: UInt32
        var value: Any
        
        /// Whether the value is of the Swift type that is used to represent the property type.
        func accepts(_ value: Any) -> Bool {
            switch type {
            case .integer32, .errorCode:
                return value is UInt32
            case .string, .string8:
                return value is String
            case .binary:
                return value is [UInt8]
            case .boolean:
                return value is Bool
            default:
                return false
            }
        }
        
        /// Infers the property type to use for a value that has no recorded type.
        static func inferredType(for value: Any) -> PropertyType? {
            switch value {
            case let value as UInt32:
                // Error codes (e.g. MAPI_E_NOT_FOUND) have the high bit set.
                return value >= 0x80000000 ? .errorCode : .integer32
            case is String:
                return .string
            case is [UInt8]:
                return .binary
            case is Bool:
                return .boolean
            default:
                return nil
            }
        }
    }
    
    /// `ADRENTRY.ulReserved1`. Often uninitialised memory; preserved when round-tripping.
    var reserved1: UInt32 = 0
    var propertyValues: [Property]

    /// The property block as read, and the block this library would have written for the properties as read. While
    /// the properties still produce that block, the original is written back, so padding and the layout Outlook chose
    /// are kept exactly.
    private var original: (block: [UInt8], canonicalBlock: [UInt8])?

    /// Whether the entry was read from a format older than Outlook 2002's. Its strings are then written back with the
    /// types they had in the file.
    private var isFromAnsiFormat = false

    /// The values of the properties, keyed by property ID.
    var properties: [UInt16: Any] {
        var properties: [UInt16: Any] = [:]
        properties.reserveCapacity(propertyValues.count)
        for entry in propertyValues {
            properties[entry.id] = entry.value
        }
        
        return properties
    }
    
    init(propertyValues: [Property], reserved1: UInt32 = 0) {
        self.propertyValues = propertyValues
        self.reserved1 = reserved1
    }
    
    /// Creates a list from property values, reusing the types, order and flags of the properties
    /// in a previous list, if there is one, so that unmodified properties are written back unchanged.
    init(properties: [UInt16: Any], reusing previous: AdrEntry? = nil) {
        var remaining = properties
        var propertyValues: [Property] = []
        propertyValues.reserveCapacity(properties.count)
        if let previous = previous {
            for var entry in previous.propertyValues {
                guard let value = remaining[entry.id], entry.accepts(value) else {
                    continue
                }
                
                entry.value = value
                propertyValues.append(entry)
                remaining[entry.id] = nil
            }
        }
        
        for id in remaining.keys.sorted() {
            let value = remaining[id]!
            guard let type = Property.inferredType(for: value) else {
                continue
            }
            
            propertyValues.append(Property(type: type, id: id, alignPad: 0, valueHigh: 0, value: value))
        }
        
        self.init(propertyValues: propertyValues, reserved1: previous?.reserved1 ?? 0)
        self.original = previous?.original
        self.isFromAnsiFormat = previous?.isFromAnsiFormat ?? false
    }
    
    init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved1 (4 bytes)
        self.reserved1 = try dataStream.read(endianess: .littleEndian)
        
        /// Number of Properties (4 bytes)
        let numberOfProperties: UInt32 = try dataStream.read(endianess: .littleEndian)
        
        /// Block Size (4 bytes): the size of the SPropValue array and the data it points to, as produced by MAPI ScCopyProps (spec §8.4)
        let propertyBlockDataSize: UInt32 = try dataStream.read(endianess: .littleEndian)
        guard propertyBlockDataSize <= dataStream.remainingCount,
              UInt64(numberOfProperties) * UInt64(SPropValue.dataSize) <= UInt64(propertyBlockDataSize) else {
            throw OutlookRulesReadError.lengthOutOfRange
        }

        /// Property Block (variable): the SPropValue array, then the data block. Offsets in the array are measured
        /// from the start of the block, and every value must lie inside it.
        let block = try dataStream.readBytes(count: Int(propertyBlockDataSize))
        var headerStream = DataStream(block)
        
        var propertyValues: [Property] = []
        propertyValues.reserveCapacity(Int(numberOfProperties))
        for _ in 0..<numberOfProperties {
            let header = try SPropValue(dataStream: &headerStream)

            let value: Any
            switch header.propTag.type {
            case PropertyType.integer32, PropertyType.errorCode:
                value = header.valueLow
            case PropertyType.string:
                /// A null-terminated UTF-16 string in the data block.
                let bytes = try AdrEntry.nullTerminatedBytes(in: block, at: Int(header.valueLow), unitSize: 2)
                value = try UTF16Decoding.decode(bytes)
            case PropertyType.string8:
                /// A null-terminated ANSI string in the data block.
                value = ANSIEncoding.decode(try AdrEntry.nullTerminatedBytes(in: block, at: Int(header.valueLow), unitSize: 1))
            case PropertyType.binary:
                /// Like an SBinary, the value is a length followed by the location of the data.
                let length = Int(header.valueLow)
                let offset = Int(header.valueHigh)
                guard offset <= block.count, length <= block.count - offset else {
                    throw OutlookRulesReadError.lengthOutOfRange
                }

                value = Array(block[offset..<offset + length])
            case PropertyType.boolean:
                value = UInt16(truncatingIfNeeded: header.valueLow) != 0
            default:
                throw OutlookRulesReadError.unsupportedPropertyType(type: header.propTag.type.rawValue)
            }
            
            propertyValues.append(Property(type: header.propTag.type, id: header.propTag.id, alignPad: header.alignPad, valueHigh: header.valueHigh, value: value))
        }
        
        self.propertyValues = propertyValues
        self.original = (block, canonicalBlock())
        self.isFromAnsiFormat = version < .outlook2002
    }

    /// The bytes of a null-terminated string at `offset` in the property block, without the terminator.
    /// `unitSize` is 1 for ANSI strings and 2 for UTF-16 strings. Throws if the string isn't terminated inside the block.
    private static func nullTerminatedBytes(in block: [UInt8], at offset: Int, unitSize: Int) throws -> [UInt8] {
        var end = offset
        while true {
            guard end <= block.count - unitSize else {
                throw OutlookRulesReadError.lengthOutOfRange
            }
            if block[end..<end + unitSize].allSatisfy({ $0 == 0 }) {
                return Array(block[offset..<end])
            }

            end += unitSize
        }
    }
    
    /// The entry as Outlook 2002 and later write it to an older format: Outlook 2000 and earlier read only ANSI strings,
    /// so every UTF-16 string becomes one (spec §8.4).
    private func withAnsiStrings() -> AdrEntry {
        let values = propertyValues.map { property -> Property in
            var property = property
            if property.type == .string { property.type = .string8 }
            return property
        }
        return AdrEntry(propertyValues: values, reserved1: reserved1)
    }

    func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        if version < .outlook2002, !isFromAnsiFormat, propertyValues.contains(where: { $0.type == .string }) {
            withAnsiStrings().writeEntry(to: &dataStream)
        } else {
            writeEntry(to: &dataStream)
        }
    }

    private func writeEntry(to dataStream: inout OutputDataStream) {
        let canonical = canonicalBlock()
        let block = original.map { $0.canonicalBlock == canonical ? $0.block : canonical } ?? canonical

        /// Reserved1 (4 bytes)
        dataStream.write(reserved1, endianess: .littleEndian)

        /// Number of Properties (4 bytes)
        dataStream.write(UInt32(propertyValues.count), endianess: .littleEndian)

        /// Block Size (4 bytes): the size of the SPropValue array and the data it points to (spec §8.4)
        dataStream.write(UInt32(block.count), endianess: .littleEndian)

        /// Property Block (variable)
        dataStream.write(block)
    }

    /// The SPropValue array followed by the data block, laid out as MAPI ScCopyProps does (spec §8.4).
    private func canonicalBlock() -> [UInt8] {
        var dataStream = OutputDataStream()
        // Property headers are followed by a data block that holds strings and binary values.
        var dataBlock = OutputDataStream()
        var headers: [(type: PropertyType, id: UInt16, alignPad: UInt32, valueLow: UInt32, valueHigh: UInt32)] = []
        headers.reserveCapacity(propertyValues.count)
        let dataBlockOffset = propertyValues.count * Int(SPropValue.dataSize)
        
        for entry in propertyValues {
            var valueLow: UInt32 = 0
            var valueHigh = entry.valueHigh
            switch entry.type {
            case .integer32, .errorCode:
                valueLow = (entry.value as? UInt32) ?? 0
            case .boolean:
                valueLow = ((entry.value as? Bool) ?? false) ? 1 : 0
            case .string:
                valueLow = UInt32(dataBlockOffset + dataBlock.data.count)
                dataBlock.write((entry.value as? String) ?? "", encoding: .utf16LittleEndian)
                dataBlock.write(0 as UInt16, endianess: .littleEndian)
            case .string8:
                valueLow = UInt32(dataBlockOffset + dataBlock.data.count)
                dataBlock.write(ANSIEncoding.encode((entry.value as? String) ?? ""))
                dataBlock.write(0 as UInt8)
            case .binary:
                let bytes = (entry.value as? [UInt8]) ?? []
                valueLow = UInt32(bytes.count)
                valueHigh = UInt32(dataBlockOffset + dataBlock.data.count)
                dataBlock.write(Data(bytes))
            default:
                break
            }
            
            headers.append((entry.type, entry.id, entry.alignPad, valueLow, valueHigh))
        }
        
        /// Property Headers (variable)
        for header in headers {
            dataStream.write(header.type.rawValue, endianess: .littleEndian)
            dataStream.write(header.id, endianess: .littleEndian)
            dataStream.write(header.alignPad, endianess: .littleEndian)
            dataStream.write(header.valueLow, endianess: .littleEndian)
            dataStream.write(header.valueHigh, endianess: .littleEndian)
        }
        
        /// Data Block (variable)
        dataStream.write(dataBlock.data)
        return [UInt8](dataStream.data)
    }
}
