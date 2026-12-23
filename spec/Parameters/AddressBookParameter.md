# AddressBookParameter

AddressBookParameter holds an entry ID and a name.

| | |
|---|---|
| Used by | [`0x00F0`](../Elements/0x00F0.md) ("sender is in *specified* Address Book") and `0x0215` ("except if sender is in *specified* Address Book") |
| Fields after Reserved | entry ID, String |
| In this library | `AddressBookParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| EntryID | variable | Counted entry ID ([Rules §2.3](../Rules.md#23-counted-entry-id)) of the address book container. |
| Name | variable | String. |

Outlook 2003–2007 read and write it as Outlook 2002 does. How Outlook tests the condition is in [`0x00F0`](../Elements/0x00F0.md#address-books).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | Reads and writes this layout ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00F0`](../Elements/0x00F0.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

How the wizard fills it in wasn't checked.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002 | Read the code | The "Add Address List" dialog lists every address list of the address book, indented by its level. Choosing one stores its `PR_ENTRYID` (`0x0FFF0102`) and `PR_DISPLAY_NAME` (`0x3001001F`) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The Add Address List dialog lists every address list in the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
