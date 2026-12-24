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

Outlook 2002 added it, and every version since has this layout. Its strings are always UTF-16 ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The older formats, with ANSI strings, never hold it. Outlook 2002 and every later version leave a rule with this condition out of a file for Outlook 98 or 2000 ([Rules §9.4](../Rules.md#94-exporting-to-older-formats)).

Outlook 2007's samples are listed on [`0x00F0`](../Elements/0x00F0.md#samples).

## In the Rules Wizard

The wizard fills it in from the Add Address List dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Not in this version | |
| Outlook 2002 | Read the code | The dialog lists every address list of the address book, indented by its level. Choosing one stores its `PR_ENTRYID` (`0x0FFF0102`) and `PR_DISPLAY_NAME` (`0x3001001F`). |
| Outlook 2003–Microsoft 365 | Read the code | The dialog lists the address lists of the address book. The parameter stores the chosen list's entry ID and name. |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
