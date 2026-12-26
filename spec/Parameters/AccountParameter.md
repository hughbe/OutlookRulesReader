# AccountParameter

AccountParameter holds the name of a mail account and the account's stamp, which identifies it.

| | |
|---|---|
| Used by | [`0x00EE`](../Elements/0x00EE.md) ("through the *specified* account") and `0x0214` ("except through the *specified* account"), from Outlook 2000 |
| Fields after Reserved | String, String8 |
| In this library | `AccountParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| AccountName | variable | String. The account's name. |
| AccountStamp | variable | String8. An account identifier written as a signed decimal number, for example `1285009305` or `-458008816`. |

Outlook matches accounts by AccountStamp and not by name ([`0x00EE`](../Elements/0x00EE.md#accounts)).

Outlook 2002–2024 and Microsoft 365 read AccountStamp as a number and write the number again, so they save an imported `0001` as `1`. Outlook 2000 keeps `0001` ([Decompilation §22.21](../Decompilation.md#2221-files-made-for-one-question)).

## Versions

Outlook 2000 added it, and every version since has this layout. AccountName is ANSI before version 1000000 and UTF-16 from it, and AccountStamp is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Its own load and save functions read and write this layout, in files made with this library. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2007's samples are listed on [`0x00EE`](../Elements/0x00EE.md#samples).

## In the Rules Wizard

The wizard fills it in from the Account dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Doesn't offer the elements that use it, with Corporate or Workgroup mail support ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). An imported rule can have it ([below](#an-imported-rule)). |
| Outlook 2002 | Ran it | The Account dialog (2333) lists the profile's mail accounts, and the first one is chosen when the rule's account isn't there. The parameter stores the chosen account's name and account number ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Ran it | The same as Outlook 2002. Read from the code: the list leaves out HTTP (Hotmail) accounts. |
| Outlook 2010–Microsoft 365 | Ran it | The same as Outlook 2002. |

### An imported rule

Outlook looks the account up by AccountStamp. AccountName doesn't matter.

| Versions | The profile has the account | The profile doesn't have it |
|---|---|---|
| Outlook 2000 | Not checked. Read from the code: the rule gets the account's current name. | The rule comes in turned off, without its value |
| Outlook 2002 | The rule gets the account's current name as it is imported | The same as Outlook 2000 |
| Outlook 2003–Microsoft 365 | The window shows the name from the file, and saves the account's current name | The window shows the name from the file, and the rule is turned on |

When the account isn't there, the value isn't set, and OK says so ([Rules Wizard §3.1](../RulesWizard.md#31-missing-values-and-run-rules-now)):

* **Outlook 2000 and 2002** show the message about a value that isn't set, and keep the window open.
* **Outlook 2003 and later** ask whether to save the rules. After Yes the rule is saved turned off, with an empty AccountName and the AccountStamp `0`.

Outlook 2000 looks for the account in the Internet Account Manager. That is read from the code. The rest was run in every version ([Decompilation §22.52](../Decompilation.md#2252-files-accounts-and-clicks-in-the-window)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
