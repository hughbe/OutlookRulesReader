//
//  ASCIIString.swift
//
//
//  Created by Hugh Bellamy on 14/08/2020.
//

import DataStream
import Foundation

/// A length-prefixed string of 8-bit characters in the ANSI code page (String8 in spec §2.2). See `ANSIEncoding`.
internal struct ASCIIString {
    var value: String
    
    /// The bytes of the value. Characters that the ANSI code page can't represent are written as "?".
    private var bytes: [UInt8] {
        ANSIEncoding.encode(value)
    }
    
    init(value: String) {
        self.value = value
    }
    
    init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Length (1, 3 or 7 bytes)
        let length = try StringLength.read(from: &dataStream, version: version)
        guard length <= dataStream.remainingCount else {
            throw OutlookRulesReadError.lengthOutOfRange
        }
        
        /// Value (variable)
        self.value = ANSIEncoding.decode(try dataStream.readBytes(count: length))
    }
    
    func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        let bytes = self.bytes.prefix(StringLength.maximum(version: version))
        
        /// Length (1, 3 or 7 bytes)
        StringLength.write(bytes.count, to: &dataStream, version: version)
        
        /// Value (variable)
        dataStream.write(Data(bytes))
    }
}
