# WordParameter

One word or phrase. An element has one of these for each word or phrase.

| | |
|---|---|
| Used by | [`0x00CD`](../Elements/0x00CD.md) words in the subject, `0x00CE` in the body, `0x00CF` in the subject or body, `0x00E5` in the recipient's address, `0x00E6` in the sender's address, `0x00E8` in the message header, `0x00F5` in an RSS feed's title, and their exceptions |
| Fields after Reserved | Value |
| In this library | `StringParameter` |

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
* **Outlook 2003–2010**: an empty or missing subject or body never matches.
* **Outlook 2003 and 2010**, for "subject or body" ([`0x00CF`](../Elements/0x00CF.md)), test the subject first, then the body.
* **Outlook 2016–2024** do this through Office's string search in `Mso30Win32Client.dll`, also with mode `1`.

## Versions

The layout is the same in every version. Its string is ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Version | Format it writes | Strings | This layout |
|---|---|---|---|
| Outlook 97 | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Read and written by running Outlook 97: every Outlook 97 sample came back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Its parameter class: [§3.2](../Decompilation.md#32-parameter-classes). |
| Outlook 98 | G1, 970812 | ANSI | The same layout: Outlook 2000's code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | G1, 970812 or 980413 ([Rules §9.5](../Rules.md#95-how-outlook-2000-chooses-the-stamp)) | ANSI | Checked: reads and writes this layout ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | G2, 1000000 | UTF-16 | Checked ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | G2, 1100000 | UTF-16 | The same layout: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | G2, 1200000 | UTF-16 | Not traced. Outlook 2007's samples have this layout. |
| Outlook 2010 | G2, `0x140000` | UTF-16 | Checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Outlook 2010's format (G2, `0x140000`) | UTF-16 | Checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Outlook 2010's format (G2, `0x140000`) | UTF-16 | The same parameter classes as Outlook 2024; not compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

**How many words:**

* **Outlook 97 and 98** allow one phrase per condition. The prompt is "Specify a word or phrase to search for…", typed into a single text box (the "Parameter Text" dialog), and they read any non-zero NumberOfParameters as one parameter ([Rules §5.3](../Rules.md#53-element)).
* **Outlook 2000** added several words per condition, stored as several parameters, and reads NumberOfParameters as a count.
* **Outlook 2000 and later**, writing version 970812, write only the first word.
* **Writers** targeting Outlook 97 or 98 SHOULD write one word, as this library does.

## Evidence

* One phrase in Outlook 97 and 98, and the word search in each version: [Decompilation §2.9](../Decompilation.md#29-parameters).
* Outlook 97's parameter kind for it, `0x09`, shared with paths, categories, messages and sounds: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* What Outlook 97 does with two words: [Decompilation §3.6](../Decompilation.md#36-checked-by-running-it).
