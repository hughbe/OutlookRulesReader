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
| AccountStamp | variable | String8. An account identifier written as a signed decimal number, for example `1285009305` or `-458008816`. Outlook 2002, 2003, 2007 and 2010 read it as a number and write the number again, so they saved an imported `0001` as `1` ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags)). |

Outlook matches accounts by AccountStamp and not by name ([`0x00EE`](../Elements/0x00EE.md#accounts)).

## Versions

Outlook 2000 added it, and the layout is the same in every version since. Its Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), and its String8 is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16, and ANSI for the String8 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16, and ANSI for the String8 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16, and ANSI for the String8 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00EE`](../Elements/0x00EE.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16, and ANSI for the String8 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16, and ANSI for the String8 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Account dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Outlook 2000 with Corporate or Workgroup mail support doesn't offer the elements that use it ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). An imported rule with both strings filled in came in with neither, and the window's OK refused it as a rule with a value that isn't set ([Rules Wizard §13.2](../RulesWizard.md#132-questions-and-warnings)). Read from the code: Outlook looks AccountStamp up as an account ID in the Internet Account Manager. If it finds the account, it takes the account's current name, and if it doesn't, it clears both strings. Here it found none ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). |
| Outlook 2002 | Read the code | The Account dialog (2333) fills it in ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Read the code | A dialog lists the profile's mail accounts, without the HTTP (Hotmail) ones. The parameter stores the chosen account's name and account number ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element), [§8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010–Microsoft 365 | Read the code | A dialog lists the profile's mail accounts. The parameter stores the chosen account's name and account number ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
