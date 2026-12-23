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
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| FolderEntryID | variable | Counted entry ID of the target folder. |
| StoreEntryID | variable | Counted entry ID of the store that holds the folder. |
| FolderName | variable | String. Display name. |
| SecondaryStore | 4 | Added in version 970718, so it is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0). Outlook 98–2024 check the version. In the samples it is `0` when the folder is in the Exchange mailbox and `1` when it is in Personal Folders. Outlook 2010 sets it to `1` when the folder is in another store than the one the rules belong to, if that store is the Exchange mailbox or can hold server rules, and to `0` otherwise ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |

## Versions

The layout is the same in every version, except that Outlook 97's formats have no SecondaryStore. Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format, so the table stops changing there.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | No SecondaryStore. Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). `Outlook98_MoveToFolder.rwz` and `Outlook98_MoveCopyToFolder.rwz`. Outlook 2000's code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003. `Outlook2007_MoveToFolder_Default.rwz`, `Outlook2007_MoveCopyToFolder_Default.rwz` and their `_2002` exports. |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | Like Outlook 2007, but sets SecondaryStore to `0` when loading an older stream. Checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from Outlook's folder chooser.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Takes the folder's and the store's entry IDs and the folder's display name from the chooser, or the store's name for the top of the store's folders. Refuses a folder the user can't change ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). When the dialog shows the rule, Outlook 97 checks the folder again and sets FolderName to its current name. A folder it can't find in the profile's stores, or can't change, is emptied: both entry IDs and FolderName become empty, and the rule gets Enabled `0` and RunError `1` ([Rules Wizard §4](../RulesWizard.md#4-import-export-and-folders-in-outlook-97)). |
| Outlook 98 | Ran it | Outlook 98's own folder chooser gave a folder under the mailbox's top folder, shown by its name, "Projects" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | A folder under the mailbox's top folder, chosen in Outlook's folder chooser, was shown by its name, "Projects" ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | Outlook's folder chooser opens at the current folder. The user must be able to create items in the folder chosen: otherwise Outlook says "You don't have appropriate permissions for this folder.". It stores the folder's and the store's entry IDs and the folder's name, which the description shows. In a multilingual setup, it also warns about a store that doesn't support Unicode ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. A folder where the user can't create items is refused with "You don't have appropriate permissions for this folder." In a rule at version 1000000 or later, when the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" The parameter stores the entry IDs of the folder and its store, and the folder's name ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). In a rule at version 1000000 or later, when the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" The parameter stores the entry IDs of the folder and its store, and the folder's name ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). When the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" The parameter stores the entry IDs of the folder and its store, and the folder's name. SecondaryStore becomes `1` when the folder is in another store than the rules' own ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). When the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" The parameter stores the entry IDs of the folder and its store, and the folder's name. SecondaryStore becomes `1` when the folder is in another store than the rules' own ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). When the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" The parameter stores the entry IDs of the folder and its store, and the folder's name. SecondaryStore becomes `1` when the folder is in another store than the rules' own ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). When the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" With Windows Information Protection on, Outlook can also refuse a folder whose store has another work identity than the rules' store. The parameter stores the entry IDs of the folder and its store, and the folder's name. SecondaryStore becomes `1` when the folder is in another store than the rules' own ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | A folder dialog titled "Rules and Alerts" opens at the folder the rule already has. Three kinds of folder are refused: one where the user can't create items ("You don't have appropriate permissions for this folder."), a read-only one ("Cannot copy or move messages to a read-only folder.") and a special one (""*name*" is a special folder. You cannot move or copy items into this folder."). When the user's own store holds Unicode and the chosen folder's store doesn't, Outlook can ask "This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?" With Windows Information Protection on, Outlook can also refuse a folder whose store has another work identity than the rules' store. The parameter stores the entry IDs of the folder and its store, and the folder's name. SecondaryStore becomes `1` when the folder is in another store than the rules' own ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024–Microsoft 365 | Not checked |  |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
