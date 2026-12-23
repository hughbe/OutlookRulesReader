//
//  StringParameter.swift
//
//
//  Created by Hugh Bellamy on 12/12/2026.
//

import DataStream

/// The parameter Outlook 97 reads for an element that takes none, when its NumberOfParameters isn't zero: Outlook 97's
/// parameter factory gives such elements its plain String class, Reserved and one string (spec §5.3). Outlook 97 never
/// uses it, and writes it back with Reserved `0`.
public struct StringParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var value: String

    public init(value: String = "") {
        self.value = value
    }

    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)

        /// Value (variable)
        if version >= .outlook2002 {
            self.value = try UTF16String(dataStream: &dataStream).value
        } else {
            self.value = try ASCIIString(dataStream: &dataStream, version: version).value
        }
    }

    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)

        /// Value (variable)
        if version >= .outlook2002 {
            UTF16String(value: value).write(to: &dataStream)
        } else {
            ASCIIString(value: value).write(to: &dataStream, version: version)
        }
    }
}
