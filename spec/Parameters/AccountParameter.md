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
| Outlook 2000 | Ran it | Doesn't offer the elements that use it, with Corporate or Workgroup mail support ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). An imported rule can have it ([below](#an-imported-rule-in-outlook-2000)). |
| Outlook 2002 | Read the code | The Account dialog (2333) fills it in ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Read the code | A dialog lists the profile's mail accounts, without the HTTP (Hotmail) ones. The parameter stores the chosen account's name and account number. |
| Outlook 2010–Microsoft 365 | Read the code | A dialog lists the profile's mail accounts. The parameter stores the chosen account's name and account number. |

### An imported rule in Outlook 2000

Read from the code: Outlook 2000 looks AccountStamp up as an account ID in the Internet Account Manager. If it finds the account, it takes the account's current name. If it doesn't, it clears both strings.

When this was run it found no account, so a rule imported with both strings came in with neither ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). The window's OK then refused it as a rule with a value that isn't set ([Rules Wizard §13.2](../RulesWizard.md#132-questions-and-warnings)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
