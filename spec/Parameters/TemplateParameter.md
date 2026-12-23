# TemplateParameter

TemplateParameter holds the path of the template to reply with. Outlook keeps it in a parameter class of its own. Its layout is the same as that of the other one-String parameters ([Parameters](README.md)).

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
| Value | variable | String: the template's path. |

Outlook 97's wizard stores the path chosen in the Open dialog as it is. It also stores the template's folder as the rules' TemplateDirectory ([Rules §6](../Rules.md#6-rulesfooter)) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. Outlook 97 makes it with parameter kind `0x05`. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x012F`](../Elements/0x012F.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x012F`](../Elements/0x012F.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x012F`](../Elements/0x012F.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a file dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Open dialog "Select a Reply Template", for Outlook templates (\*.oft), starting in the rules' template directory. The path is kept as chosen ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Office's file dialog gave the template's path, which the wizard stores and shows whole, and the template's folder became the footer's TemplateDirectory, with no final backslash ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | A dialog of Outlook's own, "Select a Reply Template", with "User Templates in File System" in its Look In list, leads to Office's file dialog. That gave the template's path, which the wizard stores and shows whole. The template's folder became the footer's TemplateDirectory ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | Outlook's own dialog, "Select a Reply Template", gives the template's path, which the wizard stores and shows whole. The path's folder becomes the footer's TemplateDirectory ([Rules §6](../Rules.md#6-rulesfooter)) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | Outlook's "Select a Reply Template" dialog chooses the template file. The parameter stores the whole path. The file's folder becomes the TemplateDirectory of the rules file ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes).
