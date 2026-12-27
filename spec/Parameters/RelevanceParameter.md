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

Outlook 2013–2024 and Microsoft 365 no longer use this layout. They read and write the parameter as Reserved and one String, as they do for `0x00ED` ([RelevanceRangeParameter](RelevanceRangeParameter.md)), so they lose the number in a file from an earlier version ([Outlook bugs §46](../OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)).

## Versions

Outlook 2000 added it, and only Outlook 2000–2010 have this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Its own load and save functions read and write this layout, in files made with this library. |
| Outlook 2002–2010 | Ran it | Each version's own load and save functions read and write this layout. |
| Outlook 2013–Microsoft 365 | Ran it | No longer has this layout. Reads and writes the parameter as Reserved and one String ([Rules §8](../Rules.md#8-parameters)). |

When Outlook 2013 and later loaded and saved Outlook 2007's samples, an empty String took the place of the number. Those samples are listed on [`0x0145`](../Elements/0x0145.md#samples).

## In the Rules Wizard

The wizard fills it in from the Relevance dialog (2332), in the versions that offer the action. Outlook 2000–2007 offer it only with a registry key ([`0x0145`](../Elements/0x0145.md#in-the-rules-wizard)).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Doesn't offer the action ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). With the registry key, the dialog takes the number, and an empty box counts as `0`. |
| Outlook 2002–2007 | Ran it | With the registry key, the dialog takes one number under "Add this number to the relevance". OK refuses an empty box with "Please enter an integer." |
| Outlook 2010 | Ran it | Doesn't offer the action in RTM ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). A click on the value of a rule that has it says "This action is not available in the current mode." |
| Outlook 2013–Microsoft 365 | Ran it | Never offers the action. |

**The dialog's box** starts at `1`. Its arrows go from -99,999 to 999,999, and typing takes at most 6 characters. In Outlook 2003 the arrows count an empty box as `1`.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
