# SoundParameter

SoundParameter holds the path of the sound to play. Outlook keeps it in a parameter class of its own. Its layout is the same as that of the other one-String parameters ([Parameters](README.md)).

| | |
|---|---|
| Used by | [`0x0136`](../Elements/0x0136.md) ("play *a sound*") |
| Fields after Reserved | String |
| In this library | `SoundParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String: the sound file's path. |

Outlook 97's wizard stores the path chosen in the Open dialog as it is ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. Outlook 97 makes it with parameter kind `0x0D`, and Outlook 2000 and later with kind `0x1F`. Outlook 2019 and 2021 make kind `0x1F` with their String class ([Decompilation §12](../Decompilation.md#12-outlook-2019), [§13](../Decompilation.md#13-outlook-2021)). Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x0136`](../Elements/0x0136.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x0136`](../Elements/0x0136.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change to the layout from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). It moves to a new parameter kind, `0x1F` ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x0136`](../Elements/0x0136.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a file dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Open dialog "Select a Sound to Play", for wave files (\*.wav) or all files. The path is kept as chosen ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Office's file dialog gave the sound's path, which the wizard stores and shows whole: "play C:\WINDOWS\MEDIA\DING.WAV" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | The file dialog "Select a Sound to Play" gives the sound's path, which the wizard stores and shows whole. Its file types are all files and `*.wav` ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | A file dialog, "Select a Sound to Play", shows sounds (`*.wav`) or all files. The parameter stores the whole path, and the rule's description shows it whole ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§5](../Decompilation.md#5-outlook-2000).
