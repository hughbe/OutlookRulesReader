//
//  Rule.swift
//
//
//  Created by Hugh Bellamy on 28/07/2020.
//

import DataStream
import Foundation

public struct Rule: CustomDebugStringConvertible {
    /// The rule's name, without the template name.
    public var name: String

    /// The name of the Rules Wizard template the rule was created from, such as "Build as I go".
    /// Outlook 97 stores it after the rule name, separated by a tab (spec §5.1); nil if the stored name has no tab.
    public var templateName: String?

    public var enabled: Bool {
        get { rawEnabled != 0 }
        set { if newValue != enabled { rawEnabled = newValue ? 1 : 0 } }
    }

    /// The stored Enabled value. Any non-zero value means enabled; it is kept so that the file round-trips exactly
    /// (spec §5.1).
    internal var rawEnabled: UInt32 = 1

    /// When the rule runs: the parameter of the mandatory 0x0190 element.
    public var eventFlags: RuleEventFlags

    /// The kinds of item the rule applies to: the parameter of the mandatory 0x0064 "For each <message>" element.
    public var itemTypes: RuleItemTypes = .message

    /// Whether the rule has been saved to the Exchange server's rules table (spec §5.1).
    public var isServerRule: Bool {
        get { rawServerRule != 0 }
        set { if newValue != isServerRule { rawServerRule = newValue ? 1 : 0 } }
    }

    /// The stored ServerRule value. Any non-zero value means true; it is kept so that the file round-trips exactly.
    internal var rawServerRule: UInt32 = 0

    /// Rule flags (spec §5.2). Empty for rules the user creates; Outlook 2000 uses them to mark the rules
    /// its junk-mail feature creates. Added in version 970812 (Outlook 98), so not stored in Outlook 97 or
    /// signature-0 files.
    public var flags: RuleFlags = []

    /// All of the rule's elements, including the mandatory 0x0190 and 0x0064 elements.
    /// When the rule is written, those two are regenerated from `eventFlags` and `itemTypes`.
    public var elements: [RuleElement] = []

    /// Whether the rule failed while Outlook was running it on the client (RuleHeader RunError, spec §5.1).
    /// Outlook 97–2007 set it to 1, and disable the rule, when one of the rule's actions fails. Outlook 98's code sets
    /// it after every action, so any non-zero value is treated as an error.
    public var hasRunError: Bool {
        get { runError != 0 }
        set { runError = newValue ? 1 : 0 }
    }

    /// The raw RunError field, preserved when round-tripping.
    internal var runError: UInt32 = 0

    /// The ID Outlook gave the rule's copy on the Exchange server (RuleHeader ServerRuleId, Outlook 2002 and later;
    /// spec §5.1). 0 if the rule has never been saved to the server. Not stored in older formats.
    public var serverRuleId: UInt32 = 0

    /// The rule's own version stamp and the format it was read from, so that a rule whose stamp differs from the
    /// stream's keeps it when written back in the same format (spec §5.1).
    internal var versionStamp: UInt32?
    internal var sourceVersion: OutlookRulesVersion?

    /// False for a rule read without an event-flags element, which Outlook 97 keeps (spec §5.3). Such a rule is written
    /// back the same way in the format it was read from while its event flags are still empty.
    internal var hadEventFlagsElement: Bool = true

    /// False for a rule read with DataSize 0, which stores no element list (spec §5.5). Such a rule is written
    /// back the same way in the Outlook 2002 and later formats while it still has no elements.
    internal var hasElementList: Bool = true

    /// The elements of a rule this library couldn't read, kept as they were stored so the rule can be written back.
    internal struct UnparsedElements: Equatable {
        var numberOfElements: UInt32
        /// Everything after the object tag that precedes the first element, to the end of the rule. The tag itself
        /// is written again on output, since whether it declares the `CRuleElement` class depends on rule order.
        var data: Data
        var reason: OutlookRulesReadError
        /// The layout of `data`: the rule's own version, which may be older than the stream's (spec §9.2).
        var contentVersion: OutlookRulesVersion
    }

    internal var unparsedElements: UnparsedElements?

    /// `minimumVersion` when the rule was read. A rule read with an older stamp than its elements need keeps that
    /// stamp unless an element needing a newer version is added.
    internal var minimumVersionAtRead: OutlookRulesVersion = .outlook97

    /// Why the rule's elements couldn't be read, or nil if they were. A rule from an Outlook 2002 or later format
    /// whose elements this library doesn't understand, such as one using an element added by a later version of
    /// Outlook, is kept rather than failing the whole file: it is skipped using its DataSize, as Outlook 2002 does
    /// with rules from newer versions (spec §5.5). Its `elements` are empty and its elements are written back
    /// unchanged, in the same format only. Setting `elements` discards the stored elements.
    public var unparsedReason: OutlookRulesReadError? {
        unparsedElements?.reason
    }

    /// The conditions, actions and exceptions that need a value but have none, such as a move with no folder. Empty if
    /// the rule's elements couldn't be read (`unparsedReason`).
    public var elementsLackingValue: [RuleElement] {
        elements.filter { $0.lacksValue }
    }

    /// The oldest format that can store the rule: the newest `minimumVersion` of its elements (spec §9.4).
    public var minimumVersion: OutlookRulesVersion {
        if let unparsed = unparsedElements, elements.isEmpty {
            return unparsed.contentVersion
        }

        return elements.map { $0.identifier.minimumVersion }.max() ?? .outlook97
    }

    /// Whether a file in the format of `version` can store every element of the rule (spec §9.4).
    /// A rule whose elements couldn't be read can only be written in the format it was read from.
    public func isSupported(in version: OutlookRulesVersion) -> Bool {
        if unparsedElements != nil && elements.isEmpty {
            return version == sourceVersion
        }

        return elements.allSatisfy { $0.identifier.isSupported(in: version) }
    }

    public var conditions: [RuleElement] {
        elements.filter { $0.identifier.rawValue >= 200 && $0.identifier.rawValue < 300 }
    }
    public var actions: [RuleElement] {
        elements.filter { $0.identifier.rawValue >= 300 && $0.identifier.rawValue < 400 }
    }
    public var exceptions: [RuleElement] {
        elements.filter { $0.identifier.rawValue >= 500 && $0.identifier.rawValue < 600 }
    }

    public init(
        eventFlags: RuleEventFlags,
        name: String,
        templateName: String? = nil,
        enabled: Bool = true,
        itemTypes: RuleItemTypes = .message,
        conditions: [RuleElement] = [],
        actions: [RuleElement] = [],
        exceptions: [RuleElement] = []
    ) {
        self.eventFlags = eventFlags
        self.name = name
        self.templateName = templateName
        self.rawEnabled = enabled ? 1 : 0
        self.itemTypes = itemTypes
        self.elements = Rule.outlook97Order(conditions) + Rule.outlook97Order(actions) + Rule.outlook97Order(exceptions)
    }

    /// The order in which Outlook 97 keeps a rule's elements, whatever order they were added in, and in which it
    /// writes them (spec §5.4). Elements Outlook 97 doesn't define keep their order, after the ones it does.
    private static let outlook97Keys: [UInt32: Int] = {
        let groups: [[UInt32]] = [
            [0x00C8, 0x00C9, 0x00E2, 0x00E3, 0x00CA, 0x00CB, 0x00CC, 0x00E5, 0x00E6, 0x00CD, 0x00CE, 0x00CF, 0x00D0,
             0x00D2, 0x00D3, 0x00D7, 0x00DC, 0x00DE, 0x00DF, 0x00E0, 0x00E1, 0x00E4],
            [0x0136, 0x0130, 0x012F, 0x0131, 0x0132, 0x0133, 0x0137, 0x0138, 0x013E, 0x013A, 0x013B, 0x013C, 0x012E,
             0x013F, 0x012C, 0x0139, 0x012D, 0x0140],
            [0x01F4, 0x01F5, 0x020E, 0x01F6, 0x020F, 0x01F7, 0x01F8, 0x0211, 0x0212, 0x01F9, 0x01FA, 0x01FB, 0x01FC,
             0x01FE, 0x01FF, 0x0203, 0x0208, 0x020A, 0x020B, 0x020C, 0x020D, 0x0210],
        ]
        var keys: [UInt32: Int] = [:]
        for group in groups {
            for (index, identifier) in group.enumerated() {
                keys[identifier] = index
            }
        }
        return keys
    }()

    private static func outlook97Order(_ elements: [RuleElement]) -> [RuleElement] {
        return elements.enumerated().sorted { a, b in
            let keyA = outlook97Keys[UInt32(a.element.identifier.rawValue)] ?? Int.max
            let keyB = outlook97Keys[UInt32(b.element.identifier.rawValue)] ?? Int.max
            return keyA != keyB ? keyA < keyB : a.offset < b.offset
        }.map { $0.element }
    }

    internal init(
        dataStream: inout DataStream, version: OutlookRulesVersion, inOwnCopy: Bool = false,
        classDeclared: inout ClassDeclaration
    ) throws {
        /// Header (variable)
        let header = try RuleHeader(dataStream: &dataStream, version: version, inOwnCopy: inOwnCopy)
        (self.name, self.templateName) = Rule.splitName(header.name)
        self.rawEnabled = header.rawEnabled
        self.runError = header.runError
        self.rawServerRule = header.serverRule
        self.flags = RuleFlags(rawValue: header.flags ?? 0)
        self.serverRuleId = header.serverRuleId ?? 0
        self.versionStamp = header.versionStamp
        self.sourceVersion = version
        let contentVersion = RuleHeader.contentVersion(
            streamVersion: version, versionStamp: header.versionStamp, inOwnCopy: inOwnCopy)

        /// Data Size counts the Number of Elements field (2 bytes), which the header has already read, and everything
        /// after it (spec §5.1). Like Outlook, use it only to skip elements that can't be read: a rule whose elements can
        /// be read ends where they do, whatever Data Size says (spec §5.5).
        let elementsStart = dataStream.position
        let sizeOfElements = header.dataSize.flatMap { size -> Int? in
            guard header.hasElementList, size >= 2, Int(size - 2) <= dataStream.remainingCount else {
                return nil
            }
            return Int(size - 2)
        }

        /// Elements (variable)
        var elements: [RuleElement] = []
        /// The count comes from the file, so don't reserve more than it could hold: every element is at least 10 bytes.
        elements.reserveCapacity(min(Int(header.numberOfElements), dataStream.remainingCount / 10))
        let classDeclaredBefore = classDeclared
        do {
            for _ in 0..<header.numberOfElements {
                /// Object Tag (2 bytes, or more for the first element of the stream)
                try ObjectTag.read(from: &dataStream, classDeclared: &classDeclared)
                // Outlook 97 reads the class descriptor as MFC does, and refuses any schema but CRuleElement's own, 0.
                // Later versions don't check it (spec §2.5).
                if contentVersion == .outlook97 || contentVersion == .outlook97Profile, classDeclared.schema != 0 {
                    throw OutlookRulesReadError.incorrectSchema(schema: classDeclared.schema)
                }

                /// Element (variable)
                elements.append(try RuleElement(dataStream: &dataStream, version: contentVersion))
            }
        } catch let error as OutlookRulesReadError {
            /// Keep a rule whose elements are newer than this library, if DataSize says where it ends.
            guard let sizeOfElements = sizeOfElements, header.numberOfElements > 0 else {
                throw error
            }
            switch error {
            case .unknownElement, .unexpectedParameter, .unsupportedPropertyType:
                break
            default:
                throw error
            }

            dataStream.position = elementsStart
            classDeclared = classDeclaredBefore
            try ObjectTag.read(from: &dataStream, classDeclared: &classDeclared)
            let remaining = elementsStart + sizeOfElements - dataStream.position
            guard remaining >= 0 else {
                throw OutlookRulesReadError.lengthOutOfRange
            }

            self.unparsedElements = UnparsedElements(
                numberOfElements: header.numberOfElements,
                data: Data(try dataStream.readBytes(count: remaining)),
                reason: error,
                contentVersion: contentVersion
            )
            self.elements = []
            self.eventFlags = (elements.first { $0.identifier == .eventFlags }?.parameter as? EventParameter)?.flags ?? []
            if let itemTypes = (elements.first { $0.identifier == .itemType }?.parameter as? ItemTypeParameter)?.itemTypes {
                self.itemTypes = itemTypes
            }
            return
        }

        self.elements = elements
        self.hasElementList = header.hasElementList
        self.minimumVersionAtRead = elements.map { $0.identifier.minimumVersion }.max() ?? .outlook97

        if !header.hasElementList {
            /// Outlook 2003 stores the Download Options rule without elements (spec §5.1).
            self.eventFlags = []
            return
        }

        /// Outlook 97 loads a rule without an event-flags element, and saves it without one (spec §5.3).
        if let eventElement = elements.first(where: { $0.identifier == .eventFlags }) {
            guard let eventParameter = eventElement.parameter as? EventParameter else {
                throw OutlookRulesReadError.missingEventFlags
            }
            self.eventFlags = eventParameter.flags
        } else {
            self.eventFlags = []
            self.hadEventFlagsElement = false
        }

        if let itemTypeParameter = elements.first(where: { $0.identifier == .itemType })?.parameter as? ItemTypeParameter {
            self.itemTypes = itemTypeParameter.itemTypes
        }
    }

    /// Splits a stored name into the rule name and the template name (spec §5.1).
    private static func splitName(_ storedName: String) -> (String, String?) {
        guard let tab = storedName.firstIndex(of: "\t") else {
            return (storedName, nil)
        }

        return (String(storedName[..<tab]), String(storedName[storedName.index(after: tab)...]))
    }

    /// The name as stored in the file: the rule name, followed by a tab and the template name if there is one.
    public var storedName: String {
        guard let templateName = templateName else {
            return name
        }

        return name + "\t" + templateName
    }

    /// The rule's name, state and elements, one element per line.
    public var debugDescription: String {
        var s = "Rule \"\(name)\""
        if let templateName = templateName {
            s += " (template \"\(templateName)\")"
        }
        s += enabled ? ", enabled" : ", disabled"
        if hasRunError {
            s += ", run error"
        }
        if let reason = unparsedReason {
            s += ", elements not read (\(reason))"
        }
        for (title, elements) in [("Conditions", conditions), ("Actions", actions), ("Exceptions", exceptions)] where !elements.isEmpty {
            s += "\n  \(title):"
            for element in elements {
                s += "\n    \(element.debugDescription)"
            }
        }
        return s
    }

    /// `versionStamp` is the stream's version stamp, which each rule header repeats in the Outlook 2002 and later
    /// formats unless the rule has its own; nil uses the default stamp for `version`.
    /// `inOwnCopy` writes the layout of Outlook's own copy, where every rule has a stamp and a Server Rule ID.
    internal func write(
        to dataStream: inout OutputDataStream, version: OutlookRulesVersion, versionStamp: UInt32?, inOwnCopy: Bool = false,
        classDeclared: inout ClassDeclaration
    ) {
        var ruleStamp = (sourceVersion == version ? self.versionStamp : nil) ?? versionStamp ?? RulesHeader.defaultVersionStamp(for: version)
        if RuleHeader.contentVersion(streamVersion: version, versionStamp: ruleStamp, inOwnCopy: inOwnCopy) < minimumVersion
            && (sourceVersion != version || minimumVersion > minimumVersionAtRead) {
            /// The rule kept an older stamp but now has an element that needs a newer one. Raise it to the stream's,
            /// as Outlook does when the user accepts its prompt that the rule needs a newer version (spec §9.2).
            ruleStamp = versionStamp ?? RulesHeader.defaultVersionStamp(for: version)
        }
        let contentVersion = RuleHeader.contentVersion(streamVersion: version, versionStamp: ruleStamp, inOwnCopy: inOwnCopy)

        if let unparsed = unparsedElements, elements.isEmpty, sourceVersion == version {
            /// Elements this library couldn't read, written back as they were (spec §5.1).
            var elementsStream = OutputDataStream()
            ObjectTag.write(to: &elementsStream, classDeclared: &classDeclared)
            elementsStream.write(unparsed.data)

            var header = RuleHeader(name: storedName, rawEnabled: rawEnabled, numberOfElements: unparsed.numberOfElements, dataSize: UInt32(2 + elementsStream.data.count))
            header.versionStamp = ruleStamp
            header.runError = runError
            header.serverRule = rawServerRule
            header.flags = flags.rawValue
            header.serverRuleId = serverRuleId
            header.write(to: &dataStream, version: version, inOwnCopy: inOwnCopy)
            dataStream.write(elementsStream.data)
            return
        }

        if !hasElementList && self.elements.isEmpty && contentVersion >= .outlook2002 {
            /// Data Size 0, with no element list (spec §5.5)
            var header = RuleHeader(name: storedName, rawEnabled: rawEnabled, numberOfElements: 0, dataSize: 0)
            header.hasElementList = false
            header.versionStamp = ruleStamp
            header.runError = runError
            header.serverRule = rawServerRule
            header.flags = flags.rawValue
            header.serverRuleId = serverRuleId
            header.write(to: &dataStream, version: version, inOwnCopy: inOwnCopy)
            return
        }

        /// The mandatory elements are written from `eventFlags` and `itemTypes`, reusing the parameters they were
        /// read with (and so their Reserved fields) if there are any.
        var event = self.elements.first { $0.identifier == .eventFlags }?.parameter as? EventParameter ?? EventParameter(flags: eventFlags)
        event.flags = eventFlags
        var itemType = self.elements.first { $0.identifier == .itemType }?.parameter as? ItemTypeParameter ?? ItemTypeParameter(itemTypes: itemTypes)
        itemType.itemTypes = itemTypes
        let readItemTypeElement = self.elements.first { $0.identifier == .itemType }
        var eventElement: RuleElement?
        if hadEventFlagsElement || !eventFlags.isEmpty || sourceVersion != version {
            /// "Apply this rule <after the message arrives>"
            eventElement = RuleElement(identifier: .eventFlags, parameter: event)
        }

        /// "For each <message>". A rule read without one is written without one while its item types are the default.
        let hadItemType = self.elements.contains { $0.identifier == .itemType }
        var itemTypeElement: RuleElement?
        if let read = readItemTypeElement, read.parameters.isEmpty, itemTypes == .message {
            /// Read with no parameter: write it the same way while the item types are the default.
            itemTypeElement = read
        } else if hadItemType || sourceVersion == nil || itemTypes != .message {
            itemTypeElement = RuleElement(identifier: .itemType, parameter: itemType)
        }

        /// The mandatory elements come first, then the others in their order (spec §5.4). A rule written back in the
        /// format it was read from keeps the order it was read in, wherever the mandatory elements were: Outlook writes
        /// them first, but reads them anywhere. A mandatory element it was read without still goes first.
        var elements: [RuleElement] = []
        var placedEvent = false, placedItemType = false
        if sourceVersion == version {
            for element in self.elements {
                switch element.identifier {
                case .eventFlags:
                    if let eventElement, !placedEvent { elements.append(eventElement) }
                    placedEvent = true
                case .itemType:
                    if let itemTypeElement, !placedItemType { elements.append(itemTypeElement) }
                    placedItemType = true
                default:
                    elements.append(element)
                }
            }
        } else {
            elements = self.elements.filter { $0.identifier != .eventFlags && $0.identifier != .itemType }
        }
        if let itemTypeElement, !placedItemType { elements.insert(itemTypeElement, at: 0) }
        if let eventElement, !placedEvent { elements.insert(eventElement, at: 0) }

        /// Elements (variable), each preceded by its object tag. These are written first so that the
        /// header's data size is measured rather than calculated.
        /// Outlook 97 and 98 read at most one parameter per element, and Outlook 2000 and later write only the first
        /// when they write version 970812 (spec §5.3). A rule read from this same format is kept as it was.
        let firstParameterOnly = contentVersion <= .outlook98 && contentVersion != .signatureZero && sourceVersion != version
        var elementsStream = OutputDataStream()
        for element in elements {
            /// Object Tag (2 bytes, or more for the first element of the stream)
            ObjectTag.write(to: &elementsStream, classDeclared: &classDeclared)

            /// Element (variable)
            element.write(to: &elementsStream, version: contentVersion, firstParameterOnly: firstParameterOnly)
        }

        /// Data Size counts the Number of Elements field (2 bytes) and everything after it.
        let dataSize = UInt32(2 + elementsStream.data.count)
        var header = RuleHeader(name: storedName, rawEnabled: rawEnabled, numberOfElements: UInt32(elements.count), dataSize: dataSize)
        header.versionStamp = ruleStamp
        header.runError = runError
        header.serverRule = rawServerRule
        header.flags = flags.rawValue
        header.serverRuleId = serverRuleId
        header.write(to: &dataStream, version: version, inOwnCopy: inOwnCopy)

        dataStream.write(elementsStream.data)
    }
}
