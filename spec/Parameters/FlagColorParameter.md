# FlagColorParameter

FlagColorParameter holds a flag colour.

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
| Color | 4 | The flag colour, chosen from a list of six colours, `1`–`6`: a `PR_FLAG_ICON` value (`1` = purple … `6` = red), which the action writes to the message ([Running §4](../Running.md#4-actions)). Outlook 2003 shows the colour's name, or nothing for `0`; a colour of `0` removes the colour. Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([FlagForFollowUpParameter](FlagForFollowUpParameter.md)). |

---

## Versions

Outlook 2003 added it, and the layout is the same in every version since. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2002 | Not in this version | — | — |  |
| Outlook 2003 | Read the code | G2, 1100000 | — | Reads and writes this layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Read the code | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007 reads and writes it as Reserved and one number of 4 bytes ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2003, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the "Select Flag Color" dialog, while it offers the action.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version |  |
| Outlook 2003 | Read the code | The new "Select Flag Color" dialog (2336), "Flag message using this color" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007–2024 | Read the code | The wizard no longer offers the action ([`0x0150`](../Elements/0x0150.md#in-the-rules-wizard)). |
| Microsoft 365 | Read the code | The wizard no longer offers the action ([`0x0150`](../Elements/0x0150.md#in-the-rules-wizard)) ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§7.4](../Decompilation.md#74-running-client-rules), [§7.6](../Decompilation.md#76-rules-and-alerts-dialogs).
