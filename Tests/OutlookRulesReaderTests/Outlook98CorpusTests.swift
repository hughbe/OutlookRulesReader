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
/// export's. The first round made rules and saved them with OK; the second (the `Run_` cases and the Running,
/// SentRules, RulesInError and Server sections) ran them on mail and on the Exchange server, and made each export
/// after OK. When OK uploaded the rules, Outlook 98's own copy holds the same rules after a rule of its own,
/// `#NET FOLDERS#`; with "Update Exchange server" set to Manually it has no such rule (Storage §4).
final class Outlook98CorpusTests: XCTestCase {
    private struct Case {
        let stem: String
        let section: String
        let covers: String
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

        /// A second-round case: its export was made after OK, with the rules Outlook then held.
        var secondRound: Bool {
            ["Running", "SentRules", "RulesInError", "Server"].contains(section) || stem.contains("_Run_")
        }

        /// The rules were saved with "Update Exchange server" set to Manually, so OK uploaded nothing.
        var savedManually: Bool {
            covers.hasPrefix("Personal Folders the default store, Update server Manually")
                || ["Outlook98_Actions_Run_Stop_TwoRules", "Outlook98_Server_Update_Manually"].contains(stem)
        }

        /// The case whose rules Outlook held when this case started it again, for the Server cases that start
        /// Outlook with an earlier session's rules.
        var startsWith: String? {
            [
                "Outlook98_Server_Start_ReadBack": "Outlook98_Actions_Run_0x012C_Server",
                "Outlook98_Server_Start_Conflict_Client": "Outlook98_Actions_Run_0x012C_Server",
                "Outlook98_Server_Start_Conflict_Server": "Outlook98_Actions_Run_0x0139_Server",
                "Outlook98_Server_Deferred_WhileClosed": "Outlook98_Actions_Run_0x0133_Server",
                "Outlook98_Server_Deferred_MoveWhileClosed": "Outlook98_Actions_Run_0x0139_Server",
            ][stem]
        }
    }

    private func cases() throws -> [Case] {
        let data = try getData(name: "Outlook98Corpus", fileExtension: "json")
        let manifest = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: [String: Any]])
        return manifest.keys.sorted().map { stem in
            let entry = manifest[stem]!
            return Case(stem: stem, section: entry["section"] as? String ?? "", covers: entry["covers"] as? String ?? "",
                        rules: entry["rules"] as? [[String: Any]] ?? [],
                        descriptions: entry["descriptions"] as? [[String]] ?? [])
        }
    }

    /// The rules the files of `c` hold, as the manifest gives them: the case's own rules, then the rules of the
    /// session it started from. A case run in Outlook's second session, after `Running_Run_Category`, has that
    /// case's rule after its own, and a Server case that starts Outlook again has the rules of the case it starts
    /// from.
    private func expectedRules(_ c: Case, in all: [Case]) -> [[String: Any]] {
        if let earlier = c.startsWith {
            return all.first { $0.stem == earlier }!.rules
        }
        if c.section == "SentRules" || c.covers.contains("in Outlook's second session") {
            return c.rules + all.first { $0.stem == "Outlook98_Running_Run_Category" }!.rules
        }
        return c.rules
    }

    /// Whether the own copy starts with `#NET FOLDERS#`: it does when the save that wrote it uploaded the rules.
    private func hasNetFolders(_ c: Case) -> Bool {
        !c.savedManually
    }

    /// Every file is read as Outlook 98's format, version 970812, and written back byte for byte.
    func testEveryFileRoundTrips() throws {
        let all = try cases()
        XCTAssertEqual(262, all.count)
        XCTAssertEqual(102, all.filter { !$0.secondRound }.count)
        XCTAssertEqual(524, all.flatMap(\.files).count)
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
    /// (TimeParameter); a date imported from Outlook 97 keeps Outlook 97's midnight. The export made after a "move
    /// it to" rule failed has the rule turned off and its folder unset (`testFailedMove`).
    func testFilesHoldWhatWasTyped() throws {
        let all = try cases()
        for c in all {
            let stored: (UInt32, String, Any) -> Any = { id, field, value in
                guard (id == 0x00E1 || id == 0x020D) && field == "after" && !c.importedFromOutlook97,
                      let day = (value as? NSNumber)?.doubleValue else {
                    return value
                }
                return day + 1439.0 / 1440.0
            }
            let expected = expectedRules(c, in: all)
            for name in c.files {
                if c.stem.hasPrefix("Outlook98_RulesInError_Error_MissingFolder") && !name.hasSuffix("_Own") {
                    continue
                }
                var file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                if name.hasSuffix("_Own") && hasNetFolders(c) {
                    XCTAssertEqual("#NET FOLDERS#", file.rules.first?.name, name)
                    file.rules.removeFirst()
                }
                XCTAssertEqual(expected.count, file.rules.count, name)
                for (rule, expected) in zip(file.rules, expected) {
                    CorpusManifest.check(rule, expected, in: name, stored: stored)
                }
            }
        }
    }

    /// When OK uploaded the rules, Outlook 98's own copy starts with a rule of its own, `#NET FOLDERS#`, turned off,
    /// for received messages, with `0x00E7` and `0x0141` and no values; every rule for received messages has
    /// ServerRule set, `#NET FOLDERS#` included, and rules for sent messages don't. A copy saved with "Update
    /// Exchange server" set to Manually has no `#NET FOLDERS#` rule and ServerRule clear in every rule. Apart from
    /// `#NET FOLDERS#`, the own copy is the export byte for byte, except for ServerRule and the footer's Timestamp in
    /// exports made before OK, and the cases `testSecondRoundExceptions` lists.
    func testOwnCopyIsTheExportAfterTheNetFoldersRule() throws {
        for c in try cases() {
            let exportData = try getData(name: c.stem, fileExtension: "rwz")
            let export = try OutlookRules(data: exportData)
            var own = try OutlookRules(data: try getData(name: c.stem + "_Own", fileExtension: "rwz"))
            if hasNetFolders(c) {
                let netFolders = try XCTUnwrap(own.rules.first, c.stem)
                XCTAssertEqual("#NET FOLDERS#", netFolders.name, c.stem)
                XCTAssertFalse(netFolders.enabled, c.stem)
                XCTAssertTrue(netFolders.isServerRule, c.stem)
                XCTAssertEqual(RuleEventFlags(rawValue: 1), netFolders.eventFlags, c.stem)
                XCTAssertEqual([0x0190, 0x0064, 0x00E7, 0x0141], netFolders.elements.map { $0.identifier.rawValue },
                               c.stem)
                XCTAssertNil(netFolders.elements[2].parameter, c.stem)
                XCTAssertNil(netFolders.elements[3].parameter, c.stem)
                own.rules.removeFirst()
            }
            XCTAssertFalse(own.rules.contains { $0.name == "#NET FOLDERS#" }, c.stem)
            XCTAssertFalse(export.rules.contains { $0.name == "#NET FOLDERS#" }, c.stem)

            XCTAssertEqual(export.rules.count, own.rules.count, c.stem)
            for (index, rule) in own.rules.enumerated() {
                let uploaded = hasNetFolders(c) && rule.eventFlags.contains(.afterReceived)
                XCTAssertEqual(uploaded, rule.isServerRule, "\(c.stem): \(rule.name)")
                if !c.secondRound {
                    own.rules[index].isServerRule = export.rules[index].isServerRule
                }
            }
            if Self.differFromTheExport.contains(c.stem) {
                continue
            }
            // The footer ends with the Timestamp (12 bytes) and Unknown (4 bytes).
            let ownData = own.getData()
            if c.secondRound {
                XCTAssertEqual(exportData, ownData, c.stem)
            } else {
                XCTAssertEqual(exportData.dropLast(16), ownData.dropLast(16), c.stem)
                XCTAssertEqual(exportData.suffix(4), ownData.suffix(4), c.stem)
            }
        }
    }

    /// The second-round cases whose export differs from the own copy in more than `#NET FOLDERS#`, each checked by
    /// `testSecondRoundExceptions`.
    private static let differFromTheExport: Set<String> = [
        "Outlook98_RulesInError_Error_MissingFolder",
        "Outlook98_RulesInError_Error_MissingFolder_Server",
        "Outlook98_Server_Update_Now",
        "Outlook98_Server_Start_Conflict_Client",
        "Outlook98_Server_Start_Conflict_Server",
        "Outlook98_Actions_Run_0x012E",
        "Outlook98_SentRules_0x013C_Sent",
    ]

    /// The second-round cases whose export isn't the own copy without `#NET FOLDERS#`:
    /// * After Update Now, the own copy on disk has ServerRulesOutOfDate `0` and ServerUpdateMode `2`, and the export
    ///   made afterwards has `1` and `1`, the Options dialog's Manually.
    /// * After the start-up conflict, the export has the Timestamp of the own copy Outlook read at start-up, and the
    ///   own copy written in that session a later one. After Server, the rule read back from the server has
    ///   ServerRule `0` in the export and `1` in the own copy.
    /// * After a forward or Cc rule ran, the export holds the recipient as adding it to the message left it, where the
    ///   own copy, written before, holds it as the address book gave it.
    /// Apart from those fields the two are the same.
    func testSecondRoundExceptions() throws {
        func pair(_ stem: String) throws -> (export: OutlookRules, own: OutlookRules) {
            var own = try OutlookRules(data: try getData(name: stem + "_Own", fileExtension: "rwz"))
            if own.rules.first?.name == "#NET FOLDERS#" {
                own.rules.removeFirst()
            }
            return (try OutlookRules(data: try getData(name: stem, fileExtension: "rwz")), own)
        }
        func timestamp(_ data: Data) -> Double {
            data.suffix(8).withUnsafeBytes { $0.loadUnaligned(as: Double.self) }
        }
        func addressIds(_ file: OutlookRules, rule: Int, element: Int) throws -> [UInt16] {
            let address = try XCTUnwrap(file.rules[rule].elements[element].parameter as? AddressParameter)
            XCTAssertEqual(1, address.lists.count)
            return address.lists[0].propertyValues.map(\.id)
        }

        var (export, own) = try pair("Outlook98_Server_Update_Now")
        XCTAssertTrue(export.serverRulesOutOfDate)
        XCTAssertEqual(.manually, export.serverUpdateMode)
        XCTAssertFalse(own.serverRulesOutOfDate)
        XCTAssertEqual(.automatically, own.serverUpdateMode)
        XCTAssertTrue(export.rules.allSatisfy(\.isServerRule))
        own.serverRulesOutOfDate = true
        own.serverUpdateMode = .manually
        XCTAssertEqual(export.getData(), own.getData())

        for stem in ["Outlook98_Server_Start_Conflict_Client", "Outlook98_Server_Start_Conflict_Server"] {
            (export, own) = try pair(stem)
            if stem.hasSuffix("_Server") {
                XCTAssertEqual(["Element 0x0139"], export.rules.map(\.name))
                XCTAssertFalse(export.rules[0].isServerRule)
                XCTAssertTrue(own.rules[0].isServerRule)
                own.rules[0].isServerRule = false
            } else {
                XCTAssertEqual(["Element 0x012C"], export.rules.map(\.name))
            }
            let exportData = export.getData(), ownData = own.getData()
            XCTAssertEqual(exportData.dropLast(16), ownData.dropLast(16), stem)
            XCTAssertEqual(exportData.suffix(4), ownData.suffix(4), stem)
            XCTAssertLessThan(timestamp(exportData.dropLast(4)), timestamp(ownData.dropLast(4)), stem)
        }

        // Forwarded in Personal Folders: the same eight properties, with PR_SEARCH_KEY moved to the front.
        (export, own) = try pair("Outlook98_Actions_Run_0x012E")
        XCTAssertEqual([0x0C15, 0x3001, 0x0FFF, 0x3002, 0x300B, 0x3003, 0x0FFE, 0x3900],
                       try addressIds(own, rule: 0, element: 3))
        XCTAssertEqual([0x300B, 0x0C15, 0x3001, 0x0FFF, 0x3002, 0x3003, 0x0FFE, 0x3900],
                       try addressIds(export, rule: 0, element: 3))
        export.rules[0].elements[3] = own.rules[0].elements[3]
        XCTAssertEqual(export.getData(), own.getData())

        // Cc on a sent message: the recipient as the mailbox's message holds it, with PR_RECIPIENT_TYPE MAPI_CC.
        (export, own) = try pair("Outlook98_SentRules_0x013C_Sent")
        XCTAssertEqual([0x0C15, 0x3001, 0x0FFF, 0x3002, 0x300B, 0x0FFE, 0x3900],
                       try addressIds(own, rule: 0, element: 3))
        XCTAssertEqual([0x0FFF, 0x3001, 0x0FFE, 0x3900, 0x3A20, 0x3003, 0x3002, 0x3A40, 0x39FF, 0x3A22, 0x39FE, 0x3A71,
                        0x0C15, 0x300B], try addressIds(export, rule: 0, element: 3))
        let ownCc = try XCTUnwrap(own.rules[0].elements[3].parameter as? AddressParameter)
        let exportCc = try XCTUnwrap(export.rules[0].elements[3].parameter as? AddressParameter)
        XCTAssertEqual(1, ownCc.values[0][0x0C15] as? UInt32)
        XCTAssertEqual(2, exportCc.values[0][0x0C15] as? UInt32)
        XCTAssertTrue(exportCc.isCc)
        export.rules[0].elements[3] = own.rules[0].elements[3]
        XCTAssertEqual(export.getData(), own.getData())
    }

    /// A "move it to" rule whose folder had been deleted failed when mail arrived, in Personal Folders and on the
    /// server. The own copy, written by OK before the failure, has the rule as it was made. The export made
    /// afterwards has it turned off, with RunError `1` (not an HRESULT), and its folder unset.
    func testFailedMove() throws {
        for stem in ["Outlook98_RulesInError_Error_MissingFolder", "Outlook98_RulesInError_Error_MissingFolder_Server"] {
            let own = try OutlookRules(data: try getData(name: stem + "_Own", fileExtension: "rwz"))
            let ownRule = try XCTUnwrap(own.rules.last, stem)
            XCTAssertTrue(ownRule.enabled, stem)
            XCTAssertEqual(0, ownRule.runError, stem)

            let export = try OutlookRules(data: try getData(name: stem, fileExtension: "rwz"))
            XCTAssertEqual(1, export.rules.count, stem)
            let rule = export.rules[0]
            XCTAssertEqual("Budget", rule.name, stem)
            XCTAssertFalse(rule.enabled, stem)
            XCTAssertEqual(1, rule.runError, stem)
            XCTAssertEqual([0x0190, 0x0064, 0x00CD, 0x012C], rule.elements.map { $0.identifier.rawValue }, stem)
            let folder = try XCTUnwrap(rule.elements.last?.parameter as? FolderParameter, stem)
            XCTAssertEqual("", folder.folderName, stem)
            XCTAssertEqual([], folder.folderEntryIdBytes, stem)
            XCTAssertEqual([], folder.storeEntryIdBytes, stem)
            let ownFolder = try XCTUnwrap(ownRule.elements.last?.parameter as? FolderParameter, stem)
            XCTAssertEqual(stem.hasSuffix("_Server") ? "Projects" : "Archive", ownFolder.folderName, stem)

            // Apart from Enabled, RunError and the folder, the export is the own copy without #NET FOLDERS#.
            var fixed = export
            fixed.rules[0].enabled = true
            fixed.rules[0].runError = 0
            fixed.rules[0].elements[3] = ownRule.elements[3]
            var ownRules = own
            if ownRules.rules.first?.name == "#NET FOLDERS#" {
                ownRules.rules.removeFirst()
            }
            XCTAssertEqual(ownRules.getData(), fixed.getData(), stem)
        }
    }

    /// An export written before OK has uploaded the rules has ServerRule clear in every rule and the footer's
    /// Timestamp at 1601-01-01, the value for "never saved" (Rules §6). An export of rules Outlook read from its own
    /// copy at start-up keeps their ServerRule and the copy's Timestamp. The second round's exports were made after
    /// OK, and are checked against the own copy instead.
    func testExportBeforeTheUpload() throws {
        for c in try cases() where !c.secondRound {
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

    /// The header and rule header values Outlook 98 wrote in every file, export and own copy (Rules §4.7). With
    /// "Update Exchange server" set to Automatically, ServerRulesOutOfDate is `0` and ServerUpdateMode `2`. OK in
    /// the Options dialog with Manually sets `1` and `1`. After Update Now the own copy on disk keeps `0` and `2`
    /// (`testSecondRoundExceptions`).
    func testHeaderValues() throws {
        let all = try cases()
        for c in all {
            let rules = expectedRules(c, in: all)
            let template = rules.compactMap { rule -> String? in
                let values = rule["values"] as? [String: [String: Any]]
                return values?["0x012F"]?["path"] as? String
            }.first
            for name in c.files {
                let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                XCTAssertEqual(0, file.header.unknown1, name)
                XCTAssertEqual(0, file.header.unknown2, name)
                XCTAssertEqual(0, file.header.unknown3, name)
                XCTAssertEqual(0, file.header.clearCategoriesRuleCreated, name)
                let manually = c.savedManually || (c.stem == "Outlook98_Server_Update_Now" && !name.hasSuffix("_Own"))
                XCTAssertEqual(manually, file.serverRulesOutOfDate, name)
                XCTAssertEqual(manually ? .manually : .automatically, file.serverUpdateMode, name)
                XCTAssertTrue(file.promptToConvertInboxAssistantRules, name)
                XCTAssertTrue(file.convertInboxAssistantRules, name)
                for rule in file.rules {
                    XCTAssertEqual([], rule.flags, "\(name): rule \"\(rule.name)\"")
                    if !(c.stem.hasPrefix("Outlook98_RulesInError_Error_MissingFolder") && !name.hasSuffix("_Own")) {
                        XCTAssertFalse(rule.hasRunError, "\(name): rule \"\(rule.name)\"")
                    }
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
