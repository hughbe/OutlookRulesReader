# SizeParameter

SizeParameter holds the smallest and the largest size of a message that a condition matches.

| | |
|---|---|
| Used by | [`0x00E0`](../Elements/0x00E0.md) ("with a size *in a specific range*") and `0x020C` ("except with a size *in a specific range*") |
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

Outlook 97's dialog accepts only a whole-number Maximum from Minimum up to 999999 ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)), and so do those of Outlook 2003 and later.

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00E0`](../Elements/0x00E0.md#samples).

## In the Rules Wizard

The wizard fills it in from the Message Size dialog (2315), which has two boxes, "At least" and "At most". A size with only a lower bound is refused in Outlook 2003 and later.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Takes both numbers, in KB, and refuses a maximum smaller than the minimum ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | The rule's description shows the numbers as in "with a size at least 10 and at most 100 kilobytes" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The dialog fills it in ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | Takes two whole numbers in kilobytes, of at most 6 characters typed. At most must be from the At least value to 999,999, and anything else gives "Please enter a whole number between *n* and 999999." |
| Outlook 2007–Microsoft 365 | Read the code | Like Outlook 2003, but the message is "Enter a whole number between *n* and 999999." |

OK refuses an empty box with "Please enter an integer." in Outlook 2003 and later. In Outlook 2003 the arrows count one as `0`.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
