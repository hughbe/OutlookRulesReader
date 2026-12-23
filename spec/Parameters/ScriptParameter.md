# ScriptParameter

ScriptParameter holds the name of the VBA procedure to run, and a second string from the same entry of Outlook's list of procedures.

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
| Name | variable | String. The procedure's full name, such as `Project1.CustomMailMessageRule`. Outlook passes this string to VBA and shows it in the rule. |
| Function | variable | String. The entry's second string. Outlook stores and copies it but doesn't use it to run the script. It is the same as Name in every sample. |

Outlook 2002–2024 and Microsoft 365 run the procedure that Name names ([`0x014B`](../Elements/0x014B.md#running)). The Rules Wizard fills in both strings from Outlook's list of VBA procedures ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. `0x014B` needs version 1000000, so its strings are UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string), [§9.4](../Rules.md#94-exporting-to-older-formats)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x014B`](../Elements/0x014B.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a list of VBA procedures.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002–Microsoft 365 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function. With no procedures, the dialog clears both ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters), [Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui), [Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.4](../Decompilation.md#94-running-client-rules), [§10.4](../Decompilation.md#104-running-client-rules).
