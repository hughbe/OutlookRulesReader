# RelevanceRangeParameter

RelevanceRangeParameter holds the lowest and the highest relevance that a condition matches.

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
| Minimum | 4 | The lowest relevance that matches ([`0x00ED`](../Elements/0x00ED.md#running)). |
| Maximum | 4 | The highest relevance that matches. |

Outlook 2013–2024 and Microsoft 365 no longer use this layout. They read and write the parameter as Reserved and one String, so they can't load a file from an earlier version that has one ([Outlook bugs §46](../OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)).

## Versions

Outlook 2000 added it, and only Outlook 2000–2010 have this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Its own load and save functions read and write this layout, in files made with this library. |
| Outlook 2002–2010 | Ran it | Each version's own load and save functions read and write this layout. |
| Outlook 2013–Microsoft 365 | Ran it | No longer has this layout. Reads and writes the parameter as Reserved and one String ([Rules §8](../Rules.md#8-parameters)), so Outlook 2007's samples don't load. |

Outlook 2007's samples are listed on [`0x00ED`](../Elements/0x00ED.md#samples).

## In the Rules Wizard

The wizard fills it in from the Message Size dialog (2315), in the versions that offer the condition. Outlook 2000–2007 offer it only with a registry key ([`0x00ED`](../Elements/0x00ED.md#in-the-rules-wizard)).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Doesn't offer the condition ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: it needs the registry key, which wasn't there. |
| Outlook 2002 | Read the code | The dialog takes the two numbers ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Ran it | The rule's description shows the numbers without " kilobytes", as in "with a relevance at least 5 and at most 90". Read from the code: the dialog takes two whole numbers, "At least" and "At most", in a box headed "Size (kilobytes)". |
| Outlook 2010 | Read the code | Doesn't offer the condition in RTM ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–Microsoft 365 | Read the code | Never offers the condition. |

**Refused numbers in Outlook 2003 and 2007.** OK refuses an empty box with "Please enter an integer." In Outlook 2003 the arrows count one as `0`. At most must be from the At least value to 999,999, and anything else gives a message:

* Outlook 2003: "Please enter a whole number between *n* and 999999."
* Outlook 2007: "Enter a whole number between *n* and 999999."

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
