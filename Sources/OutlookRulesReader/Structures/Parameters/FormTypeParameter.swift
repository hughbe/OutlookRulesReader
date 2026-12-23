//
//  FormTypeParameter.swift
//
//
//  Created by Hugh Bellamy on 29/07/2020.
//

import DataStream

public struct FormTypeParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var name: String
    public var messageClass: String
    
    public init(name: String, messageClass: String) {
        self.name = name
        self.messageClass = messageClass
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

        /// Class Name (variable)
        self.messageClass = try ASCIIString(dataStream: &dataStream, version: version).value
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

        /// Class Name (variable)
        ASCIIString(value: messageClass).write(to: &dataStream, version: version)
    }
}
