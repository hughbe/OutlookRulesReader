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
/// export's, and its `ownRules` the own copy's when they differ. The first round made rules and saved them with OK. The
/// second (the `Run_` cases, `Running_Run_Category`, and the SentRules, RulesInError and Server sections) ran them on
/// mail and on the Exchange server, and made each export after OK. The third made and edited rules, exported, imported
/// and damaged rules files, converted Inbox Assistant rules and made Outlook 97's bugs happen. The fourth turned the
/// junk filter on, used the Exchange assistants from Outlook 98's menu, and ran mail at the bounds of a size range. A
/// case that left no rules has only an own copy, because Outlook 98 refuses to export none. When OK uploaded the rules, Outlook 98's own
/// copy holds the same rules after a rule of its own, `#NET FOLDERS#`; with "Update Exchange server" set to Manually it
/// has no such rule (Storage §4).
final class Outlook98CorpusTests: XCTestCase {
    private struct Case {
        let stem: String
        let section: String
        let covers: String
        let rules: [[String: Any]]
        /// The rules Outlook's own copy holds, when they differ from the export's.
        let ownRules: [[String: Any]]?
        /// Whether Outlook made an export: it refuses to when it has no rules.
        let exported: Bool
        /// Outlook's own description of each rule, line by line, as its Rules Wizard window drew it.
        let descriptions: [[String]]

        var files: [String] {
            (exported ? [stem] : []) + [stem + "_Own"]
        }

        /// The rules come from Outlook 97's export, imported, rather than from Outlook 98's dialogs.
        var importedFromOutlook97: Bool {
            stem == "Outlook98_Options_Import_Outlook97"
        }

        /// A third-round case. Its sections are its own, but for Rules and Running, which hold cases of an earlier
        /// round too.
        var thirdRound: Bool {
            switch section {
            case "Window", "Files", "Unavailable", "OtherClients", "Conversion", "Loaded", "OldBugs":
                return true
            case "Rules":
                return !["Outlook98_Rules_NoConditions", "Outlook98_Rules_NoConditions_Sent",
                         "Outlook98_Rules_StopProcessing"].contains(stem)
            case "Running":
                return stem != "Outlook98_Running_Run_Category"
            default:
                return false
            }
        }

        /// A fourth-round case: its sections hold no others.
        var fourthRound: Bool {
            ["JunkFilter", "ServerActions", "Assistants", "SizeBounds", "KeptRows"].contains(section)
        }

        /// A second-round case: its export was made after OK, with the rules Outlook then held.
        var secondRound: Bool {
            !thirdRound
                && (["Running", "SentRules", "RulesInError", "Server"].contains(section) || stem.contains("_Run_"))
        }

        /// The rules were saved with "Update Exchange server" set to Manually, so OK uploaded nothing.
        var savedManually: Bool {
            covers.hasPrefix("Personal Folders the default store, Update server Manually")
                || ["Outlook98_Actions_Run_Stop_TwoRules", "Outlook98_Server_Update_Manually",
                    "Outlook98_OldBugs_Custom_Number", "Outlook98_OldBugs_Custom_Export2",
                    "Outlook98_OldBugs_Custom_Export2_Lost", "Outlook98_OldBugs_Recipient_Control",
                    "Outlook98_OldBugs_Recipient_NoAddressType"].contains(stem)
        }

        /// Outlook was started with a copy an earlier case had saved with Manually, and didn't save it again.
        var startedFromAManualCopy: Bool {
            ["Outlook98_Running_ActionOrder", "Outlook98_Running_Fails_Forward_Mailbox",
             "Outlook98_Running_Fails_MissingCustomAction", "Outlook98_OldBugs_Custom_Export2",
             "Outlook98_OldBugs_Custom_Export2_Lost"].contains(stem)
        }

        /// A rule whose action failed as it ran, or whose folder was gone when the Rules Wizard opened after it.
        var failed: Bool {
            stem.hasPrefix("Outlook98_RulesInError_Error_MissingFolder")
                || stem.hasPrefix("Outlook98_Running_Fails_Copy")
                || stem.hasPrefix("Outlook98_Running_Fails_MissingFolder")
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
                        ownRules: entry["ownRules"] as? [[String: Any]],
                        exported: !(entry["messages"] as? [String] ?? [])
                            .contains("There are no rules defined for export."),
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
        XCTAssertEqual(716, all.count)
        XCTAssertEqual(160, all.filter(\.secondRound).count)
        XCTAssertEqual(326, all.filter(\.thirdRound).count)
        XCTAssertEqual(128, all.filter(\.fourthRound).count)
        XCTAssertEqual(1401, all.flatMap(\.files).count)
        XCTAssertEqual(["Outlook98_Conversion_BareKeys", "Outlook98_Conversion_Yes_Cancel_Yes",
                        "Outlook98_OldBugs_Convert_NoProviderData", "Outlook98_Window_Cancel_New",
                        "Outlook98_Window_DeleteAll"], all.filter { !$0.exported && !$0.fourthRound }.map(\.stem))
        XCTAssertEqual(26, all.filter { !$0.exported && $0.fourthRound }.count)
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
            let storedTime: (UInt32, String, Any) -> Any = { id, field, value in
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
                let own = name.hasSuffix("_Own")
                let expected = own ? c.ownRules ?? expected : expected
                let stored: (UInt32, String, Any) -> Any = { id, field, value in
                    if field == "folderName" && c.failed && !own {
                        return ""
                    }
                    // The words dialog keeps the first 256 characters of what is typed.
                    if id == 0x00CD && field == "value", let words = value as? String {
                        return String(words.prefix(256))
                    }
                    return storedTime(id, field, value)
                }
                var file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                if own && hasNetFolders(c) {
                    XCTAssertEqual("#NET FOLDERS#", file.rules.first?.name, name)
                    if expected.first?["name"] as? String != "#NET FOLDERS#" {
                        file.rules.removeFirst()
                    }
                }
                XCTAssertEqual(expected.count, file.rules.count, name)
                if c.stem == "Outlook98_Files_Import_CountOver" {
                    file.rules.removeLast()  // read from the footer (`testImportWithACountOneTooMany`)
                }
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
        for c in try cases() where !c.thirdRound && !c.fourthRound {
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
        for c in try cases() where !c.secondRound && !c.thirdRound && !c.fourthRound {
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
    ///
    /// In the third round:
    /// * An own copy saved while the Exchange server was down, or in a profile with no Exchange mailbox, has
    ///   ServerRulesOutOfDate `1` and ServerUpdateMode `2`.
    /// * An export made in a session that read a copy with ServerRulesOutOfDate `1` has `0`, unless Outlook was offline.
    /// * No in the question about the Inbox Assistant's rules clears ConvertInboxAssistantRules, and "Do not prompt me
    ///   again" PromptToConvertInboxAssistantRules too.
    ///
    /// Flags is `0` in every rule but the three the junk filter's switch makes (`junkFilterFlags`).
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
                let own = name.hasSuffix("_Own")
                let manually = c.savedManually || (c.stem == "Outlook98_Server_Update_Now" && !own)
                let outOfDate: Bool
                switch c.stem {
                case "Outlook98_Unavailable_Start_Offline", "Outlook98_Unavailable_Start_ServerBack":
                    outOfDate = true
                case "Outlook98_Unavailable_OK", "Outlook98_Unavailable_Open_Window", "Outlook98_OldBugs_Profile_Japanese":
                    outOfDate = own
                default:
                    outOfDate = manually && !(c.startedFromAManualCopy && !own)
                }
                XCTAssertEqual(outOfDate, file.serverRulesOutOfDate, name)
                XCTAssertEqual(manually ? .manually : .automatically, file.serverUpdateMode, name)
                let dontPrompt = ["Outlook98_Conversion_DontPrompt", "Outlook98_Conversion_No_Prompt"].contains(c.stem)
                let answeredNo = ["Outlook98_Conversion_No", "Outlook98_Conversion_UseAssistant",
                                  "Outlook98_Conversion_MarkAsRead_Ends", "Outlook98_Conversion_UnreadOnly_Ends"]
                    .contains(c.stem) || c.stem.hasPrefix("Outlook98_ServerActions_Convert_")
                XCTAssertEqual(!dontPrompt, file.promptToConvertInboxAssistantRules, name)
                XCTAssertEqual(!dontPrompt && !answeredNo, file.convertInboxAssistantRules, name)
                for rule in file.rules where !(c.stem == "Outlook98_Files_Import_CountOver" && rule.name.isEmpty) {
                    XCTAssertEqual(junkFilterFlags(rule, in: c), rule.flags, "\(name): rule \"\(rule.name)\"")
                    if own || !c.failed {
                        XCTAssertFalse(rule.hasRunError, "\(name): rule \"\(rule.name)\"")
                    }
                }
                // The reply template's folder, when the wizard chose a template in Office's file dialog (Rules §6).
                if let template, !c.importedFromOutlook97 {
                    let folder = String(template[..<template.lastIndex(of: "\\")!])
                    XCTAssertEqual(folder, file.templateDirectory, name)
                } else if c.stem == "Outlook98_Files_Startup_CountUnder" {
                    // Read from the middle of the last rule of the damaged file Outlook started with, and kept.
                    XCTAssertEqual("st\u{1}", file.templateDirectory, name)
                } else {
                    XCTAssertEqual("", file.templateDirectory, name)
                }
            }
        }
    }

    /// The Flags of a rule Outlook 98 makes when its junk filter is turned on, which it keeps when renamed ("Mine", in
    /// `JunkFilter_Rename`). A copy of one has none.
    private func junkFilterFlags(_ rule: Rule, in c: Case) -> RuleFlags {
        guard c.fourthRound else {
            return []
        }
        switch rule.name {
        case "Junk E-mail Rule":
            return .junkEmailRule
        case "Mine" where c.stem == "Outlook98_JunkFilter_Rename":
            return .junkEmailRule
        case "Adult Content Rule":
            return .adultContentRule
        case "Exception List":
            return .exceptionListRule
        default:
            return []
        }
    }

    // MARK: - The third round

    /// The third-round cases whose export was made after the save that wrote the own copy. In the other cases that
    /// save came after the export.
    private static let exportedAfterTheSave: Set<String> = [
        "Outlook98_Conversion_No_Prompt",
        "Outlook98_Conversion_ServerFull",
        "Outlook98_Conversion_Yes_OK",
        "Outlook98_Files_Import_OwnCopy",
        "Outlook98_Files_Save_DiskFull_Rewrite",
        "Outlook98_Files_Save_HeldOpen_Shared",
        "Outlook98_OldBugs_Client_Again",
        "Outlook98_OldBugs_Forward_Once",
        "Outlook98_OldBugs_Forward_ServerRule0",
        "Outlook98_OldBugs_Profile_NoDefaultStore",
        "Outlook98_Rules_Stop_ClientCondition_No",
        "Outlook98_Rules_Stop_ClientCondition_Yes",
        "Outlook98_Running_Custom_Made_Server",
        "Outlook98_Running_Dates_After_Server",
        "Outlook98_Running_Dates_Before_Server",
        "Outlook98_Running_Fails_MissingCustomAction_Server",
        "Outlook98_Running_Fails_MissingSound_Server",
        "Outlook98_Running_Dates_Both_Server",
        "Outlook98_Unavailable_ClientRule",
        "Outlook98_Unavailable_DeferredAction",
        "Outlook98_Unavailable_Start_Offline",
        "Outlook98_Unavailable_Start_ServerBack",
        "Outlook98_Unavailable_Upload",
        "Outlook98_Window_Cancel_Edits",
    ]

    /// The third-round cases Outlook was started in with an earlier copy, whose Timestamp the export has. The rules it
    /// read have ServerRule set in the export and the rule made since has it clear. `CutLast4`'s copy was refused at its
    /// last field, after its Timestamp had been read.
    private static let exportedWithAnEarlierTimestamp: Set<String> = [
        "Outlook98_Conversion_Yes_Beside",
        "Outlook98_Files_Startup_CutLast4",
        "Outlook98_Files_Startup_Outlook97File",
        "Outlook98_Files_Startup_Outlook97File_BesideOwn",
        "Outlook98_Files_Startup_Trailing",
        "Outlook98_OldBugs_Address_FarBlock",
        "Outlook98_OldBugs_Address_PastBlock",
        "Outlook98_OldBugs_Startup_970101",
        "Outlook98_OtherClients_OtherProvider",
        "Outlook98_OtherClients_ReadBack_AndEmptyOr",
        "Outlook98_OtherClients_ReadBack_Count",
        "Outlook98_OtherClients_ReadBack_EmptyAnd",
        "Outlook98_OtherClients_ReadBack_EmptyOr",
        "Outlook98_OtherClients_ReadBack_Exist",
        "Outlook98_OtherClients_ReadBack_LowerCase",
        "Outlook98_OtherClients_ReadBack_OtherProperty",
    ]

    /// The third-round cases whose upload didn't happen: the server was down or full, or the profile had no Exchange
    /// mailbox. `#NET FOLDERS#` and the rules made in the case have ServerRule clear in the own copy.
    private static let notUploaded: Set<String> = [
        "Outlook98_Conversion_ServerFull",
        "Outlook98_OldBugs_Profile_Japanese",
        "Outlook98_Unavailable_OK",
        "Outlook98_Unavailable_Open_Window",
        "Outlook98_Unavailable_Start_Offline",
        "Outlook98_Unavailable_Start_ServerBack",
        "Outlook98_Unavailable_Upload",
    ]

    /// The third-round cases whose own copy doesn't hold the export's rules, or holds them with another Enabled, folder,
    /// Location or order, each with the test that checks it.
    private static let thirdRoundExceptions: [String: String] = [
        "Outlook98_Files_Save_HeldOpen": "testSavesThatFailed",
        "Outlook98_Files_Save_HeldOpen_Alone": "testSavesThatFailed",
        "Outlook98_Files_Save_ReadOnly": "testSavesThatFailed",
        "Outlook98_Files_Startup_HeldOpen": "testSavesThatFailed",
        "Outlook98_Files_Startup_HeldOpen_Alone": "testSavesThatFailed",
        "Outlook98_Files_Startup_ReadOnly": "testSavesThatFailed",
        "Outlook98_OldBugs_Profile_SectionReadOnly_Client": "testSavesThatFailed",
        "Outlook98_OldBugs_Profile_SectionReadOnly_Server": "testSavesThatFailed",
        "Outlook98_Files_Save_DiskFull_Grows": "testEnabledAfterAFailedSave",
        "Outlook98_Files_Save_ReadOnly_Again": "testEnabledAfterAFailedSave",
        "Outlook98_Rules_Name_Reserved": "testRuleNamedNetFolders",
        "Outlook98_Files_Import_CountOver": "testImportWithACountOneTooMany",
        "Outlook98_Loaded_Import_Hidden": "testRulesThatWerentUploaded",
        "Outlook98_Unavailable_OK": "testRulesThatWerentUploaded",
        "Outlook98_Unavailable_Open_Window": "testRulesThatWerentUploaded",
        "Outlook98_OldBugs_Profile_Japanese": "testRulesThatWerentUploaded",
        "Outlook98_Running_Fails_CopyMissingFolder": "testFailedCopiesAndMoves",
        "Outlook98_Running_Fails_CopyMissingFolder_Server": "testFailedCopiesAndMoves",
        "Outlook98_Running_Fails_Copy_ThenDelete": "testFailedCopiesAndMoves",
        "Outlook98_Running_Fails_Copy_Twice": "testFailedCopiesAndMoves",
        "Outlook98_Running_Fails_MissingFolder_AndCategory": "testFailedCopiesAndMoves",
        "Outlook98_Running_Fails_MissingFolder_AndCategory_Server": "testFailedCopiesAndMoves",
        "Outlook98_Running_ActionOrder": "testCopiesOutlookReadAndExported",
        "Outlook98_Running_Fails_Forward_Mailbox": "testCopiesOutlookReadAndExported",
        "Outlook98_Running_Fails_MissingCustomAction": "testCopiesOutlookReadAndExported",
        "Outlook98_Running_Forward_DeletedContact": "testCopiesOutlookReadAndExported",
        "Outlook98_OldBugs_Custom_Export2": "testCopiesOutlookReadAndExported",
        "Outlook98_OldBugs_Custom_Export2_Lost": "testCopiesOutlookReadAndExported",
    ]

    /// A case's export, and its own copy without `#NET FOLDERS#`.
    private func pair(_ stem: String) throws -> (export: OutlookRules, own: OutlookRules) {
        var own = try OutlookRules(data: try getData(name: stem + "_Own", fileExtension: "rwz"))
        if own.rules.first?.name == "#NET FOLDERS#" {
            own.rules.removeFirst()
        }
        return (try OutlookRules(data: try getData(name: stem, fileExtension: "rwz")), own)
    }

    /// Checks that two files are the same but for the footer's Timestamp.
    private func assertSameButForTheTimestamp(_ a: OutlookRules, _ b: OutlookRules, _ stem: String) {
        let a = a.getData(), b = b.getData()
        XCTAssertEqual(a.dropLast(16), b.dropLast(16), stem)
        XCTAssertEqual(a.suffix(4), b.suffix(4), stem)
    }

    private func timestamp(_ file: OutlookRules) -> Double {
        file.getData().dropLast(4).suffix(8).withUnsafeBytes { $0.loadUnaligned(as: Double.self) }
    }

    private func elementIds(_ rule: Rule) -> [UInt32] {
        rule.elements.map { $0.identifier.rawValue }
    }

    /// In the third round too, the own copy is the export after `#NET FOLDERS#`, but for ServerRule and the Timestamp in
    /// exports made before the save, and the cases in `thirdRoundExceptions`.
    func testThirdRoundOwnCopies() throws {
        let all = try cases().filter(\.thirdRound)
        XCTAssertEqual([], Set(Self.thirdRoundExceptions.keys).subtracting(all.map(\.stem)))
        XCTAssertEqual([], Self.exportedAfterTheSave.subtracting(all.map(\.stem)))
        XCTAssertEqual([], Self.exportedWithAnEarlierTimestamp.subtracting(all.map(\.stem)))
        for c in all {
            let ownFile = try OutlookRules(data: try getData(name: c.stem + "_Own", fileExtension: "rwz"))
            if hasNetFolders(c) && c.stem != "Outlook98_Rules_Name_Reserved" {
                let netFolders = try XCTUnwrap(ownFile.rules.first, c.stem)
                XCTAssertEqual("#NET FOLDERS#", netFolders.name, c.stem)
                XCTAssertFalse(netFolders.enabled, c.stem)
                XCTAssertEqual(!Self.notUploaded.contains(c.stem), netFolders.isServerRule, c.stem)
                XCTAssertEqual([0x0190, 0x0064, 0x00E7, 0x0141], elementIds(netFolders), c.stem)
            }
            guard c.exported else {
                XCTAssertEqual(1, ownFile.rules.count, c.stem)
                continue
            }
            if Self.thirdRoundExceptions[c.stem] != nil {
                continue
            }
            var (export, own) = try pair(c.stem)
            XCTAssertEqual(export.rules.count, own.rules.count, c.stem)
            for rule in own.rules {
                // OK uploads a rule that is on, unless the server can't take it. `Forward_ServerRule0` started with a copy
                // whose forward rule had ServerRule cleared, and saved nothing. `Unavailable_Start_` cases started with
                // "First", uploaded before.
                let uploaded = hasNetFolders(c) && rule.enabled && rule.eventFlags.contains(.afterReceived)
                    && (!Self.notUploaded.contains(c.stem)
                        || c.stem.hasPrefix("Outlook98_Unavailable_Start_") && rule.name == "First")
                    && !(c.stem == "Outlook98_OldBugs_Forward_ServerRule0" && rule.name == "Forward")
                XCTAssertEqual(uploaded, rule.isServerRule, "\(c.stem): \(rule.name)")
            }
            if c.savedManually || Self.exportedAfterTheSave.contains(c.stem) || c.stem.contains("_CreateRule_")
                && c.stem != "Outlook98_Rules_CreateRule_Cancel" {
                XCTAssertEqual(export.getData(), own.getData(), c.stem)
                continue
            }
            if Self.exportedWithAnEarlierTimestamp.contains(c.stem) {
                XCTAssertLessThanOrEqual(timestamp(export), timestamp(own), c.stem)
                XCTAssertNotEqual(-109205.0, timestamp(export), c.stem)
            } else {
                XCTAssertEqual(-109205.0, timestamp(export), c.stem)
                // Import keeps the ServerRule of the file it reads, which Outlook 97's own copy has set.
                XCTAssertEqual(c.stem == "Outlook98_Files_Import_Outlook97Own",
                               export.rules.contains(where: \.isServerRule), c.stem)
            }
            for index in own.rules.indices {
                own.rules[index].isServerRule = export.rules[index].isServerRule
            }
            assertSameButForTheTimestamp(export, own, c.stem)
        }
    }

    /// OK couldn't write the own copy (a read-only file, one another program has open, or a profile section the user
    /// can't write), so it still holds the rules saved before. The export has the rules the window showed.
    func testSavesThatFailed() throws {
        for (stem, exported, kept) in [
            ("Files_Save_HeldOpen", ["Renamed"], ["First"]),
            ("Files_Save_HeldOpen_Alone", ["Renamed"], ["First"]),
            ("Files_Save_ReadOnly", ["Renamed"], ["First"]),
            ("Files_Startup_HeldOpen", ["Third"], ["Second", "First"]),
            ("Files_Startup_HeldOpen_Alone", ["Third"], ["Second", "First"]),
            ("Files_Startup_ReadOnly", ["Third", "Second", "First"], ["Second", "First"]),
            ("OldBugs_Profile_SectionReadOnly_Client", ["Third"], ["Second", "First"]),
            ("OldBugs_Profile_SectionReadOnly_Server", ["Third", "Second", "First"], ["Second", "First"]),
        ] {
            let (export, own) = try pair("Outlook98_" + stem)
            XCTAssertEqual(exported, export.rules.map(\.name), stem)
            XCTAssertEqual(kept, own.rules.map(\.name), stem)
            XCTAssertTrue(own.rules.allSatisfy { $0.enabled && $0.isServerRule }, stem)
        }
    }

    /// After a save that failed, `#NET FOLDERS#` stays at the head of Outlook 98's list, and the next Export or OK gives
    /// each rule the on/off state of the rule below it. The last rule gets Enabled `3`, which the library keeps
    /// (OutlookBugs §38).
    func testEnabledAfterAFailedSave() throws {
        func file(_ name: String) throws -> OutlookRules {
            try OutlookRules(data: try getData(name: "Outlook98_Files_Save_" + name, fileExtension: "rwz"))
        }
        // "Second", turned off, and "Renamed", turned on.
        for name in ["ReadOnly_Again", "ReadOnly_Again_Own"] {
            let rules = try file(name).rules
            XCTAssertEqual(["#NET FOLDERS#", "Second", "Renamed"], rules.map(\.name), name)
            XCTAssertEqual([0, 1, 3], rules.map(\.rawEnabled), name)
            XCTAssertTrue(rules[2].enabled, name)
        }
        // A rule turned on and seven copies of it, turned off. The own copy's `#NET FOLDERS#` is turned off as usual.
        for (name, netFolders) in [("DiskFull_Grows", 1), ("DiskFull_Grows_Own", 0)] as [(String, UInt32)] {
            let rules = try file(name).rules
            XCTAssertEqual("#NET FOLDERS#", rules[0].name, name)
            XCTAssertEqual([netFolders, 0, 0, 0, 0, 0, 0, 0, 3], rules.map(\.rawEnabled), name)
        }
    }

    /// Outlook 98 takes a user's rule named `#NET FOLDERS#` for its own: the own copy has it first, turned off, and no
    /// other rule of that name. The export has it as it was made.
    func testRuleNamedNetFolders() throws {
        let stem = "Outlook98_Rules_Name_Reserved"
        let export = try OutlookRules(data: try getData(name: stem, fileExtension: "rwz"))
        let own = try OutlookRules(data: try getData(name: stem + "_Own", fileExtension: "rwz"))
        for (file, enabled) in [(export, true), (own, false)] {
            XCTAssertEqual(["#NET FOLDERS#"], file.rules.map(\.name))
            XCTAssertEqual([0x0190, 0x0064, 0x00C8, 0x012D], elementIds(file.rules[0]))
            XCTAssertEqual(enabled, file.rules[0].enabled)
        }
    }

    /// Outlook 98 keeps the first 256 characters of a rule's name, and a string that long has the long length prefix.
    func testLongName() throws {
        let (export, own) = try pair("Outlook98_Rules_Name_300")
        XCTAssertEqual([String(repeating: "N", count: 256)], export.rules.map(\.name))
        XCTAssertEqual([String(repeating: "N", count: 256)], own.rules.map(\.name))
        XCTAssertNotNil(export.getData().range(of: Data([0xFF, 0x00, 0x01, 0x4E])))
    }

    /// Import Rules reads as many rules as the file counts, so with a count one too many it reads the last from the
    /// footer: a rule with no name, event or elements, turned off.
    func testImportWithACountOneTooMany() throws {
        var (export, own) = try pair("Outlook98_Files_Import_CountOver")
        for file in [export, own] {
            XCTAssertEqual(["Second", "First", "Second", "First", ""], file.rules.map(\.name))
            XCTAssertFalse(file.rules[4].enabled)
            XCTAssertEqual([], file.rules[4].eventFlags)
            XCTAssertEqual([], file.rules[4].conditions + file.rules[4].actions + file.rules[4].exceptions)
        }
        // OK uploads the four others. The fifth has no event, so its ServerRule is cleared.
        XCTAssertEqual([false, false, false, false, true], export.rules.map(\.isServerRule))
        XCTAssertEqual([true, true, true, true, false], own.rules.map(\.isServerRule))
        for index in own.rules.indices {
            own.rules[index].isServerRule = false
            export.rules[index].isServerRule = false
        }
        assertSameButForTheTimestamp(export, own, "Outlook98_Files_Import_CountOver")
    }

    /// Rules OK couldn't upload:
    /// * One with only the hidden action `0x0140` is turned off in the own copy, and ServerRule stays clear.
    /// * With the server down, or no Exchange mailbox in the profile, OK leaves ServerRule clear and sets
    ///   ServerRulesOutOfDate (`testHeaderValues`). The export of the two `Unavailable` cases was made once the window
    ///   had opened again with the server back, which uploaded the rules.
    func testRulesThatWerentUploaded() throws {
        var (export, own) = try pair("Outlook98_Loaded_Import_Hidden")
        XCTAssertEqual([[0xC8, 0x012D], [0xE7, 0x012D], [0xE9, 0x012D], [0xC8, 0x0140], [0xC8, 0x0141], [0xC8, 0x0143]],
                       own.rules.map { Array(elementIds($0).dropFirst(2)) })
        XCTAssertTrue(export.rules.allSatisfy(\.enabled))
        XCTAssertEqual([true, true, true, false, true, true], own.rules.map(\.enabled))
        XCTAssertEqual([true, true, true, false, true, true], own.rules.map(\.isServerRule))
        for index in own.rules.indices {
            own.rules[index].isServerRule = false
        }
        own.rules[3].enabled = true
        assertSameButForTheTimestamp(export, own, "Outlook98_Loaded_Import_Hidden")

        for (stem, uploadedLater) in [("Outlook98_Unavailable_OK", true), ("Outlook98_Unavailable_Open_Window", true),
                                      ("Outlook98_OldBugs_Profile_Japanese", false)] {
            (export, own) = try pair(stem)
            XCTAssertEqual([uploadedLater], export.rules.map(\.isServerRule), stem)
            XCTAssertEqual([false], own.rules.map(\.isServerRule), stem)
            own.rules[0].isServerRule = uploadedLater
            own.serverRulesOutOfDate = false
            assertSameButForTheTimestamp(export, own, stem)
        }
    }

    /// A rule whose folder had been deleted, run on Budget mail. The own copy, written before, has the rule as it was
    /// made. The export has it turned off, with RunError `1` and the folder unset, whichever action failed, whether
    /// Outlook or the server ran it, and also when a later action of the rule succeeded.
    func testFailedCopiesAndMoves() throws {
        for (stem, action) in [
            ("CopyMissingFolder", 0x0139), ("CopyMissingFolder_Server", 0x0139), ("Copy_ThenDelete", 0x0139),
            ("Copy_Twice", 0x0139), ("MissingFolder_AndCategory", 0x012C), ("MissingFolder_AndCategory_Server", 0x012C),
        ] as [(String, UInt32)] {
            var (export, own) = try pair("Outlook98_Running_Fails_" + stem)
            XCTAssertEqual([true], own.rules.map(\.enabled), stem)
            XCTAssertEqual([0], own.rules.map(\.runError), stem)
            XCTAssertEqual([false], export.rules.map(\.enabled), stem)
            XCTAssertEqual([1], export.rules.map(\.runError), stem)
            let index = try XCTUnwrap(export.rules[0].elements.firstIndex { $0.identifier.rawValue == action }, stem)
            let folder = try XCTUnwrap(export.rules[0].elements[index].parameter as? FolderParameter, stem)
            XCTAssertEqual("", folder.folderName, stem)
            XCTAssertEqual([], folder.folderEntryIdBytes, stem)
            XCTAssertEqual([], folder.storeEntryIdBytes, stem)
            export.rules[0].enabled = true
            export.rules[0].runError = 0
            export.rules[0].elements[index] = own.rules[0].elements[index]
            XCTAssertEqual(own.getData(), export.getData(), stem)
        }
        // A missing sound or custom action DLL, and a forward to an address that is gone, aren't failures.
        for stem in ["MissingSound", "MissingSound_Server", "MissingCustomAction", "MissingCustomAction_Server",
                     "Forward_Mailbox"] {
            let export = try pair("Outlook98_Running_Fails_" + stem).export
            XCTAssertEqual([true], export.rules.map(\.enabled), stem)
            XCTAssertEqual([0], export.rules.map(\.runError), stem)
        }
    }

    /// What Outlook 98 changes in rules it read, or ran, and didn't save again:
    /// * `ActionOrder`'s copy has the copy action before the category, and the export the other way round, the order of
    ///   Outlook 98's own rules.
    /// * A custom action's Location loses what follows the DLL's path (OutlookBugs §9).
    /// * A forward changes the recipient, as in `testSecondRoundExceptions`.
    /// * The export of a session started from a copy saved with Manually has ServerRulesOutOfDate `0`.
    func testCopiesOutlookReadAndExported() throws {
        var (export, own) = try pair("Outlook98_Running_ActionOrder")
        XCTAssertEqual([0x0190, 0x0064, 0x00CD, 0x0139, 0x0133], elementIds(own.rules[0]))
        XCTAssertEqual([0x0190, 0x0064, 0x00CD, 0x0133, 0x0139], elementIds(export.rules[0]))
        own.rules[0].elements.swapAt(3, 4)
        own.serverRulesOutOfDate = false
        XCTAssertEqual(export, own)

        for (stem, location) in [("Custom_Export2", ";2"), ("Custom_Export2_Lost", "\u{0}2")] {
            (export, own) = try pair("Outlook98_OldBugs_" + stem)
            let dll = "4.0;C:\\WINDOWS\\SYSTEM32\\AdContac.DLL"
            let read = try XCTUnwrap(own.rules[0].elements.last?.parameter as? CustomActionParameter)
            let written = try XCTUnwrap(export.rules[0].elements.last?.parameter as? CustomActionParameter)
            XCTAssertEqual(dll + location, read.location, stem)
            XCTAssertEqual(dll, written.location, stem)
        }

        for stem in ["Outlook98_Running_Fails_Forward_Mailbox", "Outlook98_Running_Forward_DeletedContact",
                     "Outlook98_Running_Fails_MissingCustomAction"] {
            (export, own) = try pair(stem)
            own.serverRulesOutOfDate = stem == "Outlook98_Running_Forward_DeletedContact"
            if !stem.hasSuffix("CustomAction") {
                let read = try XCTUnwrap(own.rules[0].elements.last?.parameter as? AddressParameter)
                let written = try XCTUnwrap(export.rules[0].elements.last?.parameter as? AddressParameter)
                XCTAssertEqual(read.recipients.map(\.displayName), written.recipients.map(\.displayName), stem)
                XCTAssertEqual(0x300B, written.lists[0].propertyValues.first?.id, stem)
                export.rules[0].elements[3] = own.rules[0].elements[3]
            }
            XCTAssertEqual(export.getData(), own.getData(), stem)
        }
    }

    /// The files the third round damaged, or that a failed save left (`Damaged`). `Files_Import_` files were given to
    /// Import Rules, and `Files_Startup_` files to Outlook 98 as its own copy. Outlook 98 also imports a file whose
    /// footer is missing or cut, or whose count of rules is wrong (Storage §4), which the library refuses, because the
    /// rules it would give aren't the ones the file was written with. The library reads version 970813, which Outlook
    /// 98 refuses, as the 970812 layout.
    func testDamagedFiles() throws {
        let damage = ["CountOver", "CountUnder", "CutFooter", "CutHeader", "CutLast4", "CutName", "CutNoRules", "CutRule",
                      "Empty", "Stamp0", "Stamp1000000", "Stamp960705", "Stamp970102", "Text"]
        var refused = damage.flatMap { ["Outlook98_Files_Import_\($0)", "Outlook98_Files_Startup_\($0)"] }
        // Cut short on a full disk, and in the rule whose address MAPI refuses.
        refused += ["Outlook98_Files_Save_DiskFull_Grows", "Outlook98_OldBugs_Import_RefusedType_Save"]
        XCTAssertEqual(30, refused.count)
        for stem in refused {
            let data = try getData(name: stem + "_Damaged", fileExtension: "rwz")
            XCTAssertThrowsError(try OutlookRules(data: data), stem)
        }
        for stem in ["Stamp970813", "Trailing"].flatMap({ ["Import_\($0)", "Startup_\($0)"] }) {
            let data = try getData(name: "Outlook98_Files_\(stem)_Damaged", fileExtension: "rwz")
            let file = try OutlookRules(data: data)
            XCTAssertEqual(stem.hasSuffix("970813") ? 970813 : 970812, file.header.versionStamp, stem)
            XCTAssertEqual((stem.hasPrefix("Startup") ? ["#NET FOLDERS#"] : []) + ["Second", "First"],
                           file.rules.map(\.name), stem)
            XCTAssertEqual(data, file.getData(), stem)
        }
        XCTAssertEqual(3950, try getData(name: "Outlook98_Files_Save_DiskFull_Grows_Damaged", fileExtension: "rwz").count)
        XCTAssertEqual(395, try getData(name: "Outlook98_OldBugs_Import_RefusedType_Save_Damaged", fileExtension: "rwz").count)
    }

    // MARK: - The fourth round

    /// The fourth-round cases Outlook read the server's rules back in, whose Timestamp the export has, with ServerRule
    /// clear in every rule. The save after that gave the own copy a later one.
    private static let exportedAfterReadingBack: Set<String> = [
        "Outlook98_KeptRows_DropsRows_ReadBack_Upload",
        "Outlook98_KeptRows_KeepsRows_ReadBack_Upload",
    ]

    /// In the fourth round too, the own copy is the export after `#NET FOLDERS#`. An export made before the save has
    /// ServerRule clear and no Timestamp. In JunkFilter and SizeBounds every export came after it, and the two are the
    /// same byte for byte, but for `JunkFilter_Copy` and `JunkFilter_Toggle`, whose rules turned off since the upload
    /// have ServerRule still set in the export, and `JunkFilter_Folder_Named` (`testFolderNamedByTheUser`).
    func testFourthRoundOwnCopies() throws {
        for c in try cases() where c.fourthRound {
            let ownFile = try OutlookRules(data: try getData(name: c.stem + "_Own", fileExtension: "rwz"))
            XCTAssertEqual(hasNetFolders(c), ownFile.rules.first?.name == "#NET FOLDERS#", c.stem)
            guard c.exported else {
                XCTAssertEqual(["#NET FOLDERS#"], ownFile.rules.map(\.name), c.stem)
                XCTAssertTrue(ownFile.rules[0].isServerRule, c.stem)
                continue
            }
            var (export, own) = try pair(c.stem)
            XCTAssertEqual(export.rules.map(\.name), own.rules.map(\.name), c.stem)
            for rule in own.rules {
                XCTAssertEqual(hasNetFolders(c) && rule.enabled, rule.isServerRule, "\(c.stem): \(rule.name)")
            }
            switch c.stem {
            case "Outlook98_JunkFilter_Folder_Named":
                continue
            case "Outlook98_JunkFilter_Copy", "Outlook98_JunkFilter_Toggle":
                XCTAssertTrue(export.rules.allSatisfy(\.isServerRule), c.stem)
                XCTAssertEqual(timestamp(export), timestamp(own), c.stem)
            case _ where Self.exportedAfterReadingBack.contains(c.stem):
                XCTAssertFalse(export.rules.contains(where: \.isServerRule), c.stem)
                XCTAssertNotEqual(-109205.0, timestamp(export), c.stem)
                XCTAssertLessThan(timestamp(export), timestamp(own), c.stem)
            case _ where timestamp(export) == -109205.0:
                XCTAssertFalse(["JunkFilter", "SizeBounds"].contains(c.section), c.stem)
                XCTAssertFalse(export.rules.contains(where: \.isServerRule), c.stem)
            default:
                XCTAssertEqual(export.getData(), own.getData(), c.stem)
                continue
            }
            for index in own.rules.indices {
                own.rules[index].isServerRule = export.rules[index].isServerRule
            }
            assertSameButForTheTimestamp(export, own, c.stem)
        }
    }

    /// Turning the junk filter on makes "Exception List", and with "move" a rule for each kind of mail above it, the
    /// newest first. Turning it off keeps the rules, turned off (Storage §2.3).
    func testJunkFilterRules() throws {
        let exception: [UInt32] = [0x00E9, 0x0143], junk: [UInt32] = [0x00EB, 0x012C], adult: [UInt32] = [0x00EC, 0x012C]
        for (stem, enabled, elements) in [
            ("On_Color", [true], [exception]),
            ("Adult_On_Color", [true], [exception]),
            ("On_Move", [true, true], [junk, exception]),
            ("Adult_On_Move", [true, true], [adult, exception]),
            ("Both_On_Move", [true, true, true], [adult, junk, exception]),
            ("Off", [false, false], [junk, exception]),
            ("On_Again", [true, true], [junk, exception]),
            ("One_Off", [true, false, true], [adult, junk, exception]),
            ("Folder_Cancel", [false], [exception]),
        ] as [(String, [Bool], [[UInt32]])] {
            let (export, own) = try pair("Outlook98_JunkFilter_" + stem)
            for file in [export, own] {
                XCTAssertEqual(enabled, file.rules.map(\.enabled), stem)
                XCTAssertEqual(elements, file.rules.map { elementIds($0).filter { $0 != 0x0064 && $0 != 0x0190 } }, stem)
            }
        }
    }

    /// "move" with a new folder the user named "Spam": the own copy, saved when the feature was turned on, calls the
    /// folder "Junk E-mail", and the export made later has its real name. Both have the same entry IDs.
    func testFolderNamedByTheUser() throws {
        var (export, own) = try pair("Outlook98_JunkFilter_Folder_Named")
        func folder(_ file: OutlookRules, _ rule: Int) throws -> FolderParameter {
            try XCTUnwrap(file.rules[rule].elements.last?.parameter as? FolderParameter)
        }
        XCTAssertEqual(["Junk E-mail", "Spam"], try [0, 1].map { try folder(export, $0).folderName })
        XCTAssertEqual(["Junk E-mail", "Junk E-mail"], try [0, 1].map { try folder(own, $0).folderName })
        XCTAssertEqual(try folder(export, 1).folderEntryIdBytes, try folder(own, 1).folderEntryIdBytes)
        XCTAssertNotEqual(try folder(own, 0).folderEntryIdBytes, try folder(own, 1).folderEntryIdBytes)
        let last = own.rules[1].elements.count - 1
        own.rules[1].elements[last] = export.rules[1].elements[last]
        XCTAssertEqual(export.getData(), own.getData())
    }
}
