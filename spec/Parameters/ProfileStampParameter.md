# ProfileStampParameter

ProfileStampParameter holds a GUID.

| | |
|---|---|
| Used by | [`0x00EF`](../Elements/0x00EF.md) ("on this computer only") |
| Fields after Reserved | GUID |
| In this library | `ProfileStampParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Stamp | 16 | GUID identifying the machine that "this computer" refers to. Files exported from the same machine carry the same GUID. |

Outlook 2003 and later match the condition when Stamp equals this computer's ID ([`0x00EF`](../Elements/0x00EF.md#this-computer)). The ID also follows the rule to the Exchange server, in the server rule's provider name ([Server rules §2](../ServerRules.md#2-uploading-rules)).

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

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
