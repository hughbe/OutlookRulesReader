# StringParameter

StringParameter holds one string, for two elements that Outlook 2003 and 2007 added. Its layout is the same as that of the other parameters with one String ([Parameters](README.md)).

| | |
|---|---|
| Used by | [`0x00F5`](../Elements/0x00F5.md) ("from RSS Feeds with *specified text* in the title") and its exception `0x0219`, with one parameter for each feed, and [`0x014D`](../Elements/0x014D.md) ("have server reply using *a specific message*") |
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
| Value | variable | String. For `0x00F5`, the whole name of an RSS feed ([`0x00F5`](../Elements/0x00F5.md#running)). For `0x014D`, the string Outlook would reply with, as it does with the template's path of "reply using *a specific template*" (`0x012F`) ([`0x014D`](../Elements/0x014D.md#running)). |

## Versions

Outlook 2003 added it for `0x014D`, and the layout is the same in every version since. Outlook 2007 uses it for `0x00F5` too, and Outlook 2010 no longer has `0x014D` ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). `0x00F5` needs version 1200000, so its strings are UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string), [§9.4](../Rules.md#94-exporting-to-older-formats)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2002 | Not in this version | — | — |  |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | `0x014D` is read as Reserved and one String. Outlook then drops the element, so a rule is saved without it ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003, and `0x00F5` has the same layout ([Decompilation §2.9](../Decompilation.md#29-parameters)). Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00F5`](../Elements/0x00F5.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Search Text dialog for `0x00F5`, and never offers `0x014D`.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version |  |
| Outlook 2003 | Read the code | The wizard never offers `0x014D`, because its rule-set mask is `1`. Loading a rule with it discards it ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2007 | Read the code | Never offers `0x014D`, like Outlook 2003. For the condition `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook first asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all RSS Feeds" is already on. Yes turns that setting on, and any other answer doesn't open the dialog ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010–Microsoft 365 | Read the code | Like Outlook 2007 for `0x00F5` and its exception, but the setting is "Enable rules on all messages downloaded from RSS Feeds" ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters).
