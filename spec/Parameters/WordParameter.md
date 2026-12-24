# WordParameter

WordParameter holds one word or phrase. An element has one of these parameters for each word or phrase.

| | |
|---|---|
| Used by | "with *specific words*" in the subject ([`0x00CD`](../Elements/0x00CD.md)), in the body ([`0x00CE`](../Elements/0x00CE.md)), in the subject or body ([`0x00CF`](../Elements/0x00CF.md)), in the recipient's address ([`0x00E5`](../Elements/0x00E5.md)), in the sender's address ([`0x00E6`](../Elements/0x00E6.md)) and in the message header ([`0x00E8`](../Elements/0x00E8.md)), and their exceptions |
| Fields after Reserved | String |
| In this library | `WordParameter` |

## Contents

* [Layout](#layout)
* [Values](#values)
* [Words](#words)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | [String](../Rules.md#22-string). One word or phrase, ANSI before version 1000000 and UTF-16 from it. |

## Values

* **Several words.** An element has one WordParameter for each word or phrase, and one match is enough. Value is always one word or phrase, and nothing in it separates words.
* **Separators.** Outlook 97's dialog keeps the text as it was typed, so `alpha; beta` is one phrase that contains a semicolon ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Words

This section says how Outlook itself matches a word condition. In every version the match is a substring search that ignores word boundaries and case. The exception is that Outlook 2002–2024 and Microsoft 365 look for words in the message header (`0x00E8`, `0x0213`) in the same case ([`0x00E8`](../Elements/0x00E8.md#running)). Each element's page says which text it searches.

* **Outlook 97** matches the whole phrase as a substring of the subject or body, ignoring case. For example, "word" matches "HELLO WORD" and "swordfish", but not "world". An empty or missing subject or body doesn't match.
* **Outlook 98** lowercases the text and the word and searches for the word in the text.
* **Outlook 2000** gives the same results as Outlook 97 for the subject.
* **Outlook 2002–2013** match if any of the element's words occurs anywhere in the text, comparing upper-cased characters through Office's string search. Outlook 2010 and 2013 slide the word along the text and compare it at each position.
* **Outlook 2016–2024 and Microsoft 365** match like Outlook 2013, but through Office's string search in `Mso30Win32Client.dll`, which also ignores case.

For `0x00CF` ("with *specific words* in the subject or body"), Outlook 2003–2024 and Microsoft 365 test the subject first and then the body. An empty or missing subject or body never matches ([`0x00CF`](../Elements/0x00CF.md#running)).

## Versions

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples are listed on the elements' pages:

* [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples) and [`0x00E6`](../Elements/0x00E6.md#samples) have samples from Outlook 97, 98 and 2007.
* [`0x00E8`](../Elements/0x00E8.md#samples) has samples from Outlook 98 and 2007.

### How many words a condition holds

* **Outlook 97 and 98** allow one phrase in each condition. Their dialog has one text box, with the prompt "Specify a word or phrase to search for…". They read any non-zero NumberOfParameters as one parameter ([Rules §5.3](../Rules.md#53-element)).
* **Outlook 2000** added several words in one condition, stored as several parameters, and reads NumberOfParameters as a count. Its wizard takes several only for words in the subject or body ([below](#in-the-rules-wizard)).
* **Outlook 2000 and later** write only the first word in a file of version 970812 ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)). In the samples, `Outlook2007_BodyContains_98.rwz` has one word, and `Outlook2007_BodyContains_2000.rwz`, exported from the same rule, has two.
* **Writers** targeting Outlook 97 or 98 SHOULD write one word, as this library does.

Outlook 2002–2024 and Microsoft 365 were each run with a rule of three words. They wrote one at 970812 and all three at every later version ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)).

## In the Rules Wizard

The wizard fills it in from the Search Text dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The dialog (2317) takes one word or phrase and keeps it as typed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The dialog takes one word or phrase for each condition and exception, the message header ones included ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | The dialog for words in the subject or body has a list and takes several words, each stored as a parameter of its own. The dialogs for words in addresses and in the message header take one ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The dialog (2331) takes a list of words and gives one parameter for each entry ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–Microsoft 365 | Read the code | The dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 bring up a question. |

**Outlook 2000's two dialogs.** Several words fit `0x00CD`, `0x00CE`, `0x00CF`, `0x01F9`, `0x01FA` and `0x01FB`, and are shown as "with 'alpha' or 'beta' in the subject". `0x00E5`, `0x00E6`, `0x00E8` and their exceptions take one word. Several words need a file stamped 980413, so Outlook asks first ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)).

**The question in Outlook 2003 and later:**

> You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on 'Upgrade my rules from a previous version'. Are you sure you want to create this rule?

From Outlook 2007 the inner quotation marks are double ones, and Yes raises the rule to version 980413.

## Evidence

* One phrase in Outlook 97 and 98, and the word search in each version: [Decompilation §2.9](../Decompilation.md#29-parameters).
* Outlook 97's parameter class for it, kind `0x09`, of its own: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* What Outlook 97 does with two words: [Decompilation §3.6](../Decompilation.md#36-checked-by-running-it).
