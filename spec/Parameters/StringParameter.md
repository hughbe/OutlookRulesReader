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
| Value | variable | String. Its meaning depends on the element. |

* For `0x00F5`, it is the whole name of an RSS feed ([`0x00F5`](../Elements/0x00F5.md#running)).
* For `0x014D`, it is the string Outlook would reply with, as it does with the template's path of "reply using *a specific template*" (`0x012F`) ([`0x014D`](../Elements/0x014D.md#running)).

## Versions

Outlook 2003 added it for `0x014D`, and every version since has this layout. Outlook 2007 uses it for `0x00F5` too, and Outlook 2010 no longer has `0x014D` ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)).

Its string is ANSI below version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). Outlook writes the element only at 1200000 for `0x00F5` and above ([Rules §9.4](../Rules.md#94-exporting-to-older-formats)), so only a file from another program can have the ANSI form. Outlook reads that too. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003 | Ran it | Reads `0x014D` as Reserved and one String. It then drops the element, so a rule is saved without it. |
| Outlook 2007–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout for `0x00F5`. |

Outlook 2007's samples are listed on [`0x00F5`](../Elements/0x00F5.md#samples).

## In the Rules Wizard

The wizard fills it in from the Search Text dialog for `0x00F5`, and never offers `0x014D`.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2002 | Not in this version | |
| Outlook 2003 | Read the code | Never offers `0x014D`, because its rule-set mask is `1` ([Rules Wizard §1.4](../RulesWizard.md#14-the-rule-set-mask)). |
| Outlook 2007 | Read the code | For `0x00F5` and its exception, the Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Outlook can ask a question first. It never offers `0x014D`. |
| Outlook 2010–Microsoft 365 | Read the code | Like Outlook 2007 for `0x00F5` and its exception. |

**The question** is "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?" Outlook 2007 and later ask it unless a setting is already on. Yes turns the setting on, and any other answer doesn't open the dialog. The setting is:

* "Enable rules on all RSS Feeds" in Outlook 2007;
* "Enable rules on all messages downloaded from RSS Feeds" in Outlook 2010–2024 and Microsoft 365.

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters).
