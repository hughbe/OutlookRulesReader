# SendersListParameter

SendersListParameter holds the name of a senders list.

| | |
|---|---|
| Used by | [`0x00E9`](../Elements/0x00E9.md) ("from senders on my *Exception List*"), [`0x00EA`](../Elements/0x00EA.md) (older form of `0x00EB`), [`0x00EB`](../Elements/0x00EB.md) ("suspected to be junk e-mail or from *Junk Senders*") and [`0x00EC`](../Elements/0x00EC.md) ("containing adult content or from *Adult Content Senders*") |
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

The parameter holds only a list's name. The senders are in text files beside Outlook 98's rules file, which its junk filter reads ([Storage §2.3](../Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002)).

The name doesn't decide what the conditions match. Outlook 98–2002 test `0x00EA`, `0x00EB` and `0x00EC` with a property of the message, and `0x00E9` matches every message ([`0x00EB`](../Elements/0x00EB.md#junk-mail)).

In Outlook 2010–2024 and Microsoft 365, the elements' UI texts and the list names are gone from the resources.

## Versions

Outlook 98 added it, and every version since has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Not in this version | |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–2007 | Ran it | Each version's own functions read or write this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)). |
| Outlook 2010–Microsoft 365 | Ran it | Reads and writes the parameter as Reserved and one String, which is the same layout. |

**What was run in Outlook 2002–2007:**

* Outlook 2007's save function wrote this layout from Outlook 98's sample. This library reads that file and writes it back byte for byte.
* Outlook 2002's functions read the file that Outlook 2007's wrote at 1000000, and saved the same bytes.
* Outlook 2003's functions wrote the name in this form too.

**Older rules.** A rule in a newer file that keeps an older version of its own has an ANSI name ([Rules §9.2](../Rules.md#92-a-rules-own-version)). `Conditions/JunkCondition/Outlook2002_Junk_2002.rwz` is such a file.

Outlook 98's samples are listed on [`0x00EB`](../Elements/0x00EB.md#samples) and [`0x00EC`](../Elements/0x00EC.md#samples).

## In the Rules Wizard

The user doesn't choose the name, because each element has one fixed list. The lists themselves have dialogs of their own, which are gone from Outlook 2007 on.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Not in this version | |
| Outlook 98 | Ran it | The wizard stores the list name without the user choosing anything ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | Like Outlook 98, but adds the name again each time it lists the condition. A file stamped 980413 holds every copy, as several parameters ([Outlook bugs §39](../OutlookBugs.md#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition)). |
| Outlook 2002 | Read the code | The "Edit Exception List" dialog (23001) edits the junk-mail lists ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The old junk-mail lists remain, next to the new Junk E-mail Filter's options ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2007 | Read the code | The list editors (23000, 23001 and 23002) are gone ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2010 | Read the code | The list names are gone from the resources ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013–Microsoft 365 | Read the code | No dialog fills it in, and the wizard offers no element that uses it. The list names are gone from the resources. |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§4.4](../Decompilation.md#44-running-client-rules), [§8.9](../Decompilation.md#89-running-its-load-and-save-functions), [§9.2](../Decompilation.md#92-definitions-and-parameters).
