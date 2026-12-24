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

Outlook 2002–2024 and Microsoft 365 run the procedure that Name names ([`0x014B`](../Elements/0x014B.md#running)).

## Versions

Outlook 2002 added it, and every version since has this layout. Its strings are ANSI below version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). Outlook writes the element only at 1000000 and above ([Rules §9.4](../Rules.md#94-exporting-to-older-formats)), so only a file from another program can have the ANSI form. Outlook reads that too. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2007's samples are listed on [`0x014B`](../Elements/0x014B.md#samples).

## In the Rules Wizard

The wizard fills it in from a list of VBA procedures.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002–Microsoft 365 | Read the code | The "Select Script" dialog lists the procedures from Outlook's VBA project. Choosing one copies its two strings into Name and Function. With no procedures, the dialog clears both ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.5](../Decompilation.md#85-running-client-rules), [§9.4](../Decompilation.md#94-running-client-rules), [§10.4](../Decompilation.md#104-running-client-rules).
