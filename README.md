# OutlookRulesReader

OutlookRulesReader is a Swift package that reads and writes Outlook rules (.rwz) files, the files made by Outlook's **Export Rules**. This repository also has a [specification](spec) of the format and of what each version of Outlook does with rules.

## Features

- **Every format:** Outlook 97 through Outlook 2024 and Microsoft 365. Outlook 2013 and later still write the Outlook 2010 format.
- **Conversion:** files can be converted between formats. As in Outlook, converting to an older format leaves out the rules that format can't store.
- **Every condition, action and exception** Outlook has, including the few that its Rules Wizard never offers, with typed parameters.
- **Readable rules:** `rule.text` describes a rule in the Rules Wizard's own words.
- **Exact round trips:** every file that reads is written back byte for byte, so editing a rule changes nothing else in the file.
- **Safe on any input:** malformed files throw a specific error and never crash. The tests check this by changing every byte of several sample files and by cutting a file short.
- **Newer rules:** a rule from a newer version of Outlook that the library can't read is kept, and the rest of the file still reads.
- **Tested** on macOS and Linux against more than 300 sample files exported from Outlook, and more than 3,800 that Outlook 97, 98 and 2000 wrote while running in an emulator.

## Outlook Rules Wizard File (.rwz) Specification
The specification for Outlook rules (.rwz) files is in [spec/](spec). It was worked out from sample files written by Outlook and from Outlook's own code. It says how each detail is known: checked against the samples, seen by running Outlook's code, read from the code, inferred, or still unknown.

Where you start depends on what you want to do.

**Read or write .rwz files.**

1. [spec/Rules.md](spec/Rules.md) explains the format from the beginning, with a complete example file decoded byte by byte. It says which version of Outlook added each part.
2. [spec/Elements](spec/Elements/README.md) has a page for each condition, action and exception, and [spec/Parameters](spec/Parameters/README.md) a page for each kind of value they hold.
3. [spec/Storage.md](spec/Storage.md) says where each version keeps its rules: in a file, or in a hidden message in the mailbox.

**Run rules as Outlook does.**

1. [spec/Running.md](spec/Running.md) says when Outlook runs rules, in what order, and what happens when an action fails.
2. Each element's page says, in its Running section, what each version tests or does.
3. [spec/ServerRules.md](spec/ServerRules.md) covers the rules that run on an Exchange server instead. It says what Outlook uploads, and how it reads the rules back.
4. [spec/OutlookBugs.md](spec/OutlookBugs.md) lists Outlook's own mistakes, and says for each what your program should do. A program that has to behave exactly as Outlook does may need to copy them.

**Import, export or convert rules.**

1. [Rules §9](spec/Rules.md#9-versions-and-compatibility) explains how versions read each other's rules, and what Export Rules leaves out when writing an older format.
2. [spec/RulesWizard.md](spec/RulesWizard.md) describes Outlook 97's Import Rules and Export Rules, along with the rest of the Rules Wizard.
3. [spec/Import.md](spec/Import.md) covers importing from Outlook Express.
4. [Server rules §7](spec/ServerRules.md#7-inbox-assistant-and-out-of-office-rules) covers converting the Exchange Inbox Assistant's rules.
5. [spec/ExchangeAssistants.md](spec/ExchangeAssistants.md) describes the rules that Exchange's Inbox Assistant and Out of Office Assistant write, and what they do on the client when a rule needs it.

**See how much has been checked.** [spec/Coverage.md](spec/Coverage.md) lists, version by version, what has been checked and how. The evidence from Outlook's own code, with the address of every function cited, is in [spec/Decompilation.md](spec/Decompilation.md).

The experimental notes in [docs/RWZ Format.pdf](docs/RWZ%20Format.pdf) are older than the specification; where the two disagree, the specification is right.

## Installation

OutlookRulesReader is a Swift package. You can't import it from a single `.swift` file run with `swift file.swift`, so create a package that depends on it.

1. Create a new executable package:

   ```sh
   mkdir RulesDump && cd RulesDump
   swift package init --type executable --name RulesDump
   ```

2. Add OutlookRulesReader as a dependency in `Package.swift`:

   ```swift
   // swift-tools-version:5.5
   import PackageDescription

   let package = Package(
       name: "RulesDump",
       dependencies: [
           .package(url: "https://github.com/hughbe/OutlookRulesReader", from: "1.1.0"),
       ],
       targets: [
           .executableTarget(name: "RulesDump", dependencies: ["OutlookRulesReader"]),
       ]
   )
   ```

3. Delete the Swift file that `swift package init` made in `Sources`, and save the example below as `Sources/RulesDump/main.swift`.

4. Run it, passing the path to your rules file:

   ```sh
   swift run RulesDump ~/Documents/MyRules.rwz
   ```

To get a `.rwz` file, use **File → Manage Rules & Alerts → Options → Export Rules…** in Outlook for Windows.

## Example Usage

This reads a rules file and prints each rule the way Outlook's Rules Wizard describes it:

```swift
import Foundation
import OutlookRulesReader

guard CommandLine.arguments.count > 1 else {
    print("usage: RulesDump <path-to-file>.rwz")
    exit(1)
}

let rules = try OutlookRules(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
for rule in rules.rules {
    print("\(rule.name)\(rule.enabled ? "" : " (disabled)")")
    print(rule.text)
    print()
}
```

Example output:

```
Invoices
Apply this rule after the message arrives
from Hugh Bellamy or Accounts
and with 'invoice' or 'bill' in the subject
assign it to the Finance category
and stop processing more rules
except if it has an attachment
```

The wording is the one Outlook's Rules Wizard uses for each condition, action and exception, recorded in the specification. These properties give it:

| Property | What it gives |
|---|---|
| `rule.text` | The whole rule. A rule read from an Outlook 97 file is worded as Outlook 97's Rules Wizard window describes it, such as "sent directly to me" and "except if it is marked as high importance" |
| `rule.outlook97Text` | The whole rule in Outlook 97's wording, for any rule |
| `element.text` | A single condition, action or exception |
| `identifier.textTemplate` | The wording with its placeholder, such as "from *people or public group*" |

To work with the details instead, cast `element.parameter` to its type:

```swift
for rule in rules.rules {
    for element in rule.conditions + rule.actions + rule.exceptions {
        if let words = element.parameter as? WordParameter {
            print("\(element.identifier): \(words.value)")
        } else if let folder = element.parameter as? FolderParameter {
            print("\(element.identifier): \(folder.folderName)")
        } else if let addresses = element.parameter as? AddressParameter {
            print("\(element.identifier): \(addresses.recipients.compactMap { $0.displayName })")
        }
    }
}
```

Each rule has a `name`, an `enabled` flag, and `conditions`, `actions` and `exceptions`. Rules made with the Outlook 97 Rules Wizard also record the wizard template they came from in `templateName`.

Each condition, action or exception is a `RuleElement` with an `identifier` (what the element is) and `parameters` (its details). `identifier.parameterType` says which parameter type an element takes.

`print(rules)` prints every rule with its elements and parameters. The [tests](Tests/OutlookRulesReaderTests) have an example of every kind of condition, action and exception.

Some values are kept exactly as stored, with properties that decode them:

- **People and public groups** (`AddressParameter`) are lists of MAPI properties. `recipients` decodes the common ones: `displayName`, `addressType`, `emailAddress`, `smtpAddress`, `entryId` and `recipientType`.
- **Folders, templates and address books** are identified by MAPI entry IDs. The stored bytes are in `folderEntryIdBytes`, `storeEntryIdBytes`, `messageEntryIdBytes` and `entryIdBytes`. `folderEntryId` and so on decode them, and are nil for an entry ID that can't be decoded.
- **Booleans.** The `Bool` properties are backed by `raw…` properties that hold the stored value. So a value Outlook itself never writes, such as a boolean stored as 5, is written back unchanged.

Rules can be edited and written back to a file. The rest of the file (template directory, server settings) is kept:

```swift
var rules = try OutlookRules(contentsOf: URL(fileURLWithPath: "Rules.rwz"))
rules.rules[0].enabled = false
rules.rules.append(Rule(eventFlags: .afterReceived, name: "Tidy invoices", conditions: [
    RuleElement(identifier: .specificWordsInSubjectCondition, parameter: WordParameter(value: "invoice"))
], actions: [
    RuleElement(identifier: .deleteAction)
]))
try rules.write(to: URL(fileURLWithPath: "Rules.rwz"))
```

`getData()` returns the file's bytes instead. `write(to:version:)` and `getData(version:)` write the file in the format of a specific Outlook version, such as `.outlook2007`.

Like Outlook's own Export Rules, writing to an older format leaves out every rule that contains a condition, action or exception that format can't store, since that version of Outlook would fail to load the file. `unsupportedRules(in:)` lists the rules that would be left out.

Give every condition, action and exception the value it needs. A move with no folder can be written, but Outlook can crash when it uploads or runs the rule. `rulesLackingValues` lists such rules, so you can check them before you save:

```swift
for rule in rules.rulesLackingValues {
    print("\(rule.name) lacks a value for \(rule.elementsLackingValue.map { $0.identifier })")
}
```

### Errors

A file that can't be read throws an `OutlookRulesReadError` saying why, such as `unknownElement(identifier:)` or `lengthOutOfRange`, or `DataStreamError.noSpace` if it ends early. Malformed input never crashes the library.

In the Outlook 2002 and later formats, each rule records its size. So a rule whose elements this library can't read, such as one with an element from a later version of Outlook, is kept and doesn't fail the whole file. Its `unparsedReason` says why, and it is written back unchanged.

## Contributing
All contributions to the specification and the implementation library are welcome and encouraged!
