# ProfileStampParameter

ProfileStampParameter holds the GUID that identifies a computer.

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
| Stamp | 16 | The GUID of the computer that "this computer" refers to. Files exported from the same computer have the same GUID. |

The condition matches when Stamp equals this computer's ID ([`0x00EF`](../Elements/0x00EF.md#this-computer)). The ID also follows the rule to the Exchange server, in the server rule's provider name ([Server rules §2](../ServerRules.md#2-uploading-rules)).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. It has no strings, so its bytes are the same in every format. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Ran it | G2, 1000000 | — | Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | — | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00EF`](../Elements/0x00EF.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The user doesn't choose the value. Outlook sets it when the condition is added to a rule, and adds the condition itself to some rules.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "run *a script*" (`0x014B`), "play *a sound*" (`0x0136`) or "start *application*" (`0x0149`) ([`0x00EF`](../Elements/0x00EF.md#in-the-rules-wizard)). Importing a rules file replaces the file's ID with this computer's ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003–2007 | Read the code | Outlook adds the condition itself to a rule with an element tied to this computer, such as "play *a sound*" (`0x0136`), in a set of rules whose mask lacks bit `0x1`, as Outlook's own sets always do ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2010–Microsoft 365 | Read the code | It has no dialog and nothing to edit. The value is this computer's ID, set when the condition is added to a rule. Outlook also adds the condition itself when the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`), "run *a script*" (`0x014B`), an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`). It does so too when a folder chosen for moving or copying is in another store than the rules' own, and when a recipient chosen has the address type `MOBILE`. It takes the condition away again when no such element is left ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
