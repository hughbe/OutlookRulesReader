# RelevanceParameter

RelevanceParameter holds a number to add to a message's relevance.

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
| Value | 4 | The number to add. |

Outlook 2013–2024 and Microsoft 365 no longer use this layout. They read and write the parameter as Reserved and one String, as they do for `0x00ED` ([RelevanceRangeParameter](RelevanceRangeParameter.md)). So they lose the number in a file from an earlier version ([Outlook bugs §46](../OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)).

## Versions

Outlook 2000 added it, and Outlook 2000–2010 read and write this layout. It has no strings, so its bytes are the same in each of their formats. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format, but read and write the parameter as Reserved and one String.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | — | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | — | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x0145`](../Elements/0x0145.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No longer this layout. Outlook reads and writes the parameter as Reserved and one String. When Outlook 2007's samples were loaded and saved, an empty String took the place of the number ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions), [Rules §8](../Rules.md#8-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Relevance dialog, in the versions that offer the action.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Outlook 2000 didn't offer the action ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: it needs a registry key, which wasn't there ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)). |
| Outlook 2002 | Read the code | The Relevance dialog (2332) takes one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. An empty box counts as `1`. The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The Relevance dialog takes one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. The arrows count an empty box as `1`, and OK refuses one with "Please enter an integer." The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Relevance dialog takes one number. It starts at `1`, its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. An empty box is refused with "Please enter an integer." The action that uses it is offered only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)) ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The wizard of Outlook 2010 RTM doesn't offer the action ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–Microsoft 365 | Read the code | The wizard never offers the action ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard), [Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
