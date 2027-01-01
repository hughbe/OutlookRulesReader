//
//  RobustnessTests.swift
//
//
//  Created by Hugh Bellamy on 20/11/2026.
//

import DataStream
import Foundation
import MAPI
import XCTest
@testable import OutlookRulesReader

/// Regression tests for malformed input, ANSI strings, dates and writing to older formats.
final class RobustnessTests: XCTestCase {
    // MARK: - ANSI strings

    /// ANSI strings are Windows-1252, not ASCII or Latin-1, whatever the platform or deployment target.
    func testAnsiStringsUseWindows1252() throws {
        let name = "Café €“x”"
        for version in [OutlookRulesVersion.outlook98, .outlook2000] {
            let data = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: name)]).getData(version: version)
            XCTAssertNotNil(data.range(of: Data([0x43, 0x61, 0x66, 0xE9, 0x20, 0x80, 0x93, 0x78, 0x94])), "\(version)")

            let reread = try OutlookRules(data: data)
            XCTAssertEqual(name, reread.rules[0].name, "\(version)")
            XCTAssertEqual(data, reread.getData(), "\(version)")
        }
    }

    /// Every byte, including the five Windows-1252 leaves undefined, reads and writes back unchanged.
    func testEveryAnsiByteRoundTrips() throws {
        let placeholder = String(repeating: "a", count: 255)
        var data = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: placeholder)]).getData(version: .outlook2000)
        let range = try XCTUnwrap(data.range(of: Data(repeating: 0x61, count: 255)))
        data.replaceSubrange(range, with: (1...255).map { UInt8($0) })

        let file = try OutlookRules(data: data)
        // Byte 0x09 is a tab, which separates the rule name from the template name (spec §5.1).
        XCTAssertEqual(255, file.rules[0].storedName.unicodeScalars.count)
        XCTAssertEqual(data, file.getData())
    }

    func testCharactersOutsideWindows1252AreWrittenAsQuestionMarks() throws {
        let data = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: "a\u{4E2D}b")]).getData(version: .outlook2000)
        XCTAssertEqual("a?b", try OutlookRules(data: data).rules[0].name)
    }

    // MARK: - Exact round trips

    /// Values Outlook never writes, but that read without error, are written back exactly.
    func testUnusualValuesRoundTripExactly() throws {
        let rule = Rule(eventFlags: .afterReceived, name: "R", conditions: [
            RuleElement(identifier: .fromCondition, parameter: AddressParameter(values: [[PropertyId.tagDisplayName.rawValue: "A"]]))
        ])
        var data = OutlookRules(rules: [rule]).getData(version: .outlook2010)
        // Enabled = 5: the name "R" (length and one UTF-16 unit) is followed by Enabled.
        data = try replacing([0x01, 0x52, 0x00, 0x01, 0x00, 0x00, 0x00], with: [0x01, 0x52, 0x00, 0x05, 0x00, 0x00, 0x00], in: data)
        // The CRuleElement class descriptor's schema = 7.
        data = try replacing([0xFF, 0xFF, 0x00, 0x00, 0x0C, 0x00], with: [0xFF, 0xFF, 0x07, 0x00, 0x0C, 0x00], in: data)

        var file = try OutlookRules(data: data)
        XCTAssertTrue(file.rules[0].enabled)
        XCTAssertEqual(data, file.getData())

        // Setting a boolean to the value it already has keeps the stored value.
        file.rules[0].enabled = true
        XCTAssertEqual(data, file.getData())
        file.rules[0].enabled = false
        XCTAssertFalse(try OutlookRules(data: file.getData()).rules[0].enabled)

        var address = AddressParameter(values: [], matchAny: true)
        address.rawMatchAny = 0xFF
        XCTAssertTrue(address.matchAny)
        address.matchAny = true
        XCTAssertEqual(0xFF, address.rawMatchAny)
    }

    /// Outlook 97 exports have no footer, so bytes after the last rule are kept by the file itself.
    func testOutlook97TrailingDataIsKept() throws {
        var data = try getData(name: "Outlook97_Delete", fileExtension: "rwz")
        data.append(contentsOf: [0xAA, 0xBB])
        XCTAssertEqual(data, try OutlookRules(data: data).getData())
    }

    // MARK: - Malformed input

    /// Changing any single byte of a file may make it fail to parse, but must never crash.
    func testSingleByteCorruptionNeverCrashes() throws {
        let names = [
            "Outlook2007_Forward_Default", "Outlook2000_Print_98", "Outlook98_ReceivedInSpecificDateSpan", "Outlook2003All",
            // Entry IDs, decoded by MAPI on demand.
            "Outlook2007_MoveToFolder_Default", "Outlook98_MoveToFolder", "Outlook2007_SenderInAddressBook_Default",
        ]
        for name in names {
            let original = try getData(name: name, fileExtension: "rwz")
            for index in original.indices {
                for byte: UInt8 in [0x00, 0x7F, 0xFF] {
                    var data = original
                    data[index] = byte
                    // Anything that reads must write back to something that reads the same.
                    if let file = try? OutlookRules(data: data) {
                        XCTAssertEqual(file, try OutlookRules(data: file.getData()), "\(name) byte \(index) = \(byte)")
                        _ = file.rules.map { $0.text }
                        decodeEntryIds(in: file)
                    }
                }
            }
        }
    }

    /// Decodes every entry ID in the file, which MAPI does on demand.
    private func decodeEntryIds(in file: OutlookRules) {
        for parameter in file.rules.flatMap({ $0.elements }).flatMap({ $0.parameters }) {
            switch parameter {
            case let folder as FolderParameter:
                _ = folder.folderEntryId
                _ = folder.storeEntryId
            case let template as ServerReplyParameter:
                _ = template.messageEntryId
            case let addressBook as AddressBookParameter:
                _ = addressBook.entryId
            default:
                break
            }
        }
    }

    func testTruncatedFilesThrow() throws {
        let original = try getData(name: "Outlook2007_Forward_Default", fileExtension: "rwz")
        for count in stride(from: 0, to: original.count - 16, by: 7) {
            XCTAssertThrowsError(try OutlookRules(data: original.prefix(count)), "\(count) bytes")
        }
    }

    /// Bytes after the footer are kept, instead of failing an assertion.
    func testTrailingDataIsKept() throws {
        var data = try getData(name: "Outlook2007_Forward_Default", fileExtension: "rwz")
        data.append(contentsOf: [0x01, 0x02, 0x03])
        XCTAssertEqual(data, try OutlookRules(data: data).getData())
    }

    /// Outlook 2002 and later read a rule's elements whatever its DataSize says, unless it is 0, and write the right
    /// size back (spec §5.5). Run with each of these sizes, they loaded both rules.
    func testWrongRuleDataSizeIsIgnored() throws {
        let rules = [Rule(eventFlags: .afterReceived, name: "R"), Rule(eventFlags: .afterReceived, name: "S")]
        for version in [OutlookRulesVersion.outlook2002, .outlook2003, .outlook2007, .outlook2010] {
            let original = OutlookRules(rules: rules).getData(version: version)

            // Header (46 bytes), then the rule's VersionStamp (4), Name (3), Enabled, RunError, ServerRule, Flags and
            // ServerRuleId (20), then DataSize.
            let offset = 46 + 4 + 3 + 20
            for size: UInt32 in [1, 2, 71, 73, 0x7FFFFFFF, 0xFFFFFFFF] {
                var data = original
                data.replaceSubrange(offset..<offset + 4, with: withUnsafeBytes(of: size.littleEndian) { Data($0) })
                XCTAssertNotEqual(original, data)
                let read = try OutlookRules(data: data)
                XCTAssertEqual(["R", "S"], read.rules.map { $0.name })
                XCTAssertEqual(original, read.getData(), "\(version) \(size)")
            }

            var data = original
            data.replaceSubrange(offset..<offset + 4, with: Data(count: 4))
            XCTAssertThrowsError(try OutlookRules(data: data))
        }
    }

    /// Outlook 2000 and later take any class name and schema, and any tag but 0xFFFF as a reference to `CRuleElement`.
    /// Outlook 97 checks them as MFC does (spec §2.5).
    func testObjectTagsAreCheckedOnlyInOutlook97Formats() throws {
        let rules = [Rule(eventFlags: .afterReceived, name: "R"), Rule(eventFlags: .afterReceived, name: "S")]
        let declaration = Data([0xFF, 0xFF, 0x00, 0x00, 0x0C, 0x00]) + Data("CRuleElement".utf8)
        let changes: [(first: Data?, second: Data?, error: OutlookRulesReadError)] = [
            (Data([0xFF, 0xFF, 0x00, 0x00, 0x03, 0x00]) + Data("Abc".utf8), nil, .unknownRuleClass(ruleClass: "Abc")),
            (Data([0x01, 0x80]), nil, .invalidClassDeclaration),
            (nil, declaration, .invalidClassDeclaration),
            (nil, Data([0x00, 0x00]), .invalidObjectTag(tag: 0)),
            (nil, Data([0x02, 0x80]), .invalidObjectTag(tag: 0x8002)),
        ]
        for version in [OutlookRulesVersion.outlook97, .outlook97Profile, .outlook98, .outlook2000, .outlook2002,
                        .outlook2003, .outlook2007, .outlook2010] {
            let original = OutlookRules(rules: rules).getData(version: version)
            for change in changes {
                var data = original
                let first = try XCTUnwrap(data.range(of: declaration))
                let second = try XCTUnwrap(data.range(of: Data([0x01, 0x80]), in: first.upperBound..<data.endIndex))
                if let tag = change.second { data.replaceSubrange(second, with: tag) }
                if let tag = change.first { data.replaceSubrange(first, with: tag) }
                if version < .outlook98 {
                    XCTAssertEqual(change.error, readError(data), "\(version)")
                } else {
                    XCTAssertEqual(original, try OutlookRules(data: data).getData(), "\(version)")
                }
            }
        }
    }

    // MARK: - Errors

    /// The error reading `data`, or nil if it reads without one.
    private func readError(_ data: Data) -> OutlookRulesReadError? {
        do {
            _ = try OutlookRules(data: data)
            return nil
        } catch {
            return error as? OutlookRulesReadError
        }
    }

    /// Replaces the only occurrence of `pattern` in `data`.
    private func replacing(_ pattern: [UInt8], with replacement: [UInt8], in data: Data) throws -> Data {
        let range = try XCTUnwrap(data.range(of: Data(pattern)))
        XCTAssertNil(data.range(of: Data(pattern), in: range.upperBound..<data.endIndex))
        var data = data
        data.replaceSubrange(range, with: replacement)
        return data
    }

    func testSpecificErrors() throws {
        // Outlook 2000 rules have no DataSize, so a rule that can't be read can't be skipped.
        let delete2000 = OutlookRules(rules: [
            Rule(eventFlags: .afterReceived, name: "R", actions: [RuleElement(identifier: .deleteAction)])
        ]).getData(version: .outlook2000)
        XCTAssertNil(readError(delete2000))

        // The delete action (0x012D, no parameters) after its object tag.
        let unknown = try replacing([0x01, 0x80, 0x2D, 0x01, 0x00, 0x00], with: [0x01, 0x80, 0xFF, 0x0F, 0x00, 0x00], in: delete2000)
        XCTAssertEqual(.unknownElement(identifier: 0x0FFF), readError(unknown))

        let parameter = try replacing([0x2D, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00], with: [0x2D, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00], in: delete2000)
        XCTAssertEqual(.unexpectedParameter(element: .deleteAction), readError(parameter))

        let delete = OutlookRules(rules: [
            Rule(eventFlags: .afterReceived, name: "R", actions: [RuleElement(identifier: .deleteAction)])
        ]).getData(version: .outlook2010)

        // The name "R" with its length, then an unpaired high surrogate in place of the "R".
        let surrogate = try replacing([0x01, 0x52, 0x00], with: [0x01, 0x00, 0xD8], in: delete)
        XCTAssertEqual(.invalidString, readError(surrogate))
    }

    // MARK: - Streams Outlook 97 loads

    /// An Outlook 97 export of the rule "attachment" (template "Build as I go") with the given elements, each a
    /// four-byte identifier followed by its data. The first carries the CRuleElement class descriptor.
    private func outlook97Rule(_ elements: [[UInt8]]) -> Data {
        var data: [UInt8] = [0x01, 0x00, 0x18] + Array("attachment\tBuild as I go".utf8)
        data += [0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]
        data += [UInt8(elements.count), 0x00]
        for (index, element) in elements.enumerated() {
            data += index == 0 ? [0xFF, 0xFF, 0x00, 0x00, 0x0C, 0x00] + Array("CRuleElement".utf8) : [0x01, 0x80]
            data += element
        }
        return Data(data)
    }

    private let itemTypeElement: [UInt8] = [0x64, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00,
                                            0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00]
    private let hasAttachmentElement: [UInt8] = [0xDE, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00]

    /// Outlook 97 loads a rule with no "apply this rule" (0x0190) element, or with no elements at all, and saves it
    /// back unchanged (spec §5.3).
    func testOutlook97RuleWithoutEventFlagsRoundTrips() throws {
        let noEvent = outlook97Rule([itemTypeElement, hasAttachmentElement])
        let rules = try OutlookRules(data: noEvent)
        XCTAssertEqual([], rules.rules[0].eventFlags)
        XCTAssertEqual([.itemType, .hasAttachmentCondition], rules.rules[0].elements.map { $0.identifier })
        XCTAssertEqual(noEvent, rules.getData())

        let empty = outlook97Rule([])
        XCTAssertEqual([], try OutlookRules(data: empty).rules[0].elements.map { $0.identifier })
        XCTAssertEqual(empty, try OutlookRules(data: empty).getData())

        // Given event flags, the rule gets its element again, first.
        var changed = rules
        changed.rules[0].eventFlags = .afterReceived
        XCTAssertEqual([.eventFlags, .itemType, .hasAttachmentCondition], try OutlookRules(data: changed.getData()).rules[0].elements.map { $0.identifier })
    }

    /// A rule keeps the order its elements were read in when written back in the same format, even with the
    /// mandatory elements elsewhere than first; written in another format, they go first (spec §5.4).
    func testElementOrderIsKeptInTheFormatItWasReadFrom() throws {
        let event: [UInt8] = [0x90, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00]
        let data = outlook97Rule([hasAttachmentElement, itemTypeElement, event])
        let rules = try OutlookRules(data: data)
        XCTAssertEqual(data, rules.getData())
        let other = try OutlookRules(data: rules.getData(version: .outlook2010))
        XCTAssertEqual([.eventFlags, .itemType, .hasAttachmentCondition], other.rules[0].elements.map { $0.identifier })
    }

    /// Outlook 97 reads a parameter for an element that takes none when its NumberOfParameters isn't zero: its plain
    /// String parameter, Reserved and one string. It writes the count back as 1 (spec §5.3).
    func testOutlook97ReadsAStringParameterOnASimpleElement() throws {
        let element: [UInt8] = [0xDE, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, // NumberOfParameters 0x100
                                0x00, 0x00, 0x00, 0x00, 0x01, 0x78] // Reserved 0, then the string "x"
        let data = outlook97Rule([[0x90, 0x01, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00],
                                  itemTypeElement, element])
        let rules = try OutlookRules(data: data)
        let parameter = try XCTUnwrap(rules.rules[0].elements[2].parameter as? StringParameter)
        XCTAssertEqual("x", parameter.value)
        let written = rules.getData()
        XCTAssertEqual(try replacing([0xDE, 0x00, 0x00, 0x00, 0x00, 0x01], with: [0xDE, 0x00, 0x00, 0x00, 0x01, 0x00], in: data), written)
    }

    /// Outlook 97 refuses a `CRuleElement` class descriptor whose schema isn't 0; later versions don't check it
    /// (spec §2.5).
    func testOutlook97RefusesAnotherSchema() throws {
        let data = try getData(name: "Outlook97_HasAttachment", fileExtension: "rwz")
        let declaration: [UInt8] = [0xFF, 0xFF, 0x00, 0x00, 0x0C, 0x00]
        for schema: UInt16 in [1, 7, 0x8000, 0xFFFF] {
            let changed = try replacing(declaration, with: [0xFF, 0xFF, UInt8(schema & 0xFF), UInt8(schema >> 8), 0x0C, 0x00], in: data)
            XCTAssertEqual(.incorrectSchema(schema: schema), readError(changed))
        }
    }

    /// The samples of Outlook 97's bugs in reading rules files (spec/OutlookBugs.md §16–18): Outlook 97 loads each of
    /// them, but what it keeps isn't in the file, so they are refused.
    func testOutlook97BugSamplesAreRefused() throws {
        XCTAssertEqual(.lengthOutOfRange, readError(try getData(name: "Bug_Outlook97_SearchKeyPastItsBlock", fileExtension: "rwz")))
        XCTAssertEqual(.lengthOutOfRange, readError(try getData(name: "Bug_Outlook97_AddressPointsNowhere", fileExtension: "rwz")))
        XCTAssertEqual(.unsupportedPropertyType(type: 0), readError(try getData(name: "Bug_Outlook97_RecipientTypeUnspecified", fileExtension: "rwz")))
        for name in ["Bug_Outlook97_CutShort", "Bug_Outlook97_HeaderShifted", "Bug_Outlook97_CutInAStringList"] {
            XCTAssertThrowsError(try OutlookRules(data: getData(name: name, fileExtension: "rwz")), name)
        }
    }

    /// Outlook 97's rules in the Outlook 98 and 2000 formats, as Outlook 2002's save function writes them: their rules
    /// have no Flags, so nothing can read them (spec/OutlookBugs.md §42).
    func testOutlook2002BugSamplesAreRefused() throws {
        for name in ["Bug_Outlook2002_Outlook97Rules_98", "Bug_Outlook2002_Outlook97Rules_2000"] {
            XCTAssertThrowsError(try OutlookRules(data: getData(name: name, fileExtension: "rwz")), name)
        }
    }

    // MARK: - Files that crash Microsoft 365

    /// `data` with the only occurrence of the number `old` changed to `new`.
    private func replacing(_ old: UInt32, with new: UInt32, in data: Data) throws -> Data {
        func bytes(_ number: UInt32) -> [UInt8] { withUnsafeBytes(of: number.littleEndian) { Array($0) } }
        return try replacing(bytes(old), with: bytes(new), in: data)
    }

    /// An address whose name, type or email address starts outside its block crashes Outlook 2019 and later as they
    /// import it (spec/OutlookBugs.md §92). The offset is the only thing wrong with each file.
    func testAddressTextOutsideItsBlockIsRefused() throws {
        for name in ["NameOutsideItsBlock", "AddressTypeOutsideItsBlock", "EmailAddressOutsideItsBlock"] {
            let data = try getData(name: "Bug_Outlook365_" + name, fileExtension: "rwz")
            XCTAssertEqual(.lengthOutOfRange, readError(data), name)
            for offset: UInt32 in [0x6000_0000, 0x7FFF_FFFF, 0xFFFF_FFFF] {
                XCTAssertEqual(.lengthOutOfRange, readError(try replacing(0x7000, with: offset, in: data)), "\(name) \(offset)")
            }

            // 0x60 is where the name starts.
            let mended = try OutlookRules(data: try replacing(0x7000, with: 0x60, in: data))
            let person = try XCTUnwrap((mended.rules[0].conditions[0].parameter as? AddressParameter)?.recipients.first, name)
            XCTAssertEqual("Ann", person.displayName, name)
        }
    }

    /// The same offsets in every format, for a text and for a binary value.
    func testAddressValuesOutsideTheirBlockAreRefusedInEveryFormat() throws {
        let person: [UInt16: Any] = [PropertyId.tagDisplayName.rawValue: "Ann", PropertyId.tagSearchKey.rawValue: [1, 2, 3, 4] as [UInt8]]
        let rule = Rule(eventFlags: .afterReceived, name: "R", conditions: [
            RuleElement(identifier: .fromCondition, parameter: AddressParameter(values: [person]))
        ])
        for version in [OutlookRulesVersion.outlook97, .outlook98, .outlook2000, .outlook2002, .outlook2003, .outlook2007, .outlook2010] {
            let original = OutlookRules(rules: [rule]).getData(version: version)
            XCTAssertNil(readError(original), "\(version)")
            // Each property is its tag, 4 unused bytes, then a text's offset, or a binary value's length and offset.
            let name = try XCTUnwrap(original.range(of: Data([version < .outlook2002 ? 0x1E : 0x1F, 0x00, 0x01, 0x30])))
            let searchKey = try XCTUnwrap(original.range(of: Data([0x02, 0x01, 0x0B, 0x30])))
            for start in [name.lowerBound + 8, searchKey.lowerBound + 12] {
                for offset: UInt32 in [0x7000, 0x6000_0000, 0xFFFF_FFFF] {
                    var data = original
                    data.replaceSubrange(start..<start + 4, with: withUnsafeBytes(of: offset.littleEndian) { Data($0) })
                    XCTAssertEqual(.lengthOutOfRange, readError(data), "\(version) \(offset)")
                }
            }
        }
    }

    /// A huge number of message classes ends Outlook 2019 and later as they import it (spec/OutlookBugs.md §59).
    func testHugeNumberOfClassesIsRefused() throws {
        let data = try getData(name: "Bug_Outlook365_HugeNumberOfClasses", fileExtension: "rwz")
        XCTAssertEqual(.lengthOutOfRange, readError(data))
        for count: UInt32 in [0x1FFF_FFFF, 0x7FFF_FFFF, 0xFFFF_FFFF] {
            XCTAssertThrowsError(try OutlookRules(data: try replacing(0x2000_0000, with: count, in: data)), "\(count)")
        }

        let mended = try OutlookRules(data: try replacing(0x2000_0000, with: 1, in: data))
        let forms = mended.rules[0].conditions.compactMap { $0.parameter as? FormParameter }
        XCTAssertEqual([["IPM.Note"]], forms.map { $0.classes })
    }

    /// Microsoft 365 imports a rule that lacks a value, and crashes when it uploads the rule (spec/OutlookBugs.md §24).
    func testRulesLackingAValueAreReported() throws {
        let samples: [(name: String, element: RuleElementIdentifier)] = [
            ("MoveWithoutFolder", .moveToFolderAction), ("ForwardWithoutPeople", .forwardAction), ("FromWithoutPeople", .fromCondition),
        ]
        for sample in samples {
            let data = try getData(name: "Bug_Outlook365_" + sample.name, fileExtension: "rwz")
            let file = try OutlookRules(data: data)
            XCTAssertEqual(file.rules, file.rulesLackingValues, sample.name)
            XCTAssertEqual([sample.element], file.rules[0].elementsLackingValue.map { $0.identifier }, sample.name)
            XCTAssertFalse(file.rules[0].text.isEmpty, sample.name)
            XCTAssertEqual(data, file.getData(), sample.name)
        }
    }

    /// Every element that needs a value is reported without it, in every format that has the element. "From any RSS Feed"
    /// can hold a parameter but doesn't need one.
    func testEveryElementLackingItsValueIsReported() throws {
        let identifiers = (0...0x400).compactMap { RuleElementIdentifier(rawValue: $0) }.filter { $0 != .eventFlags && $0 != .itemType }
        let complete = Rule(eventFlags: .afterReceived, name: "Complete", actions: [RuleElement(identifier: .deleteAction)])
        for version in [OutlookRulesVersion.outlook97, .outlook98, .outlook2000, .outlook2002, .outlook2003, .outlook2007, .outlook2010] {
            for identifier in identifiers where identifier.isSupported(in: version) {
                var rule = Rule(eventFlags: .afterReceived, name: "Bare")
                rule.elements.append(RuleElement(identifier: identifier))
                let file = try OutlookRules(data: OutlookRules(rules: [complete, rule]).getData(version: version))
                let needsValue = identifier.parameterType != nil && identifier.parameterType != ReservedParameter.self
                XCTAssertEqual(needsValue ? ["Bare"] : [], file.rulesLackingValues.map { $0.name }, "\(identifier) \(version)")
            }
        }
    }

    /// In Outlook 2002 and later formats, a rule with elements this library can't read is kept, using its DataSize,
    /// instead of failing the whole file (spec §5.1).
    func testRuleWithUnknownElementIsKept() throws {
        let original = OutlookRules(rules: [
            Rule(eventFlags: .afterReceived, name: "Future", actions: [RuleElement(identifier: .deleteAction)]),
            Rule(eventFlags: .afterSent, name: "Known", actions: [RuleElement(identifier: .markAsReadAction)]),
        ]).getData(version: .outlook2010)
        let data = try replacing([0x01, 0x80, 0x2D, 0x01, 0x00, 0x00], with: [0x01, 0x80, 0xFF, 0x0F, 0x00, 0x00], in: original)

        var file = try OutlookRules(data: data)
        XCTAssertEqual(2, file.rules.count)
        XCTAssertEqual("Future", file.rules[0].name)
        XCTAssertEqual(.unknownElement(identifier: 0x0FFF), file.rules[0].unparsedReason)
        XCTAssertTrue(file.rules[0].elements.isEmpty)
        XCTAssertEqual(.afterReceived, file.rules[0].eventFlags)
        XCTAssertNil(file.rules[1].unparsedReason)
        XCTAssertEqual([.markAsReadAction], file.rules[1].actions.map { $0.identifier })
        XCTAssertEqual(data, file.getData())

        // The first rule declared the CRuleElement class. Moving it second must move the declaration too.
        file.rules.reverse()
        let reordered = try OutlookRules(data: file.getData())
        XCTAssertEqual(["Known", "Future"], reordered.rules.map { $0.name })
        XCTAssertEqual(.unknownElement(identifier: 0x0FFF), reordered.rules[1].unparsedReason)
        XCTAssertEqual(file.getData(), reordered.getData())

        // Its elements are in the Outlook 2010 layout, so it can't be written in any other format.
        XCTAssertEqual(["Future"], file.unsupportedRules(in: .outlook2007).map { $0.name })
        XCTAssertEqual(["Known"], try OutlookRules(data: file.getData(version: .outlook2007)).rules.map { $0.name })

        // Giving it elements replaces the ones that couldn't be read.
        file.rules[1].elements = [RuleElement(identifier: .deleteAction)]
        let replaced = try OutlookRules(data: file.getData())
        XCTAssertNil(replaced.rules[1].unparsedReason)
        XCTAssertEqual([.deleteAction], replaced.rules[1].actions.map { $0.identifier })
    }

    /// Every identifier says whether it takes a parameter, and reads the parameters Outlook writes for it.
    func testParameterTypes() throws {
        XCTAssertTrue(RuleElementIdentifier.fromCondition.parameterType == AddressParameter.self)
        XCTAssertTrue(RuleElementIdentifier.applyRetentionPolicyAction.parameterType == RetentionPolicyParameter.self)
        XCTAssertNil(RuleElementIdentifier.deleteAction.parameterType)
        XCTAssertNil(RuleElementIdentifier.hasAttachmentException.parameterType)
    }

    // MARK: - Equality and descriptions

    func testEquality() throws {
        let data = try getData(name: "Outlook2003All", fileExtension: "rwz")
        let first = try OutlookRules(data: data)
        let second = try OutlookRules(data: data)
        XCTAssertEqual(first, second)
        XCTAssertEqual(first.rules, second.rules)

        var changed = second
        changed.rules[0].enabled.toggle()
        XCTAssertNotEqual(first, changed)
        XCTAssertNotEqual(first.rules, changed.rules)

        var element = first.rules[0].conditions[0]
        XCTAssertEqual(element, first.rules[0].conditions[0])
        element.parameters.append(WordParameter(value: "x"))
        XCTAssertNotEqual(element, first.rules[0].conditions[0])
    }

    func testRecipients() throws {
        let file = try OutlookRules(data: try getData(name: "Outlook2003All", fileExtension: "rwz"))
        let from = try XCTUnwrap(file.rules[0].conditions.first { $0.identifier == .fromCondition }?.parameter as? AddressParameter)
        XCTAssertEqual(1, from.recipients.count)
        XCTAssertEqual("SMTP", from.recipients[0].addressType)
        XCTAssertEqual(1, from.recipients[0].recipientType)
        XCTAssertNotNil(from.recipients[0].displayName)
        XCTAssertNotNil(from.recipients[0].emailAddress)
        XCTAssertNotNil(from.recipients[0].entryId)
        XCTAssertTrue(from.debugDescription.hasPrefix("AddressParameter(\""))
    }

    func testDebugDescription() throws {
        let rule = Rule(eventFlags: .afterReceived, name: "Tidy", enabled: false, conditions: [
            RuleElement(identifier: .specificWordsInSubjectCondition, parameter: WordParameter(value: "invoice"))
        ], actions: [RuleElement(identifier: .deleteAction)])
        XCTAssertEqual("""
        Rule "Tidy", disabled
          Conditions:
            specificWordsInSubjectCondition: WordParameter(reserved: 0, value: "invoice")
          Actions:
            deleteAction
        """, rule.debugDescription)
    }

    // MARK: - Counts

    /// MFC's CArchive::WriteCount: two bytes below 0xFFFF, otherwise 0xFFFF and four bytes (spec §5.1).
    func testArchiveCount() throws {
        for (count, size) in [(0, 2), (0xFFFE, 2), (0xFFFF, 6), (70_000, 6)] as [(UInt32, Int)] {
            var output = OutputDataStream()
            ArchiveCount.write(count, to: &output)
            XCTAssertEqual(size, output.data.count, "\(count)")

            var input = DataStream(output.data)
            XCTAssertEqual(count, try ArchiveCount.read(from: &input))
        }
    }

    func testMoreThan65535Rules() throws {
        let rules = (0..<65_536).map { Rule(eventFlags: .afterReceived, name: "\($0)") }
        let data = OutlookRules(rules: rules).getData(version: .outlook2010)
        let reread = try OutlookRules(data: data)
        XCTAssertEqual(65_536, reread.rules.count)
        XCTAssertEqual("65535", reread.rules.last?.name)
    }

    // MARK: - Unknown values

    func testUnknownEnumValuesAreNil() throws {
        var importance = ImportanceParameter(importance: .high)
        importance.rawImportance = 99
        XCTAssertNil(importance.importance)
        importance.importance = nil
        XCTAssertEqual(99, importance.rawImportance)
        importance.importance = .low
        XCTAssertEqual(.low, importance.importance)

        var sensitivity = SensitivityParameter(sensitivity: .personal)
        sensitivity.rawSensitivity = 99
        XCTAssertNil(sensitivity.sensitivity)

        var followUp = FlagForFollowUpParameter(action: "Follow up", followUp: .today)
        followUp.rawFollowUp = 99
        XCTAssertNil(followUp.followUp)

        var date = OleDateTime()
        XCTAssertEqual(.null, date.status)
        date.rawStatus = 1
        XCTAssertEqual(.invalid, date.status)
        date.rawStatus = 7
        XCTAssertNil(date.status)

        var stream = DataStream([0x0B, 0x00, 0x00, 0x80] as [UInt8])
        var property = DocumentProperty(field: "Field", propTag: try PropertyTag(dataStream: &stream), boolValue: false)
        XCTAssertEqual(.`false`, property.boolMatchType)
        property.rawStringMatchType = 99
        XCTAssertNil(property.stringMatchType)
    }

    // MARK: - Dates

    func testOleDatesRoundToTheNearestSecond() throws {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC")!

        // 17:06 is stored as 44231.712500000001, which used to come out as 17:06:01.
        let date = OleDateTime(timestamp: 44231.712500000001).date
        XCTAssertEqual(calendar.date(from: DateComponents(year: 2021, month: 2, day: 4, hour: 17, minute: 6)), date)

        // Before the epoch, the fraction is the time of day: -1.25 is 29 December 1899 at 06:00.
        XCTAssertEqual(calendar.date(from: DateComponents(year: 1899, month: 12, day: 29, hour: 6)), OleDateTime(timestamp: -1.25).date)

        for timestamp in [0, 1.5, 44231.7125, -1.25, -2.75] {
            XCTAssertEqual(timestamp, OleDateTime(date: OleDateTime(timestamp: timestamp).date).timestamp, accuracy: 1e-9)
        }
    }

    // MARK: - Writing to older formats

    func testElementMinimumVersions() {
        XCTAssertEqual(.outlook97, RuleElementIdentifier.deleteAction.minimumVersion)
        XCTAssertEqual(.outlook98, RuleElementIdentifier.junkCondition.minimumVersion)
        XCTAssertEqual(.outlook2000, RuleElementIdentifier.throughSpecifiedAccountCondition.minimumVersion)
        XCTAssertEqual(.outlook2002, RuleElementIdentifier.runScriptAction.minimumVersion)
        XCTAssertEqual(.outlook2007, RuleElementIdentifier.flagForFollowUpAction.minimumVersion)
        XCTAssertEqual(.outlook2007, RuleElementIdentifier.fromAnyRSSFeedException.minimumVersion)
        XCTAssertEqual(.outlook2010, RuleElementIdentifier.applyRetentionPolicyAction.minimumVersion)

        XCTAssertFalse(RuleElementIdentifier.junkCondition.isSupported(in: .outlook97))
        XCTAssertTrue(RuleElementIdentifier.junkCondition.isSupported(in: .signatureZero))
        XCTAssertFalse(RuleElementIdentifier.relevanceInSpecificRangeCondition.isSupported(in: .signatureZero))
        XCTAssertTrue(RuleElementIdentifier.hiddenServerReplyAction.isSupported(in: .outlook2007))
        XCTAssertFalse(RuleElementIdentifier.hiddenServerReplyAction.isSupported(in: .outlook2010))
    }

    /// Like Outlook's Export Rules, writing to an older format leaves out rules it can't store (spec §9.4).
    func testWritingToOlderFormatsLeavesOutUnsupportedRules() throws {
        let file = OutlookRules(rules: [
            Rule(eventFlags: .afterReceived, name: "Script", actions: [
                RuleElement(identifier: .runScriptAction, parameter: ScriptParameter(name: "Project1.Module1.Run", function: "Run"))
            ]),
            Rule(eventFlags: .afterReceived, name: "Delete", actions: [RuleElement(identifier: .deleteAction)]),
        ])

        XCTAssertEqual(["Script"], file.unsupportedRules(in: .outlook2000).map { $0.name })
        XCTAssertEqual(["Delete"], try OutlookRules(data: file.getData(version: .outlook2000)).rules.map { $0.name })
        XCTAssertEqual([], file.unsupportedRules(in: .outlook2002).map { $0.name })
        XCTAssertEqual(["Script", "Delete"], try OutlookRules(data: file.getData(version: .outlook2002)).rules.map { $0.name })
    }

    // MARK: - Editing

    /// Rules can be edited in place, keeping the rest of the file.
    func testRulesAreMutable() throws {
        var file = try OutlookRules(data: try getData(name: "Outlook2007_Forward_Default", fileExtension: "rwz"))
        file.templateDirectory = "C:\\Templates"
        file.rules.append(Rule(eventFlags: .afterReceived, name: "Added", actions: [RuleElement(identifier: .deleteAction)]))

        let reread = try OutlookRules(data: file.getData())
        XCTAssertEqual(file.rules.count, reread.rules.count)
        XCTAssertEqual("Added", reread.rules.last?.name)
        XCTAssertEqual("C:\\Templates", reread.templateDirectory)
    }

    func testTimeParameterInitializer() throws {
        let after = Date(timeIntervalSince1970: 1_600_000_000)
        let rule = Rule(eventFlags: .afterReceived, name: "Dates", conditions: [
            RuleElement(identifier: .receivedInSpecificDateSpanCondition, parameter: TimeParameter(after: after))
        ])
        let reread = try OutlookRules(data: OutlookRules(rules: [rule]).getData())
        let parameter = try XCTUnwrap(reread.rules[0].conditions[0].parameter as? TimeParameter)
        XCTAssertTrue(parameter.hasAfter)
        XCTAssertEqual(after, parameter.after.date)
        XCTAssertFalse(parameter.hasBefore)
    }
}
