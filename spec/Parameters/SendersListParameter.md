# SendersListParameter

SendersListParameter holds the name of a senders list.

| | |
|---|---|
| Used by | [`0x00E9`](../Elements/0x00E9.md) ("from senders on my *Exception List*"), [`0x00EB`](../Elements/0x00EB.md) ("suspected to be junk e-mail or from *Junk Senders*") and [`0x00EC`](../Elements/0x00EC.md) ("containing adult content or from *Adult Content Senders*") |
| Fields after Reserved | String8 |
| In this library | `SendersListParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

These elements exist only in G1. [`0x00EA`](../Elements/0x00EA.md), the older form of `0x00EB`, carries one too.

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String8. Observed values: `Exception List`, `Junk Senders` and `Adult Content Senders`. |

Outlook 98's junk filter isn't stored in the file ([Storage §2.3](../Storage.md#23-outlook-98s-junk-filter)), and Outlook 98–2002 test the junk-mail conditions with a property of the message rather than this name ([`0x00EB`](../Elements/0x00EB.md#junk-mail)).

Outlook 2010–2024 no longer have a layout of their own for these parameters: they read and write them as Reserved and one String, which gives the same bytes. Their UI texts and the list names (`Exception List`, `Junk Senders`, `Adult Content Senders`) are gone from the resources.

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

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§4.4](../Decompilation.md#44-running-client-rules), [§9.2](../Decompilation.md#92-definitions-and-parameters).
