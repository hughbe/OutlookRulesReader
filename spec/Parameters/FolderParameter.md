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
| SecondaryStore | 4 | `0` or `1`, by the store that the folder is in (next table). |

**SecondaryStore** was added in version 970718. It is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0). Outlook 98–2024 and Microsoft 365 check the version before they read it.

| The folder that the user chose | Outlook 98–2007 | Outlook 2010–Microsoft 365 |
|---|---|---|
| In Personal Folders, for rules in the same or another Personal Folders file | `1` | `0` |
| In the Exchange mailbox that has the rules | `0` | `0` |
| In another store than the Exchange mailbox that has the rules | `1` in Personal Folders, `0` in a mailbox | `1` |

From Outlook 2003 this number also decides whether the rule gets the condition "on this computer only" ([ProfileStampParameter](ProfileStampParameter.md#what-adds-the-condition-and-takes-it-out)). The evidence is in [Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element) and [§22.57](../Decompilation.md#2257-on-this-computer-only-and-the-files-of-a-sound-and-a-program).

## Versions

Every version has this layout, except that Outlook 97's formats have no SecondaryStore. FolderName is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte, without SecondaryStore. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–2007 | Ran it | Each version's own load and save functions read and write this layout. |
| Outlook 2010–Microsoft 365 | Ran it | Like Outlook 2007, but sets SecondaryStore to `0` when it loads a file from before version 970718. |

**A folder from Outlook 97** has no SecondaryStore. What a later version does with it depends on the rule's own version ([Rules §9.2](../Rules.md#92-a-rules-own-version)):

* Outlook 98 and 2000 save the rule in their own format, with SecondaryStore `0`.
* Outlook 2002 and later keep the rule at version 970102, and save it without the field.
* An export to an older format has `0` from Outlook 2003 on. Outlook 2002 leaves the field out there too, so its file can't be read ([Outlook bugs §42](../OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)).

These were run with a rule at version 970102 ([Decompilation §22.114](../Decompilation.md#22114-what-a-save-keeps-and-the-dialogs-of-the-values)).

The samples from Outlook 98 and 2007 are listed on [`0x012C`](../Elements/0x012C.md#samples) and [`0x0139`](../Elements/0x0139.md#samples).

## In the Rules Wizard

The wizard fills it in from Outlook's folder chooser, and the rule's description shows the folder's name. The chooser lists all folders in every version, those for calendars and contacts too. It opens on the rule's folder, or on the Inbox when the rule has none. Its New... button makes a folder under the selected one, and the chooser then selects the new folder. That button was tried only in Outlook 97, 98 and 2000.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Takes both entry IDs and the folder's display name from the chooser, or the store's name for the top of the store's folders. It refuses a folder the user can't change ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2003 | Ran it | Takes the same values. It refuses a folder where the user can't create items. |
| Outlook 2007–2016 | Ran it | Like Outlook 2003, but read-only and special folders are refused too. |
| Outlook 2019–Microsoft 365 | Ran it | Like Outlook 2016. With Windows Information Protection on, it can also refuse a folder whose store has another work identity than the rules' store. |

### Folders that are refused

When Outlook refuses a folder, the chooser closes and the rule keeps the folder that it had. In most cases a message says why.

| Folder | Versions | Message |
|---|---|---|
| The user can't change it | Outlook 97 | "You don't have appropriate permissions for this folder." |
| The user can't create items in it | Outlook 98 and later | "You don't have appropriate permissions for this folder." |
| Read-only | Outlook 2007 and later | "Cannot copy or move messages to a read-only folder." |
| Special | Outlook 2007 and later | ""*name*" is a special folder. You cannot move or copy items into this folder." |
| In a store with another work identity, when the organization's policy refuses it | Outlook 2019 and later | None |

How Outlook tells:

* **The user's rights** are in `PR_ACCESS` (`0x0FF40003`). Outlook 97 looks for `MAPI_ACCESS_MODIFY` (`0x1`), and later versions look for `MAPI_ACCESS_CREATE_CONTENTS` (`0x10`).
* **A read-only folder** has bit `0x40` in the flags inside `PR_EXTENDED_FOLDER_FLAGS` (`0x36DA0102`), together with one of the bits `0x4`, `0x80`, `0x100`, `0x200`, `0x800000` and `0x40000000`. Which folders have them wasn't found out.
* **A special folder** has bit `0x10` in the property `0x672D0003`, which has no public name.

### A store without Unicode

> This folder does not support Unicode. Moving Unicode messages to this folder could cause loss of information. Would you like to continue?

Outlook 2002 and later ask this when all of these are true:

* The rules' own store holds Unicode, and the chosen folder's store doesn't. An example is a Personal Folders file of Outlook 2002 or earlier.
* The computer is used in several languages. It has keyboard layouts for two languages, such as English and Russian.
* In Outlook 2002, 2003 and 2007, the rule is at version 1000000 or later. Later versions ask for a rule of any version.

OK takes the folder, and Cancel keeps the rule's old one. The question has a box to turn it off.

### When the folder is renamed or lost

Every version looks for the folder of each rule as the Rules Wizard's window opens.

| The folder | Outlook 97–2002 | Outlook 2003–Microsoft 365 |
|---|---|---|
| Found | The description shows the folder's name as it is now. | The same |
| Found, and it is the top of the store's folders | The description shows the store's name. | The same |
| Lost | The folder is emptied, and the rule gets Enabled `0` and RunError `1`. The window doesn't say so. | The folder is emptied. The rule stays on and is marked "Error", and the window says "One or more rules contain errors. Delete or modify these rules." |

A folder is lost when any of these is true:

* It isn't in the profile's stores, or its server can't be reached.
* The user doesn't have the right that the chooser asks for ([Folders that are refused](#folders-that-are-refused)).
* It is the store's root folder, above the top of the folders that the user sees. This folder keeps its entry IDs, and only its name becomes empty.

**An emptied folder** has two empty entry IDs and an empty FolderName. SecondaryStore is `0`, or `1` from Outlook 2019. The description shows "specified" in its place.

**What OK does.** Up to Outlook 2002 it refuses until the user chooses a folder ([Rules Wizard §4](../RulesWizard.md#4-import-export-and-folders-in-outlook-97)). From Outlook 2003 it saves the rules as they were if the user changed nothing. After a change it asks, and then turns the rule off and saves it without its folder. From Outlook 2010 the rule also gets RunError `1`.

**An imported rule** is checked at once up to Outlook 2002. Later versions show the folder's name from the file, and look for the folder only when OK saves the rules.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§10.2](../Decompilation.md#102-definitions-and-parameters), [§22.58](../Decompilation.md#2258-choosing-a-folder), [§22.60](../Decompilation.md#2260-lost-folders-work-data-and-refused-forwarding).
