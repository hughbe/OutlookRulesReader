# FolderParameter

FolderParameter holds the entry IDs of a folder and its store, and the folder's name.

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
| FolderName | variable | String. The folder's display name. |
| SecondaryStore | 4 | In the samples, `0` when the folder is in the Exchange mailbox and `1` when it is in Personal Folders. |

**SecondaryStore** was added in version 970718. It is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0). Outlook 98–2024 and Microsoft 365 check the version before they read it.

Outlook 2010 sets it to `1` when the folder is in another store than the one the rules belong to, if that store is the Exchange mailbox or can hold server rules, and to `0` otherwise ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)).

## Versions

Every version has this layout, except that Outlook 97's formats have no SecondaryStore. FolderName is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte, without SecondaryStore. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–2007 | Ran it | Each version's own load and save functions read and write this layout. |
| Outlook 2010–Microsoft 365 | Ran it | Like Outlook 2007, but sets SecondaryStore to `0` when it loads a file from before version 970718. |

The samples from Outlook 98 and 2007 are listed on [`0x012C`](../Elements/0x012C.md#samples) and [`0x0139`](../Elements/0x0139.md#samples).

## In the Rules Wizard

The wizard fills it in from Outlook's folder chooser, and the rule's description shows the folder's name.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Takes both entry IDs and the folder's display name from the chooser, or the store's name for the top of the store's folders. It refuses a folder the user can't change ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | Outlook's folder chooser gives the folder, shown by its name ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule), [§13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The chooser opens at the current folder. A folder where the user can't create items is refused. |
| Outlook 2003 | Read the code | Like Outlook 2002. The dialog is titled "Rules and Alerts". |
| Outlook 2007 | Read the code | Like Outlook 2003, but read-only and special folders are refused too. |
| Outlook 2010–2016 | Read the code | Like Outlook 2007, but also sets SecondaryStore ([Layout](#layout)), and the question about Unicode comes for a rule at any version. |
| Outlook 2019–Microsoft 365 | Read the code | Like Outlook 2010, but with Windows Information Protection on, it can also refuse a folder whose store has another work identity than the rules' store. |

### Messages

These were read from the code.

| Folder | Version | Message |
|---|---|---|
| The user can't create items in it | Outlook 2002 and later | "You don't have appropriate permissions for this folder." |
| Read-only | Outlook 2007 and later | "Cannot copy or move messages to a read-only folder." |
| Special | Outlook 2007 and later | ""*name*" is a special folder. You cannot move or copy items into this folder." |

**A store without Unicode.** Outlook 2002 warns about one in a multilingual setup. Outlook 2003 and later can ask a question:

> This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?

They ask it when the user's own store holds Unicode and the chosen folder's store doesn't. In Outlook 2003 and 2007 the rule must also be at version 1000000 or later.

### Checking the folder again in Outlook 97

When the dialog shows a rule, Outlook 97 checks its folder again and sets FolderName to the folder's current name. If it can't find the folder in the profile's stores, or the user can't change it, both entry IDs and FolderName become empty. The rule then gets Enabled `0` and RunError `1` ([Rules Wizard §4](../RulesWizard.md#4-import-export-and-folders-in-outlook-97)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters).
