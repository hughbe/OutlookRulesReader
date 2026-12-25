# TemplateParameter

TemplateParameter holds the path of the template to reply with. Its layout is the same as that of the other parameters with one String ([Parameters](README.md)).

| | |
|---|---|
| Used by | [`0x012F`](../Elements/0x012F.md) ("reply using *a specific template*") |
| Fields after Reserved | String |
| In this library | `TemplateParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String. The template's path. |

## Versions

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x012F`](../Elements/0x012F.md#samples).

## In the Rules Wizard

The wizard fills it in from a file dialog, "Select a Reply Template". It stores the template's whole path, and stores the template's folder in the footer as TemplateDirectory ([Rules §6](../Rules.md#6-rulesfooter)).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Windows' Open dialog lists Outlook templates (`*.oft`) and starts in TemplateDirectory. The path is kept as chosen ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Office's file dialog starts in TemplateDirectory. The rule's description shows the path whole ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | Outlook's own dialog has the places "Standard Templates", where it starts, and "User Templates in File System". The second leads to Office's file dialog. The rule's description shows the path whole ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–Microsoft 365 | Ran it | Outlook's own dialog, with the same two places. Whether it leads to Office's file dialog wasn't checked. |

**Where the dialog starts.**

* **Outlook 97** starts in `..\templates\outlook`, seen from its own folder, while TemplateDirectory is empty. It starts in its own folder when the stored folder is gone.
* **Outlook 98** starts in My Documents while TemplateDirectory is empty.
* **Outlook 2000–2024 and Microsoft 365** don't use TemplateDirectory. "User Templates in File System" lists the `.oft` files in the user's own folder, `%APPDATA%\Microsoft\Templates`.

**A path that is typed.** Outlook 97 and 98 take only a file that exists. Later versions take any path, and change one whose folder doesn't exist ([Outlook bugs §80](../OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there)).

**Cancel** leaves the template and TemplateDirectory as they were. In Outlook 2002, a value that was never set gets an empty path. Every version treats an empty path as a value that isn't set.

## Evidence

Decompilation notes, with its parameter kind in Outlook 97: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes). The dialog in every version: [§22.43](../Decompilation.md#2243-the-dialog-for-a-reply-template).
