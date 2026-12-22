# ServerReplyParameter

ServerReplyParameter holds an entry ID and a name.

| | |
|---|---|
| Used by | [`0x0146`](../Elements/0x0146.md) ("have server reply using *a specific message*") |
| Fields after Reserved | entry ID, String |
| In this library | `ServerReplyParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| MessageEntryID | variable | Counted entry ID of the reply template message, which is stored in the mailbox. |
| Name | variable | String. |

The action is sent to the Exchange server ([Server rules §3](../ServerRules.md#3-server-forms-of-elements)). When Outlook runs it itself, it uses its "reply using a template" handler ([`0x0146`](../Elements/0x0146.md#running)).

## Versions

Outlook 2000 added it, and the layout is the same in every version since. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Read the code | G1, 970812 or 980413 | ANSI | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Not checked | G2, 1200000 | UTF-16 |  |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2003, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The user writes the reply in a message window. What the wizard stores from it was seen in no version.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Clicking the underlined words of `0x0146` opens a message window, where the user writes the reply. No rule with it was finished in the runs ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–Microsoft 365 | Not checked |  |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
