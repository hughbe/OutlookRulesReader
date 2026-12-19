//
//  Outlook97CorpusTests.swift
//
//
//  Created by Hugh Bellamy on 13/12/2026.
//

import Foundation
import XCTest
@testable import OutlookRulesReader

/// The Outlook 97 corpus: rules files made by Outlook 97's own Rules Wizard, run in the emulator harness, one case for
/// each thing it can write (`Resources/Outlook97Corpus/Outlook97Corpus.md` lists them). Each case has Outlook 97's
/// export (`.rwz`) and its own copy (`_Own.rwz`). A case with no rules has only its own copy: Outlook 97 refuses to
/// export none. `Outlook97Corpus.json` says what was typed into the wizard for each. A save that failed on a full
/// disk leaves an own copy of 0 bytes, which can't be read.
final class Outlook97CorpusTests: XCTestCase {
    private struct Case {
        let stem: String
        let rules: [[String: Any]]
        /// The rules Outlook's own copy holds, when they differ from the export's: a copy Outlook couldn't write, or
        /// one it didn't write again after the window changed the rules.
        let ownRules: [[String: Any]]?
        let ownHeader: [String: Any]?
        let exported: Bool
        /// Outlook's own description of each rule, line by line, as its Rules Wizard window drew it.
        let descriptions: [[String]]

        /// The case's files: its export, if Outlook made one, and its own copy, with the format each is in.
        var files: [(name: String, version: OutlookRulesVersion)] {
            (exported ? [(stem, .outlook97)] : []) + [(stem + "_Own", .outlook97Profile)]
        }
    }

    private func cases() throws -> [Case] {
        let data = try getData(name: "Outlook97Corpus", fileExtension: "json")
        let manifest = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [String: [String: Any]])
        return manifest.keys.sorted().map { stem in
            let entry = manifest[stem]!
            let messages = entry["messages"] as? [String] ?? []
            return Case(stem: stem, rules: entry["rules"] as? [[String: Any]] ?? [],
                        ownRules: entry["ownRules"] as? [[String: Any]],
                        ownHeader: entry["ownHeader"] as? [String: Any],
                        exported: !messages.contains("There are no rules defined for export."),
                        descriptions: entry["descriptions"] as? [[String]] ?? [])
        }
    }

    /// Every file is read as Outlook 97's format and written back byte for byte.
    func testEveryFileRoundTrips() throws {
        let all = try cases()
        XCTAssertEqual(871, all.count)
        XCTAssertEqual(1730, all.flatMap(\.files).count)
        for c in all {
            for (name, version) in c.files {
                let data = try getData(name: name, fileExtension: "rwz")
                guard !data.isEmpty else {
                    XCTAssertThrowsError(try OutlookRules(data: data), name)
                    XCTAssertEqual(0, c.ownRules?.count, name)
                    continue
                }
                let file = try OutlookRules(data: data)
                XCTAssertEqual(version, file.header.version, name)
                XCTAssertEqual(data, file.getData(), name)
            }
        }
    }

    /// The library reads what was typed into Outlook 97's wizard: each rule's name, whether it is on, its event,
    /// its elements and their values.
    func testFilesHoldWhatWasTyped() throws {
        for c in try cases() {
            for (name, _) in c.files {
                let data = try getData(name: name, fileExtension: "rwz")
                guard !data.isEmpty else {
                    continue
                }
                let file = try OutlookRules(data: data)
                let rules = name.hasSuffix("_Own") ? c.ownRules ?? c.rules : c.rules
                XCTAssertEqual(rules.count, file.rules.count, name)
                for (rule, expected) in zip(file.rules, rules) {
                    CorpusManifest.check(rule, expected, in: name)
                }
            }
        }
    }

    /// Each rule's text is what Outlook 97's Rules Wizard window showed for it, line by line. The window indents its
    /// lines, which the text doesn't.
    func testTextIsOutlooksDescription() throws {
        for c in try cases() {
            // The window describes the rules it shows, which an own copy that differs doesn't hold
            for (name, _) in c.files where !(name.hasSuffix("_Own") && c.ownRules != nil) {
                let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
                XCTAssertEqual(c.descriptions.count, file.rules.count, name)
                for (rule, lines) in zip(file.rules, c.descriptions) {
                    let expected = lines.map { String($0.drop(while: { $0 == " " })) }.joined(separator: "\n")
                    XCTAssertEqual(expected, rule.text, "\(name): rule \"\(rule.name)\"")
                }
            }
        }
    }

    /// The Options dialog's settings are kept in Outlook's own copy.
    func testOwnCopyHoldsTheOptions() throws {
        for c in try cases() {
            guard let header = c.ownHeader else {
                continue
            }
            let name = c.stem + "_Own"
            let file = try OutlookRules(data: try getData(name: name, fileExtension: "rwz"))
            if let mode = header["serverUpdateMode"] as? Int {
                XCTAssertEqual(UInt32(mode), file.serverUpdateMode.rawValue, name)
            }
            if let outOfDate = header["serverRulesOutOfDate"] as? Bool {
                XCTAssertEqual(outOfDate, file.serverRulesOutOfDate, name)
            }
            if let prompt = header["promptToConvertInboxAssistantRules"] as? Bool {
                XCTAssertEqual(prompt, file.promptToConvertInboxAssistantRules, name)
            }
        }
    }
}
