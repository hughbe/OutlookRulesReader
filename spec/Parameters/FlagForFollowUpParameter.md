# FlagForFollowUpParameter

FlagForFollowUpParameter holds a follow-up day and the flag text.

| | |
|---|---|
| Used by | [`0x0151`](../Elements/0x0151.md) ("flag message for *follow up at this time*") |
| Fields after Reserved | `u32`, StringW |
| In this library | `FlagForFollowUpParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| FollowUp | 4 | `1` = today, `2` = tomorrow, `3` = this week, `4` = next week, `7` = no date, `10` = complete. |
| Action | variable | StringW. Flag text. |

What the action does to the message for each value is in [`0x0151`](../Elements/0x0151.md#follow-up-flags). Values `1`–`6` select a start and due date from a table in Outlook, so `5` and `6` are also valid, though the samples use only `1`–`4`. Outlook 2010's table names them "This Month" and "Next Month".

## Versions

Outlook 2007 added it, and the layout is the same in every version since. Its string is UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2003 | Not in this version | — | — |  |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | Outlook 2007's samples have this layout: [`0x0151`](../Elements/0x0151.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Flag Message dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2003 | Not in this version |  |
| Outlook 2007 | Read the code | The new "Flag Message" dialog (2337), with "Flag to:" and "For:" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2010 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The "Flag Message" dialog (2337) has "Flag to:", ten texts from "Call" to "Review" that starts at "Follow up" and also takes typed text, and "For:", which offers Today, Tomorrow, This Week, Next Week, No Date and Complete. An empty text becomes "Follow up" ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
