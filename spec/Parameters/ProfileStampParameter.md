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

Outlook 2002 added it, and every version since has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

**Import Rules replaces the ID.** Outlook 2002–2024 and Microsoft 365 put this computer's ID in place of the one in the file, so an imported rule runs on the computer that imported it. Outlook's own copy of the rules keeps its ID ([Decompilation §22.22](../Decompilation.md#2222-the-same-files-in-every-version)).

Outlook 2007's samples are listed on [`0x00EF`](../Elements/0x00EF.md#samples).

## In the Rules Wizard

The user doesn't choose the value. There is no dialog and nothing to edit. Outlook sets the value to this computer's ID when the condition is added to a rule, and adds the condition itself to some rules.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002 | Read the code | Adds the condition when the user ticks "run *a script*" (`0x014B`), "play *a sound*" (`0x0136`) or "start *application*" (`0x0149`) ([`0x00EF`](../Elements/0x00EF.md#in-the-rules-wizard)). |
| Outlook 2003–2007 | Read the code | Adds the condition to a rule with an element tied to this computer, such as "play *a sound*" (`0x0136`), in a set of rules whose mask lacks bit `0x1`, as Outlook's own sets always do ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2010–Microsoft 365 | Read the code | Adds the condition when something in the rule needs it (next list), and takes it away again when nothing does. |

Outlook 2010 and later add the condition when:

* the user ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`) or "run *a script*" (`0x014B`);
* the user ticks an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`);
* a folder chosen for moving or copying is in another store than the rules' own;
* a recipient chosen has the address type `MOBILE`.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007).
