# FlagColorParameter

FlagColorParameter holds the colour of a message flag.

| | |
|---|---|
| Used by | [`0x0150`](../Elements/0x0150.md) ("flag message with *a colored flag*") |
| Fields after Reserved | `u32` |
| In this library | `FlagColorParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Color | 4 | The flag's colour, one of six. It is a value of `PR_FLAG_ICON` (`0x10950003`), from `1` (purple) to `6` (red), which the action writes to the message ([Running §4](../Running.md#4-actions)). `0` removes the color. |

The rule's description shows the colour's name, and the placeholder "a colored flag" for `0` ([Rules Wizard §3.2](../RulesWizard.md#32-how-outlook-2002-and-later-describe-a-rule)). Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([`0x0151`](../Elements/0x0151.md#follow-up-flags)).

## Versions

Outlook 2003 added it, and every version since has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003–2010 | Ran it | Each version's own load and save functions read and write this layout, in files made with this library. |
| Outlook 2013–Microsoft 365 | Ran it | Each version's own code reads this layout, from rules made with this library ([Decompilation §18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365), [§19](../Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)). |

## In the Rules Wizard

In Outlook 2003 the wizard fills it in from the "Select Flag Color" dialog. Later versions don't offer the action.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003 | Read the code | The "Select Flag Color" dialog (2336) is new. "Flag message using this color" sets Color ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007–Microsoft 365 | Read the code | The wizard no longer offers the action ([`0x0150`](../Elements/0x0150.md#in-the-rules-wizard)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§7.4](../Decompilation.md#74-running-client-rules), [§7.6](../Decompilation.md#76-rules-and-alerts-dialogs).
