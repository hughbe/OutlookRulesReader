# ApplicationParameter

ApplicationParameter holds the path of the application to start. Its layout is the same as that of the other parameters with one String ([Parameters](README.md)).

| | |
|---|---|
| Used by | [`0x0149`](../Elements/0x0149.md) ("start *application*") |
| Fields after Reserved | String |
| In this library | `ApplicationParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String. The application's path. |

## Versions

Outlook 2000 added it, as its parameter kind `0x20` ([Decompilation §5](../Decompilation.md#5-outlook-2000)). Every version since has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Wrote files with this layout when it was run, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2007's samples are listed on [`0x0149`](../Elements/0x0149.md#samples).

## In the Rules Wizard

The wizard fills it in from a file dialog. It stores the program's whole path.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Office's file dialog gives the path, shown as in "start C:\WINDOWS\NOTEPAD.EXE" ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–Microsoft 365 | Ran it | The rule's description shows only the file's name, as in "start NOTEPAD.EXE" ([Rules Wizard §3.2](../RulesWizard.md#32-how-outlook-2002-and-later-describe-a-rule)). Read from the code: the file dialog "Select an Application to Execute" shows programs (`*.exe`) or all files. |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§5](../Decompilation.md#5-outlook-2000).
