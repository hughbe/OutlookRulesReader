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
| Outlook 2002 | Ran it | Adds the condition as some elements are ticked. Never takes it out. |
| Outlook 2003–Microsoft 365 | Ran it | Adds the condition as some elements are ticked or their values are chosen. Takes it out when some other values are chosen. |

### What adds the condition and takes it out

| What the user does | Outlook 2002 | Outlook 2003 | Outlook 2007 and later |
|---|---|---|---|
| Ticks "play *a sound*" (`0x0136`), "start *application*" (`0x0149`) or "run *a script*" (`0x014B`) | Adds it | Adds it | Adds it |
| Ticks an account element (`0x00EE`, `0x0214`) or an address book element (`0x00F0`, `0x0215`) | Nothing | Adds it | Adds it |
| Chooses the value of one of these elements | Nothing | Adds it | Adds it |
| Chooses a folder to move or copy to | Nothing | Adds it or takes it out | Adds it or takes it out |
| Chooses people to forward to (`0x012E`, `0x0147`), to redirect to (`0x0144`) or to Cc (`0x013C`) | Nothing | Nothing | Adds it or takes it out |
| Unticks an element that added it, or changes another value | Nothing | Nothing | Nothing |

* **Older rules.** Ticking an element adds the condition only to a rule of version 1000000 or later.
* **A folder** goes by the SecondaryStore that Outlook saves with it ([FolderParameter](FolderParameter.md#layout)). With `1` Outlook adds the condition, and with `0` it takes it out.
* **People** go by their address type. If one has the type `MOBILE`, in any mix of upper and lower case, Outlook adds the condition. If none has, Outlook takes it out. In a rule with "play a sound" the condition stays.
* **A script** wasn't chosen in any version, because that needs Visual Basic. The program can't be chosen from Outlook 2019 ([`0x0149`](../Elements/0x0149.md#in-the-rules-wizard)).

Outlook says nothing when it takes the condition out ([Outlook bugs §89](../OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007), [§22.57](../Decompilation.md#2257-on-this-computer-only-and-the-files-of-a-sound-and-a-program).
