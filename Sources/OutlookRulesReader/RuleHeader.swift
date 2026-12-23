//
//  RuleHeader.swift
//
//
//  Created by Hugh Bellamy on 28/07/2020.
//

import DataStream

/// The header of an individual rule. See spec §5.1.
internal struct RuleHeader {
    /// The rule's own version stamp (Outlook 2002 and later formats only). Normally the stream's stamp; a rule with
    /// an older stamp keeps that older layout inside a newer stream (spec §9.2).
    var versionStamp: UInt32?
    var name: String
    /// Any non-zero value means enabled (spec §5.1).
    var rawEnabled: UInt32
    /// 1 after the rule failed while running on the client (Outlook 2000; spec §5.1).
    var runError: UInt32 = 0
    /// 1 once the rule has been saved to the Exchange server's rules table (spec §5.1).
    var serverRule: UInt32 = 0
    /// Rule flags (Outlook 98 and later). See `RuleFlags` and spec §5.2.
    var flags: UInt32? = 0
    /// The ID of the rule's copy on the Exchange server (Outlook 2002 and later; spec §5.1).
    var serverRuleId: UInt32? = 0
    /// The number of bytes from the end of this field to the end of the rule (Outlook 2002 and later only).
    var dataSize: UInt32?
    /// Whether NumberOfElements and the elements follow. In the Outlook 2002 and later formats, a DataSize of 0 means
    /// the rule stores no element list at all, not even its count (Outlook 2003; spec §5.1).
    var hasElementList: Bool = true
    var numberOfElements: UInt32

    init(name: String, rawEnabled: UInt32, numberOfElements: UInt32, dataSize: UInt32) {
        self.name = name
        self.rawEnabled = rawEnabled
        self.dataSize = dataSize
        self.numberOfElements = numberOfElements
    }

    /// The format the rule's contents use: the stream's, or the rule's own stamp if that is older (spec §5.1). In
    /// Outlook's own copy, every rule has a stamp, whatever the stream's version (spec §9.2).
    static func contentVersion(
        streamVersion: OutlookRulesVersion, versionStamp: UInt32?, inOwnCopy: Bool = false
    ) -> OutlookRulesVersion {
        guard streamVersion >= .outlook2002 || inOwnCopy, let stamp = versionStamp.map({ $0 & 0x00FFFFFF }), stamp >= 960706 else {
            return streamVersion
        }

        return min(streamVersion, RulesHeader.detectVersion(versionStamp: stamp))
    }

    /// Reads a rule header. `version` is the stream's version; the rule's contents use `contentVersion`.
    /// `inOwnCopy` is the layout of Outlook's own copy, where every rule has a Version Stamp and a Server Rule ID.
    init(dataStream: inout DataStream, version: OutlookRulesVersion, inOwnCopy: Bool = false) throws {
        if version >= .outlook2002 || inOwnCopy {
            /// Version Stamp (4 bytes)
            let stamp: UInt32 = try dataStream.read(endianess: .littleEndian)
            /// Nothing else says that a stream is Outlook's own copy, so take only stamps that Outlook gives a rule.
            if inOwnCopy, !(970102...0x00150000).contains(stamp & 0x00FFFFFF) {
                throw OutlookRulesReadError.lengthOutOfRange
            }
            self.versionStamp = stamp
        } else {
            self.versionStamp = nil
        }

        let version = RuleHeader.contentVersion(
            streamVersion: version, versionStamp: versionStamp, inOwnCopy: inOwnCopy)

        /// Name (variable)
        self.name = try VersionedString.read(from: &dataStream, version: version)

        /// Enabled (4 bytes)
        self.rawEnabled = try dataStream.read(endianess: .littleEndian)

        /// Run Error (4 bytes)
        self.runError = try dataStream.read(endianess: .littleEndian)

        /// Server Rule (4 bytes)
        self.serverRule = try dataStream.read(endianess: .littleEndian)

        /// Flags (4 bytes)
        if version >= .outlook98 {
            self.flags = try dataStream.read(endianess: .littleEndian)
        } else {
            self.flags = nil
        }

        if version >= .outlook2002 || inOwnCopy {
            /// Server Rule ID (4 bytes)
            self.serverRuleId = try dataStream.read(endianess: .littleEndian)
        } else {
            self.serverRuleId = nil
        }

        if version >= .outlook2002 {
            /// Data Size (4 bytes)
            let dataSize: UInt32 = try dataStream.read(endianess: .littleEndian)
            self.dataSize = dataSize
            self.hasElementList = dataSize != 0
        } else {
            self.dataSize = nil
        }

        /// Number of Elements (2 or 6 bytes), absent when Data Size is 0
        if hasElementList {
            self.numberOfElements = try ArchiveCount.read(from: &dataStream)
        } else {
            self.numberOfElements = 0
        }
    }

    /// Writes the header. `version` is the stream's version; the rule's contents use `contentVersion`.
    func write(to dataStream: inout OutputDataStream, version streamVersion: OutlookRulesVersion, inOwnCopy: Bool = false) {
        let stamp = versionStamp ?? RulesHeader.defaultVersionStamp(for: streamVersion) ?? 0
        if streamVersion >= .outlook2002 || inOwnCopy {
            /// Version Stamp (4 bytes)
            dataStream.write(stamp, endianess: .littleEndian)
        }

        let version = RuleHeader.contentVersion(
            streamVersion: streamVersion, versionStamp: stamp, inOwnCopy: inOwnCopy)

        /// Name (variable)
        VersionedString.write(name, to: &dataStream, version: version)

        /// Enabled (4 bytes)
        dataStream.write(rawEnabled, endianess: .littleEndian)

        /// Run Error (4 bytes)
        dataStream.write(runError, endianess: .littleEndian)

        /// Server Rule (4 bytes)
        dataStream.write(serverRule, endianess: .littleEndian)

        if version >= .outlook98 {
            /// Flags (4 bytes)
            dataStream.write(flags ?? 0, endianess: .littleEndian)
        }

        if version >= .outlook2002 || inOwnCopy {
            /// Server Rule ID (4 bytes)
            dataStream.write(serverRuleId ?? 0, endianess: .littleEndian)
        }

        if version >= .outlook2002 {
            /// Data Size (4 bytes)
            dataStream.write(hasElementList ? dataSize ?? 0 : 0, endianess: .littleEndian)

            if !hasElementList {
                return
            }
        }

        /// Number of Elements (2 or 6 bytes)
        ArchiveCount.write(numberOfElements, to: &dataStream)
    }
}

/// Whether the `CRuleElement` class descriptor has been read or written yet in a stream, and its MFC schema number,
/// which is written back as it was read (spec §2.5).
internal struct ClassDeclaration {
    var isDeclared = false
    var schema: UInt16 = 0
    /// Whether the tags are checked as MFC does. Outlook 97 does that, so its own formats are read so. Outlook 2000 and
    /// later take any class name, and any tag but 0xFFFF as a reference to `CRuleElement`.
    var isStrict = false
}

/// The MFC `CArchive` object tag that precedes every rule element. See spec §2.5.
internal enum ObjectTag {
    /// `wNewClassTag`: a class descriptor follows.
    static let newClass: UInt16 = 0xFFFF
    /// `wClassTag | 1`: the object's class is the first class declared in the archive.
    static let firstClass: UInt16 = 0x8001
    static let className = "CRuleElement"

    /// Reads the tag, and the class descriptor if this is the first element of the stream.
    static func read(from dataStream: inout DataStream, classDeclared: inout ClassDeclaration) throws {
        let tag: UInt16 = try dataStream.read(endianess: .littleEndian)
        switch tag {
        case newClass:
            guard !classDeclared.isDeclared || !classDeclared.isStrict else {
                throw OutlookRulesReadError.invalidClassDeclaration
            }

            /// Schema (2 bytes)
            classDeclared.schema = try dataStream.read(endianess: .littleEndian)

            /// Class Name Length (2 bytes)
            let classNameLength: UInt16 = try dataStream.read(endianess: .littleEndian)
            guard classNameLength <= dataStream.remainingCount else {
                throw OutlookRulesReadError.lengthOutOfRange
            }

            /// Class Name (variable)
            let className = ANSIEncoding.decode(try dataStream.readBytes(count: Int(classNameLength)))
            guard className == ObjectTag.className || !classDeclared.isStrict else {
                throw OutlookRulesReadError.unknownRuleClass(ruleClass: className)
            }

            classDeclared.isDeclared = true
        case _ where !classDeclared.isStrict:
            break
        case firstClass:
            guard classDeclared.isDeclared else {
                throw OutlookRulesReadError.invalidClassDeclaration
            }
        default:
            throw OutlookRulesReadError.invalidObjectTag(tag: tag)
        }
    }

    /// Writes the tag, and the class descriptor if this is the first element of the stream.
    static func write(to dataStream: inout OutputDataStream, classDeclared: inout ClassDeclaration) {
        if classDeclared.isDeclared {
            dataStream.write(firstClass, endianess: .littleEndian)
            return
        }

        /// Tag (2 bytes)
        dataStream.write(newClass, endianess: .littleEndian)

        /// Schema (2 bytes)
        dataStream.write(classDeclared.schema, endianess: .littleEndian)

        /// Class Name Length (2 bytes)
        dataStream.write(UInt16(className.utf8.count), endianess: .littleEndian)

        /// Class Name (variable)
        dataStream.write(className, encoding: .ascii)

        classDeclared.isDeclared = true
    }
}
