# ImportanceParameter

ImportanceParameter holds low, normal or high importance.

| | |
|---|---|
| Used by | [`0x00D2`](../Elements/0x00D2.md) ("marked as *importance*"), [`0x0137`](../Elements/0x0137.md) ("mark it as *importance*") and `0x01FE` ("except if it is marked as *importance*") |
| Fields after Reserved | `u32` |
| In this library | `ImportanceParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Importance | 4 | PR_IMPORTANCE value: `0` = low, `1` = normal, `2` = high. |

From Outlook 2003, Outlook tells the action `0x0137` ("mark it as *importance*") apart from the importance conditions in memory, but nothing about that is written, so the layout is the same ([Decompilation §2.9](../Decompilation.md#29-parameters)). Outlook 2007–2024 keep this.

Outlook 2013–2024 don't offer the action for some stores ([Rules Wizard §1](../RulesWizard.md#1-element-definitions)).

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00D2`](../Elements/0x00D2.md#samples), [`0x0137`](../Elements/0x0137.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00D2`](../Elements/0x00D2.md#samples), [`0x0137`](../Elements/0x0137.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00D2`](../Elements/0x00D2.md#samples), [`0x0137`](../Elements/0x0137.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Importance dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Importance dialog (2312) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Its dialog took high importance, stored as `2` and shown as "high importance" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | The Importance dialog (2312) ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | A dialog offers the importance values. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | A dialog offers Low, Normal and High. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters).
