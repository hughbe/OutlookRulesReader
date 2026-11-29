# TimeParameter

Two optional dates: after and before.

| | |
|---|---|
| Used by | [`0x00E1`](../Elements/0x00E1.md) received *in a specific date span*, and its exception `0x020D` |
| Fields after Reserved | HasAfter, After, HasBefore, Before |
| Size | 36 bytes, in every generation |
| In this library | `TimeParameter` |

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| HasAfter | 4 | Non-zero if the After bound applies. |
| After | 12 | [OleDateTime](../Rules.md#24-oledatetime). |
| HasBefore | 4 | Non-zero if the Before bound applies. |
| Before | 12 | OleDateTime. |

## Values

* **The dates are days.** Outlook 97 tests "after the end of the After day" and "no later than the start of the Before day", whatever time of day is stored ([0x00E1](../Elements/0x00E1.md#running)). Outlook 97's dialog writes the chosen day at midnight ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Outlook 98 writes After at 23:59 on the chosen day and Before at midnight.
* **Time zone.** After and Before carry no time zone. From Outlook 2016's later updates, and in Outlook 2019–2024 and Microsoft 365, Outlook converts the message's received time from UTC to this computer's local time before comparing it with them, so **[Inferred]** they are local times.
* **A bound that doesn't apply** still has a date stored; it is ignored.

## Versions

The layout is the same in every version. It has no strings, so its bytes are also the same in every format: it doesn't change when strings switch from ANSI to UTF-16 at version 1000000 (Outlook 2002's format). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Version | Format it writes | This layout |
|---|---|---|
| Outlook 97 | Its exports (G0, no stamp) and its own copy (G1, 970102) | Read and written by running Outlook 97: every Outlook 97 sample came back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Its parameter class: [§3.2](../Decompilation.md#32-parameter-classes). |
| Outlook 98 | G1, 970812 | The same layout: Outlook 2000's code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | G1, 970812 or 980413 ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)) | Checked: reads and writes this layout ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | G2, 1000000 | Checked ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | G2, 1100000 | The same layout: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | G2, 1200000 | Not traced. Outlook 2007's samples have this layout. |
| Outlook 2010 | G2, `0x140000` | Checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Outlook 2010's format (G2, `0x140000`) | Checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Outlook 2010's format (G2, `0x140000`) | The same parameter classes as Outlook 2024; not compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## Evidence

* Outlook 97's parameter kind for it, `0x15`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* The Outlook 2016 update's reading of the four fields: [Decompilation §11.7](../Decompilation.md#117-the-2021-update).
