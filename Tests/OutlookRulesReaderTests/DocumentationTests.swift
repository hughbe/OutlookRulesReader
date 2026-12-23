//
//  DocumentationTests.swift
//
//
//  Created by Hugh Bellamy on 03/12/2026.
//

import Foundation
import XCTest

/// Tests that keep the specification's element and parameter pages in one layout (spec/Elements/README.md,
/// spec/Parameters/README.md), so that no version is skipped as more versions are studied.
final class DocumentationTests: XCTestCase {
    /// Every version studied, oldest first.
    static let versions = [
        "97", "98", "2000", "2002", "2003", "2007", "2010", "2013", "2016", "2019", "2021", "2024", "Microsoft 365",
    ]

    /// The words allowed in a Checked column (spec/Rules.md §1.5).
    static let checkedWords: Set<String> = ["Ran it", "Sample", "Read the code", "Not checked", "Not in this version"]

    /// The sections of an element page, in order. Those marked true must be there.
    static let elementSections: [(String, Bool)] = [
        ("Contents", true), ("About", false), ("Parameter", true), ("In the file", true), ("Running", true),
        ("On the Exchange server", true), ("The custom action interface", false), ("Microsoft's AdContac sample", false),
        ("In the Rules Wizard", true),
        ("Importing from Outlook Express", false), ("Related elements", false), ("Samples", false),
        ("See also", false), ("Evidence", true),
    ]

    /// The sections of an element page that describe each version in a table: the first three must be there.
    static let elementVersionSections = [
        "Running", "On the Exchange server", "In the Rules Wizard", "Importing from Outlook Express",
    ]

    /// The sections of a parameter page that describe each version in a table.
    static let parameterVersionSections = ["Versions", "In the Rules Wizard"]

    static let specURL = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        .appendingPathComponent("spec")

    private func read(_ path: String) throws -> String {
        try String(contentsOf: Self.specURL.appendingPathComponent(path), encoding: .utf8)
    }

    private func pages(in directory: String) throws -> [(name: String, text: String)] {
        let names = try FileManager.default.contentsOfDirectory(atPath: Self.specURL.appendingPathComponent(directory).path)
        return try names.filter { $0.hasSuffix(".md") && $0 != "README.md" }.sorted().map {
            (String($0.dropLast(3)), try read("\(directory)/\($0)"))
        }
    }

    /// The page's `## ` sections, in order, with their text.
    private func sections(of text: String) -> [(title: String, body: String)] {
        var result: [(String, String)] = []
        for chunk in text.components(separatedBy: "\n## ").dropFirst() {
            let title = String(chunk.prefix { $0 != "\n" })
            result.append((title, String(chunk.dropFirst(title.count))))
        }
        return result
    }

    /// The tables in a piece of text whose first two columns are Versions and Checked, as their rows' first two
    /// cells and the rest of the row.
    private func versionTables(in text: String) -> [[(label: String, checked: String, text: String)]] {
        var tables: [[(String, String, String)]] = []
        var current: [(String, String, String)]?
        for line in text.components(separatedBy: "\n") {
            let cells = line.split(separator: "|", omittingEmptySubsequences: false).dropFirst().dropLast()
                .map { $0.trimmingCharacters(in: .whitespaces) }
            guard line.hasPrefix("|"), cells.count >= 2 else {
                if let table = current {
                    tables.append(table)
                }
                current = nil
                continue
            }

            if cells[0] == "Versions" && cells[1] == "Checked" {
                current = []
            } else if current != nil, !cells[0].hasPrefix("---") {
                current?.append((cells[0], cells[1], cells.dropFirst(2).joined(separator: " | ")))
            }
        }
        if let table = current {
            tables.append(table)
        }
        return tables
    }

    /// The versions a row label such as "Outlook 98–2002" or "Outlook 2007–Microsoft 365" covers.
    private func versions(of label: String) -> [String]? {
        func index(_ name: String) -> Int? {
            let name = name.hasPrefix("Outlook ") ? String(name.dropFirst("Outlook ".count)) : name
            return Self.versions.firstIndex(of: name)
        }

        if label == "Every version" {
            return Self.versions
        }

        let ends = label.components(separatedBy: "–")
        guard let first = index(ends[0]), let last = index(ends.last!), ends.count <= 2, first <= last else {
            return nil
        }
        return Array(Self.versions[first...last])
    }

    /// Checks one table and returns the versions it marks "Not checked".
    private func checkTable(_ table: [(label: String, checked: String, text: String)], _ place: String) -> Set<String> {
        var seen: [String] = []
        var notChecked = Set<String>()
        var checkedSoFar = Set<String>()
        for row in table {
            guard let covered = versions(of: row.label) else {
                XCTFail("\(place): \"\(row.label)\" isn't a version or a range of versions")
                continue
            }
            XCTAssertTrue(Self.checkedWords.contains(row.checked), "\(place): \"\(row.checked)\" isn't a Checked word")

            // "No change from Outlook n" and "Like Outlook n" must name an earlier row that was checked.
            for phrase in ["No change from ", "Like "] {
                for part in row.text.components(separatedBy: phrase).dropFirst() {
                    let named = Self.versions.filter { part.hasPrefix("Outlook \($0)") || part.hasPrefix($0) }
                        .max { $0.count < $1.count }
                    XCTAssertNotNil(named, "\(place), \(row.label): \"\(phrase)\" must name a version")
                    if let named {
                        XCTAssertTrue(checkedSoFar.contains(named), "\(place), \(row.label): \(named) isn't an earlier checked row")
                    }
                }
            }
            if !["Not checked", "Not in this version"].contains(row.checked) {
                checkedSoFar.formUnion(covered)
            }
            seen += covered
            if row.checked == "Not checked" {
                notChecked.formUnion(covered)
            }
        }

        XCTAssertEqual(seen, Self.versions, "\(place): every version must appear once, oldest first")
        return notChecked
    }

    /// "98–2002, 2007–Microsoft 365", or a dash when the set is empty.
    private func describe(_ notChecked: Set<String>) -> String {
        var ranges: [String] = []
        var start: Int?
        for (index, version) in Self.versions.enumerated() {
            if notChecked.contains(version) {
                start = start ?? index
            }
            if let first = start, !notChecked.contains(version) || index == Self.versions.count - 1 {
                let last = notChecked.contains(version) ? index : index - 1
                ranges.append(first == last ? Self.versions[first] : "\(Self.versions[first])–\(Self.versions[last])")
                start = nil
            }
        }
        return ranges.isEmpty ? "—" : ranges.joined(separator: ", ")
    }

    /// The gaps of every page in the layout, keyed by page link, then by section.
    private func gaps() throws -> [String: [String: String]] {
        var result: [String: [String: String]] = [:]

        for page in try pages(in: "Elements") where page.text.contains("\n## In the file\n") {
            let found = sections(of: page.text)
            let titles = found.map(\.title)
            let known = Self.elementSections.map(\.0)
            XCTAssertEqual(titles.filter { known.contains($0) }, titles, "\(page.name): unexpected section")
            XCTAssertEqual(titles, known.filter { titles.contains($0) }, "\(page.name): sections out of order")
            for (title, required) in Self.elementSections where required {
                XCTAssertTrue(titles.contains(title), "\(page.name): no \(title) section")
            }

            let contents = (found.first?.body ?? "").components(separatedBy: "\n").filter { $0.hasPrefix("* [") }
                .map { String($0.dropFirst(3).prefix { $0 != "]" }) }
            XCTAssertEqual(contents, Array(titles.dropFirst()), "\(page.name): Contents doesn't match the sections")

            var row: [String: String] = [:]
            for title in Self.elementVersionSections.prefix(3) {
                XCTAssertTrue(titles.contains(title), "\(page.name): no \(title) section")
            }
            for (title, body) in found where Self.elementVersionSections.contains(title) {
                let tables = versionTables(in: body)
                XCTAssertFalse(tables.isEmpty, "\(page.name), \(title): no table of versions")
                let notChecked = tables.enumerated().reduce(into: Set<String>()) {
                    $0.formUnion(checkTable($1.element, "\(page.name), \(title), table \($1.offset + 1)"))
                }
                row[title] = describe(notChecked)
            }
            result["Elements/\(page.name).md"] = row
        }

        for page in try pages(in: "Parameters") where page.text.contains("\n## In the Rules Wizard\n") {
            var row: [String: String] = [:]
            for (title, body) in sections(of: page.text) {
                guard Self.parameterVersionSections.contains(title) else {
                    continue
                }
                let tables = versionTables(in: body)
                XCTAssertEqual(tables.count, 1, "\(page.name), \(title): needs one table of versions")
                row[title] = describe(tables.first.map { checkTable($0, "\(page.name), \(title)") } ?? [])
            }
            XCTAssertEqual(Set(row.keys), Set(Self.parameterVersionSections), "\(page.name): missing sections")
            result["Parameters/\(page.name).md"] = row
        }

        return result
    }

    /// Every table of versions anywhere in the specification covers each version once, with a Checked word.
    func testVersionTables() throws {
        for directory in ["", "Elements", "Parameters"] {
            for page in try pages(in: directory) {
                for (index, table) in versionTables(in: page.text).enumerated() {
                    _ = checkTable(table, "\(directory)/\(page.name), table \(index + 1)")
                }
            }
        }
    }

    /// Coverage.md §13 lists exactly the pages in the layout, with the gaps their tables show. Its tables' column
    /// headings are the pages' section titles.
    func testCoverageListsEveryPage() throws {
        let expected = try gaps()
        let coverage = try read("Coverage.md")
        let grid = coverage.components(separatedBy: "\n## 13. Elements and parameters\n")[1]

        var listed: [String: [String: String]] = [:]
        var columns: [String] = []
        for line in grid.components(separatedBy: "\n") where line.hasPrefix("|") {
            let cells = line.split(separator: "|", omittingEmptySubsequences: false).dropFirst().dropLast()
                .map { $0.trimmingCharacters(in: .whitespaces) }
            if cells[0] == "Page" {
                columns = Array(cells.dropFirst())
            } else if cells[0].hasPrefix("[") {
                let link = String(cells[0].drop { $0 != "(" }.dropFirst().prefix { $0 != ")" })
                listed[link] = Dictionary(uniqueKeysWithValues: zip(columns, cells.dropFirst()).filter { !$0.1.isEmpty })
            }
        }

        XCTAssertEqual(listed, expected)
    }
}
