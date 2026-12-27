//
//  OutlookRules.swift
//
//
//  Created by Hugh Bellamy on 28/07/2020.
//

import DataStream
import Foundation

/// The Rules Wizard's "Update server" option (spec §4).
public struct ServerUpdateMode: RawRepresentable, Equatable {
    public let rawValue: UInt32

    public init(rawValue: UInt32) {
        self.rawValue = rawValue
    }

    /// Not set. Written by Outlook 2010 and later.
    public static let notSet = ServerUpdateMode(rawValue: 0)
    /// Update the server copy only when the user clicks "Update Now".
    public static let manually = ServerUpdateMode(rawValue: 1)
    /// Update the server copy whenever the rules change.
    public static let automatically = ServerUpdateMode(rawValue: 2)
}

public struct OutlookRules: CustomDebugStringConvertible {
    /// The rules, in the order Outlook runs them. Edit them and call `getData()` to write them back with the rest of
    /// the file (template directory, server settings and header) unchanged.
    public var rules: [Rule]
    internal var header: RulesHeader
    private var footer: RulesFooter?
    /// The MFC schema number of the `CRuleElement` class descriptor, written back as it was read (spec §2.5).
    private var classSchema: UInt16 = 0
    /// Bytes after the last rule of an Outlook 97 export, which has no footer to hold them. Kept so the file
    /// round-trips exactly.
    private var outlook97TrailingData = Data()
    /// An Outlook 97 export whose document properties have no MatchIfMissing: Outlook 97 exports so after loading a
    /// copy of its rules stamped below 970102 (spec FormParameter, MatchIfMissing).
    private var outlook97WithoutMatchIfMissing = false
    /// Outlook 2002 and later's own copy of the rules, in the mailbox, when that differs from an export: a rule stamped
    /// below 1000000 has a VersionStamp and a ServerRuleId there, and has neither in an export (spec §9.2).
    private var isOwnCopy = false
    public var templateDirectory: String {
        get {
            footer?.templateDirectory ?? ""
        } set {
            footer?.templateDirectory = newValue
        }
    }
    
    /// Whether the copy of the rules on the Exchange server is out of date and should be updated (spec §4).
    /// Always false for Outlook 97 exports, which have no header.
    public var serverRulesOutOfDate: Bool {
        get { (header.serverRulesOutOfDate ?? 0) != 0 }
        set { header.serverRulesOutOfDate = newValue ? 1 : 0 }
    }

    /// How the copy of the rules on the Exchange server is updated: the Rules Wizard's "Update server" option (spec §4).
    public var serverUpdateMode: ServerUpdateMode {
        get { ServerUpdateMode(rawValue: header.serverUpdateMode ?? 0) }
        set { header.serverUpdateMode = newValue.rawValue }
    }

    /// Whether Outlook prompts to convert Exchange Inbox Assistant rules into Rules Wizard rules (spec §4).
    public var promptToConvertInboxAssistantRules: Bool {
        get { (header.promptToConvertInboxAssistantRules ?? 1) != 0 }
        set { header.promptToConvertInboxAssistantRules = newValue ? 1 : 0 }
    }

    /// The last answer to the Inbox Assistant conversion prompt: true = convert (spec §4).
    public var convertInboxAssistantRules: Bool {
        get { (header.convertInboxAssistantRules ?? 1) != 0 }
        set { header.convertInboxAssistantRules = newValue ? 1 : 0 }
    }
    
    public init(rules: [Rule] = []) {
        self.rules = rules
        self.header = RulesHeader(numberOfRules: 0)
        self.footer = RulesFooter()
    }
    
    /// Reads a rules file, such as one made with Outlook's Export Rules.
    public init(contentsOf url: URL) throws {
        try self.init(data: try Data(contentsOf: url))
    }

    /// Writes the rules to a file, in the format of `version` or the format they were read from.
    public func write(to url: URL, version: OutlookRulesVersion? = nil) throws {
        try getData(version: version).write(to: url, options: .atomic)
    }

    public init(data: Data) throws {
        var dataStream = DataStream(data)
        try self.init(dataStream: &dataStream)
    }
    
    public init(dataStream: inout DataStream) throws {
        /// An Outlook 97 stream with no rules is just the two-byte rule count, too short to hold a signature (spec §3).
        let version: OutlookRulesVersion? = dataStream.remainingCount < 4 ? .outlook97 : nil
        try self.init(dataStream: &dataStream, version: version)
    }

    private init(dataStream: inout DataStream, version: OutlookRulesVersion?) throws {
        self.header = try RulesHeader(dataStream: &dataStream, version: version)
        self.rules = []

        if header.version != .outlook97 {
            try readRules(dataStream: &dataStream)
            return
        }

        /// The class descriptor for `CRuleElement` is written before the first element of the stream.
        var classDeclared = ClassDeclaration(isStrict: true)
        var rules: [Rule] = []
        let rulesStart = dataStream.position
        do {
            rules = try OutlookRules.rules(
                dataStream: &dataStream, header: header, version: .outlook97, classDeclared: &classDeclared)
        } catch let error as OutlookRulesReadError {
            /// Outlook 97 refuses another class schema in either layout (spec §2.5).
            if case .incorrectSchema = error {
                throw error
            }
            /// Read the export again in the layout without MatchIfMissing, which is the version-0 layout (spec §3.1).
            dataStream.position = rulesStart
            classDeclared = ClassDeclaration(isStrict: true)
            do {
                rules = try OutlookRules.rules(
                    dataStream: &dataStream, header: header, version: .signatureZero, classDeclared: &classDeclared)
                for index in rules.indices {
                    rules[index].sourceVersion = .outlook97
                }
            } catch _ {
                /// Neither layout reads: report the first error.
                throw error
            }
            self.outlook97WithoutMatchIfMissing = true
        }
        
        self.rules = rules
        self.classSchema = classDeclared.schema
        
        self.footer = nil
        self.outlook97TrailingData = Data(try dataStream.readBytes(count: dataStream.remainingCount))
    }

    /// Reads the rules and the footer of a stream with a header. A stream doesn't say whether it is an export or
    /// Outlook 2002 and later's own copy, and the two only differ in the rules stamped below 1000000 (spec §9.2). It is
    /// read as an export, and as an own copy if that fails or leaves data after the footer.
    private mutating func readRules(dataStream: inout DataStream) throws {
        let start = dataStream.position
        var asExport = self
        var exportError: Error?
        do {
            try asExport.readRules(dataStream: &dataStream, inOwnCopy: false)
            if dataStream.remainingCount == 0 {
                self = asExport
                return
            }
        } catch {
            exportError = error
        }

        let end = dataStream.position
        dataStream.position = start
        var asOwnCopy = self
        if (try? asOwnCopy.readRules(dataStream: &dataStream, inOwnCopy: true)) != nil, dataStream.remainingCount == 0 {
            self = asOwnCopy
            return
        }

        dataStream.position = end
        if let exportError {
            throw exportError
        }
        self = asExport
    }

    private mutating func readRules(dataStream: inout DataStream, inOwnCopy: Bool) throws {
        var classDeclared = ClassDeclaration(isStrict: header.version.isWrittenByMFC)
        let version = OutlookRules.rulesVersion(header.version, versionStamp: header.versionStamp)
        self.rules = try OutlookRules.rules(
            dataStream: &dataStream, header: header, version: version, inOwnCopy: inOwnCopy, classDeclared: &classDeclared)
        self.classSchema = classDeclared.schema
        self.footer = try RulesFooter(dataStream: &dataStream, version: header.version, versionStamp: header.versionStamp)
        self.isOwnCopy = inOwnCopy
    }

    private static func rules(
        dataStream: inout DataStream, header: RulesHeader, version: OutlookRulesVersion, inOwnCopy: Bool = false,
        classDeclared: inout ClassDeclaration
    ) throws -> [Rule] {
        var rules: [Rule] = []
        /// The count comes from the file, so don't reserve more than it could hold: every rule is at least 10 bytes.
        rules.reserveCapacity(min(Int(header.numberOfRules), dataStream.remainingCount / 10))
        for _ in 0..<Int(header.numberOfRules) {
            rules.append(try Rule(
                dataStream: &dataStream, version: version, inOwnCopy: inOwnCopy, classDeclared: &classDeclared))
        }
        return rules
    }

    /// The layout of the rules in a stream. Streams stamped 960706 to 970101, from Outlook 97's pre-release builds,
    /// have none of the fields added in 970102 or later: no rule Flags, no folder SecondaryStore and no document property
    /// MatchIfMissing, which is the layout of version-0 streams (spec §3.4). Outlook 97 reads and writes them so.
    static func rulesVersion(_ version: OutlookRulesVersion, versionStamp: UInt32?) -> OutlookRulesVersion {
        if version == .outlook97Profile, let stamp = versionStamp, stamp < 970102 {
            return .signatureZero
        }
        return version
    }

    /// The rules that `getData(version:)` leaves out because the format can't store one of their elements (spec §9.4).
    public func unsupportedRules(in version: OutlookRulesVersion) -> [Rule] {
        rules.filter { !$0.isSupported(in: version) }
    }

    /// The rules with a condition, action or exception that needs a value but has none, such as a move with no folder.
    /// `getData(version:)` writes them as they are, but Outlook can crash when it uploads or runs one (spec
    /// OutlookBugs §24 and §73). `Rule.elementsLackingValue` gives the elements.
    public var rulesLackingValues: [Rule] {
        rules.filter { !$0.elementsLackingValue.isEmpty }
    }

    /// Writes the rules in the format of `version`, or the format they were read from.
    /// Like Outlook's Export Rules, this leaves out every rule containing an element the format can't store, since
    /// that version of Outlook would fail to load the whole file (spec §9.4). See `unsupportedRules(in:)`.
    ///
    /// Rules read from Outlook's own copy in the mailbox are written back as Outlook's own copy. Give a `version` to
    /// write them as an export, which is what Import Rules reads (spec §9.2).
    public func getData(version: OutlookRulesVersion? = nil) -> Data {
        let inOwnCopy = isOwnCopy && version == nil
        let version = version ?? self.header.version
        /// A rule read from this format is kept as it is, even if it has an element the format doesn't define.
        let rules = self.rules.filter { $0.isSupported(in: version) || $0.sourceVersion == version }
        
        var dataStream = OutputDataStream()
        
        var header = self.header
        header.numberOfRules = UInt32(rules.count)
        header.write(to: &dataStream, version: version)
        
        /// Keep the stream's own version stamp when writing the same format, so files from later builds round-trip.
        let versionStamp = version == self.header.version ? self.header.versionStamp : nil
        var classDeclared = ClassDeclaration(schema: classSchema)
        let writtenStamp = versionStamp ?? RulesHeader.defaultVersionStamp(for: version)
        let rulesVersion = version == .outlook97 && outlook97WithoutMatchIfMissing
            ? .signatureZero : OutlookRules.rulesVersion(version, versionStamp: writtenStamp)
        for rule in rules {
            rule.write(
                to: &dataStream, version: rulesVersion, versionStamp: versionStamp, inOwnCopy: inOwnCopy,
                classDeclared: &classDeclared)
        }
        
        if version != .outlook97 {
            let footer = self.footer ?? RulesFooter()
            footer.write(to: &dataStream, version: version, versionStamp: writtenStamp)
        } else if self.header.version == .outlook97 {
            dataStream.write(outlook97TrailingData)
        }
        
        return dataStream.data
    }
    
    public var debugDescription: String {
        rules.map { $0.debugDescription }.joined(separator: "\n")
    }
}
