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

This section says how Outlook itself matches a word condition. In every version the match is a substring search that ignores word boundaries. It ignores case too, except that Outlook 2002–2024 and Microsoft 365 look for words in the message header (`0x00E8`, `0x0213`) in the same case ([`0x00E8`](../Elements/0x00E8.md#running)). Each element's page says which text it searches.

* **Outlook 97** matches the whole phrase as a substring of the subject or body, ignoring case. For example, "word" matches "HELLO WORD" and "swordfish", but not "world". An empty or missing subject or body doesn't match.
* **Outlook 98** lowercases the text and the word and searches for the word in the text.
* **Outlook 2000** gives the same results as Outlook 97 for the subject.
* **Outlook 2002–2013** match if any of the element's words occurs anywhere in the text, comparing upper-cased characters through Office's string search. Outlook 2010 and 2013 slide the word along the text and compare it at each position.
* **Outlook 2003–2024 and Microsoft 365** test the subject first and then the body for `0x00CF` ("with *specific words* in the subject or body"). An empty or missing subject or body never matches ([`0x00CF`](../Elements/0x00CF.md#running)).
* **Outlook 2016–2024 and Microsoft 365** match like Outlook 2013, but through Office's string search in `Mso30Win32Client.dll`, which also ignores case.

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples), [`0x00E8`](../Elements/0x00E8.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples), [`0x00E8`](../Elements/0x00E8.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

**How many words:**

* **Outlook 97 and 98** allow one phrase in each condition. Their dialog has one text box, with the prompt "Specify a word or phrase to search for…". They read any non-zero NumberOfParameters as one parameter ([Rules §5.3](../Rules.md#53-element)).
* **Outlook 2000** added several words in one condition, stored as several parameters, and reads NumberOfParameters as a count. Its wizard takes several only for words in the subject or body ([below](#in-the-rules-wizard)).
* **Outlook 2000 and later** write only the first word in a file of version 970812 ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)). `Outlook2007_BodyContains_98.rwz` has one word, and `Outlook2007_BodyContains_2000.rwz`, exported from the same rule, has two. Outlook 2002–2024 and Microsoft 365 were each run with a rule of three words, and wrote one at 970812 and all three at every later version ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)).
* **Writers** targeting Outlook 97 or 98 SHOULD write one word, as this library does.

## In the Rules Wizard

The wizard fills it in from the Search Text dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Search Text dialog (2317) takes one word or phrase and keeps it as typed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The Search Text dialog took one word, "report", for each word condition and exception, including the message header ones ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). Like Outlook 97's, it takes one word or phrase for each condition. |
| Outlook 2000 | Ran it | The dialog for words in the subject or body (`0x00CD`, `0x00CE`, `0x00CF`, `0x01F9`, `0x01FA`, `0x01FB`) has a list and takes several words, each stored as a parameter of its own and shown as "with 'alpha' or 'beta' in the subject". The dialogs for words in addresses and in the message header (`0x00E5`, `0x00E6`, `0x00E8` and their exceptions) take one ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Several words need a file stamped 980413, so Outlook asks first ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)). |
| Outlook 2002 | Read the code | The Search Text dialog (2331) takes a list of words and gives one parameter for each entry ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on 'Upgrade my rules from a previous version'. Are you sure you want to create this rule?" ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–Microsoft 365 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* One phrase in Outlook 97 and 98, and the word search in each version: [Decompilation §2.9](../Decompilation.md#29-parameters).
* Outlook 97's parameter class for it, kind `0x09`, of its own: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* What Outlook 97 does with two words: [Decompilation §3.6](../Decompilation.md#36-checked-by-running-it).
