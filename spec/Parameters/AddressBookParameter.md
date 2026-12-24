# AddressBookParameter

AddressBookParameter holds the entry ID and the name of an address list.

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
| Name | variable | String. The address list's name. |

How Outlook tests the condition is in [`0x00F0`](../Elements/0x00F0.md#address-books).

## Versions

Outlook 2002 added it, and the layout is the same in every version since. Its strings are always UTF-16 ([Rules §2.2](../Rules.md#22-string)). The older formats, with ANSI strings, never hold it: Outlook 2002 and every later version leave a rule with this condition out of a file for Outlook 98 or 2000 ([Rules §9.4](../Rules.md#94-exporting-to-older-formats)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2000 | Not in this version | — | — |  |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00F0`](../Elements/0x00F0.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Add Address List dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version |  |
| Outlook 2002 | Read the code | The Add Address List dialog lists every address list of the address book, indented by its level. Choosing one stores its `PR_ENTRYID` (`0x0FFF0102`) and `PR_DISPLAY_NAME` (`0x3001001F`) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003–Microsoft 365 | Read the code | The Add Address List dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element), [§8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
