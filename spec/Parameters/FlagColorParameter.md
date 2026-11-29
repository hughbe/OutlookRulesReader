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
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Color | 4 | The flag colour, chosen from a list of six colours, `1`–`6`: a `PR_FLAG_ICON` value (`1` = purple … `6` = red), which the action writes to the message ([Running §4](../Running.md#4-actions)). Outlook 2003 shows the colour's name, or nothing for `0`; a colour of `0` removes the colour. Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([FlagForFollowUpParameter](FlagForFollowUpParameter.md)). |

---

## Versions

The layout is the same in every version, and it has no strings, so its bytes are the same in every format too. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Version | Format it writes | This layout |
|---|---|---|
| Outlook 97 | Its exports (G0, no stamp) and its own copy (G1, 970102) | Read and written by running Outlook 97: every Outlook 97 sample came back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | G1, 970812 | The same layout as Outlook 2000's, whose code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | G1, 970812 or 980413 | Checked ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | G2, 1000000 | Checked ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | G2, 1100000 | Its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | G2, 1200000 | Not traced. |
| Outlook 2010 | G2, `0x140000` | Checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Outlook 2010's format (G2, `0x140000`) | Checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Outlook 2010's format (G2, `0x140000`) | The same parameter classes as Outlook 2024; not compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§7.4](../Decompilation.md#74-running-client-rules), [§7.6](../Decompilation.md#76-rules-and-alerts-dialogs).
