# Importing Rules from Outlook Express

This document describes how Outlook 2002–2007 import mail rules from Outlook Express and Windows Mail, how each Outlook Express criterion and action becomes a rule element, and what is left of the import in Outlook 2010 and later. It is a companion to the [file format specification](Rules.md), whose [§7](Rules.md#7-elements) lists the elements.

The import was run with Outlook 2002's own functions and `IMPMAIL.DLL`, and with the functions of Outlook 2003, 2007 and 2010 that make the rules. None of the four was started. Outlook Express 4's rules were put in the registry, and Outlook Express 5's came from a model of its rules manager ([Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import)). The four versions made the same rules, except for the names in [§3](#3-outlook-express-4). What was only read from the code is marked.

## Contents

* [1. How the import works](#1-how-the-import-works)
* [2. Element codes](#2-element-codes)
* [3. Outlook Express 4](#3-outlook-express-4)
* [4. Outlook Express 5](#4-outlook-express-5)
* [5. Later versions of Outlook](#5-later-versions-of-outlook)

## 1. How the import works

Outlook 2002's Import and Export Wizard can import mail rules from Outlook Express 4 and 5 ("Outlook Import Tool" → "Import Rules"). Two DLLs do the work:

* `IMPMAIL.DLL` reads the Outlook Express rules, in its export `ImportRules`.
* `OUTLLIB.DLL` makes the Outlook rules. Its export `HrImportRules` loads `IMPMAIL.DLL` and calls `ImportRules` with a table of callbacks. `IMPMAIL.DLL` creates a rule, its elements and their values through those callbacks, so it never writes this file format itself.

Each imported rule is created **turned off**. When the import finishes, Outlook 2002 says "Rules and Filters were successfully imported. To enable and edit these rules please launch the Rules Wizard." It says so even when no rule could be imported. A rule with a criterion or action that has no Outlook equivalent is left out completely, and the others are still imported. The exceptions are in [§4](#4-outlook-express-5).

**Contacts.** The import makes a contact in the Contacts folder for each address in a "from" or "sent to" condition, named after the address. An address that is in two rules gives two contacts. No contact is made for the addresses a rule forwards to.

## 2. Element codes

`IMPMAIL.DLL` asks for elements by code, and Outlook maps the codes to identifiers:

| Condition code | Element | | Action code | Element |
|---|---|---|---|---|
| 0, 1 | `0x00CC` sent to | | 1 | `0x012C` move to folder |
| 2 | `0x00CB` from | | 2 | `0x0139` copy to folder |
| 3 | `0x00CD` words in subject | | 3 | `0x012F` reply using template |
| 4 | `0x00E0` size | | 7 | `0x012E` forward |
| 5 | `0x00E5` words in recipient's address | | 9 | `0x0131` flag message |
| 6 | `0x00E6` words in sender's address | | 10 | `0x012D` delete it |
| 7 | `0x00CE` words in body | | 100 | `0x0142` stop processing more rules |
| 8 | `0x00DE` has an attachment | | | |
| 9 | `0x00D2` importance | | | |

## 3. Outlook Express 4

Rules are registry keys under `HKCU\Software\Microsoft\Outlook Express\Mail\Inbox Rules`, one subkey per rule. Each is named "Outlook Express rule # *n*", or "Outlook Express or Windows Mail rule # *n*" in Outlook 2007 and 2010, because Outlook Express 4 rules have no names. A rule that is left out still uses up its number. When the key is missing, the import fails with "Rules and Filters were not successfully imported."

| Value | Becomes |
|---|---|
| `All Messages` | With `1`, the rule has no conditions, and the other criteria are ignored. `0` is ignored. |
| `To`, `CC` | Addresses added to one "sent to" (`0x00CC`) condition. Spaces and commas separate addresses, and a name in quotes is one address. |
| `From` | "from" (`0x00CB`). |
| `Subject` | "with words in the subject" (`0x00CD`), with the whole text as one phrase. |
| `Size` | "with a size in a specific range" (`0x00E0`), from *Size* + 1 KB to 999999 KB. |
| `Account` | Ignored. |
| `Actions` | A bitmask. `0x01` is move to the folder in `Move To Handle` (`0x012C`), `0x02` copy to the folder in `Copy To Handle` (`0x0139`), `0x04` forward to the addresses in `Forward To` (`0x012E`), `0x08` reply using the file in `Reply With File` (`0x012F`), and `0x20` delete (`0x012D`). A rule with `0x10` is not imported. |

When `Actions` has more than one bit, delete replaces move (`0x21`), and move comes before copy (`0x03`). A move or copy to a folder that wasn't imported gives the action with no folder. For a reply, Outlook makes a template (`.oft`) from the reply file and stores its path, even when the reply file doesn't exist.

## 4. Outlook Express 5

Rules come from Outlook Express's own rules manager, a COM object (CLSID `{626BAFE1-E5D6-11D1-B1DD-006097D503D9}`, interface `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`). `IMPMAIL.DLL` reads each rule's name (property 0), criteria (property 2, an array of 32-byte items, each with a type and a `PROPVARIANT` value) and actions (property 3, an array of 24-byte items).

| Criterion type | Becomes | | Action type | Becomes |
|---|---|---|---|---|
| 5, 6, 21 | "sent to" (`0x00CC`) | | 1 | copy (`0x0139`) |
| 7 | "from" (`0x00CB`) | | 2 | forward (`0x012E`) |
| 8 | words in subject (`0x00CD`) | | 5 | reply using template (`0x012F`) |
| 9 | words in body (`0x00CE`) | | 6 | move (`0x012C`) |
| 10, 11, 22 | words in recipient's address (`0x00E5`) | | 7 | delete (`0x012D`) |
| 12 | words in sender's address (`0x00E6`) | | 11 | flag (`0x0131`) |
| 13 | importance (`0x00D2`) | | 12 | stop processing more rules (`0x0142`) |
| 14 | has an attachment (`0x00DE`) | | 0, 3, 4, 8–10, 13–15 | not imported |
| 15 | size (`0x00E0`) | | | |
| 20 | no conditions (all messages) | | | |
| 0–4, 16–19, 23 | not imported | | | |

A criterion whose value is a list (`VT_BLOB` of strings) becomes one word parameter for each string ([WordParameter](Parameters/WordParameter.md)).

* **Importance.** `1` becomes low and `2` becomes high. Any other value ends the whole import with an error ([Outlook bugs §52](OutlookBugs.md#52-outlook-2002-to-2007-change-some-outlook-express-rules-as-they-import-them)).
* **Flags.** Each criterion has a flags field. **[Inferred]** `0x1` reverses the test and `0x2` asks for every word in a list. A rule with `0x1` on a word criterion isn't imported. A rule with `0x1` on "from" is imported as if the flag weren't there ([Outlook bugs §52](OutlookBugs.md#52-outlook-2002-to-2007-change-some-outlook-express-rules-as-they-import-them)). A rule with `0x2` is imported when there is one word, and not when there are several.
* **All messages.** A rule with criterion 20 and another criterion becomes a rule with no conditions ([Outlook bugs §52](OutlookBugs.md#52-outlook-2002-to-2007-change-some-outlook-express-rules-as-they-import-them)).

## 5. Later versions of Outlook

* **Outlook 2003** maps the codes exactly as Outlook 2002 does ([Decompilation §7.5](Decompilation.md#75-import)).
  * A failed import returns `0x82004005`, where Outlook 2002 returns `0x80004005`.
  * Its `IMPMAIL.DLL` (23 July 2003) still reads `Software\Microsoft\Outlook Express\5.0`, and creates the Outlook Express rules manager in the same way ([Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import)).
  * The completion message now points to "Tools | Rules and Alerts".
* **Outlook 2007** maps the codes in the same way ([Decompilation §8.6](Decompilation.md#86-import)).
  * The Import and Export Wizard now offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail".
  * Its `IMPMAIL.DLL` (26 October 2006) no longer contains the Outlook Express 5 registry key. The naming string "Outlook Express rule #*n*" is gone from the resources, and "Outlook Express or Windows Mail rule #" has taken its place.
  * Read from the code: `IMPMAIL.DLL` creates the same Outlook Express rules manager as Outlook 2003's, and the identity manager (`{A9AE6C90-1D1B-11D2-B21A-00C04FA357FA}`). **[Inferred]** Outlook Express 6 and Windows Mail provide the rules manager, which is how their rules are read.
  * Read from the code: `IMPMAIL.DLL` looks up `HrImportRules` in `outlook.exe` and calls it. `HrImportRules` then looks up `ImportRules` in `IMPMAIL.DLL` and calls it with the callbacks that make the rules.
* **Outlook 2010** can't import Outlook Express or Windows Mail rules. It still has Outlook's part of the import, but its `IMPMAIL.DLL` no longer has the other part ([Decompilation §9.5](Decompilation.md#95-import)).
  * `IMPMAIL.DLL` (14.0.4760.1000) no longer exports `ImportRules` and no longer contains the CLSID of the Outlook Express rules manager. It still has the identity manager's CLSID and the names `outlook.exe` and `HrImportRules`. The update's `IMPMAIL.DLL` (14.0.7248.5000) has neither the export nor the rules manager's CLSID.
  * `HrImportRules` fails with `CO_E_ERRORINDLL` (`0x800401F9`) when `IMPMAIL.DLL` has no `ImportRules`, so Outlook never gets as far as mapping a code.
  * Its callbacks map the codes exactly as Outlook 2002's do. Given Outlook 2002's `IMPMAIL.DLL`, they made the same rules as Outlook 2007's in all 87 imports. Read from the code: `HrImportRules` loads the rules before the import and saves them after it.
  * The Import and Export Wizard still offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail", and the resources keep the naming string "Outlook Express or Windows Mail rule #". The dialog "Importing Inbox Rules" and the message "%1 rules imported. Go to Tools | Rules and Alerts…" are gone.
* **Outlook 2013** removes the import ([Decompilation §10.5](Decompilation.md#105-import)).
  * `OUTLOOK.EXE` no longer exports `HrImportRules` and has no `ImportRules` or `impmail` string. The mapping of the codes is gone, and Office 2013 has no `IMPMAIL.DLL`.
  * The resources drop the strings "Outlook Express 4.x, 5.x, 6.x or Windows Mail", "Outlook Express or Windows Mail" and "Outlook Express or Windows Mail rule #", the rules messages, the `Software\Microsoft\Outlook Express` keys, and the dialogs "Outlook Import Tool", "Import Addresses" and "Import Summary". So the Import and Export Wizard no longer offers the import.
* **Outlook 2016–2024 and Microsoft 365** (November 2026) don't have the import either ([Decompilation §11.5](Decompilation.md#115-import), [§12.6](Decompilation.md#126-import), [§13.6](Decompilation.md#136-import), [§14.6](Decompilation.md#146-import), [§15.6](Decompilation.md#156-import)).
  * None of `OUTLOOK.EXE`'s exports is about rules. Outlook 2016 has 74 exports, Outlook 2019, 2021 and Microsoft 365 have 77, and Outlook 2024 has 78.
  * `OUTLOOK.EXE` has no `ImportRules` or `impmail` string. In Outlook 2016 it has no `HrImportRules` string either, and the resources have none of the Outlook Express strings.
