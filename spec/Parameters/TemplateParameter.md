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
| Outlook 97 | Ran it | The Open dialog shows Outlook templates (`*.oft`) and starts in the rules' template directory. The path is kept as chosen ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Office's file dialog gives the path, which the rule's description shows whole. TemplateDirectory has no final backslash ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | A dialog of Outlook's own, with "User Templates in File System" in its Look In list, leads to Office's file dialog. The rule's description shows the path whole ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–Microsoft 365 | Read the code | Outlook's own dialog chooses the template file. |

## Evidence

Decompilation notes, with its parameter kind in Outlook 97: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes).
