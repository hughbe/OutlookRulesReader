# RelevanceRangeParameter

RelevanceRangeParameter holds a minimum and a maximum.

| | |
|---|---|
| Used by | [`0x00ED`](../Elements/0x00ED.md) ("with a relevance *in a specific range*") |
| Fields after Reserved | two `u32` |
| In this library | `RelevanceRangeParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Minimum | 4 | |
| Maximum | 4 | |

Outlook 2013 no longer uses this layout for `0x00ED` ("with a relevance *in a specific range*"): it reads and writes a `0x00ED` parameter as Reserved and one String. Outlook 2016–2024 and Microsoft 365 are the same. So Outlook 2013 to 2024 and Microsoft 365 can't load a file from an earlier version that has one ([Outlook bugs §46](../OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)).

## Versions

Outlook 2000 added it, and Outlook 2000–2010 read and write this layout. Outlook 2013 and later read and write it as Reserved and one String instead. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Read the code | G1, 970812 or 980413 | — | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00ED`](../Elements/0x00ED.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No longer this layout: Outlook reads and writes the parameter as Reserved and one String ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No longer this layout, as in Outlook 2024: running its functions that load and save rules showed it ([Decompilation §15.9](../Decompilation.md#159-running-its-load-and-save-functions)). |

## In the Rules Wizard

The wizard fills it in from the Relevance dialog, in the versions that offer the condition.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Not offered in the runs ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: `0x00ED` needs a registry key that the runs didn't have. |
| Outlook 2002 | Read the code | The Message Size dialog (2315) ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | It uses the Message Size dialog, whose box is headed "Size (kilobytes)", and takes two whole numbers, "At least" and "At most". The arrows count an empty box as `0`, and OK refuses one with "Please enter an integer." At most must be from the At least value to 999,999, and anything else gives "Please enter a whole number between *n* and 999999." The rule's description shows the numbers without " kilobytes". The condition that uses it is offered only with a registry key ([`0x00ED`](../Elements/0x00ED.md#in-the-rules-wizard)) ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | It uses the Message Size dialog, whose box is headed "Size (kilobytes)", and takes two whole numbers, "At least" and "At most". At most must be from the At least value to 999,999, and anything else gives "Enter a whole number between *n* and 999999." An empty box is refused with "Please enter an integer." The rule's description shows the numbers without " kilobytes". The condition that uses it is offered only with a registry key ([`0x00ED`](../Elements/0x00ED.md#in-the-rules-wizard)) ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | Outlook 2010 RTM won't let the wizard use the condition ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–2024 | Read the code | Never offers the condition ([`0x00ED`](../Elements/0x00ED.md#in-the-rules-wizard)). |
| Microsoft 365 | Read the code | Never offers the condition ([`0x00ED`](../Elements/0x00ED.md#in-the-rules-wizard)) ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
