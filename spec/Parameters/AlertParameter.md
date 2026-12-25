# AlertParameter

AlertParameter holds the name of an Office alert and the text that identifies its messages.

| | |
|---|---|
| Used by | [`0x00F3`](../Elements/0x00F3.md) ("which is an *Alert E-mail*") |
| Fields after Reserved | String |
| In this library | `AlertParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String. The alert's name, a U+0001 character, and the text that identifies messages from the alert. |

Outlook splits Name at the last U+0001:

* The part before it is the alert's name, which Outlook shows in the rule.
* The part after it identifies messages from the alert. Outlook looks for it in their transport headers ([`0x00F3`](../Elements/0x00F3.md#alert-e-mail)).

In the sample (`Conditions/AlertCondition`) the second part is a GUID: `Alert from "Home" about "Documents (All Changes)"` U+0001 `{1D7EAA7A-B10A-485D-A8E9-5B3D611597E1}`.

## Versions

Outlook 2003 added it, and every version since has this layout. Its string is ANSI below version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). Outlook writes the element only at 1100000 and above, so only a file from another program can have the ANSI form. Outlook reads that too. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003 | Ran it | Its own load and save functions read and write this layout, in files made with this library. |
| Outlook 2007–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2007's samples are listed on [`0x00F3`](../Elements/0x00F3.md#samples).

## In the Rules Wizard

The wizard doesn't fill it in. Only an Office alert makes "which is an *Alert E-mail*" (`0x00F3`). The rule's description shows the part of Name before its last U+0001, and nothing for a name without one ([Rules Wizard §3.2](../RulesWizard.md#32-how-outlook-2002-and-later-describe-a-rule)).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003–Microsoft 365 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

In Outlook 2007 and later the wizard can't add the condition to a rule itself.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
