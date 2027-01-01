//
//  SpecTests.swift
//
//
//  Created by Hugh Bellamy on 08/11/2026.
//

import DataStream
import Foundation
import XCTest
@testable import OutlookRulesReader

/// Tests for the behaviour described in spec/Rules.md.
final class SpecTests: XCTestCase {
    private func sampleFiles() -> [URL] {
        // Enumerated rather than using Bundle.urls(forResourcesWithExtension:), which returns [NSURL] on Linux.
        guard let resources = Bundle.module.resourceURL,
              let enumerator = FileManager.default.enumerator(at: resources, includingPropertiesForKeys: nil) else {
            return []
        }

        // Bug_ samples are Outlook samples edited to show a bug in Outlook (spec/OutlookBugs.md); not every one can be read.
        // Nor can the empty files Outlook 97 leaves when it saves on a full disk (OutlookBugs §25), which
        // Outlook97CorpusTests checks. `_Damaged` files are damaged on purpose, and
        // Outlook98CorpusTests.testDamagedFiles checks which of them can be read.
        return enumerator.compactMap { $0 as? URL }
            .filter { $0.pathExtension == "rwz" && !$0.lastPathComponent.hasPrefix("Bug_") }
            .filter { !$0.lastPathComponent.hasSuffix("_Damaged.rwz") }
            .filter { ((try? $0.resourceValues(forKeys: [.fileSizeKey]))?.fileSize ?? 1) > 0 }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
    }

    /// Every sample written by Outlook can be read and written back byte for byte.
    func testAllSamplesRoundTrip() throws {
        let files = sampleFiles()
        XCTAssertTrue(files.count > 300)
        for url in files {
            let data = try Data(contentsOf: url)
            let file = try OutlookRules(data: data)
            XCTAssertEqual(data, file.getData(), url.lastPathComponent)
        }
    }

    /// No sample written by Outlook has a condition, action or exception without its value (spec/OutlookBugs.md §24).
    func testNoSampleLacksAValue() throws {
        for url in sampleFiles() {
            let file = try OutlookRules(contentsOf: url)
            XCTAssertEqual([], file.rules.flatMap { $0.elementsLackingValue }.map { $0.identifier }, url.lastPathComponent)
        }
    }

    /// The size a parameter reports matches what it writes, so that the rule's Data Size field is correct.
    func testParameterDataSizeMatchesWrittenSize() throws {
        for url in sampleFiles() {
            let file = try OutlookRules(data: try Data(contentsOf: url))
            for rule in file.rules {
                for element in rule.elements {
                    for parameter in element.parameters {
                        var dataStream = OutputDataStream()
                        parameter.write(to: &dataStream, version: .outlook2010)
                        XCTAssertEqual(UInt32(dataStream.data.count), parameter.dataSize, "\(url.lastPathComponent) \(element.identifier)")
                    }
                }
            }
        }
    }

    /// Rule header fields with unknown meaning survive a round trip (spec §5.1).
    func testRuleHeaderFieldsPreserved() throws {
        let exceptionList = try OutlookRules(data: try getData(name: "Outlook2000_ExceptionList_Default", fileExtension: "rwz"))
        XCTAssertEqual(.exceptionListRule, exceptionList.rules[0].flags)
        XCTAssertEqual(0x20, exceptionList.rules[0].flags.rawValue)

        let data = try getData(name: "Outlook2002FromOutlook2019", fileExtension: "rwz")
        let file = try OutlookRules(data: data)
        XCTAssertTrue(file.rules[0].isServerRule)
        XCTAssertEqual(2, file.rules[0].serverRuleId)
        XCTAssertEqual(data, file.getData())
    }

    /// The Net Folders rule uses elements 0x00E7 and 0x0141, which take no parameters (spec §7).
    func testNetFolders() throws {
        let file = try OutlookRules(data: try getData(name: "Outlook2000_NetFolders_Default", fileExtension: "rwz"))
        XCTAssertEqual(1, file.rules.count)
        XCTAssertEqual("#NET FOLDERS#", file.rules[0].name)
        XCTAssertEqual([.eventFlags, .itemType, .netFoldersCondition, .netFoldersAction], file.rules[0].elements.map { $0.identifier })
        XCTAssertTrue(file.rules[0].elements[2...].allSatisfy { $0.parameters.isEmpty })
    }

    /// RuleHeader Unknown1 records that the rule failed while running on the client (spec §5.1).
    func testRunError() throws {
        let data = try getData(name: "Outlook2000_NetFolders_Default", fileExtension: "rwz")
        var file = try OutlookRules(data: data)
        XCTAssertFalse(file.rules[0].hasRunError)

        var rules = file.rules
        rules[0].hasRunError = true
        var changed = OutputDataStream()
        var classDeclared = ClassDeclaration()
        rules[0].write(to: &changed, version: .outlook98, versionStamp: nil, classDeclared: &classDeclared)
        var dataStream = DataStream(changed.data)
        classDeclared = ClassDeclaration()
        let rule = try Rule(dataStream: &dataStream, version: .outlook98, classDeclared: &classDeclared)
        XCTAssertTrue(rule.hasRunError)
        file = try OutlookRules(data: data)
        XCTAssertEqual(data, file.getData())
    }

    /// An Outlook 97 stream with no rules is only two bytes long (spec §3).
    func testEmptyOutlook97Stream() throws {
        let file = try OutlookRules(data: Data([0x00, 0x00]))
        XCTAssertEqual(0, file.rules.count)
        XCTAssertEqual(Data([0x00, 0x00]), file.getData())
    }

    /// The signature-0 header is a signature followed by the Outlook 98/2000 header fields (spec §3).
    func testSignatureZeroHeader() throws {
        var dataStream = DataStream(try getData(name: "Outlook2003Multiple", fileExtension: "rwz"))
        let header = try RulesHeader(dataStream: &dataStream)
        XCTAssertEqual(.signatureZero, header.version)
        XCTAssertEqual(0, header.versionStamp)
        XCTAssertEqual(1, header.clearCategoriesRuleCreated)
        XCTAssertEqual(1, header.promptToConvertInboxAssistantRules)
        XCTAssertEqual(1, header.convertInboxAssistantRules)
        XCTAssertNil(header.extraData)
        XCTAssertEqual(2, header.numberOfRules)
    }

    /// The writer version holds the writer's version stamp and an index into the version table (spec §4).
    func testWriterVersion() throws {
        var dataStream = DataStream(try getData(name: "Outlook2007_Delete_2002", fileExtension: "rwz"))
        let header = try RulesHeader(dataStream: &dataStream)
        XCTAssertEqual(.outlook2002, header.version)
        XCTAssertEqual(1000000, header.versionStamp)
        XCTAssertEqual(0x05124F80, header.writerVersion)
    }

    /// A name of 65535 characters, the longest that every format holds (spec §2.2).
    func testLongStrings() throws {
        let name = String(repeating: "a", count: 0xFFFF)
        for version in [OutlookRulesVersion.outlook2010, .outlook2000, .outlook97Profile] {
            let file = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: name)])
            let data = file.getData(version: version)
            let reread = try OutlookRules(data: data)
            XCTAssertEqual(name, reread.rules[0].name)
            XCTAssertEqual(data, reread.getData())
        }
    }

    /// The CRuleElement class descriptor is written once, before the first element of the stream (spec §2.5).
    func testClassDescriptorWrittenOnce() throws {
        let file = OutlookRules(rules: [
            Rule(eventFlags: .afterReceived, name: "A"),
            Rule(eventFlags: .afterReceived, name: "B")
        ])
        let data = file.getData()
        let className = Data("CRuleElement".utf8)
        XCTAssertEqual(1, data.ranges(of: className).count)
        XCTAssertEqual(3, data.ranges(of: Data([0x01, 0x80])).count)
        XCTAssertEqual(2, try OutlookRules(data: data).rules.count)
    }

    /// Outlook 97 stores the wizard template name after the rule name, separated by a tab (spec §5.1).
    func testTemplateName() throws {
        let data = try getData(name: "Outlook97_FlagForAction", fileExtension: "rwz")
        let file = try OutlookRules(data: data)
        XCTAssertEqual("Forward within 20 days", file.rules[0].name)
        XCTAssertEqual("Build as I go", file.rules[0].templateName)
        XCTAssertEqual("Forward within 20 days\tBuild as I go", file.rules[0].storedName)
        XCTAssertEqual(data, file.getData())

        let plain = try OutlookRules(data: try getData(name: "Outlook2007_Delete_Default", fileExtension: "rwz"))
        XCTAssertNil(plain.rules[0].templateName)

        let created = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: "Name", templateName: "Template")])
        let reread = try OutlookRules(data: created.getData())
        XCTAssertEqual("Name", reread.rules[0].name)
        XCTAssertEqual("Template", reread.rules[0].templateName)
    }

    /// Element 0x0064 is "For each <message>" (spec §8.2).
    func testItemTypes() throws {
        for url in sampleFiles() {
            for rule in try OutlookRules(data: try Data(contentsOf: url)).rules {
                XCTAssertEqual(.message, rule.itemTypes, url.lastPathComponent)
            }
        }

        var rule = Rule(eventFlags: .afterReceived, name: "Rule")
        rule.itemTypes = RuleItemTypes(rawValue: 0x3)
        let reread = try OutlookRules(data: OutlookRules(rules: [rule]).getData())
        XCTAssertEqual(RuleItemTypes(rawValue: 0x3), reread.rules[0].itemTypes)
        XCTAssertEqual(RuleItemTypes(rawValue: 0x3), (reread.rules[0].elements.first { $0.identifier == .itemType }?.parameter as? ItemTypeParameter)?.itemTypes)
    }

    /// Address conditions match any of the addresses; address actions apply to all of them; Cc is marked (spec §8.4).
    func testAddressParameterMatchAnyAndCc() throws {
        func parameter(_ name: String) throws -> AddressParameter {
            let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
            let element = file.rules[0].elements.first { $0.parameter is AddressParameter }
            return try XCTUnwrap(element?.parameter as? AddressParameter)
        }

        let from = try parameter("Outlook2007_From_Default")
        XCTAssertTrue(from.matchAny)
        XCTAssertFalse(from.isCc)

        let forward = try parameter("Outlook2007_Forward_Default")
        XCTAssertFalse(forward.matchAny)
        XCTAssertFalse(forward.isCc)

        let cc = try parameter("Outlook97_Cc")
        XCTAssertFalse(cc.matchAny)
        XCTAssertTrue(cc.isCc)
    }

    /// The flag action and the "flagged for" condition share a layout, distinguished by isCondition (spec §8.5, §8.21).
    func testFlagIsCondition() throws {
        let flagged = try OutlookRules(data: try getData(name: "Outlook2007_Flagged_Default", fileExtension: "rwz"))
        let condition = try XCTUnwrap(flagged.rules[0].conditions[0].parameter as? FlagParameter)
        XCTAssertEqual("Forward", condition.action)
        XCTAssertEqual(0, condition.days)
        XCTAssertTrue(condition.isCondition)

        let flag = try OutlookRules(data: try getData(name: "Outlook97_FlagForAction", fileExtension: "rwz"))
        let action = try XCTUnwrap(flag.rules[0].actions[0].parameter as? FlagParameter)
        XCTAssertEqual(20, action.days)
        XCTAssertFalse(action.isCondition)
    }

    /// The server-rule flag is exposed and preserved (spec §5.1).
    func testServerRule() throws {
        let file = try OutlookRules(data: try getData(name: "RedirectToPeopleOrPublicGroup", fileExtension: "rwz"))
        XCTAssertTrue(file.rules[0].isServerRule)

        var rule = Rule(eventFlags: .afterReceived, name: "Rule")
        XCTAssertFalse(rule.isServerRule)
        rule.isServerRule = true
        XCTAssertTrue(try OutlookRules(data: OutlookRules(rules: [rule]).getData()).rules[0].isServerRule)
    }

    /// Header Unknown5-8 are the Rules Wizard's server and Inbox Assistant settings (spec §4).
    func testHeaderSettings() throws {
        let outlook98 = try OutlookRules(data: try getData(name: "Outlook98_Delete", fileExtension: "rwz"))
        XCTAssertTrue(outlook98.serverRulesOutOfDate)
        XCTAssertEqual(.automatically, outlook98.serverUpdateMode)
        XCTAssertTrue(outlook98.promptToConvertInboxAssistantRules)
        XCTAssertTrue(outlook98.convertInboxAssistantRules)

        let outlook2007 = try OutlookRules(data: try getData(name: "Outlook2007_Delete_Default", fileExtension: "rwz"))
        XCTAssertFalse(outlook2007.serverRulesOutOfDate)
        XCTAssertEqual(.notSet, outlook2007.serverUpdateMode)

        // Outlook 97 exports have no header.
        let outlook97 = try OutlookRules(data: try getData(name: "Outlook97_Delete", fileExtension: "rwz"))
        XCTAssertFalse(outlook97.serverRulesOutOfDate)
        XCTAssertEqual(.notSet, outlook97.serverUpdateMode)

        // The settings are written back, and kept when converting to another version.
        var file = OutlookRules(rules: [Rule(eventFlags: .afterReceived, name: "Rule")])
        file.serverUpdateMode = .manually
        file.serverRulesOutOfDate = true
        file.promptToConvertInboxAssistantRules = false
        file.convertInboxAssistantRules = false
        for version in [OutlookRulesVersion.outlook2010, .outlook2000] {
            let reread = try OutlookRules(data: file.getData(version: version))
            XCTAssertEqual(.manually, reread.serverUpdateMode)
            XCTAssertTrue(reread.serverRulesOutOfDate)
            XCTAssertFalse(reread.promptToConvertInboxAssistantRules)
            XCTAssertFalse(reread.convertInboxAssistantRules)
        }
    }

    /// A user who answered "No" to the Inbox Assistant prompt has Unknown8 = 0, which must be accepted (spec §4).
    func testHeaderWithInboxAssistantAnswerNo() throws {
        var data = try getData(name: "Outlook98_Delete", fileExtension: "rwz")
        // Signature (4) + Unknown1-7 (28) puts Unknown8 at offset 32.
        XCTAssertEqual(1, data[32])
        data[32] = 0
        let file = try OutlookRules(data: data)
        XCTAssertFalse(file.convertInboxAssistantRules)
        XCTAssertEqual(data, file.getData())
    }

    /// DocumentProperty Unknown2 is "match if the property is missing" (spec §8.9).
    func testDocumentPropertyMatchIfMissing() throws {
        let file = try OutlookRules(data: try getData(name: "Outlook2007_WithSelectedPropertiesOfDocumentsOrForms_Default", fileExtension: "rwz"))
        let parameter = try XCTUnwrap(file.rules[0].conditions[0].parameter as? FormParameter)
        XCTAssertFalse(parameter.documentProperties.isEmpty)
        XCTAssertTrue(parameter.documentProperties.allSatisfy { !$0.matchIfMissing && $0.unknown1 == 1 })

        var property = parameter.documentProperties[0]
        property.matchIfMissing = true
        var stream = OutputDataStream()
        property.write(to: &stream, version: .outlook2010)
        var reader = DataStream(stream.data)
        XCTAssertTrue(try DocumentProperty(dataStream: &reader, version: .outlook2010).matchIfMissing)

        // Outlook 2003 and 2007 test for exactly 1 (spec §8.9.1); other values are kept but don't count.
        property.rawMatchIfMissing = 2
        XCTAssertFalse(property.matchIfMissing)
        stream = OutputDataStream()
        property.write(to: &stream, version: .outlook2010)
        reader = DataStream(stream.data)
        XCTAssertEqual(2, try DocumentProperty(dataStream: &reader, version: .outlook2010).rawMatchIfMissing)
    }

    /// Element IDs that only Outlook 97's rule evaluator knows (spec §7.6) can be read and written back.
    func testEvaluatorOnlyElements() throws {
        func patched(_ name: String, from old: UInt32, to new: UInt32) throws -> Data {
            var data = try getData(name: name, fileExtension: "rwz")
            var oldBytes = old.littleEndian, newBytes = new.littleEndian
            let needle = Data(bytes: &oldBytes, count: 4)
            let range = try XCTUnwrap(data.range(of: needle))
            data.replaceSubrange(range, with: Data(bytes: &newBytes, count: 4))
            return data
        }

        let cc = try patched("Outlook2007_SentTo_Default", from: 0xCC, to: 0xDA)
        let ccFile = try OutlookRules(data: cc)
        let ccElement = try XCTUnwrap(ccFile.rules[0].conditions.first)
        XCTAssertEqual(.sentToAsCcCondition, ccElement.identifier)
        XCTAssertTrue(ccElement.parameter is AddressParameter)
        XCTAssertEqual(cc, ccFile.getData())

        let meeting = try patched("Outlook2007_SentOnlyToMe_Default", from: 0xC9, to: 0xD4)
        let meetingFile = try OutlookRules(data: meeting)
        XCTAssertEqual(.nameInToBoxMeetingCondition, meetingFile.rules[0].conditions.first?.identifier)
        XCTAssertEqual(meeting, meetingFile.getData())
    }

    /// Signature 970102 is Outlook 97's profile copy of the rules: the Outlook 98 layout without rule flags
    /// (added in 970812) or the folder's secondary-store field (added in 970718) (spec §3.3).
    func testOutlook97Profile() throws {
        // Not an Outlook 2007 sample: its rule has "on this computer only" (0x00EF), which Outlook 97 and 98 can't
        // store, so writing it to those formats leaves the rule out (spec §9.4).
        let file = try OutlookRules(data: try getData(name: "Outlook98_MoveToFolder", fileExtension: "rwz"))
        XCTAssertEqual(1, file.rules.count)

        let profile = file.getData(version: .outlook97Profile)
        let outlook98 = file.getData(version: .outlook98)
        XCTAssertEqual([0x76, 0xCD, 0x0E, 0x00], [UInt8](profile.prefix(4)))
        XCTAssertEqual(8, outlook98.count - profile.count)

        let reread = try OutlookRules(data: profile)
        XCTAssertEqual(profile, reread.getData())
        let folder = try XCTUnwrap(reread.rules[0].actions.first { $0.parameter is FolderParameter }?.parameter as? FolderParameter)
        XCTAssertNil(folder.secondaryStore)
    }

    /// SecondaryStore is 1 for a folder in Personal Folders and 0 for one in the Exchange mailbox (spec
    /// Parameters/FolderParameter.md).
    func testSecondaryStore() throws {
        for (name, expected) in [("Outlook2007_MoveToFolder_Default", true), ("Outlook98_MoveToFolder", true),
                                 ("Outlook98_Running_Dates_Both_Server", false)] {
            let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
            let folders = file.rules.flatMap(\.actions).compactMap { $0.parameter as? FolderParameter }
            XCTAssertFalse(folders.isEmpty, name)
            for folder in folders {
                XCTAssertEqual(expected, folder.secondaryStore, name)
            }
        }
    }

    /// Outlook 97 and 98 read one parameter per element, so their formats get only the first (spec §5.3). Outlook 2007's
    /// own "for Outlook 98" export of the same two-word rule has only the first word too.
    func testOneParameterForOutlook97And98() throws {
        let file = try OutlookRules(data: try getData(name: "Outlook2007_BodyContains_Default", fileExtension: "rwz"))
        let words = try XCTUnwrap(file.rules[0].conditions.first { $0.parameters.count == 2 })

        func element(in version: OutlookRulesVersion) throws -> RuleElement {
            let reread = try OutlookRules(data: file.getData(version: version))
            return try XCTUnwrap(reread.rules[0].conditions.first { $0.identifier == words.identifier })
        }

        for version in [OutlookRulesVersion.outlook97, .outlook97Profile, .outlook98] {
            let written = try element(in: version)
            XCTAssertEqual(1, written.parameters.count, "\(version)")
            XCTAssertEqual("\(words.parameters[0])", "\(written.parameters[0])", "\(version)")
        }
        XCTAssertEqual(2, try element(in: .outlook2000).parameters.count)

        let exported = try OutlookRules(data: try getData(name: "Outlook2007_BodyContains_98", fileExtension: "rwz"))
        let exportedWords = try XCTUnwrap(exported.rules[0].conditions.first { $0.identifier == words.identifier })
        XCTAssertEqual("\(exportedWords)", "\(try element(in: .outlook98))")

        // A stream at 970812 with both words, as Outlook 2007 can write, keeps them when written back unchanged.
        // 980413 has the same layout as 970812 (spec §3.3), so the Outlook 2000 stream with its stamp changed is one.
        var stamped = file.getData(version: .outlook2000)
        stamped.replaceSubrange(0..<4, with: [0x3C, 0xD0, 0x0E, 0x00])
        let outlook98 = try OutlookRules(data: stamped)
        XCTAssertEqual(stamped, outlook98.getData())
        XCTAssertEqual(2, try OutlookRules(data: outlook98.getData()).rules[0].conditions.first { $0.identifier == words.identifier }?.parameters.count)
    }

    // MARK: - Outlook 97, as its own code reads and writes (spec §3.4, §5.1, §5.3; Decompilation §3.6)

    /// A stream in the layout Outlook 97 keeps for itself, around the rules of an export: the stamp, the eight header
    /// fields of a new profile, the rules, and the footer fields the stamp has.
    private func outlook97Stream(_ export: Data, stamp: UInt32, directory: String = "C:\\TEMPLATES",
                                 timestamp: Double = 35000.5, unknown: UInt32 = 7) -> Data {
        var out = OutputDataStream()
        out.write(stamp, endianess: .littleEndian)
        for value: UInt32 in [0, 0, 0, 0, 0, 2, 1, 1] {
            out.write(value, endianess: .littleEndian)
        }
        out.write(export)
        if stamp >= 960723 {
            out.write(UInt32(directory.utf8.count), endianess: .littleEndian)
            out.write(Data(directory.utf8))
        }
        if stamp >= 960820 {
            out.write(UInt32(0), endianess: .littleEndian)
            out.write(timestamp.bitPattern, endianess: .littleEndian)
        }
        if stamp >= 960925 {
            out.write(unknown, endianess: .littleEndian)
        }
        return out.data
    }

    /// Outlook 97 reads each footer field only from the version that added it, so a stream from one of its pre-release
    /// builds has only some of them. Each is read and written back as it was.
    func testOutlook97FooterFieldsByVersion() throws {
        let export = try getData(name: "Outlook97_SubjectContains", fileExtension: "rwz")
        for stamp: UInt32 in [960706, 960722, 960723, 960819, 960820, 960924, 960925, 970101, 970102] {
            let data = outlook97Stream(export, stamp: stamp)
            let file = try OutlookRules(data: data)
            XCTAssertEqual(.outlook97Profile, file.header.version, "\(stamp)")
            XCTAssertEqual(1, file.rules.count, "\(stamp)")
            XCTAssertEqual(stamp >= 960723 ? "C:\\TEMPLATES" : "", file.templateDirectory, "\(stamp)")
            XCTAssertEqual(data, file.getData(), "\(stamp)")
        }
    }

    /// MatchIfMissing is present from 970102. Outlook 97 reads a stream stamped earlier without it, and keeps any value.
    func testOutlook97MatchIfMissingByVersion() throws {
        // Outlook 98's sample of "with selected properties of documents or forms" has three document properties.
        let outlook98 = try OutlookRules(data: try getData(name: "Outlook98_WithSelectedPropertiesOfDocumentsOrForms", fileExtension: "rwz"))
        let profile = outlook98.getData(version: .outlook97Profile)
        let properties = try XCTUnwrap(outlook98.rules[0].conditions.first { $0.parameter is FormParameter }?.parameter as? FormParameter)
        XCTAssertEqual(3, properties.documentProperties.count)

        // The same rules written at 970101 have one MatchIfMissing (4 bytes) fewer per property.
        var file = try OutlookRules(data: profile)
        file.header.versionStamp = 970101
        let early = file.getData()
        XCTAssertEqual([0x75, 0xCD, 0x0E, 0x00], [UInt8](early.prefix(4)))
        let reread = try OutlookRules(data: early)
        let form = try XCTUnwrap(reread.rules[0].conditions.first { $0.parameter is FormParameter }?.parameter as? FormParameter)
        XCTAssertEqual(3, form.documentProperties.count)
        XCTAssertEqual(early, reread.getData())
        XCTAssertEqual(profile.count - 12, early.count)
    }

    /// In Outlook 97's formats any non-zero NumberOfParameters means one parameter, as Outlook 97 reads it, and is
    /// written back as 1.
    func testOutlook97NumberOfParametersIsAFlag() throws {
        let export = try getData(name: "Outlook97_SubjectContains", fileExtension: "rwz")
        let word = try XCTUnwrap(export.range(of: Data([0xCD, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00])))
        for count: UInt32 in [2, 0xFFFF_FFFF] {
            var changed = export
            withUnsafeBytes(of: count.littleEndian) { changed.replaceSubrange(word.lowerBound + 4..<word.lowerBound + 8, with: $0) }
            for data in [changed, outlook97Stream(changed, stamp: 970102)] {
                let file = try OutlookRules(data: data)
                let condition = try XCTUnwrap(file.rules[0].conditions.first { $0.identifier == .specificWordsInSubjectCondition })
                XCTAssertEqual(1, condition.parameters.count)
                XCTAssertEqual(data == changed ? export : outlook97Stream(export, stamp: 970102), file.getData())
            }
        }
    }

    /// Counts in the six-byte form (0xFFFF and a u32) are read, and written in the two-byte form (spec §2.1).
    func testOutlook97LongCounts() throws {
        let export = try getData(name: "Outlook97_SubjectContains", fileExtension: "rwz")
        let longRules = Data([0xFF, 0xFF, 0x01, 0x00, 0x00, 0x00]) + export.dropFirst(2)
        XCTAssertEqual(export, try OutlookRules(data: longRules).getData())

        let nameLength = Int(export[export.startIndex + 2])
        let elementCount = export.startIndex + 3 + nameLength + 12
        var longElements = export
        longElements.replaceSubrange(elementCount..<elementCount + 2, with: [0xFF, 0xFF, 0x03, 0x00, 0x00, 0x00])
        XCTAssertEqual(export, try OutlookRules(data: longElements).getData())
    }

    /// Enabled, RunError and ServerRule keep any value, as Outlook 97 keeps them (spec §5.1).
    func testOutlook97RuleHeaderValuesKept() throws {
        let export = try getData(name: "Outlook97_SubjectContains", fileExtension: "rwz")
        let header = export.startIndex + 3 + Int(export[export.startIndex + 2])
        for offset in [0, 4, 8] {
            for value: UInt32 in [2, 0xFFFF_FFFF] {
                var changed = export
                withUnsafeBytes(of: value.littleEndian) { changed.replaceSubrange(header + offset..<header + offset + 4, with: $0) }
                XCTAssertEqual(changed, try OutlookRules(data: changed).getData())
                let profile = outlook97Stream(changed, stamp: 970102)
                XCTAssertEqual(profile, try OutlookRules(data: profile).getData())
            }
        }
    }

    /// Formats are identified by version-stamp range, and an unrecognised stamp is kept (spec §3).
    func testVersionStampRanges() throws {
        var data = try getData(name: "RedirectToPeopleOrPublicGroup", fileExtension: "rwz")
        // The stream's stamp, repeated in the rule header straight after the 46-byte header.
        XCTAssertEqual([0x00, 0x00, 0x14, 0x00], [UInt8](data[0..<4]))
        XCTAssertEqual([0x00, 0x00, 0x14, 0x00], [UInt8](data[46..<50]))
        data.replaceSubrange(0..<4, with: [0x00, 0x00, 0x15, 0x00])
        data.replaceSubrange(46..<50, with: [0x00, 0x00, 0x15, 0x00])

        let file = try OutlookRules(data: data)
        XCTAssertEqual(1, file.rules.count)
        XCTAssertEqual(data, file.getData())
        // Converting to another format writes that format's default stamp, in the header and the rule header.
        let outlook2007 = file.getData(version: .outlook2007)
        XCTAssertEqual([0x80, 0x4F, 0x12, 0x00], [UInt8](outlook2007[0..<4]))
        XCTAssertEqual([0x80, 0x4F, 0x12, 0x00], [UInt8](outlook2007[46..<50]))

        XCTAssertEqual(.outlook97, RulesHeader.detectVersion(versionStamp: 1))
        XCTAssertEqual(.outlook97, RulesHeader.detectVersion(versionStamp: 0x44150001))
        XCTAssertEqual(.outlook97Profile, RulesHeader.detectVersion(versionStamp: 970102))
        XCTAssertEqual(.outlook98, RulesHeader.detectVersion(versionStamp: 970900))
        XCTAssertEqual(.outlook2007, RulesHeader.detectVersion(versionStamp: 1200001))
        XCTAssertEqual(.outlook2010, RulesHeader.detectVersion(versionStamp: 0x150000))
    }

    /// Header Unknown1-3 are only preserved by Outlook, so readers accept any value (spec §4).
    func testHeaderUnknownsAccepted() throws {
        var data = try getData(name: "Outlook98_Delete", fileExtension: "rwz")
        // Unknown1 follows the 4-byte signature.
        XCTAssertEqual([0, 0, 0, 0], [UInt8](data[4..<8]))
        data.replaceSubrange(4..<8, with: [1, 0, 0, 0])
        let file = try OutlookRules(data: data)
        XCTAssertEqual(data, file.getData())
    }

    /// Outlook 2000 has the account and server-reply elements and writes their names in ANSI (spec §8.15, §8.25).
    func testAnsiAccountAndTemplateNames() throws {
        let folderFile = try OutlookRules(data: try getData(name: "Outlook2007_MoveToFolder_Default", fileExtension: "rwz"))
        let folder = try XCTUnwrap(folderFile.rules[0].actions.first { $0.parameter is FolderParameter }?.parameter as? FolderParameter)
        let rule = Rule(
            eventFlags: .afterReceived,
            name: "Rule",
            conditions: [RuleElement(identifier: .throughSpecifiedAccountCondition, parameter: AccountParameter(accountName: "Work", accountStamp: "12345"))],
            actions: [RuleElement(identifier: .serverReplyAction, parameter: ServerReplyParameter(messageEntryId: try XCTUnwrap(folder.folderEntryId), name: "Reply"))]
        )
        let file = OutlookRules(rules: [rule])

        for version in [OutlookRulesVersion.outlook2000, .outlook2010] {
            let data = file.getData(version: version)
            let reread = try OutlookRules(data: data)
            XCTAssertEqual("Work", (reread.rules[0].conditions.first?.parameter as? AccountParameter)?.accountName)
            XCTAssertEqual("12345", (reread.rules[0].conditions.first?.parameter as? AccountParameter)?.accountStamp)
            XCTAssertEqual("Reply", (reread.rules[0].actions.first?.parameter as? ServerReplyParameter)?.name)
            XCTAssertEqual(data, reread.getData())
        }

        let ansi = file.getData(version: .outlook2000)
        XCTAssertNotNil(ansi.range(of: Data([4]) + Data("Work".utf8)))
        XCTAssertNotNil(ansi.range(of: Data([5]) + Data("Reply".utf8)))
    }

    /// Outlook 2000 reads element 0x00EA as the junk-mail condition 0x00EB (spec §7.3).
    func testLegacyJunkCondition() throws {
        var data = try getData(name: "Outlook98_Junk", fileExtension: "rwz")
        let needle = Data([0x01, 0x80, 0xEB, 0x00, 0x00, 0x00])
        let range = try XCTUnwrap(data.range(of: needle))
        data.replaceSubrange(range, with: Data([0x01, 0x80, 0xEA, 0x00, 0x00, 0x00]))

        let file = try OutlookRules(data: data)
        let element = try XCTUnwrap(file.rules[0].elements.first { $0.identifier == .legacyJunkCondition })
        XCTAssertEqual("Junk Senders", (element.parameter as? SendersListParameter)?.name)
        XCTAssertEqual(data, file.getData())
    }

    /// A junk-mail list's name is a String like any other: ANSI below version 1000000 and UTF-16 from it. Outlook 2007's
    /// own load and save functions made the two newer files from the Outlook 98 one (spec Decompilation §8.9).
    func testSendersListNameIsUTF16FromOutlook2002() throws {
        let original = try OutlookRules(data: try getData(name: "Outlook98_Junk", fileExtension: "rwz"))
        for (name, version) in [("Outlook2007_Junk_2002", OutlookRulesVersion.outlook2002),
                                ("Outlook2007_Junk_Default", .outlook2007)] {
            let data = try getData(name: name, fileExtension: "rwz")
            let file = try OutlookRules(data: data)
            XCTAssertEqual("Junk Senders", (file.rules[0].conditions[0].parameter as? SendersListParameter)?.name)
            XCTAssertEqual(data, file.getData())

            let converted = try OutlookRules(data: original.getData(version: version))
            XCTAssertEqual("Junk Senders", (converted.rules[0].conditions[0].parameter as? SendersListParameter)?.name)
            XCTAssertNotNil(original.getData(version: version).range(of: Data([0x0C]) + "Junk Senders".utf16.reduce(into: Data()) {
                $0 += [UInt8($1 & 0xFF), UInt8($1 >> 8)]
            }))
        }
    }

    /// Outlook 2002 exports an imported Outlook 98 rule at 1000000 without raising the rule's own version, so the rule's
    /// strings, and its junk-mail list's name with them, stay ANSI in a file stamped 1000000 (spec Rules §9.2).
    func testSendersListNameFollowsTheRulesOwnVersion() throws {
        let data = try getData(name: "Outlook2002_Junk_2002", fileExtension: "rwz")
        let file = try OutlookRules(data: data)
        XCTAssertEqual("Junk Senders", file.rules[0].name)
        XCTAssertEqual("Junk Senders", (file.rules[0].conditions[0].parameter as? SendersListParameter)?.name)
        XCTAssertEqual(data, file.getData())
    }

    /// Outlook 2000 saves with stamp 970812 unless a rule needs 980413, and leaves out rules that use Outlook
    /// 2000-only elements when saving for Outlook 98 (spec §9.5).
    func testOutlook2000SaveVersion() throws {
        func version(_ name: String) throws -> OutlookRulesVersion {
            var dataStream = DataStream(try getData(name: name, fileExtension: "rwz"))
            return try RulesHeader(dataStream: &dataStream).version
        }

        XCTAssertEqual(.outlook98, try version("Outlook2000_ExceptionList_Default"))
        XCTAssertEqual(.outlook2000, try version("Outlook2000_Print_Default"))
        XCTAssertEqual(.outlook98, try version("Outlook2000_Print_98"))

        let print = try OutlookRules(data: try getData(name: "Outlook2000_Print_Default", fileExtension: "rwz"))
        XCTAssertEqual(1, print.rules.count)
        XCTAssertTrue(print.rules[0].actions.contains { $0.identifier == .printAction })

        let print98 = try OutlookRules(data: try getData(name: "Outlook2000_Print_98", fileExtension: "rwz"))
        XCTAssertEqual(0, print98.rules.count)
    }

    /// From Outlook 2002 the header ends with a byte count and that many bytes, which must be preserved (spec §4).
    func testHeaderExtraData() throws {
        let original = try getData(name: "Outlook2002FromOutlook2019", fileExtension: "rwz")
        var dataStream = DataStream(original)
        var header = try RulesHeader(dataStream: &dataStream)
        XCTAssertEqual(Data(), header.extraData)

        header.extraData = Data([0x01, 0x02, 0x03])
        var output = OutputDataStream()
        header.write(to: &output, version: header.version)
        var data = output.data
        data.append(original[46...])

        let file = try OutlookRules(data: data)
        XCTAssertEqual(data, file.getData())
        var reread = DataStream(data)
        XCTAssertEqual(Data([0x01, 0x02, 0x03]), try RulesHeader(dataStream: &reread).extraData)
    }

    /// A rule whose own stamp is older than the stream's keeps that older layout: ANSI name, no server rule ID or
    /// data size, and ANSI parameters (spec §5.1).
    func testRuleWithOlderVersionStamp() throws {
        var rule = Rule(eventFlags: .afterReceived, name: "Older", conditions: [
            RuleElement(identifier: .specificWordsInSubjectCondition, parameter: WordParameter(value: "hello"))
        ])
        rule.versionStamp = 980413
        rule.sourceVersion = .outlook2002
        let file = OutlookRules(rules: [rule])
        let data = file.getData(version: .outlook2002)
        XCTAssertNotNil(data.range(of: Data([0xBD, 0xF5, 0x0E, 0x00, 0x05]) + "Older".data(using: .ascii)!))
        XCTAssertNotNil(data.range(of: Data([0x05]) + "hello".data(using: .ascii)!))

        let reread = try OutlookRules(data: data)
        XCTAssertEqual("Older", reread.rules[0].name)
        XCTAssertEqual("hello", (reread.rules[0].conditions[0].parameter as? WordParameter)?.value)
        XCTAssertEqual(data, reread.getData())
    }

    /// A Data Size of 0 means the rule has no element list, not even its count. Outlook 2003 writes the Download
    /// Options rule this way (spec §5.1).
    func testRuleWithoutElementList() throws {
        var bigItemRule = Rule(eventFlags: .afterReceived, name: "Big items")
        bigItemRule.flags = .downloadOptionsRule
        bigItemRule.hasElementList = false
        let normalRule = Rule(eventFlags: .afterReceived, name: "Normal", actions: [
            RuleElement(identifier: .deleteAction)
        ])
        let data = OutlookRules(rules: [bigItemRule, normalRule]).getData(version: .outlook2003)

        /// Flags 0x40, Server Rule ID 0, Data Size 0, then the next rule's version stamp.
        XCTAssertNotNil(data.range(of: Data([0x40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xE0, 0xC8, 0x10, 0x00])))

        let file = try OutlookRules(data: data)
        XCTAssertEqual(2, file.rules.count)
        XCTAssertEqual("Big items", file.rules[0].name)
        XCTAssertEqual(.downloadOptionsRule, file.rules[0].flags)
        XCTAssertTrue(file.rules[0].elements.isEmpty)
        XCTAssertEqual([.eventFlags, .itemType, .deleteAction], file.rules[1].elements.map { $0.identifier })
        XCTAssertEqual(data, file.getData())
    }

    /// Actions defined by Outlook 2003: 0x014D and 0x014E, which it hides, and the colored flag 0x0150 (spec §7.4).
    func testOutlook2003Actions() throws {
        let rule = Rule(eventFlags: .afterReceived, name: "2003", actions: [
            RuleElement(identifier: .hiddenServerReplyAction, parameter: StringParameter(value: "Reply")),
            RuleElement(identifier: .dotNetNotificationAction),
            RuleElement(identifier: .flagColorAction, parameter: FlagColorParameter(color: 6))
        ])
        let data = OutlookRules(rules: [rule]).getData(version: .outlook2003)
        XCTAssertNotNil(data.range(of: Data([0x50, 0x01, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0])))

        let file = try OutlookRules(data: data)
        let actions = file.rules[0].actions
        XCTAssertEqual([.hiddenServerReplyAction, .dotNetNotificationAction, .flagColorAction], actions.map { $0.identifier })
        XCTAssertEqual("Reply", (actions[0].parameter as? StringParameter)?.value)
        XCTAssertTrue(actions[1].parameters.isEmpty)
        XCTAssertEqual(6, (actions[2].parameter as? FlagColorParameter)?.color)
        XCTAssertEqual(data, file.getData())
    }

    /// Outlook 2003 writes version-0 streams with no field newer than version 0: no folder secondary store
    /// (970718) and no document property MatchIfMissing (970102) (spec §3).
    func testSignatureZeroOmitsVersionedFields() throws {
        let folder = try OutlookRules(data: try getData(name: "Outlook98_MoveToFolder", fileExtension: "rwz"))
        let folderParameter = try XCTUnwrap(folder.rules[0].actions[0].parameter as? FolderParameter)
        let folder98 = folder.getData(version: .outlook98)
        let folderZero = folder.getData(version: .signatureZero)
        XCTAssertEqual(folder98.count - 4 - 4, folderZero.count)
        let rereadFolder = try OutlookRules(data: folderZero)
        let rereadParameter = try XCTUnwrap(rereadFolder.rules[0].actions[0].parameter as? FolderParameter)
        XCTAssertNil(rereadParameter.secondaryStore)
        XCTAssertEqual(folderParameter.folderName, rereadParameter.folderName)
        XCTAssertEqual(folderZero, rereadFolder.getData())

        let properties = try OutlookRules(data: try getData(name: "Outlook98_WithSelectedPropertiesOfDocumentsOrForms", fileExtension: "rwz"))
        let formParameter = try XCTUnwrap(properties.rules[0].conditions[0].parameter as? FormParameter)
        let properties98 = properties.getData(version: .outlook98)
        let propertiesZero = properties.getData(version: .signatureZero)
        XCTAssertEqual(properties98.count - 4 - 4 * formParameter.documentProperties.count, propertiesZero.count)
        let rereadProperties = try OutlookRules(data: propertiesZero)
        XCTAssertEqual(formParameter.documentProperties.count, (rereadProperties.rules[0].conditions[0].parameter as? FormParameter)?.documentProperties.count)
        XCTAssertEqual(propertiesZero, rereadProperties.getData())
    }

    /// Outlook 2007 reads "from any RSS Feed" with an optional parameter that holds only the Reserved field (spec §7.3).
    func testFromAnyRSSFeedReservedParameter() throws {
        let rule = Rule(eventFlags: .afterReceived, name: "RSS", conditions: [
            RuleElement(identifier: .fromAnyRSSFeedCondition, parameter: ReservedParameter())
        ], exceptions: [
            RuleElement(identifier: .fromAnyRSSFeedException)
        ])
        let data = OutlookRules(rules: [rule]).getData(version: .outlook2007)
        XCTAssertNotNil(data.range(of: Data([0xF7, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0])))

        let file = try OutlookRules(data: data)
        XCTAssertTrue(file.rules[0].conditions[0].parameter is ReservedParameter)
        XCTAssertTrue(file.rules[0].exceptions[0].parameters.isEmpty)
        XCTAssertEqual(data, file.getData())
    }

    /// The Outlook 97 samples made by running Outlook 97's own Export Rules (spec/Decompilation.md §3.6): every exception
    /// Outlook 97 defines, document properties and "mark it as sensitivity".
    func testOutlook97ExportedByTheHarness() throws {
        let exceptions = try OutlookRules(data: try getData(name: "Outlook97_Exceptions", fileExtension: "rwz"))
        let ids = exceptions.rules.flatMap { $0.elements.map { $0.identifier.rawValue } }.filter { $0 >= 0x01F4 }
        XCTAssertEqual([0x01F4, 0x01F5, 0x01F6, 0x01F7, 0x01F8, 0x01F9, 0x01FA, 0x01FB, 0x01FC, 0x01FE, 0x01FF, 0x0203, 0x0208,
                        0x020A, 0x020B, 0x020C, 0x020D, 0x020E, 0x020F, 0x0210, 0x0211, 0x0212], ids)
        XCTAssertEqual(22, exceptions.rules.count)
        XCTAssertEqual("except 0x01F4", exceptions.rules[0].name)

        let properties = try OutlookRules(data: try getData(name: "Outlook97_WithSelectedPropertiesOfDocumentsOrForms", fileExtension: "rwz"))
        XCTAssertEqual([.eventFlags, .itemType, .withSelectedPropertiesOfDocumentOrFormsCondition],
                       properties.rules[0].elements.map { $0.identifier })

        let sensitivity = try OutlookRules(data: try getData(name: "Outlook97_MarkAsSensitivity", fileExtension: "rwz"))
        let parameter = try XCTUnwrap(sensitivity.rules[0].elements.last?.parameter as? SensitivityParameter)
        XCTAssertEqual(.markSensitivityAction, sensitivity.rules[0].elements.last?.identifier)
        XCTAssertEqual(2, parameter.rawSensitivity)
    }

    /// Made by Outlook 97's own Rules Wizard in the harness, then exported (spec Rules Wizard §5 and §9).
    func testOutlook97WizardSamples() throws {
        // Ticked in reverse, written in Outlook 97's order (spec §5.4); read back and written unchanged.
        let orderData = try getData(name: "Outlook97_ElementOrder", fileExtension: "rwz")
        let order = try OutlookRules(data: orderData)
        XCTAssertEqual([0x0190, 0x0064, 0x00C8, 0x00C9, 0x0132, 0x012D, 0x01F4, 0x01F5],
                       order.rules[0].elements.map { $0.identifier.rawValue })
        XCTAssertEqual(orderData, order.getData(version: .outlook97))

        // A rule the library builds gets the same order, whatever order its elements are given in.
        let built = Rule(eventFlags: .afterReceived, name: "sent directly to me", templateName: "Build as I go",
                         conditions: [RuleElement(identifier: .sentOnlyToMeCondition), RuleElement(identifier: .nameInToBoxCondition)],
                         actions: [RuleElement(identifier: .deleteAction), RuleElement(identifier: .clearFlagAction)],
                         exceptions: [RuleElement(identifier: .sentOnlyToMeException), RuleElement(identifier: .nameInToBoxException)])
        XCTAssertEqual(order.rules[0].elements.dropFirst(2).map { $0.identifier }, built.elements.map { $0.identifier })

        // An Office document property is written twice: MatchIfMissing 1, then the same record with 0.
        let pair = try OutlookRules(data: try getData(name: "Outlook97_DocumentPropertyPair", fileExtension: "rwz"))
        let records = try XCTUnwrap(pair.rules[0].conditions.first?.parameter as? FormParameter).documentProperties
        XCTAssertEqual([1, 0], records.map { $0.rawMatchIfMissing })
        XCTAssertEqual(["Author", "Author"], records.map { $0.field })
        XCTAssertEqual(records[0].rawPropTag, records[1].rawPropTag)
        XCTAssertEqual(["Smith", "Smith"], records.map { $0.stringValue })

        // Two form fields Outlook 97 can't test (spec OutlookBugs §8): Unicode text loses its value, and a
        // multi-valued number has StringMatch -1. Both are kept as read.
        let oddData = try getData(name: "Outlook97_FormFieldsNotTested", fileExtension: "rwz")
        let odd = try OutlookRules(data: oddData)
        let fields = try odd.rules.map { try XCTUnwrap($0.conditions.first?.parameter as? FormParameter).documentProperties[0] }
        XCTAssertEqual(["Text", "Count"], fields.map { $0.field })
        XCTAssertEqual([0x001F, 0x1003], fields.map { $0.rawPropTag & 0xFFFF })
        XCTAssertEqual("", fields[0].stringValue)
        XCTAssertEqual(0xFFFF_FFFF, fields[1].rawStringMatchType)
        XCTAssertNil(fields[1].stringMatchType)
        XCTAssertEqual(oddData, odd.getData(version: .outlook97))

        // Create Rule joins a message's categories with "; ": the names come back trimmed.
        let categories = try OutlookRules(data: try getData(name: "Outlook97_CreateRuleCategories", fileExtension: "rwz"))
        let category = try XCTUnwrap(categories.rules[0].conditions.first?.parameter as? CategoryParameter)
        XCTAssertEqual("Work; Home", category.rawCategories)
        XCTAssertEqual(["Work", "Home"], category.categories)
        XCTAssertEqual("", categories.rules[0].templateName)
        XCTAssertEqual(["A", "B"], CategoryParameter(categories: ["A", "B"]).categories)
        XCTAssertEqual(["A", "B"], { var p = CategoryParameter(categories: []); p.rawCategories = " A ;; B ;"; return p.categories }())

        // Outlook 97 writes a NUL over the ";" before a custom action's export number (spec OutlookBugs §9).
        let customData = try getData(name: "Outlook97_PerformCustomAction", fileExtension: "rwz")
        let custom = try OutlookRules(data: customData)
        let action = try XCTUnwrap(custom.rules[0].actions.first?.parameter as? CustomActionParameter)
        XCTAssertTrue(action.location.hasSuffix("autoread.dll\u{0}1"))
        XCTAssertEqual(customData, custom.getData(version: .outlook97))
    }
}

private extension Data {
    func ranges(of needle: Data) -> [Range<Data.Index>] {
        var result: [Range<Data.Index>] = []
        var start = startIndex
        while let range = range(of: needle, in: start..<endIndex) {
            result.append(range)
            start = range.upperBound
        }
        return result
    }
}
