//
//  StringParameter.swift
//  
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream

/// Outlook's plain String parameter class: "from RSS feeds with <specified text> in the title" (one per word or
/// phrase) and the hidden "have server reply using <a specific message>" (0x014D).
public struct StringParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var value: String
    
    public init(value: String) {
        self.value = value
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Flags (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Value (variable)
        if version >= .outlook2002 {
            self.value = try UTF16String(dataStream: &dataStream).value
        } else {
            self.value = try ASCIIString(dataStream: &dataStream).value
        }
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Flags (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Value (variable)
        if version >= .outlook2002 {
            UTF16String(value: value).write(to: &dataStream)
        } else {
            ASCIIString(value: value).write(to: &dataStream)
        }
    }
}
