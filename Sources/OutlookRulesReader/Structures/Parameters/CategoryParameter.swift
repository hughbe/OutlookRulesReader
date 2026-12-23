//
//  CategoryParameter.swift
//
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream

public struct CategoryParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var rawCategories: String
    public var categories: [String] {
        get {
            /// As Outlook 97 reads them when it runs the rule: split at `;`, with the spaces around each name
            /// trimmed and empty names left out (spec CategoryParameter). Outlook 97's Create Rule joins names
            /// with `"; "`.
            return rawCategories.components(separatedBy: ";")
                .map { $0.trimmingCharacters(in: .whitespaces) }
                .filter { !$0.isEmpty }
        } set {
            rawCategories = newValue.joined(separator: ";")
        }
    }
    
    public init(categories: [String]) {
        self.rawCategories = categories.joined(separator: ";")
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Categories (variable)
        if version >= .outlook2002 {
            self.rawCategories = try UTF16String(dataStream: &dataStream).value
        } else {
            self.rawCategories = try ASCIIString(dataStream: &dataStream, version: version).value
        }
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Categories (variable)
        if version >= .outlook2002 {
            UTF16String(value: rawCategories).write(to: &dataStream)
        } else {
            ASCIIString(value: rawCategories).write(to: &dataStream, version: version)
        }
    }
}
