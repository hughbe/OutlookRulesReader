# FolderParameter

FolderParameter holds the folder's and store's entry IDs and the folder's name.

| | |
|---|---|
| Used by | [`0x012C`](../Elements/0x012C.md) ("move it to the *specified* folder") and [`0x0139`](../Elements/0x0139.md) ("move a copy to the *specified* folder") |
| Fields after Reserved | two entry IDs, String, `u32` |
| In this library | `FolderParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| FolderEntryID | variable | Counted entry ID of the target folder. |
| StoreEntryID | variable | Counted entry ID of the store that holds the folder. |
| FolderName | variable | String. Display name. |
| SecondaryStore | 4 | Added in version 970718, so it is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0). Outlook 98–2024 check the version; Outlook 2010 sets the field to `0` when loading an older stream. **[Unknown]** Always `1` observed. |

Outlook 97's wizard fills the parameter from Outlook's folder chooser: the folder's and the store's entry IDs and the folder's display name, or the store's for the top of the store's folders. It refuses a folder the user can't change ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

Outlook 97 checks the folder when its Rules Wizard dialog shows the rule. It sets FolderName to the folder's current display name, or the store's for the top of the store's folders. A folder it can't find in the profile's stores, or can't change, is emptied: both entry IDs and FolderName become empty, and the rule gets Enabled `0` and RunError `1` ([Rules Wizard §4](../RulesWizard.md#4-import-export-and-folders-in-outlook-97)).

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

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
