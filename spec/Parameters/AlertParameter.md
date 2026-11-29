# AlertParameter

AlertParameter holds the alert's name.

| | |
|---|---|
| Used by | [`0x00F3`](../Elements/0x00F3.md) ("which is an *Alert E-mail*") |
| Fields after Reserved | String |
| In this library | `AlertParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String: UTF-16 in every format that can hold `0x00F3` ("which is an *Alert E-mail*"), which needs version 1100000. The alert's name, a U+0001 character, and the text that identifies messages from the alert. |

Outlook splits Name at the last U+0001. The part before it is the alert's name, which Outlook shows in the rule. The part after it identifies messages from the alert: Outlook looks for it in their transport headers ([`0x00F3`](../Elements/0x00F3.md#alert-e-mail)). In the sample (`Conditions/AlertCondition`) the second part is a GUID: `Alert from "Home" about "Documents (All Changes)"` U+0001 `{1D7EAA7A-B10A-485D-A8E9-5B3D611597E1}`.

## Versions

The layout is the same in every version. Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format, so the table stops changing there.

| Version | Format it writes | Strings | This layout |
|---|---|---|---|
| Outlook 97 | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Read and written by running Outlook 97: every Outlook 97 sample came back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | G1, 970812 | ANSI | The same layout as Outlook 2000's, whose code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | G1, 970812 or 980413 | ANSI | Checked ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | G2, 1000000 | UTF-16 | Checked ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | G2, 1100000 | UTF-16 | Its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | G2, 1200000 | UTF-16 | Not traced. |
| Outlook 2010 | G2, `0x140000` | UTF-16 | Checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Outlook 2010's format (G2, `0x140000`) | UTF-16 | Checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Outlook 2010's format (G2, `0x140000`) | UTF-16 | The same parameter classes as Outlook 2024; not compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
