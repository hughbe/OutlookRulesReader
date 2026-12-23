# FlagForFollowUpParameter

FlagForFollowUpParameter holds the time to follow up and the flag's text.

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
| FollowUp | 4 | When to follow up. `1` is today, `2` tomorrow, `3` this week, `4` next week, `7` no date and `10` complete. |
| Action | variable | StringW. The flag's text. |

What the action does to the message for each value is in [`0x0151`](../Elements/0x0151.md#follow-up-flags). Values `1`–`6` select a start and due date from a table in Outlook, so `5` and `6` are also valid, though the dialog doesn't offer them. Outlook 2010's table names them "This Month" and "Next Month". The one sample has `10`.

## Versions

Outlook 2007 added it, and the layout is the same in every version since. Its string is UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2003 | Not in this version | — | — |  |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x0151`](../Elements/0x0151.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Flag Message dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2003 | Not in this version |  |
| Outlook 2007 | Read the code | The "Flag Message" dialog (2337) is new. It has "Flag to:" and "For:" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2010–Microsoft 365 | Read the code | The "Flag Message" dialog (2337) has two boxes. "Flag to:" lists ten texts, from "Call" to "Review", starts at "Follow up" and also takes typed text. An empty text becomes "Follow up". "For:" offers Today, Tomorrow, This Week, Next Week, No Date and Complete ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
