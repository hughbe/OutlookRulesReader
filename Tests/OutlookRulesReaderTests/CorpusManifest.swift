//
//  CorpusManifest.swift
//
//
//  Created by Hugh Bellamy on 19/12/2026.
//

import Foundation
import XCTest
@testable import OutlookRulesReader

/// Checks a rule the library read against what a corpus manifest (`Outlook97Corpus.json`, `Outlook98Corpus.json`)
/// says was typed into Outlook's Rules Wizard for it: its name, whether it is on, its event, its elements and their
/// values.
enum CorpusManifest {
    /// Checks `rule` against the manifest's `expected` rule. `stored` gives the value Outlook stores for a value the
    /// manifest lists, given the element, the field and the value typed; by default the value typed.
    static func check(_ rule: Rule, _ expected: [String: Any], in file: String,
                      stored: (UInt32, String, Any) -> Any = { $2 }) {
        let where_ = "\(file): rule \"\(rule.name)\""
        if let name = expected["name"] as? String {
            XCTAssertEqual(name, rule.name, file)
        }
        if let enabled = expected["enabled"] as? Bool {
            XCTAssertEqual(enabled, rule.enabled, where_)
        }
        if let event = expected["event"] as? String {
            XCTAssertEqual(event == "sent" ? RuleEventFlags(rawValue: 4) : RuleEventFlags(rawValue: 1),
                           rule.eventFlags, where_)
        }
        let ids = rule.elements.map { $0.identifier.rawValue }.filter { $0 != 0x0064 && $0 != 0x0190 }
        let expectedIds = (expected["elements"] as? [String] ?? []).compactMap { UInt32($0.dropFirst(2), radix: 16) }
        // Outlook 97 writes the elements in its own order (Rules §5.4), whatever order they were ticked in.
        XCTAssertEqual(expectedIds.sorted(), ids.sorted(), where_)

        for (key, fields) in expected["values"] as? [String: [String: Any]] ?? [:] {
            guard let id = UInt32(key.dropFirst(2), radix: 16),
                  let element = rule.elements.first(where: { $0.identifier.rawValue == id }) else {
                XCTFail("\(where_): no element \(key)")
                continue
            }
            guard let parameter = element.parameter else {
                XCTFail("\(where_): \(key) has no parameter")
                continue
            }
            for (field, value) in fields {
                let actual = self.field(field, of: parameter)
                XCTAssertEqual(describe(stored(id, field, value), like: actual), describe(actual),
                               "\(where_): \(key).\(field)")
            }
        }
    }

    /// A parameter's field by the library's name for it. Computed fields aren't in a Mirror, so those are named here.
    private static func field(_ name: String, of parameter: RuleParameter) -> Any? {
        switch (name, parameter) {
        case ("displayNames", let address as AddressParameter):
            return address.recipients.map { $0.displayName ?? "" }
        case ("hasAfter", let time as TimeParameter):
            return time.hasAfter
        case ("hasBefore", let time as TimeParameter):
            return time.hasBefore
        case ("after", let time as TimeParameter):
            return time.after.timestamp
        case ("before", let time as TimeParameter):
            return time.before.timestamp
        default:
            return Mirror(reflecting: parameter).children.first { $0.label == name }?.value
        }
    }

    /// The library's value as text.
    private static func describe(_ value: Any?) -> String {
        switch value {
        case nil:
            return "nil"
        case let array as [Any]:
            return "[" + array.map { describe($0) }.joined(separator: ", ") + "]"
        case let bool as Bool:
            return bool ? "true" : "false"
        case let double as Double:
            return "\(double)"
        case let integer as any BinaryInteger:
            return "\(Double(integer))"
        default:
            return "\(value!)"
        }
    }

    /// A value from the JSON as text, read as the type of the library's value: JSON's numbers and booleans both
    /// come back as NSNumber.
    private static func describe(_ expected: Any, like actual: Any?) -> String {
        switch actual {
        case let array as [Any]:
            let items = expected as? [Any] ?? []
            return "[" + items.enumerated().map { describe($1, like: $0 < array.count ? array[$0] : nil) }
                .joined(separator: ", ") + "]"
        case is Bool:
            return (expected as? NSNumber)?.boolValue == true ? "true" : "false"
        case is Double, is any BinaryInteger:
            return (expected as? NSNumber).map { "\($0.doubleValue)" } ?? "\(expected)"
        default:
            return "\(expected)"
        }
    }
}
