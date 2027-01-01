// swift-tools-version:5.5
// rwzjson: the library's reading of rules files, as JSON lines, for the parity fuzzer in the emulator harness
// (OrgPlusChartReader/Harness, orgharness/rwzparity.py), which compares it with Outlook 97's own loader.
import PackageDescription

let package = Package(
    name: "RulesParity",
    platforms: [.macOS(.v10_15)],
    dependencies: [.package(name: "OutlookRulesReader", path: "../..")],
    targets: [
        .executableTarget(name: "rwzjson", dependencies: ["OutlookRulesReader"]),
    ]
)
