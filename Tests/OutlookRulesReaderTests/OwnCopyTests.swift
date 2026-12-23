//
//  OwnCopyTests.swift
//
//
//  Created by Hugh Bellamy on 23/12/2026.
//

import XCTest
@testable import OutlookRulesReader

/// Outlook 2002 and later's own copy of the rules, from the hidden message in the mailbox, when it holds rules stamped
/// below 1000000. Unlike in an export, those have a VersionStamp and a ServerRuleId (Rules §9.2). Outlook 2002, 2003, 2007
/// and 2010 wrote the samples in `OwnCopy`, from an Outlook 98 rules file.
final class OwnCopyTests: XCTestCase {
    private func sample(_ name: String) throws -> Data {
        try getData(name: name, fileExtension: "rwz")
    }

    private static let names = ["where my name is in the Cc box", "sent only to me"]

    func testOlderRulesInANewerStream() throws {
        for version in ["2002", "2003", "2007"] {
            for (kind, id) in [("Migrated", UInt32(0)), ("ServerRule", 1)] {
                let data = try sample("Outlook\(version)_\(kind)")
                let rules = try OutlookRules(data: data)
                XCTAssertEqual(rules.rules.map(\.name), Self.names, version)
                XCTAssertEqual(rules.rules.map { $0.conditions.count }, [1, 1], version)
                XCTAssertEqual(rules.rules[0].serverRuleId, id, "\(version) \(kind)")
                XCTAssertEqual(rules.getData(), data, "\(version) \(kind)")
            }
        }
    }

    /// The rule Outlook adds has the new layout, and the rules after it the old one.
    func testMixedLayouts() throws {
        for version in ["2007", "2010"] {
            let data = try sample("Outlook\(version)_ClearCategories")
            let rules = try OutlookRules(data: data)
            XCTAssertEqual(rules.rules.map(\.name), ["Clear categories on mail (recommended)"] + Self.names)
            XCTAssertEqual(rules.getData(), data)
        }
    }

    /// An older rules file that was cut short leaves a stream with the older version's stamp, and an own copy's rules.
    func testStreamWithAnOlderStamp() throws {
        for version in ["2002", "2007"] {
            let data = try sample("Outlook\(version)_Truncated")
            let rules = try OutlookRules(data: data)
            XCTAssertEqual(rules.rules.count, 2)
            XCTAssertEqual(rules.rules[0].name, Self.names[0])
            XCTAssertEqual(rules.getData(), data)
        }
    }

    /// Import Rules reads the rules as an export has them, without those two fields.
    func testWritingAnExport() throws {
        for version in ["2002", "2003", "2007"] {
            var rules = try OutlookRules(data: try sample("Outlook\(version)_ServerRule"))
            for format in [OutlookRulesVersion.outlook98, .outlook2002, .outlook2003, .outlook2007] {
                let export = rules.getData(version: format)
                let stream = try OutlookRules(data: export)
                XCTAssertEqual(stream.rules.map(\.name), Self.names)
                XCTAssertEqual(stream.getData(), export)
            }
            rules.rules.append(Rule(eventFlags: .afterReceived, name: "New", conditions: [], actions: []))
            XCTAssertEqual(try OutlookRules(data: rules.getData()).rules.map(\.name), Self.names + ["New"])
        }
    }
}
