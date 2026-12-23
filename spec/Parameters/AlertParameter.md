# AlertParameter

AlertParameter holds the alert's name.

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
| Name | variable | String: UTF-16 in every format that can hold `0x00F3` ("which is an *Alert E-mail*"), which needs version 1100000. The alert's name, a U+0001 character, and the text that identifies messages from the alert. |

Outlook splits Name at the last U+0001. The part before it is the alert's name, which Outlook shows in the rule. The part after it identifies messages from the alert: Outlook looks for it in their transport headers ([`0x00F3`](../Elements/0x00F3.md#alert-e-mail)). In the sample (`Conditions/AlertCondition`) the second part is a GUID: `Alert from "Home" about "Documents (All Changes)"` U+0001 `{1D7EAA7A-B10A-485D-A8E9-5B3D611597E1}`.

## Versions

Outlook 2003 added it, and the layout is the same in every version since. Its string is UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2002 | Not in this version | — | — |  |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | Reads and writes this layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00F3`](../Elements/0x00F3.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

Alerts fill it in, not the wizard: only an alert makes "which is an *Alert E-mail*" (`0x00F3`).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version |  |
| Outlook 2003 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition, as in Outlook 2003. The wizard can't add the condition to a rule itself ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition, as in Outlook 2003 and 2007. The wizard can't add the condition to a rule itself ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition, as in Outlook 2003 to 2010. The wizard can't add the condition to a rule itself ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition, as in Outlook 2003 to 2013. The wizard can't add the condition to a rule itself ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition. The wizard can't add the condition to a rule itself ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition. The wizard can't add the condition to a rule itself ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition. The wizard can't add the condition to a rule itself ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The Manage Alerts page (2302) and its New Alert (2334) and Alert Properties (2335) dialogs make the alerts that create the condition. The wizard can't add the condition to a rule itself ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
