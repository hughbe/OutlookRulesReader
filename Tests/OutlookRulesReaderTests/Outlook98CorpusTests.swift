//
//  Outlook98CorpusTests.swift
//
//
//  Created by Hugh Bellamy on 19/12/2026.
//

import Foundation
import XCTest
@testable import OutlookRulesReader

/// The Outlook 98 corpus: rules files made by Outlook 98's own Rules Wizard, run in the emulator harness
/// (`Resources/Outlook98Corpus/Outlook98Corpus.md` lists the cases). Each case has Outlook 98's export (`.rwz`) and
/// its own copy (`_Own.rwz`). `Outlook98Corpus.json` says what was typed into the wizard for each; its rules are the
/// export's. Outlook 98's own copy holds the same rules after a rule of its own, `#NET FOLDERS#` (Storage §4).
final class Outlook98CorpusTests: XCTestCase {
    private struct Case {
        let stem: String
        let rules: [[String: Any]]
        /// Outlook's own description of each rule, line by line, as its Rules Wizard window drew it.
        let descriptions: [[String]]

        var files: [String] {
            [stem, stem + "_Own"]
        }

        /// The rules come from Outlook 97's export, imported, rather than from Outlook 98's dialogs.
        var importedFromOutlook97: Bool {
            stem == "Outlook98_Options_Import_Outlook97"
        }
    }

    private func cases() throws -> [Case] {
        let data = try getData(name: "Outlook98Corpus", fileExtension: "json")
        let manifest = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: [String: Any]])
        return manifest.keys.sorted().map { stem in
            let entry = manifest[stem]!
            return Case(stem: stem, rules: entry["rules"] as? [[String: Any]] ?? [],
                        descriptions: entry["descriptions"] as? [[String]] ?? [])
        }
    }

    /// Every file is read as Outlook 98's format, version 970812, and written back byte for byte.
    func testEveryFileRoundTrips() throws {
        let all = try cases()
        XCTAssertEqual(102, all.count)
        XCTAssertEqual(204, all.flatMap(\.files).count)
        for c in all {
            for name in c.files {
                let data = try getData(name: name, fileExtension: "rwz")
                let file = try OutlookRules(data: data)
                XCTAssertEqual(.outlook98, file.header.version, name)
                XCTAssertEqual(970812, file.header.versionStamp, name)
                XCTAssertEqual(data, file.getData(), name)
            }
        }
    }

    /// The library reads what was typed into Outlook 98's wizard: each rule's name, whether it is on, its event,
    /// its elements and their values. Outlook 98's Date Received dialog stores After at 23:59 of the day chosen
    /// (TimeParameter); a date imported from Outlook 97 keeps Outlook 97's midnight.
    func testFilesHoldWhatWasTyped() throws {
        for c in try cases() {
            let stored: (UInt32, String, Any) -> Any = { id, field, value in
                guard (id == 0x00E1 || id == 0x020D) && field == "after" && !c.importedFromOutlook97,
                      let day = (value as? NSNumber)?.doubleValue else {
                    return value
                }
                return day + 1439.0 / 1440.0
            }
            for name in c.files {
                var file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                if name.hasSuffix("_Own") {
                    XCTAssertEqual("#NET FOLDERS#", file.rules.first?.name, name)
                    file.rules.removeFirst()
                }
                XCTAssertEqual(c.rules.count, file.rules.count, name)
                for (rule, expected) in zip(file.rules, c.rules) {
                    CorpusManifest.check(rule, expected, in: name, stored: stored)
                }
            }
        }
    }

    /// Outlook 98's own copy starts with a rule of its own, `#NET FOLDERS#`, turned off, for received messages, with
    /// `0x00E7` and `0x0141` and no values. OK uploads the rules to the Exchange server, so in the own copy every rule
    /// for received messages has ServerRule set, `#NET FOLDERS#` included, and the footer holds the upload's time.
    /// Apart from those, the own copy is the export byte for byte.
    func testOwnCopyIsTheExportAfterTheNetFoldersRule() throws {
        for c in try cases() {
            let exportData = try getData(name: c.stem, fileExtension: "rwz")
            let export = try OutlookRules(data: exportData)
            var own = try OutlookRules(data: try getData(name: c.stem + "_Own", fileExtension: "rwz"))
            let netFolders = try XCTUnwrap(own.rules.first, c.stem)
            XCTAssertEqual("#NET FOLDERS#", netFolders.name, c.stem)
            XCTAssertFalse(netFolders.enabled, c.stem)
            XCTAssertEqual(RuleEventFlags(rawValue: 1), netFolders.eventFlags, c.stem)
            XCTAssertEqual([0x0190, 0x0064, 0x00E7, 0x0141], netFolders.elements.map { $0.identifier.rawValue }, c.stem)
            XCTAssertNil(netFolders.elements[2].parameter, c.stem)
            XCTAssertNil(netFolders.elements[3].parameter, c.stem)
            XCTAssertFalse(own.rules.dropFirst().contains { $0.name == "#NET FOLDERS#" }, c.stem)

            own.rules.removeFirst()
            XCTAssertEqual(export.rules.count, own.rules.count, c.stem)
            for (index, rule) in own.rules.enumerated() {
                XCTAssertEqual(rule.eventFlags.contains(.afterReceived), rule.isServerRule, "\(c.stem): \(rule.name)")
                own.rules[index].isServerRule = export.rules[index].isServerRule
            }
            // The footer ends with the Timestamp (12 bytes) and Unknown (4 bytes).
            let ownData = own.getData()
            XCTAssertEqual(exportData.dropLast(16), ownData.dropLast(16), c.stem)
            XCTAssertEqual(exportData.suffix(4), ownData.suffix(4), c.stem)
        }
    }

    /// An export written before OK has uploaded the rules has ServerRule clear in every rule and the footer's
    /// Timestamp at 1601-01-01, the value for "never saved" (Rules §6). An export of rules Outlook read from its own
    /// copy at start-up keeps their ServerRule and the copy's Timestamp.
    func testExportBeforeTheUpload() throws {
        for c in try cases() {
            let data = try getData(name: c.stem, fileExtension: "rwz")
            let file = try OutlookRules(data: data)
            let ownData = try getData(name: c.stem + "_Own", fileExtension: "rwz")
            if c.stem == "Outlook98_Options_Own_Read_At_Start" {
                XCTAssertTrue(file.rules.allSatisfy(\.isServerRule), c.stem)
                XCTAssertEqual(ownData.suffix(16), data.suffix(16), c.stem)
                continue
            }
            XCTAssertFalse(file.rules.contains(where: \.isServerRule), c.stem)
            let timestamp = data.suffix(16).prefix(12)
            XCTAssertEqual(0, timestamp.prefix(4).withUnsafeBytes { $0.loadUnaligned(as: UInt32.self) }, c.stem)
            XCTAssertEqual(-109205.0, timestamp.suffix(8).withUnsafeBytes { $0.loadUnaligned(as: Double.self) },
                           c.stem)
        }
    }

    /// The header and rule header values Outlook 98 wrote in every file, export and own copy, with an Exchange
    /// mailbox whose server rules it had updated (Rules §4.7).
    func testHeaderValues() throws {
        for c in try cases() {
            let template = c.rules.compactMap { rule -> String? in
                let values = rule["values"] as? [String: [String: Any]]
                return values?["0x012F"]?["path"] as? String
            }.first
            for name in c.files {
                let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                XCTAssertEqual(0, file.header.unknown1, name)
                XCTAssertEqual(0, file.header.unknown2, name)
                XCTAssertEqual(0, file.header.unknown3, name)
                XCTAssertEqual(0, file.header.clearCategoriesRuleCreated, name)
                XCTAssertFalse(file.serverRulesOutOfDate, name)
                XCTAssertEqual(.automatically, file.serverUpdateMode, name)
                XCTAssertTrue(file.promptToConvertInboxAssistantRules, name)
                XCTAssertTrue(file.convertInboxAssistantRules, name)
                for rule in file.rules {
                    XCTAssertEqual([], rule.flags, "\(name): rule \"\(rule.name)\"")
                    XCTAssertFalse(rule.hasRunError, "\(name): rule \"\(rule.name)\"")
                }
                // The reply template's folder, when the wizard chose a template in Office's file dialog (Rules §6).
                if let template, !c.importedFromOutlook97 {
                    let folder = String(template[..<template.lastIndex(of: "\\")!])
                    XCTAssertEqual(folder, file.templateDirectory, name)
                } else {
                    XCTAssertEqual("", file.templateDirectory, name)
                }
            }
        }
    }
}
