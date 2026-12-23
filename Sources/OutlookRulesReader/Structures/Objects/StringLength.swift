//
//  StringLength.swift
//
//
//  Created by Hugh Bellamy on 08/11/2026.
//

import DataStream

/// The length prefix of a length-prefixed string: one byte if the length is less than 0xFF, otherwise 0xFF followed by
/// two bytes. See spec §2.2.
///
/// Outlook 97 writes and reads strings with MFC's `CArchive`, in which two bytes of 0xFFFF mean that four bytes with the
/// length follow. MFC uses 0xFFFE as a marker, so 65534 also takes four bytes. Outlook 98 and later have only the two
/// bytes, and to them 0xFFFF is a length of 65535.
internal enum StringLength {
    static func read(from dataStream: inout DataStream, version: OutlookRulesVersion) throws -> Int {
        /// Length (1 byte)
        let length8: UInt8 = try dataStream.read()
        if length8 < 0xFF {
            return Int(length8)
        }

        /// Length16 (2 bytes)
        let length16: UInt16 = try dataStream.read(endianess: .littleEndian)
        if length16 < 0xFFFF || !version.isWrittenByMFC {
            return Int(length16)
        }

        /// Length32 (4 bytes)
        let length32: UInt32 = try dataStream.read(endianess: .littleEndian)
        return Int(length32)
    }

    static func write(_ length: Int, to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        if length < 0xFF {
            dataStream.write(UInt8(length))
        } else if length < 0xFFFE || !version.isWrittenByMFC {
            dataStream.write(0xFF as UInt8)
            dataStream.write(UInt16(length), endianess: .littleEndian)
        } else {
            dataStream.write(0xFF as UInt8)
            dataStream.write(0xFFFF as UInt16, endianess: .littleEndian)
            dataStream.write(UInt32(length), endianess: .littleEndian)
        }
    }

    /// The longest string the format can hold. The library cuts a longer one, so that Outlook can load the file.
    static func maximum(version: OutlookRulesVersion) -> Int {
        return version.isWrittenByMFC ? Int(UInt32.max) : Int(UInt16.max)
    }
}

/// A string whose encoding depends on the format: UTF-16 from Outlook 2002 on, ANSI before (spec §2.2 "String").
internal enum VersionedString {
    static func read(from dataStream: inout DataStream, version: OutlookRulesVersion) throws -> String {
        if version >= .outlook2002 {
            return try UTF16String(dataStream: &dataStream).value
        } else {
            return try ASCIIString(dataStream: &dataStream, version: version).value
        }
    }

    static func write(_ value: String, to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        if version >= .outlook2002 {
            UTF16String(value: value).write(to: &dataStream)
        } else {
            ASCIIString(value: value).write(to: &dataStream, version: version)
        }
    }
}

/// A count written by MFC's `CArchive::WriteCount`: two bytes if the count is less than 0xFFFF, otherwise 0xFFFF
/// followed by four bytes. Used for the number of rules, a rule's number of elements and a form's number of
/// document properties (spec §5.1, §8.9).
internal enum ArchiveCount {
    static func read(from dataStream: inout DataStream) throws -> UInt32 {
        /// Count (2 bytes)
        let count16: UInt16 = try dataStream.read(endianess: .littleEndian)
        if count16 < 0xFFFF {
            return UInt32(count16)
        }

        /// Count32 (4 bytes)
        return try dataStream.read(endianess: .littleEndian)
    }

    static func write(_ count: UInt32, to dataStream: inout OutputDataStream) {
        if count < 0xFFFF {
            dataStream.write(UInt16(count), endianess: .littleEndian)
        } else {
            dataStream.write(0xFFFF as UInt16, endianess: .littleEndian)
            dataStream.write(count, endianess: .littleEndian)
        }
    }
}

