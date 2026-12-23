# SendersListParameter

SendersListParameter holds the name of a senders list.

| | |
|---|---|
| Used by | [`0x00E9`](../Elements/0x00E9.md) ("from senders on my *Exception List*"), [`0x00EB`](../Elements/0x00EB.md) ("suspected to be junk e-mail or from *Junk Senders*") and [`0x00EC`](../Elements/0x00EC.md) ("containing adult content or from *Adult Content Senders*") |
| Fields after Reserved | String |
| In this library | `SendersListParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String. Observed values: `Exception List`, `Junk Senders` and `Adult Content Senders`. |

The parameter holds only a list's name. The senders are in text files beside Outlook 98's rules file, which its junk filter reads ([Storage §2.3](../Storage.md#23-outlook-98s-junk-filter)). Outlook 98–2002 test `0x00EA`, `0x00EB` and `0x00EC` with a property of the message rather than this name, and `0x00E9` matches every message ([`0x00EB`](../Elements/0x00EB.md#junk-mail)).

Outlook 2010–2024 no longer have a layout of their own for these parameters: they read and write them as Reserved and one String, which is the same layout. Their UI texts and the list names (`Exception List`, `Junk Senders`, `Adult Content Senders`) are gone from the resources.

## Versions

Outlook 98 added it, and the layout is the same in every version since. Its String is ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000) ([Rules §2.2](../Rules.md#22-string)). A rule in a newer file that keeps an older version of its own has an ANSI name ([Rules §9.2](../Rules.md#92-a-rules-own-version)). `Conditions/JunkCondition/Outlook2002_Junk_2002.rwz` is such a file. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Not in this version | — | — |  |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00EB`](../Elements/0x00EB.md#samples), [`0x00EC`](../Elements/0x00EC.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | Outlook 2002's own functions read the file Outlook 2007's wrote at 1000000 and saved the same bytes ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)). No other change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | Outlook 2003's own functions wrote the name in this form too ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)). No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | Outlook 2007's own save function wrote this layout from Outlook 98's sample, which this library reads and writes back byte for byte ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2003, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). Outlook reads and writes it as Reserved and one String. |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The list names are fixed; the junk-mail lists themselves were edited in their own dialogs.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Not in this version |  |
| Outlook 98 | Ran it | The wizard stores the list name without the user choosing anything: rules finished without clicking it held "Junk Senders" and "Adult Content Senders" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | The wizard stores the list name without the user choosing anything, as Outlook 98 does, but adds it again each time it lists the condition. A file stamped 980413 holds every copy, as several parameters ([Outlook bugs §39](../OutlookBugs.md#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition)). |
| Outlook 2002 | Read the code | The "Edit Exception List" dialog (23001) edits the junk-mail lists ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The old junk-mail lists remain, next to the new Junk E-mail Filter's options ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007 | Read the code | The list editors (23000, 23001 and 23002) are gone ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2010 | Read the code | The list names are gone from the resources ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources, as in Outlook 2010 ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources, as in Outlook 2010 ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | No dialog fills it in and the wizard offers no element that uses it. The list names are gone from the resources ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§4.4](../Decompilation.md#44-running-client-rules), [§8.9](../Decompilation.md#89-running-its-load-and-save-functions), [§9.2](../Decompilation.md#92-definitions-and-parameters).
