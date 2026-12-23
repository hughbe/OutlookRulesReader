# StringParameter

StringParameter holds one string, in the plain String class that Outlook's other one-String parameters build on. Outlook 2003 and later make it for the elements below.

| | |
|---|---|
| Used by | [`0x00F5`](../Elements/0x00F5.md) ("from RSS feeds with *specified text* in the title") and its exception `0x0219`, one per word or phrase; [`0x014D`](../Elements/0x014D.md) ("have server reply using *a specific message*") |
| Fields after Reserved | String |
| In this library | `StringParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | String: a word or phrase of an RSS feed's title (`0x00F5`), or, for `0x014D`, the string Outlook hands to the handler of "reply using *a specific template*" ([`0x014D`](../Elements/0x014D.md#running)). |

## Versions

Outlook 2003 added it, and the layout is the same in every version since. Outlook 2010 renumbers `0x00F5`'s kind to `0x29` and drops `0x014D` ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2002 | Not in this version | — | — |  |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | `0x014D` has parameter kind `0x24`, which makes the plain String class ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | `0x00F5` has parameter kind `0x2A`, the plain String class, and `0x014D` keeps kind `0x24` ([Decompilation §2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters)). Outlook 2007's samples have this layout: [`0x00F5`](../Elements/0x00F5.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard never offers `0x014D`.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version |  |
| Outlook 2003 | Read the code | Never offers `0x014D`: its rule-set mask is `1`, so loading discards it ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2007 | Read the code | Never offers `0x014D`: its rule-set mask is `1`. For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all messages downloaded from RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters).
