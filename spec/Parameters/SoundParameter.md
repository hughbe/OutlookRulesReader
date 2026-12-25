# SoundParameter

SoundParameter holds the path of the sound to play. Its layout is the same as that of the other parameters with one String ([Parameters](README.md)).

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
| Value | variable | String. The sound file's path. |

## Versions

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x0136`](../Elements/0x0136.md#samples).

## In the Rules Wizard

The wizard fills it in from a file dialog, "Select a Sound to Play". It stores the whole path as chosen.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Open dialog shows wave files (`*.wav`) or all files ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | Office's file dialog gives the path. The rule's description shows it whole, as in "play C:\WINDOWS\MEDIA\DING.WAV" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002–Microsoft 365 | Ran it | The rule's description shows only the file's name, as in "play DING.WAV" ([Rules Wizard §3.2](../RulesWizard.md#32-how-outlook-2002-and-later-describe-a-rule)). Read from the code: the dialog shows sounds (`*.wav`) or all files. |

## Evidence

Decompilation notes, with its parameter kinds in Outlook 97 and 2000: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§5](../Decompilation.md#5-outlook-2000).
