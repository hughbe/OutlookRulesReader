# SizeParameter

SizeParameter holds a minimum and a maximum size.

| | |
|---|---|
| Used by | [`0x00E0`](../Elements/0x00E0.md) ("with a size *in a specific range*") and `0x020C` ("except if it has a size *in a specific range*") |
| Fields after Reserved | two `u32` |
| In this library | `SizeParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Minimum | 4 | Minimum size in KB. |
| Maximum | 4 | Maximum size in KB. |

Outlook 97's dialog accepts only a whole-number Maximum from Minimum up to 999999 ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00E0`](../Elements/0x00E0.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00E0`](../Elements/0x00E0.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00E0`](../Elements/0x00E0.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Message Size dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Message Size dialog (2315) takes at least and at most, in KB, and refuses a maximum smaller than the minimum ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Its dialog took at least 10 and at most 100, shown as "with a size at least 10 and at most 100 kilobytes" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | The Message Size dialog (2315) ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. The arrows count an empty box as `0`, and OK refuses one with "Please enter an integer." At most must be from the At least value to 999,999, and anything else gives "Please enter a whole number between *n* and 999999." So a size with only a lower bound is refused ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The Message Size dialog takes two whole numbers in kilobytes, "At least" and "At most". Typing takes at most 6 characters. At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." So a size with only a lower bound is refused ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
