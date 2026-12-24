# FlagForFollowUpParameter

FlagForFollowUpParameter holds the time to follow up and the flag's text.

| | |
|---|---|
| Used by | [`0x0151`](../Elements/0x0151.md) ("flag message for *follow up at this time*") |
| Fields after Reserved | `u32`, String |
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
| FollowUp | 4 | When to follow up (next table). |
| Action | variable | String. The flag's text. |

| FollowUp | Meaning |
|---|---|
| `1` | Today |
| `2` | Tomorrow |
| `3` | This week |
| `4` | Next week |
| `5`, `6` | "This Month" and "Next Month" in Outlook 2010's table. The dialog doesn't offer them. |
| `7` | No date |
| `10` | Complete. The one sample has this value. |

Values `1`–`6` select a start and due date from a table in Outlook, so `5` and `6` are also valid. What the action does to the message for each value is in [`0x0151`](../Elements/0x0151.md#follow-up-flags).

## Versions

Outlook 2007 added it, and every version since has this layout. Its string is ANSI below version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). Outlook writes the element only at 1200000 and above, so only a file from another program can have the ANSI form. Outlook reads that too. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2003 | Not in this version | |
| Outlook 2007–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2007's samples are listed on [`0x0151`](../Elements/0x0151.md#samples).

## In the Rules Wizard

The wizard fills it in from the Flag Message dialog (2337).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2003 | Not in this version | |
| Outlook 2007 | Read the code | The dialog is new, with "Flag to:" and "For:" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2010–Microsoft 365 | Read the code | "Flag to:" lists ten texts, from "Call" to "Review", starts at "Follow up" and also takes typed text. An empty text becomes "Follow up". "For:" offers Today, Tomorrow, This Week, Next Week, No Date and Complete. |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
