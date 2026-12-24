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

Outlook 97's dialog accepts only 1 to 120 minutes, and so do those of Outlook 2003 and later ([In the Rules Wizard](#in-the-rules-wizard)).

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 97's samples are listed on [`0x013E`](../Elements/0x013E.md#samples).

## In the Rules Wizard

The wizard fills it in from the Deferred Delivery dialog (2310).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The dialog takes from 1 to 120 minutes ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | The dialog takes the minutes, shown as in "defer delivery by 30 minutes" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The dialog takes the minutes ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The dialog takes a whole number of minutes from 1 to 120. Anything else gives "Please enter a whole number between 1 and 120." |
| Outlook 2007–2010 | Read the code | Like Outlook 2003, but the message is "Enter a whole number between 1 and 120." |
| Outlook 2013–Microsoft 365 | Read the code | The dialog is still there, unchanged ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
