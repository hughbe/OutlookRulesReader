# FlaggedForActionParameter

FlaggedForActionParameter holds Days, the flag text and IsCondition.

| | |
|---|---|
| Used by | [`0x00D0`](../Elements/0x00D0.md) ("flagged for *action*") and `0x01FC` ("except if it is flagged for *action*") |
| Fields after Reserved | Days, String, IsCondition |
| In this library | `FlaggedForActionParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Days | 4 | Unused by conditions. Always `0`. |
| Action | variable | String. Localised flag text, for example `Follow up`, `Forward`, `Do not Forward`, or `Any`. "Any" is only offered when IsCondition is set. |
| IsCondition | 4 | `1`: Outlook sets it for these elements. It switches the text from "*action* within *n* days" to just "*action*". |

Outlook 98–2024 read and write this layout the same way, and every version sets IsCondition to `1` for these conditions and leaves it `0` for the action `0x0131` ("flag message for *action in a number of days*").

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 98 | Sample | G1, 970812 | ANSI | Outlook 98's samples have this layout: [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 2000 | Read the code | G1, 970812 or 980413 | ANSI | No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Flagged Message dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Flagged Message dialog (2307) takes a flag from a list that starts with "Any" ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Not checked |  |
| Outlook 2002 | Read the code | The Flagged Message dialog (2307) ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2010 | Not checked |  |
| Outlook 2013 | Read the code | The Flagged Message dialog (2307) is still there, unchanged ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2016–2019 | Read the code | No change from Outlook 2013 ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2021–Microsoft 365 | Read the code | No change from Outlook 2019: every rules dialog is byte for byte the same ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
