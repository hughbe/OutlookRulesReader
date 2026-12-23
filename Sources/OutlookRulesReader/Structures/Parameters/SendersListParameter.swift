//
//  SendersListParameter.swift
//
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream

/// The name of a junk-mail list: ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's.
public struct SendersListParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var name: String
    
    public init(name: String) {
        self.name = name
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Name (variable)
        if version >= .outlook2002 {
            self.name = try UTF16String(dataStream: &dataStream).value
        } else {
            self.name = try ASCIIString(dataStream: &dataStream, version: version).value
        }
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Name (variable)
        if version >= .outlook2002 {
            UTF16String(value: name).write(to: &dataStream)
        } else {
            ASCIIString(value: name).write(to: &dataStream, version: version)
        }
    }
}
