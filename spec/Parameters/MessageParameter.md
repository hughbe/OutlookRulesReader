# MessageParameter

MessageParameter holds the text of an alert message. Its layout is the same as that of the other parameters with one String ([Parameters](README.md)).

| | |
|---|---|
| Used by | [`0x0130`](../Elements/0x0130.md) ("display *a specific message* in the New Item Alert window") |
| Fields after Reserved | String |
| In this library | `MessageParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String. The message to show. |

## Versions

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x0130`](../Elements/0x0130.md#samples).

## In the Rules Wizard

The wizard fills it in from a dialog for the alert's text (2313).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Notification Message dialog takes the text ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | The dialog takes the text, shown as in "notify me using New mail from the boss" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The Notification Message dialog takes the text ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The dialog is renamed "Alert Message" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007–Microsoft 365 | Read the code | The "Alert Message" dialog takes the text, under "Specify an alert message". |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
