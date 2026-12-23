# Importing Rules from Outlook Express

This document describes how Outlook 2002–2010 import mail rules from Outlook Express and Windows Mail, and how each Outlook Express criterion and action becomes a rule element. It is a companion to the [file format specification](Rules.md), whose [§7](Rules.md#7-elements) lists the elements.

The import was run with Outlook 2002's own functions and `IMPMAIL.DLL`, and with the functions of Outlook 2003, 2007 and 2010 that make the rules. None of the four was started, and Outlook Express's rules came from a model ([Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import)). The four versions made the same rules, except for the names in [§3](#3-outlook-express-4). What was only read from the code is marked. The addresses are in [Decompilation notes](Decompilation.md).

## Contents

* [1. How the import works](#1-how-the-import-works)
* [2. Element codes](#2-element-codes)
* [3. Outlook Express 4](#3-outlook-express-4)
* [4. Outlook Express 5](#4-outlook-express-5)
* [5. Later versions of Outlook](#5-later-versions-of-outlook)

## 1. How the import works

Outlook 2002's Import and Export Wizard can import mail rules from Outlook Express 4 and 5 ("Outlook Import Tool" → "Import Rules"). The work is split between two DLLs:

* `IMPMAIL.DLL` (`ImportRules` export) reads the Outlook Express rules.
* `OUTLLIB.DLL`'s `HrImportRules` export loads `IMPMAIL.DLL` and calls `ImportRules` with a table of callbacks. IMPMAIL creates a rule, its elements and their values through those callbacks, so it never writes this file format itself.

Each imported rule is created **turned off**. When the import finishes, Outlook says "Rules and Filters were successfully imported. To enable and edit these rules please launch the Rules Wizard." It says so even when no rule could be imported. A rule containing a criterion or action without an Outlook equivalent is left out completely, and the others are still imported. The exceptions are in [§4](#4-outlook-express-5).

**Contacts.** The import makes a contact in the Contacts folder for each address in a "from" or "sent to" condition, named after the address. An address that is in two rules gives two contacts. The addresses a rule forwards to give none.

## 2. Element codes

IMPMAIL asks for elements by code, and Outlook maps the codes to identifiers:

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
| `All Messages` | `1`: no conditions, and the other criteria are ignored. `0`: ignored. |
| `To`, `CC` | Addresses added to one "sent to" (`0x00CC`) condition. Spaces and commas separate addresses, and a name in quotes is one address. |
| `From` | "from" (`0x00CB`). |
| `Subject` | "with words in the subject" (`0x00CD`), with the whole text as one phrase. |
| `Size` | "with a size in a specific range" (`0x00E0`), from *Size* + 1 KB to 999999 KB. |
| `Account` | Ignored. |
| `Actions` | A bitmask: `0x01` move to the folder in `Move To Handle`, `0x02` copy to the folder in `Copy To Handle`, `0x04` forward to the addresses in `Forward To`, `0x08` reply using the file in `Reply With File`, `0x20` delete. A rule with `0x10` is not imported. |

With more than one bit, delete replaces move (`0x21`), and move comes before copy (`0x03`). A move or copy to a folder that wasn't imported gives the action with no folder. A reply makes a template (`.oft`) from the reply file and stores its path, also when the reply file doesn't exist.

## 4. Outlook Express 5

Rules come from Outlook Express's own rules manager, a COM object (CLSID `{626BAFE1-E5D6-11D1-B1DD-006097D503D9}`, interface `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`). IMPMAIL reads each rule's name (property 0), criteria (property 2: an array of 32-byte items, each with a type and a `PROPVARIANT` value) and actions (property 3: 24-byte items).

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

A criterion whose value is a list (`VT_BLOB` of strings) becomes one word parameter per string ([WordParameter](Parameters/WordParameter.md)).

* **Importance.** `1` becomes low and `2` becomes high. Any other value ends the whole import with an error ([Outlook bugs §52](OutlookBugs.md#52-outlook-2002-to-2007-change-some-outlook-express-rules-as-they-import-them)).
* **Flags.** Each criterion has a flags field. **[Inferred]** `0x1` reverses the test and `0x2` asks for every word in a list. A rule with `0x1` on a word criterion isn't imported. With `0x1` on "from" it is imported as if the flag weren't there (Outlook bugs §52). A rule with `0x2` is imported when there is one word, and not when there are several.
* **All messages (20)** beside another criterion makes a rule with no conditions (Outlook bugs §52).

## 5. Later versions of Outlook

* **Outlook 2003** maps the codes exactly as Outlook 2002 does. A failed import returns `0x82004005`, where Outlook 2002 returns `0x80004005`. Its `IMPMAIL.DLL` (23 July 2003) still reads `Software\Microsoft\Outlook Express\5.0`, and creates the Outlook Express rules manager in the same way. The completion message now points to "Tools | Rules and Alerts".
* **Outlook 2007** maps the codes in the same way. The Import and Export Wizard now offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail".
  * Its `IMPMAIL.DLL` (26 October 2006) no longer contains the Outlook Express 5 registry key, and the "Outlook Express rule #*n*" naming string is gone from the resources.
  * Instead, read from the code, it creates the same Outlook Express rules-manager COM object as Outlook 2003's `IMPMAIL.DLL` and the identity manager (`{A9AE6C90-1D1B-11D2-B21A-00C04FA357FA}`). **[Inferred]** Outlook Express 6 and Windows Mail provide that object, which is how their rules are read.
  * `IMPMAIL.DLL` exports `ImportRules`. It also looks up `HrImportRules` in `outlook.exe` and calls it, and that function builds the Outlook rules (read from the code). `OUTLOOK.EXE` itself has no `ImportRules` string.
* **Outlook 2010** keeps the Outlook side but loses the import itself.
  * Its `HrImportRules` now gets the `ImportRules` function from `IMPMAIL.DLL` itself, and fails with `CO_E_ERRORINDLL` (`0x800401F9`) if it is missing. Its callbacks map the codes exactly as Outlook 2002's: given Outlook 2002's `IMPMAIL.DLL`, they made the same rules as Outlook 2007's in all 87 imports. Read from the code, it loads the rules before the import and saves them after.
  * But Outlook 2010's `IMPMAIL.DLL` (14.0.4760.1000) no longer exports `ImportRules` and no longer contains the Outlook Express rules-manager CLSID. It still has the identity manager's CLSID and still names `outlook.exe` and `HrImportRules`. The update's `IMPMAIL.DLL` (14.0.7248.5000) also has no `ImportRules` export and no Outlook Express rules CLSID.
  * So Outlook 2010 can't import Outlook Express or Windows Mail rules, and nothing reaches the mapping. The Import and Export Wizard still offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail", and the resources keep the rule-naming string "Outlook Express or Windows Mail rule #". The dialog "Importing Inbox Rules" and the message "%1 rules imported. Go to Tools | Rules and Alerts…" are gone.
* **Outlook 2013** removes the import.
  * `OUTLOOK.EXE` no longer exports `HrImportRules` and has no `ImportRules` or `impmail` string, the mapping of the codes is gone, and Office 2013 has no `IMPMAIL.DLL`.
  * The resources drop the strings "Outlook Express 4.x, 5.x, 6.x or Windows Mail", "Outlook Express or Windows Mail" and "Outlook Express or Windows Mail rule #", the rules messages, the `Software\Microsoft\Outlook Express` keys, and the dialogs "Outlook Import Tool", "Import Addresses" and "Import Summary".
  * So the Import and Export Wizard no longer offers it.
* **Outlook 2016** has no import either. `OUTLOOK.EXE` exports no rules function and has no `ImportRules`, `impmail` or `HrImportRules` string, and its resources have none of the Outlook Express strings.
* **Outlook 2019–2024 and Microsoft 365** (November 2026) have none either. None of their exports is about rules (Outlook 2019, 2021 and Microsoft 365 have 77 exports, Outlook 2024 has 78), and they have no `ImportRules` or `impmail` string.
