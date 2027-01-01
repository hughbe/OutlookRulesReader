// Reads file paths from standard input, one a line, and prints one JSON object a line for each:
//   {"path", "ok", "error", "rules", "model", "roundtrip", "written"}
// "model" is the library's reading (rule count, each rule's description and the file settings); "written" is the
// path of getData()'s output, written beside the input as <path>.swift when it differs from the input.
import Foundation
import OutlookRulesReader

func model(_ rules: OutlookRules) -> String {
    var lines = [
        "serverRulesOutOfDate=\(rules.serverRulesOutOfDate) serverUpdateMode=\(rules.serverUpdateMode.rawValue)"
            + " prompt=\(rules.promptToConvertInboxAssistantRules) convert=\(rules.convertInboxAssistantRules)"
            + " templateDirectory=\(String(reflecting: rules.templateDirectory))",
    ]
    lines += rules.rules.map { rule in
        rule.debugDescription + "\n  flags=\(rule.flags.rawValue) eventFlags=\(rule.eventFlags.rawValue)"
            + " itemTypes=\(rule.itemTypes.rawValue)"
    }
    return lines.joined(separator: "\n")
}

func emit(_ object: [String: Any]) {
    let data = try! JSONSerialization.data(withJSONObject: object, options: [.sortedKeys])
    FileHandle.standardOutput.write(data)
    FileHandle.standardOutput.write("\n".data(using: .utf8)!)
}

while let line = readLine() {
    let path = line.trimmingCharacters(in: .whitespaces)
    if path.isEmpty { continue }
    var out: [String: Any] = ["path": path]
    do {
        let data = try Data(contentsOf: URL(fileURLWithPath: path))
        let rules = try OutlookRules(data: data)
        let written = rules.getData()
        out["ok"] = true
        out["rules"] = rules.rules.count
        out["model"] = model(rules)
        out["roundtrip"] = written == data
        if written != data {
            try written.write(to: URL(fileURLWithPath: path + ".swift"))
            out["written"] = path + ".swift"
        }
    } catch {
        out["ok"] = false
        out["error"] = String(describing: error)
    }
    emit(out)
}
