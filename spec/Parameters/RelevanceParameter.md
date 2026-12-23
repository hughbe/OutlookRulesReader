# RelevanceParameter

RelevanceParameter holds a number to add to the relevance.

| | |
|---|---|
| Used by | [`0x0145`](../Elements/0x0145.md) ("add *number* to relevance") |
| Fields after Reserved | `u32` |
| In this library | `RelevanceParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | 4 | The number to add to the relevance. |

Outlook 2013–2024 and Microsoft 365 no longer use this layout. As with `0x00ED` ([RelevanceRangeParameter](RelevanceRangeParameter.md)), they read and write a `0x0145` parameter as Reserved and one String. So Outlook 2013 to 2024 and Microsoft 365 lose the number in a file from an earlier version ([Outlook bugs §46](../OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)).

## Versions

Outlook 2000 added it, and Outlook 2000–2010 read and write this layout. Outlook 2013 and later read and write it as Reserved and one String instead. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Read the code | G1, 970812 or 980413 | — | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x0145`](../Elements/0x0145.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No longer this layout: Outlook reads and writes the parameter as Reserved and one String ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No longer this layout, as in Outlook 2024: running its functions that load and save rules showed it ([Decompilation §15.9](../Decompilation.md#159-running-its-load-and-save-functions)). |

## In the Rules Wizard

The wizard offers "add *number* to relevance" only in some versions.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Not offered in the runs ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: `0x0145` needs a registry key that the runs didn't have. |
| Outlook 2002 | Read the code | A dialog with one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. An empty box counts as `1`. The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The Relevance dialog takes one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. The arrows count an empty box as `1`, and OK refuses one with "Please enter an integer." The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Relevance dialog takes one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. An empty box is refused with "Please enter an integer." The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | Outlook 2010 RTM won't let the wizard use the action ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–2024 | Read the code | Never offers the action ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)). |
| Microsoft 365 | Read the code | Never offers the action ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
