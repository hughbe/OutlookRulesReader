//
//  FlagForFollowUpParameter.swift
//
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream

/// Specifies the time period for which an Outlook item is marked as a task.
public enum FollowUp: UInt32 {
    case today = 0x00000001
    case tomorrow = 0x00000002
    case thisWeek = 0x00000003
    case nextWeek = 0x00000004
    /// Accepted by Outlook 2007's follow-up action, which looks up dates for values 1–6 (spec §8.27). The name is
    /// inferred from its date rule; no sample uses it.
    case thisMonth = 0x00000005
    /// See `thisMonth`.
    case nextMonth = 0x00000006
    case noDate = 0x00000007
    case completed = 0x0000000A
}

public struct FlagForFollowUpParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var rawFollowUp: UInt32
    /// The value of `rawFollowUp`, or nil if it isn't a known value. Setting nil leaves `rawFollowUp` unchanged.
    public var followUp: FollowUp? {
        get {
            return FollowUp(rawValue: rawFollowUp)
        } set {
            if let newValue = newValue {
                rawFollowUp = newValue.rawValue
            }
        }
    }
    public var action: String
    
    public init(action: String, followUp: FollowUp) {
        self.action = action
        self.rawFollowUp = followUp.rawValue
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Follow Up (4 bytes)
        self.rawFollowUp = try dataStream.read(endianess: .littleEndian)

        /// Action Name (variable)
        self.action = try VersionedString.read(from: &dataStream, version: version)
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Follow Up (4 bytes)
        dataStream.write(rawFollowUp, endianess: .littleEndian)
        
        /// Action Name (variable)
        VersionedString.write(action, to: &dataStream, version: version)
    }
}
