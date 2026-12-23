//
//  UTF16String.swift
//  
//
//  Created by Hugh Bellamy on 14/08/2020.
//

import DataStream

/// A length-prefixed UTF-16 little-endian string (StringW in spec §2.2).
/// The length is measured in UTF-16 code units. Only Outlook 2002 and later write one.
internal struct UTF16String {
    var value: String
    
    init(value: String) {
        self.value = value
    }
    
    init(dataStream: inout DataStream) throws {
        /// Length (1 or 3 bytes)
        let length = try StringLength.read(from: &dataStream, version: .outlook2002)
        guard length <= dataStream.remainingCount / 2 else {
            throw OutlookRulesReadError.lengthOutOfRange
        }
        
        /// Value (variable)
        self.value = try UTF16Decoding.decode(try dataStream.readBytes(count: length * 2))
    }
    
    func write(to dataStream: inout OutputDataStream) {
        /// The length is measured in UTF-16 code units, not in Characters (e.g. "\r\n" is one Character
        /// but two code units). A string that is too long isn't cut between the halves of a surrogate pair.
        var units = value.utf16.prefix(StringLength.maximum(version: .outlook2002))
        if units.endIndex != value.utf16.endIndex, let last = units.last, UTF16.isLeadSurrogate(last) {
            units = units.dropLast()
        }

        /// Length (1 or 3 bytes)
        StringLength.write(units.count, to: &dataStream, version: .outlook2002)
        
        /// Value (variable)
        dataStream.write(String(units) ?? "", encoding: .utf16LittleEndian)
    }
}
