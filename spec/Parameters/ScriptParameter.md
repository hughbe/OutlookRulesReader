# ScriptParameter

ScriptParameter holds two strings.

| | |
|---|---|
| Used by | [`0x014B`](../Elements/0x014B.md) ("run *a script*") |
| Fields after Reserved | two Strings |
| In this library | `ScriptParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String. The full name of the VBA procedure to run, such as `Project1.CustomMailMessageRule`. This is the string Outlook passes to VBA and shows in the rule. |
| Function | variable | String, like Name. A second string from the same macro-list entry. Outlook stores and copies it but doesn't use it to run the script. Observed equal to Name. |

Outlook 2002–2024 read and write it in this order, and run the procedure that Name names ([`0x014B`](../Elements/0x014B.md#running)). The Rules Wizard fills in both strings from Outlook's list of VBA procedures ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x014B`](../Elements/0x014B.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a list of VBA procedures.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one fills in Name and Function from the list's entry, and with no procedures the dialog clears both ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The "select script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |
| Outlook 2007 | Read the code | The "select script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function, and with no procedures the dialog clears both ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.4](../Decompilation.md#94-running-client-rules), [§10.4](../Decompilation.md#104-running-client-rules).
