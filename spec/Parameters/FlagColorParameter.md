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
| Color | 4 | The flag's colour, one of six. It is a value of `PR_FLAG_ICON` (`0x10950003`), from `1` (purple) to `6` (red), which the action writes to the message ([Running §4](../Running.md#4-actions)). `0` removes the colour. |

Outlook 2003 shows the colour's name in the rule's description, or nothing for `0`. Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([`0x0151`](../Elements/0x0151.md#follow-up-flags)).

## Versions

Outlook 2003 added it, and the layout is the same in every version since. It has no strings, so its bytes are the same in every format. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2002 | Not in this version | — | — |  |
| Outlook 2003 | Ran it | G2, 1100000 | — | Outlook 2003's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags), [§7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags)). It is Reserved and one number of 4 bytes ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010. Each version's own code read this layout from rules made with this library ([Decompilation §18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365), [§19](../Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

In Outlook 2003 the wizard fills it in from the "Select Flag Color" dialog. Later versions don't offer the action.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version |  |
| Outlook 2003 | Read the code | The "Select Flag Color" dialog (2336), "Flag message using this color", is new and sets Color ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007–Microsoft 365 | Read the code | The wizard no longer offers the action ([`0x0150`](../Elements/0x0150.md#in-the-rules-wizard), [Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§7.4](../Decompilation.md#74-running-client-rules), [§7.6](../Decompilation.md#76-rules-and-alerts-dialogs).
