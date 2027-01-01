# DeferParameter

DeferParameter holds the number of minutes by which delivery is deferred.

| | |
|---|---|
| Used by | [`0x013E`](../Elements/0x013E.md) ("defer delivery by *a number of* minutes") |
| Fields after Reserved | `u32` |
| In this library | `DeferParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Minutes | 4 | The number of minutes. |

Outlook's dialog accepts only 1 to 120 minutes ([In the Rules Wizard](#in-the-rules-wizard)).

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 97's samples are listed on [`0x013E`](../Elements/0x013E.md#samples).

## In the Rules Wizard

The wizard fills it in from the Deferred Delivery dialog (2310), "Defer delivery by … minutes". It takes a whole number from 1 to 120. What it says for anything else depends on the version:

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Below 1 or above 120: "Please enter an integer between 1 and 120." An empty box: "Please enter a positive integer." |
| Outlook 98–2000 | Ran it | "Please enter a whole number between 1 and 120." for both |
| Outlook 2002–2003 | Ran it | Below 1 or above 120: "Please enter a whole number between 1 and 120." An empty box: "Please enter a positive integer." |
| Outlook 2007 | Ran it | Below 1 or above 120: "Enter a whole number between 1 and 120." An empty box: "Please enter a positive integer." |
| Outlook 2010–Microsoft 365 | Ran it | Below 1 or above 120: "Enter a whole number between 1 and 120." An empty box: "Please enter an integer." |

**Text that isn't a plain number:**

| Typed | Outlook 97 | Outlook 98 and 2000 | Outlook 2002 and later |
|---|---|---|---|
| `+5` | 5 | 5 | 5 |
| ` 30 ` | 30 | 30 | 30 |
| `abc` | Refused | Refused | The box doesn't take letters, and keeps the number it had |
| `5x` | Refused | 5 | 5 |
| `-5` | Refused | Refused | 5 |
| `1.5` | Refused | 1 | 15 |

From Outlook 2002 the box takes only digits, so the user sees the number that is saved.

A rule's description shows the value as in "defer delivery by 30 minutes" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
