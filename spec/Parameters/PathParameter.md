# PathParameter

PathParameter holds one string: a file path, or the text of a message.

| | |
|---|---|
| Used by | [`0x012F`](../Elements/0x012F.md) (template path), [`0x0130`](../Elements/0x0130.md) (alert message text), [`0x0136`](../Elements/0x0136.md) (sound file) and [`0x0149`](../Elements/0x0149.md) (application path) |
| Fields after Reserved | String |
| In this library | `PathParameter`, and `MessageParameter` for `0x0130`, with the same layout |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String: the template's, sound's or application's path, or the message to show (`0x0130`, `0x014D`). |

Outlook 97's wizard stores the path chosen in the Open dialog as it is. For a reply template it also stores the template's folder as the rules' TemplateDirectory ([Rules §6](../Rules.md#6-rulesfooter)) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x012F`](../Elements/0x012F.md#samples), [`0x0130`](../Elements/0x0130.md#samples), [`0x0136`](../Elements/0x0136.md#samples). |
| Outlook 98 | Sample | G1, 970812 | ANSI | Outlook 98's samples have this layout: [`0x012F`](../Elements/0x012F.md#samples), [`0x0130`](../Elements/0x0130.md#samples), [`0x0136`](../Elements/0x0136.md#samples). |
| Outlook 2000 | Read the code | G1, 970812 or 980413 | ANSI | No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). "Play a sound" (`0x0136`) moves to a new parameter class with the same layout ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x012F`](../Elements/0x012F.md#samples), [`0x0130`](../Elements/0x0130.md#samples), [`0x0136`](../Elements/0x0136.md#samples), [`0x0149`](../Elements/0x0149.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a file dialog, or from a dialog for the alert's text.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | For "reply using" (`0x012F`), the Open dialog "Select a Reply Template", for Outlook templates (\*.oft), starting in the rules' template directory. For "play" (`0x0136`), "Select a Sound to Play", for wave files (\*.wav) or all files. The path is kept as chosen. For "notify me using" (`0x0130`), the Notification Message dialog (2313) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Not checked |  |
| Outlook 2002 | Read the code | The Notification Message dialog (2313) for `0x0130` ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Notification Message dialog (2313) is renamed "Alert Message" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007–Microsoft 365 | Not checked |  |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
