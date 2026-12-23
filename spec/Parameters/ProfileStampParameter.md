# ProfileStampParameter

ProfileStampParameter holds a GUID.

| | |
|---|---|
| Used by | [`0x00EF`](../Elements/0x00EF.md) ("on this computer only") |
| Fields after Reserved | GUID |
| In this library | `ProfileStampParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Stamp | 16 | GUID identifying the machine that "this computer" refers to. Files exported from the same machine carry the same GUID. |

Outlook 2003 and later match the condition when Stamp equals this computer's ID ([`0x00EF`](../Elements/0x00EF.md#this-computer)). The ID also follows the rule to the Exchange server, in the server rule's provider name ([Server rules §2](../ServerRules.md#2-uploading-rules)).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Read the code | G2, 1000000 | — | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00EF`](../Elements/0x00EF.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The user doesn't choose it: Outlook adds the condition itself.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Importing a rules file replaces the file's ID with this computer's ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003–2007 | Read the code | In a rule set without bit `0x1`, Outlook adds the condition to a rule with an element tied to this computer ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2010 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`), when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
