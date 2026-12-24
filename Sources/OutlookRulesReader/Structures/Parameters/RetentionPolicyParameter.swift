//
//  RetentionPolicyParameter.swift
//
//
//  Created by Hugh Bellamy on 08/08/2020.
//

import DataStream
import WindowsDataTypes

public struct RetentionPolicyParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var policyId: GUID
    public var name: String

    public init(policyId: GUID, name: String) {
        self.policyId = policyId
        self.name = name
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)
        
        /// Guid (16 bytes)
        self.policyId = try GUID(dataStream: &dataStream)
        
        /// Name (variable)
        self.name = try VersionedString.read(from: &dataStream, version: version)
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)
        
        /// Guid (16 bytes)
        policyId.write(to: &dataStream)
        
        /// Name (variable)
        VersionedString.write(name, to: &dataStream, version: version)
    }
}
