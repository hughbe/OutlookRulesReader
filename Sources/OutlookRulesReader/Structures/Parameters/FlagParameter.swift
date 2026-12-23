//
//  FlagParameter.swift
//
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream

/// The "flag message for <action> within <n> days" action and the "flagged for <action>" condition and exception.
/// Outlook makes the same parameter class for both, with `isCondition` set for the condition.
public struct FlagParameter: RuleParameter {
    public var reserved: UInt32 = 0
    /// Due in this many days, for the action. Unused by the condition; always 0.
    public var days: UInt32
    public var action: String
    /// True for the condition and exception, false for the action. It makes Outlook offer "Any" and leave out
    /// "within <n> days".
    public var isCondition: Bool {
        get { rawIsCondition != 0 }
        set { if newValue != isCondition { rawIsCondition = newValue ? 1 : 0 } }
    }
    /// The stored value of `isCondition`. Any non-zero value means true; it is kept so that the file round-trips exactly.
    public var rawIsCondition: UInt32 = 0
    
    public init(action: String, days: UInt32 = 0, isCondition: Bool = false) {
        self.action = action
        self.days = days
        self.rawIsCondition = isCondition ? 1 : 0
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Days (4 bytes)
        self.days = try dataStream.read(endianess: .littleEndian)

        /// Action (variable)
        if version >= .outlook2002 {
            self.action = try UTF16String(dataStream: &dataStream).value
        } else {
            self.action = try ASCIIString(dataStream: &dataStream, version: version).value
        }
        
        /// Is Condition (4 bytes)
        self.rawIsCondition = try dataStream.read(endianess: .littleEndian)
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Days (4 bytes)
        dataStream.write(days, endianess: .littleEndian)
        
        /// Action (variable)
        if version >= .outlook2002 {
            UTF16String(value: action).write(to: &dataStream)
        } else {
            ASCIIString(value: action).write(to: &dataStream, version: version)
        }
        
        /// Is Condition (4 bytes)
        dataStream.write(rawIsCondition, endianess: .littleEndian)
    }
}
