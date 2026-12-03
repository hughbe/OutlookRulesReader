# CustomActionParameter

CustomActionParameter holds four strings.

| | |
|---|---|
| Used by | [`0x013F`](../Elements/0x013F.md) ("perform *a custom action*") |
| Fields after Reserved | four Strings |
| In this library | `CustomActionParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Location | variable | String. The DLL implementing the action. |
| Name | variable | String. |
| Options | variable | String. |
| Value | variable | String. |

Outlook 97's dialog lists the custom actions registered on the computer, and choosing one sets Name to the action's name and Location to its registry data as it is, for example `4.0;C:\TOOLS\ARCH.DLL;3`. Options and Value stay empty, and Finish accepts them so. The dialog's Change button asks the action's DLL for them: Options is the command the action gets when it runs, and Value is the display name shown in the rule's description ([0x013F: The custom action interface](../Elements/0x013F.md#the-custom-action-interface)). Each is up to 255 characters.

Outlook 2013–2024 still read and write this layout, but no longer run the action ([Rules §7.4](../Rules.md#74-actions)).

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

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
