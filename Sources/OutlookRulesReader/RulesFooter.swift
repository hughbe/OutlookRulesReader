//
//  RulesFooter.swift
//  
//
//  Created by Hugh Bellamy on 28/07/2020.
//

import DataStream
import Foundation
import WindowsDataTypes

internal struct RulesFooter {
    var templateDirectory: String = ""
    /// Probably the time the rules were last saved (spec §6). Usually null.
    var timestamp: OleDateTime = OleDateTime()
    var unknown: UInt32 = 0
    /// Any bytes after the footer. Outlook doesn't write any, but they are kept so that the file round-trips.
    var trailingData: Data = Data()
    
    init(templateDirectory: String = "") {
        self.templateDirectory = templateDirectory
    }
    
    /// Which footer fields a stream has. Outlook 97 and later read and write each only from the version that added it:
    /// TemplateDirectory from 960723, Timestamp from 960820 and Unknown from 960925 (spec §3.4). Only the pre-release
    /// stamps of Outlook 97's own copy are older; a version-0 stream (G0s) has the whole footer, which Outlook 2003
    /// writes, so the library keeps reading it.
    static func fields(version: OutlookRulesVersion, versionStamp: UInt32?) -> (directory: Bool, timestamp: Bool, unknown: Bool) {
        guard version == .outlook97Profile, let stamp = versionStamp else {
            return (true, true, true)
        }
        return (stamp >= 960723, stamp >= 960820, stamp >= 960925)
    }

    init(dataStream: inout DataStream, version: OutlookRulesVersion, versionStamp: UInt32? = nil) throws {
        let fields = RulesFooter.fields(version: version, versionStamp: versionStamp)
        if fields.directory {
            try self.readTemplateDirectory(dataStream: &dataStream, version: version)
        }
        if fields.timestamp {
            /// Timestamp (12 bytes)
            self.timestamp = try OleDateTime(dataStream: &dataStream)
        }
        if fields.unknown {
            /// Unknown (4 bytes)
            self.unknown = try dataStream.read(endianess: .littleEndian)
        }

        /// Trailing Data (variable)
        self.trailingData = Data(try dataStream.readBytes(count: dataStream.remainingCount))
    }

    private mutating func readTemplateDirectory(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Template Directory Length (4 bytes)
        /// Outlook keeps this at most MAX_PATH (260), but read whatever length is declared so that the
        /// fields that follow stay aligned.
        let templateDirectoryLength: UInt32 = try dataStream.read(endianess: .littleEndian)
        guard Int(templateDirectoryLength) <= dataStream.remainingCount / (version >= .outlook2002 ? 2 : 1) else {
            throw OutlookRulesReadError.lengthOutOfRange
        }
        
        /// Template (variable)
        if version >= .outlook2002 {
            self.templateDirectory = try UTF16Decoding.decode(try dataStream.readBytes(count: Int(templateDirectoryLength) * 2))
        } else {
            self.templateDirectory = ANSIEncoding.decode(try dataStream.readBytes(count: Int(templateDirectoryLength)))
        }
    }
    
    func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion, versionStamp: UInt32? = nil) {
        let fields = RulesFooter.fields(version: version, versionStamp: versionStamp)
        if fields.directory {
            writeTemplateDirectory(to: &dataStream, version: version)
        }
        if fields.timestamp {
            /// Timestamp (12 bytes)
            timestamp.write(to: &dataStream)
        }
        if fields.unknown {
            /// Unknown (4 bytes)
            dataStream.write(unknown, endianess: .littleEndian)
        }

        /// Trailing Data (variable)
        dataStream.write(trailingData)
    }

    private func writeTemplateDirectory(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// The length is measured in UTF-16 code units (Outlook 2002 and above) or bytes (earlier versions).
        let length: Int
        let bytes: Data
        if version >= .outlook2002 {
            length = templateDirectory.utf16.count
            bytes = templateDirectory.data(using: .utf16LittleEndian) ?? Data()
        } else {
            bytes = Data(ANSIEncoding.encode(templateDirectory))
            length = bytes.count
        }
        
        /// Template Directory Length (4 bytes)
        dataStream.write(UInt32(length), endianess: .littleEndian)
        
        /// Template Directory (variable)
        dataStream.write(bytes)
    }
}
