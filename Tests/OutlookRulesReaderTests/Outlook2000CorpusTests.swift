//
//  Outlook2000CorpusTests.swift
//
//
//  Created by Hugh Bellamy on 22/12/2026.
//

import Foundation
import XCTest
@testable import OutlookRulesReader

/// The Outlook 2000 corpus: rules files made by Outlook 2000's own Rules Wizard, run in the emulator harness
/// (`Resources/Outlook2000Corpus/Outlook2000Corpus.md` lists the cases). Each case has the export (`.rwz`), made before
/// OK, and Outlook 2000's own copy (`_Own.rwz`), which OK wrote. `Outlook2000Corpus.json` says what was typed into the
/// wizard for each; its rules are the export's, and its `ownRules` the own copy's when they differ. A case that left no
/// rules has only an own copy, because Outlook 2000 refuses to export none. The own copy holds the same rules after a
/// rule of Outlook's own, `#NET FOLDERS#` (Storage §5), unless "Update Exchange server" was Manually.
///
/// The second round's cases ran the rules on mail. The files of most of them are still the ones made before the mail,
/// because Office's licence verification ended Outlook before it could save them again.
final class Outlook2000CorpusTests: XCTestCase {
    private struct Case {
        let stem: String
        let covers: String
        let rules: [[String: Any]]
        let ownRules: [[String: Any]]
        let exported: Bool

        var files: [String] {
            (exported ? [stem] : []) + [stem + "_Own"]
        }

        /// A case that ran its rules on mail or started Outlook again.
        var secondRound: Bool {
            stem.contains("_Run_") || stem.contains("_Error_") || stem.contains("_Server_")
                || stem.hasPrefix("Outlook2000_Versions_Own_")
        }

        /// The rules were saved with "Update Exchange server" set to Manually, so OK uploaded only `#NET FOLDERS#`.
        var savedManually: Bool {
            covers.hasPrefix("Personal Folders the default store, Update server Manually")
                || stem == "Outlook2000_Server_Update_Manually"
        }
    }

    private static let outlook98: UInt32 = 970812
    private static let outlook2000: UInt32 = 980413

    /// The version stamps of the export and of the own copy, for the cases where either isn't 970812 (Rules §9.5).
    private static let stamps: [String: (export: UInt32?, own: UInt32)] = {
        var stamps: [String: (export: UInt32?, own: UInt32)] = [
            // An import keeps the file's stamp aside, and OK makes it the save version.
            "Outlook2000_Versions_Import_2000_Yes": (outlook98, outlook2000),
            "Outlook2000_Versions_Import_Stamp980412": (outlook98, 980412),
            "Outlook2000_Versions_Import_Stamp980413": (outlook98, outlook2000),
            "Outlook2000_Versions_Import_Stamp980414": (outlook98, 980414),
            "Outlook2000_Versions_Import_0x00EE": (nil, outlook2000),
            "Outlook2000_Versions_Import_0x0214": (nil, outlook2000),
        ]
        for name in ["Actions_0x0144", "Actions_0x0147", "Actions_0x0148", "Actions_0x0149", "Actions_0x014A",
                     "Versions_Export_For98", "Versions_Export_For98_None", "Versions_Import_98_After_2000",
                     "Versions_Kept_After_Delete", "Versions_Repeated_0x00EB", "Versions_Repeated_0x00EC",
                     "Versions_Words_0x00CD", "Versions_Words_0x00CE", "Versions_Words_0x00CF",
                     "Versions_Words_0x01F9", "Versions_Words_0x01FA", "Versions_Words_0x01FB",
                     "Actions_Run_0x0144", "Actions_Run_0x0144_Server", "Actions_Run_0x0146_Server",
                     "Actions_Run_0x0147", "Actions_Run_0x0147_Server", "Actions_Run_0x0148",
                     "Actions_Run_0x0148_Server", "Actions_Run_0x0149", "Actions_Run_0x0149_Server",
                     "Actions_Run_0x014A", "Actions_Run_0x014A_Server", "Conditions_Run_Words_0x00CD",
                     "Conditions_Run_Words_0x00CD_Server", "Conditions_Run_Words_0x00CF",
                     "Conditions_Run_Words_0x00CF_Server", "Exceptions_Run_Words_0x01F9",
                     "Exceptions_Run_Words_0x01F9_Server", "RulesInError_Error_Several",
                     "RulesInError_Error_Several_Server"] {
            stamps["Outlook2000_" + name] = (outlook2000, outlook2000)
        }
        // Outlook's own file with another stamp, read as it starts: both files keep the stamp.
        for stamp: UInt32 in [980412, 980414] {
            stamps["Outlook2000_Versions_Own_Stamp\(stamp)"] = (stamp, stamp)
        }
        return stamps
    }()

    private func cases() throws -> [Case] {
        let data = try getData(name: "Outlook2000Corpus", fileExtension: "json")
        let manifest = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: [String: Any]])
        return manifest.keys.sorted().map { stem in
            let entry = manifest[stem]!
            let rules = entry["rules"] as? [[String: Any]] ?? []
            return Case(stem: stem, covers: entry["covers"] as? String ?? "", rules: rules, ownRules: entry["ownRules"] as? [[String: Any]] ?? rules,
                        exported: !(entry["messages"] as? [String] ?? [])
                            .contains("There are no rules defined for export."))
        }
    }

    private func rules(_ name: String) throws -> OutlookRules {
        try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
    }

    /// Every file has the stamp Outlook 2000 chose for it, and is written back byte for byte.
    func testEveryFileRoundTrips() throws {
        let all = try cases()
        XCTAssertEqual(342, all.count)
        XCTAssertEqual(680, all.flatMap(\.files).count)
        for c in all {
            let stamps = Self.stamps[c.stem] ?? (Self.outlook98, Self.outlook98)
            for name in c.files {
                let data = try getData(name: name, fileExtension: "rwz")
                let file = try OutlookRules(data: data)
                XCTAssertEqual(name.hasSuffix("_Own") ? stamps.own : stamps.export, file.header.versionStamp, name)
                XCTAssertEqual(data, file.getData(), name)
            }
        }
    }

    /// The library reads what was typed into Outlook 2000's wizard: each rule's name, whether it is on, its event, its
    /// elements and their values. The Date Received dialog stores After at 23:59 of the day chosen, as Outlook 98's
    /// does (TimeParameter); a date imported from Outlook 97 keeps Outlook 97's midnight.
    func testFilesHoldWhatWasTyped() throws {
        for c in try cases() {
            let stored: (UInt32, String, Any) -> Any = { id, field, value in
                guard (id == 0x00E1 || id == 0x020D) && field == "after"
                        && c.stem != "Outlook2000_Options_Import_Outlook97",
                      let day = (value as? NSNumber)?.doubleValue else {
                    return value
                }
                return day + 1439.0 / 1440.0
            }
            for name in c.files {
                var file = try rules(name)
                if name.hasSuffix("_Own") && !c.savedManually {
                    XCTAssertEqual("#NET FOLDERS#", file.rules.first?.name, name)
                    file.rules.removeFirst()
                }
                let expected = name.hasSuffix("_Own") ? c.ownRules : c.rules
                XCTAssertEqual(expected.count, file.rules.count, name)
                for (rule, expected) in zip(file.rules, expected) {
                    CorpusManifest.check(rule, expected, in: name, stored: stored)
                }
            }
        }
    }

    /// Outlook 2000's own copy starts with `#NET FOLDERS#`, turned off, for received messages, with `0x00E7` and
    /// `0x0141` and no values, and Export Rules leaves it out. Every rule for received messages has ServerRule set,
    /// `#NET FOLDERS#` included, and rules for sent messages don't. When the export has the own copy's stamp, the rest of
    /// the own copy is the export byte for byte, except for ServerRule and the footer's Timestamp.
    func testNetFoldersRule() throws {
        for c in try cases() where !c.savedManually {
            var own = try rules(c.stem + "_Own")
            let netFolders = try XCTUnwrap(own.rules.first, c.stem)
            XCTAssertEqual("#NET FOLDERS#", netFolders.name, c.stem)
            XCTAssertFalse(netFolders.enabled, c.stem)
            XCTAssertEqual(RuleEventFlags(rawValue: 1), netFolders.eventFlags, c.stem)
            XCTAssertEqual([0x0190, 0x0064, 0x00E7, 0x0141], netFolders.elements.map { $0.identifier.rawValue }, c.stem)
            XCTAssertTrue(netFolders.elements.suffix(2).allSatisfy { $0.parameters.isEmpty }, c.stem)
            for rule in own.rules {
                XCTAssertEqual(rule.eventFlags.contains(.afterReceived), rule.isServerRule, "\(c.stem): \(rule.name)")
            }
            guard c.exported else {
                continue
            }
            let exportData = try getData(name: c.stem, fileExtension: "rwz")
            let export = try OutlookRules(data: exportData)
            XCTAssertFalse(export.rules.contains { $0.name == "#NET FOLDERS#" }, c.stem)
            guard export.header.versionStamp == own.header.versionStamp,
                  !Self.differFromTheExport.contains(c.stem) else {
                continue
            }
            own.rules.removeFirst()
            XCTAssertEqual(export.rules.count, own.rules.count, c.stem)
            for index in own.rules.indices {
                own.rules[index].isServerRule = export.rules[index].isServerRule
            }
            // The footer ends with the Timestamp (12 bytes) and Unknown (4 bytes).
            let ownData = own.getData()
            XCTAssertEqual(exportData.dropLast(16), ownData.dropLast(16), c.stem)
            XCTAssertEqual(exportData.suffix(4), ownData.suffix(4), c.stem)
        }
    }

    /// The cases whose export differs from the own copy in more than ServerRule and the Timestamp, each checked by
    /// `testExportsMadeAfterAChange`.
    private static let differFromTheExport: Set<String> = [
        "Outlook2000_Server_Update_Now",
        "Outlook2000_Server_Update_BackToAutomatically",
        "Outlook2000_SentRules_Run_0x013C_Sent",
    ]

    /// Exports made after the "Update Exchange server" setting was changed hold the setting as the Options dialog had it,
    /// and the own copy as OK left it. An export made after a Cc rule ran holds the recipient as adding it to the
    /// message left it, with PR_RECIPIENT_TYPE (0x0C15) MAPI_CC.
    func testExportsMadeAfterAChange() throws {
        for (stem, mode, uploaded) in [("Outlook2000_Server_Update_Now", ServerUpdateMode.manually, true),
                                       ("Outlook2000_Server_Update_BackToAutomatically", .automatically, false)] {
            let export = try rules(stem), own = try rules(stem + "_Own")
            XCTAssertTrue(export.serverRulesOutOfDate, stem)
            XCTAssertEqual(mode, export.serverUpdateMode, stem)
            XCTAssertEqual([uploaded], export.rules.map(\.isServerRule), stem)
            XCTAssertFalse(own.serverRulesOutOfDate, stem)
            XCTAssertEqual(.automatically, own.serverUpdateMode, stem)
            XCTAssertEqual([true, true], own.rules.map(\.isServerRule), stem)
        }
        let stem = "Outlook2000_SentRules_Run_0x013C_Sent"
        let own = try rules(stem + "_Own"), export = try rules(stem)
        let ownCc = try XCTUnwrap(own.rules[1].elements[3].parameter as? AddressParameter)
        let exportCc = try XCTUnwrap(export.rules[0].elements[3].parameter as? AddressParameter)
        XCTAssertEqual(1, ownCc.values[0][0x0C15] as? UInt32)
        XCTAssertEqual(2, exportCc.values[0][0x0C15] as? UInt32)
        XCTAssertTrue(exportCc.isCc)
    }

    /// The files of Outlook 2000 started again, with their footers' Timestamps (-109205 is a file never saved). The export
    /// has the Timestamp Outlook read as it started. With the same rules on the server nothing changes. After the
    /// start-up conflict dialog, Client keeps the local rule and saves it as never saved, and Server takes the server's
    /// rule and a new Timestamp.
    func testStartedAgain() throws {
        let neverSaved = -109205.0, firstSession = 35065.0, nextDay = 35066.0
        let expected: [(name: String, rule: String, export: Double, own: Double)] = [
            ("Update_Automatically", "To Projects", neverSaved, firstSession),
            ("Start_ReadBack", "To Projects", firstSession, firstSession),
            ("Start_Conflict_Client", "To Projects", firstSession, neverSaved),
            ("Start_After_Client", "To Projects", neverSaved, neverSaved),
            ("Start_Conflict_Server", "Copy to Projects", firstSession, nextDay),
            ("Start_After_Server", "Copy to Projects", nextDay, nextDay),
        ]
        for (name, rule, exportTime, ownTime) in expected {
            let stem = "Outlook2000_Server_" + name
            let export = try rules(stem), own = try rules(stem + "_Own")
            XCTAssertEqual([rule], export.rules.map(\.name), stem)
            XCTAssertEqual([name != "Update_Automatically"], export.rules.map(\.isServerRule), stem)
            XCTAssertEqual(["#NET FOLDERS#", rule], own.rules.map(\.name), stem)
            XCTAssertEqual([true, true], own.rules.map(\.isServerRule), stem)
            for (file, time) in [(stem, exportTime), (stem + "_Own", ownTime)] {
                let data = try getData(name: file, fileExtension: "rwz")
                XCTAssertEqual(time, data.dropLast(4).suffix(8).withUnsafeBytes { $0.loadUnaligned(as: Double.self) },
                               file)
            }
        }
    }

    /// With "Update Exchange server" set to Manually, the own copy has no `#NET FOLDERS#` rule and no rule has ServerRule
    /// set. Its header says that the server's rules are out of date.
    func testSavedManually() throws {
        let manual = try cases().filter(\.savedManually)
        XCTAssertEqual(82, manual.count)
        for c in manual {
            let own = try rules(c.stem + "_Own"), export = try rules(c.stem)
            XCTAssertFalse(own.rules.contains { $0.name == "#NET FOLDERS#" }, c.stem)
            XCTAssertFalse(own.rules.contains(where: \.isServerRule), c.stem)
            XCTAssertEqual(export.rules.count, own.rules.count, c.stem)
            XCTAssertTrue(own.serverRulesOutOfDate, c.stem)
            XCTAssertEqual(.manually, own.serverUpdateMode, c.stem)
        }
    }

    /// "Outlook 98 Compatible Rules Wizard rules" are stamped 970812, without the rules Outlook 98 can't hold and with one
    /// word for each condition (Rules §9.5).
    func testExportForOutlook98() throws {
        for (stem, names) in [("Outlook2000_Versions_Export_For98", ["Two words", "Plain"]),
                              ("Outlook2000_Versions_Export_For98_None", [])] {
            let data = try getData(name: stem + "_File98", fileExtension: "rwz")
            let file = try OutlookRules(data: data)
            XCTAssertEqual(data, file.getData(), stem)
            XCTAssertEqual(Self.outlook98, file.header.versionStamp, stem)
            XCTAssertEqual(names, file.rules.map(\.name), stem)
            XCTAssertEqual(try rules(stem).rules.count, names.count + 1, stem)
        }
        let words = try rules("Outlook2000_Versions_Export_For98_File98").rules[0].elements[2]
        XCTAssertEqual(0x00CD, words.identifier.rawValue)
        XCTAssertEqual(["alpha"], words.parameters.map { ($0 as? WordParameter)?.value })
    }

    /// The six word elements that take several words in Outlook 2000's wizard hold one parameter for each word.
    func testSeveralWords() throws {
        for id: UInt32 in [0x00CD, 0x00CE, 0x00CF, 0x01F9, 0x01FA, 0x01FB] {
            let name = String(format: "Outlook2000_Versions_Words_0x%04X", id)
            for name in [name, name + "_Own"] {
                let rule = try XCTUnwrap(try rules(name).rules.last, name)
                let element = try XCTUnwrap(rule.elements.first { $0.identifier.rawValue == id }, name)
                XCTAssertEqual(["alpha", "beta"], element.parameters.map { ($0 as? WordParameter)?.value }, name)
            }
        }
    }

    /// Outlook 2000 adds the list's name to a junk-mail condition again each time it lists the element (Outlook bugs
    /// §39). A file stamped 980413 holds every copy, and one stamped 970812 only the first.
    func testRepeatedJunkList() throws {
        for (id, list) in [(0x00EB as UInt32, "Junk Senders"), (0x00EC, "Adult Content Senders")] {
            for (stem, count) in [("Conditions_0x%04X", 1), ("Versions_Repeated_0x%04X", 11)] {
                let name = "Outlook2000_" + String(format: stem, id)
                for name in [name, name + "_Own"] {
                    let rule = try XCTUnwrap(try rules(name).rules.last, name)
                    let element = try XCTUnwrap(rule.elements.first { $0.identifier.rawValue == id }, name)
                    XCTAssertEqual(Array(repeating: list, count: count),
                                   element.parameters.map { ($0 as? SendersListParameter)?.name }, name)
                }
            }
        }
    }

    /// Below stamp 980413, Outlook 2000 writes what Outlook 98 does. Of the first-round cases both corpora have, 194 files are the
    /// same byte for byte, but for the footer's Timestamp. The other 28 hold a value of their own mailbox or machine:
    /// a contact's entry ID, a named property's ID or a template's path.
    func testSameFilesAsOutlook98() throws {
        let json = try getData(name: "Outlook98Corpus", fileExtension: "json")
        let outlook98 = try XCTUnwrap(JSONSerialization.jsonObject(with: json) as? [String: Any])
        var same = 0
        var different: Set<String> = []
        for c in try cases() {
            let old = c.stem.replacingOccurrences(of: "Outlook2000_", with: "Outlook98_")
            guard !c.secondRound, outlook98[old] != nil else {
                continue
            }
            for suffix in ["", "_Own"] {
                let oldData = try getData(name: old + suffix, fileExtension: "rwz")
                let data = try getData(name: c.stem + suffix, fileExtension: "rwz")
                XCTAssertEqual(oldData.count, data.count, c.stem + suffix)
                // The footer ends with the Timestamp (12 bytes) and Unknown (4 bytes).
                if oldData.dropLast(16) == data.dropLast(16) && oldData.suffix(4) == data.suffix(4) {
                    same += 1
                } else {
                    different.insert(String(c.stem.dropFirst("Outlook2000_".count)))
                }
            }
        }
        XCTAssertEqual(194, same)
        XCTAssertEqual(["Actions_0x012E", "Actions_0x012F", "Actions_0x013C_Sent", "Conditions_0x00CB",
                        "Conditions_0x00CC", "Conditions_0x00CC_Sent", "Conditions_0x00DF", "Conditions_0x00DF_Sent",
                        "Exceptions_0x01F7", "Exceptions_0x01F8", "Exceptions_0x01F8_Sent", "Exceptions_0x020B",
                        "Exceptions_0x020B_Sent", "Options_Import_Outlook97"], different)
    }
}
