# WordParameter

One word or phrase. An element has one of these for each word or phrase.

| | |
|---|---|
| Used by | [`0x00CD`](../Elements/0x00CD.md) words in the subject, `0x00CE` in the body, `0x00CF` in the subject or body, `0x00E5` in the recipient's address, `0x00E6` in the sender's address, and `0x00E8` in the message header, and their exceptions |
| Fields after Reserved | Value |
| In this library | `WordParameter` |

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Value | variable | [String](../Rules.md#22-string). One word or phrase, ANSI before version 1000000 and UTF-16 from it. |

## Values

* **Several words.** An element has one WordParameter per word or phrase, combined with OR. A string never holds more than one: the words are not separated inside it.
* **Outlook 97's dialog** takes one word or phrase and keeps it as it was typed. So `alpha; beta` is one phrase that contains a semicolon ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).
* **Matching** is a substring search that ignores case and word boundaries, in every version ([below](#words)).

## Words

How Outlook matches a word condition. In every version the match is a substring search that ignores case and word boundaries. Each element's page says which text it searches.

* **Outlook 97** matches the whole phrase as a substring of the subject or body, ignoring case: "word" matches "HELLO WORD" and "swordfish", but not "world". An empty or missing subject or body doesn't match.
* **Outlook 98** lowercases the text and the word and searches for the word in the text.
* **Outlook 2002–2013** match if any parameter occurs anywhere in the text, comparing upper-cased characters through Office's string search. Outlook 2010 and 2013 slide the word along the text and compare it at each position.
* **Outlook 2003 and 2010**, for "subject or body" ([`0x00CF`](../Elements/0x00CF.md)), test the subject first, then the body.
* **Outlook 2003–2010**: an empty or missing subject or body never matches.
* **Outlook 2016–2024** do this through Office's string search in `Mso30Win32Client.dll`, also with mode `1`.

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples), [`0x00E8`](../Elements/0x00E8.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00CD`](../Elements/0x00CD.md#samples), [`0x00CE`](../Elements/0x00CE.md#samples), [`0x00CF`](../Elements/0x00CF.md#samples), [`0x00E5`](../Elements/0x00E5.md#samples), [`0x00E6`](../Elements/0x00E6.md#samples), [`0x00E8`](../Elements/0x00E8.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

**How many words:**

* **Outlook 97 and 98** allow one phrase per condition. The prompt is "Specify a word or phrase to search for…", typed into a single text box (the "Parameter Text" dialog), and they read any non-zero NumberOfParameters as one parameter ([Rules §5.3](../Rules.md#53-element)).
* **Outlook 2000** added several words per condition, stored as several parameters, and reads NumberOfParameters as a count. Its wizard takes several only for words in the subject or body ([below](#in-the-rules-wizard)).
* **Outlook 2000 and later**, writing version 970812, write only the first word.
* **Writers** targeting Outlook 97 or 98 SHOULD write one word, as this library does.

## In the Rules Wizard

The wizard fills it in from the Search Text dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Search Text dialog (2317) takes one word or phrase and keeps it as typed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The Search Text dialog took one word, "report", for each word condition and exception, including the message header ones ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). One phrase per condition, as in Outlook 97 ([How many words](#versions)). |
| Outlook 2000 | Ran it | The dialog for words in the subject or body (`0x00CD`, `0x00CE`, `0x00CF`, `0x01F9`, `0x01FA`, `0x01FB`) has a list and takes several words, each stored as a parameter of its own and shown as "with 'alpha' or 'beta' in the subject". The dialogs for words in addresses and in the message header (`0x00E5`, `0x00E6`, `0x00E8` and their exceptions) take one ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Several words need a file stamped 980413, so Outlook asks first ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)). |
| Outlook 2002 | Read the code | The Search Text dialog (2331) takes a list of words, one parameter per entry ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on 'Upgrade my rules from a previous version'. Are you sure you want to create this rule?" ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The Search Text dialog has a list of words with Add and Remove, and gives one parameter for each entry. Several entries in a rule below version 980413 ask "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with Outlook 2000 and earlier versions. For more information, search for help on "Upgrade my rules from a previous version". Are you sure you want to create this rule?" Yes raises the rule to version 980413 ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* One phrase in Outlook 97 and 98, and the word search in each version: [Decompilation §2.9](../Decompilation.md#29-parameters).
* Outlook 97's parameter class for it, kind `0x09`, of its own: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* What Outlook 97 does with two words: [Decompilation §3.6](../Decompilation.md#36-checked-by-running-it).
