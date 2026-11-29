# EventParameter

EventParameter holds flags for when the rule runs.

| | |
|---|---|
| Used by | [`0x0190`](../Elements/0x0190.md) ("apply this rule *after the message arrives*") |
| Fields after Reserved | Flags |
| In this library | `EventParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Flags | 4 | When the rule runs. A bitmask; the UI joins set bits with " or ". `0x01` = after the message arrives, `0x04` = after I send the message, `0x08` = after the server receives the message. |

Observed values: `0x01` (272 rules) and `0x04` (6 rules).

What each bit means was traced only in Outlook 97. Outlook 98–2024 read and write this parameter the same way. Outlook 98's resources still offer all three choices, including "after the server receives the message". Outlook 2003–2016 offer only "after the message arrives" and "after I send the message" (Outlook 2010 and 2013 name their blank-rule templates "Apply rule on messages I receive" and "Apply rule on messages I send"). When Outlook 2003–2016 run rules, `0x01` matches received messages and `0x04` sent ones ([Running §1](../Running.md#1-when-rules-run)).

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

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions), [§7.4](../Decompilation.md#74-running-client-rules), [§9.2](../Decompilation.md#92-definitions-and-parameters).
