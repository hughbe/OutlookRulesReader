# Importing Rules from Outlook Express

Outlook 98 to 2007 can import mail rules from Outlook Express. This document describes how the import works, and how each Outlook Express criterion and action becomes a rule element. It is a companion to the [file format specification](Rules.md), whose [§7](Rules.md#7-elements) lists the elements.

| Version | What it imports |
|---|---|
| Outlook 97 | Nothing |
| Outlook 98 | Outlook Express 4's rules |
| Outlook 2000–2003 | Outlook Express 4's and 5's rules |
| Outlook 2007 | Outlook Express's and Windows Mail's rules |
| Outlook 2010–Microsoft 365 | Nothing ([§5](#5-later-versions-of-outlook)) |

The import was run in Outlook 98 to 2007, each with its own `IMPMAIL.DLL`. Outlook 2010's own import was run too, and it fails. Where the versions made different rules, the text says so.

Outlook Express itself wasn't run. Outlook Express 4's rules were put in the registry, and Outlook Express 5's came from a model of its rules manager ([Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import)).

## Contents

* [1. How the import works](#1-how-the-import-works)
* [2. Element codes](#2-element-codes)
* [3. Outlook Express 4](#3-outlook-express-4)
* [4. Outlook Express 5](#4-outlook-express-5)
* [5. Later versions of Outlook](#5-later-versions-of-outlook)

## 1. How the import works

The Import and Export Wizard has the import: "Outlook Import Tool" has a check box, "Import Rules". Two parts do the work:

* **`IMPMAIL.DLL`** reads the Outlook Express rules, in its export `ImportRules`.
* **Outlook** makes the Outlook rules, in its export `HrImportRules`. That is in `OUTLLIB.DLL` up to Outlook 2003, and in `OUTLOOK.EXE` from Outlook 2007.

When "Import Rules" is ticked, the steps are:

1. `IMPMAIL.DLL` calls `HrImportRules`.
2. `HrImportRules` loads Outlook's stored rules, and calls `ImportRules` with a table of callbacks.
3. `ImportRules` creates each rule, its elements and their values through those callbacks, so it never writes this file format itself.
4. Outlook saves all the rules. The imported ones come after those it already had.

**Imported rules are turned off.** When the import finishes, the user gets a message that says where to turn them on. It is the same when no rule could be imported.

| Version | Message |
|---|---|
| Outlook 98–2002 | "Rules and Filters were successfully imported. To enable and edit these rules please launch the Rules Wizard." |
| Outlook 2003–2007 | "Rules and Filters were successfully imported. To enable and edit these rules please go to Tools \| Rules and Alerts" |

**Rules that are left out.** A rule with a criterion or action that has no Outlook equivalent is left out completely, and the others are still imported. The exceptions are in [§4](#4-outlook-express-5).

**Contacts.** The import makes a contact in the Contacts folder for each address in a "from" or "sent to" condition, named after the address.

* An address that is in two rules gives two contacts. In Outlook 98 it gives one.
* No contact is made for the addresses a rule forwards to.
* From Outlook 2000 the address is the contact's first e-mail address, of type SMTP. In Outlook 98 it is only in the item's `PR_EMAIL_ADDRESS` (`0x3003001E`).

## 2. Element codes

`IMPMAIL.DLL` asks for elements by code, and Outlook maps the codes to identifiers:

| Condition code | Element |
|---|---|
| 0, 1 | `0x00CC` sent to |
| 2 | `0x00CB` from |
| 3 | `0x00CD` words in subject |
| 4 | `0x00E0` size |
| 5 | `0x00E5` words in recipient's address |
| 6 | `0x00E6` words in sender's address |
| 7 | `0x00CE` words in body |
| 8 | `0x00DE` has an attachment |
| 9 | `0x00D2` importance |

| Action code | Element |
|---|---|
| 1 | `0x012C` move to folder |
| 2 | `0x0139` copy to folder |
| 3 | `0x012F` reply using template |
| 7 | `0x012E` forward |
| 9 | `0x0131` flag message |
| 10 | `0x012D` delete it |
| 100 | `0x0142` stop processing more rules |

Outlook 98 has only the condition codes 0 to 4 and the action codes 1, 2, 3, 7 and 10. Every version returns `E_INVALIDARG` (`0x80070057`) for a code it doesn't have.

## 3. Outlook Express 4

Rules are registry keys under `HKCU\Software\Microsoft\Outlook Express\Mail\Inbox Rules`, one subkey per rule. When the key is missing, the import fails with "Rules and Filters were not successfully imported."

**Names.** Outlook Express 4 rules have no names, so Outlook 98 to 2003 name each one "Outlook Express rule # *n*". Outlook 2007 and 2010 use "Outlook Express or Windows Mail rule # *n*". A rule that is left out still uses up its number.

**Criteria and actions** are values of the rule's key:

| Value | Becomes |
|---|---|
| `All Messages` | With `1`, the rule has no conditions, and the other criteria are ignored. `0` is ignored. |
| `To`, `CC` | Addresses added to one "sent to" (`0x00CC`) condition. Spaces and commas separate addresses, and a name in quotes is one address. In Outlook 98 only spaces separate them, so a comma stays in the address. |
| `From` | "from" (`0x00CB`). |
| `Subject` | "with words in the subject" (`0x00CD`), with the whole text as one phrase. |
| `Size` | "with a size in a specific range" (`0x00E0`), from *Size* + 1 KB to 999999 KB. |
| `Account` | Ignored. |
| `Actions` | The actions, as a bitmask (next table). |

| Bit in `Actions` | Becomes |
|---|---|
| `0x01` | Move to the folder in `Move To Handle` (`0x012C`). |
| `0x02` | Copy to the folder in `Copy To Handle` (`0x0139`). |
| `0x04` | Forward to the addresses in `Forward To` (`0x012E`). |
| `0x08` | Reply using the file in `Reply With File` (`0x012F`). |
| `0x10` | The rule is not imported. |
| `0x20` | Delete (`0x012D`). |

* **Several bits.** Delete replaces move (`0x21`), and move comes before copy (`0x03`).
* **A folder.** A move or copy goes to the folder that the import of mail made from Outlook Express's. When that folder wasn't imported, the action has no value. In Outlook 98 it has a value with an empty folder.
* **A reply.** From Outlook 2000, Outlook makes a template (`.oft`) beside the reply file and stores its path, even when the reply file doesn't exist. The template has no text, and the reply file is attached to it. When the rule runs, the sender gets a message without text, with Outlook Express's reply as an attached file. (The rule was run in Outlook 2000. In Outlook 2002 to 2007 only the template was checked, because a reply needs Outlook to be running.)
* **A reply in Outlook 98.** It stores the path of the reply file itself. That file isn't a template, so the rule never sends a reply ([Outlook bugs §66](OutlookBugs.md#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import)).

## 4. Outlook Express 5

Outlook 98 doesn't have this part. Rules come from Outlook Express's own rules manager, a COM object (CLSID `{626BAFE1-E5D6-11D1-B1DD-006097D503D9}`, interface `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`). `IMPMAIL.DLL` reads these from each rule:

| Property | Holds |
|---|---|
| 0 | The rule's name |
| 2 | The criteria, an array of 32-byte items, each with a type and a `PROPVARIANT` value |
| 3 | The actions, an array of 24-byte items |

The types become these elements:

| Criterion type | Becomes |
|---|---|
| 5, 6, 21 | "sent to" (`0x00CC`) |
| 7 | "from" (`0x00CB`) |
| 8 | words in subject (`0x00CD`) |
| 9 | words in body (`0x00CE`) |
| 10, 11, 22 | words in recipient's address (`0x00E5`) |
| 12 | words in sender's address (`0x00E6`) |
| 13 | importance (`0x00D2`) |
| 14 | has an attachment (`0x00DE`) |
| 15 | size (`0x00E0`) |
| 20 | no conditions (all messages) |
| 0–4, 16–19, 23 | not imported |

| Action type | Becomes |
|---|---|
| 1 | copy (`0x0139`) |
| 2 | forward (`0x012E`) |
| 5 | reply using template (`0x012F`) |
| 6 | move (`0x012C`) |
| 7 | delete (`0x012D`) |
| 11 | flag (`0x0131`) |
| 12 | stop processing more rules (`0x0142`) |
| 0, 3, 4, 8–10, 13–15 | not imported |

**Lists.** A criterion whose value is a list (`VT_BLOB` of strings) becomes one word parameter for each string ([WordParameter](Parameters/WordParameter.md)). Outlook 2000 often saves only the first string ([Outlook bugs §66](OutlookBugs.md#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import)).

**Importance.** `1` becomes low and `2` becomes high. Any other value ends the whole import with an error.

**All messages.** A rule with criterion 20 and another criterion becomes a rule with no conditions.

**Flags.** Each criterion has a flags field. **[Inferred]** `0x1` reverses the test and `0x2` asks for every word in a list.

* A rule with `0x1` on a word criterion isn't imported.
* A rule with `0x1` on "from" is imported as if the flag weren't there.
* A rule with `0x2` is imported when there is one word, and not when there are several.

Three of these are mistakes in Outlook: ending the import for another importance value, dropping the other criterion of a rule with criterion 20, and dropping `0x1` on "from" ([Outlook bugs §52](OutlookBugs.md#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them)).

## 5. Later versions of Outlook

Outlook 2003 and 2007 map the codes exactly as Outlook 2002 does. Outlook 2010 has lost one half of the import, and Outlook 2013 and later have none of it.

**What the wizard offers to import from:**

| Version | Program |
|---|---|
| Outlook 98 | "Outlook Express" |
| Outlook 2000–2002 | "Outlook Express 4.x, 5" |
| Outlook 2003 | "Outlook Express 4.x, 5.x, 6.x" |
| Outlook 2007–2010 | "Outlook Express 4.x, 5.x, 6.x or Windows Mail" |

**Outlook 2003** ([Decompilation §7.5](Decompilation.md#75-import)). A failed import returns `0x86204005`, where the other versions return `0x80004005`. The user sees the same message.

**Outlook 2007** ([Decompilation §8.6](Decompilation.md#86-import)):

* A rule from Outlook Express 4 is named "Outlook Express or Windows Mail rule # 1". In earlier versions the name is "Outlook Express rule # 1".
* It asks for the same rules manager as Outlook 2003. **[Inferred]** Outlook Express 6 and Windows Mail provide the rules manager, which is how their rules are read.

**Outlook 2010** can't import Outlook Express or Windows Mail rules, though its wizard still offers them ([Outlook bugs §113](OutlookBugs.md#113-outlook-2010-offers-to-import-outlook-express-rules-but-imports-none)). Outlook's part of the import is still there, but its `IMPMAIL.DLL` no longer has the other part ([Decompilation §9.5](Decompilation.md#95-import)).

* **`IMPMAIL.DLL`** (14.0.4760.1000) no longer exports `ImportRules` and no longer contains the CLSID of the Outlook Express rules manager. The update's file (14.0.7248.5000) has neither of them.
* **`HrImportRules`** fails with `CO_E_ERRORINDLL` (`0x800401F9`), and the stored rules stay as they were. The earlier versions do the same when their `IMPMAIL.DLL` lacks `ImportRules`.
* **Its callbacks** map the codes exactly as Outlook 2002's do. Given Outlook 2002's `IMPMAIL.DLL`, they made the same rules as Outlook 2007's in all 87 imports.
* **The texts.** The dialog "Importing Inbox Rules" and the message "%1 rules imported. Go to Tools | Rules and Alerts to activate your imported rules." are gone.

**Outlook 2013** removes the import ([Decompilation §10.5](Decompilation.md#105-import)), and the Import and Export Wizard no longer offers it.

* `OUTLOOK.EXE` no longer exports `HrImportRules` and has no `ImportRules` or `impmail` string. The mapping of the codes is gone, and Office 2013 has no `IMPMAIL.DLL`.
* The resources drop these strings: "Outlook Express 4.x, 5.x, 6.x or Windows Mail", "Outlook Express or Windows Mail", "Outlook Express or Windows Mail rule #", the rules messages and the `Software\Microsoft\Outlook Express` keys.
* The dialogs "Outlook Import Tool", "Import Addresses" and "Import Summary" are gone too.

**Outlook 2016–2024 and Microsoft 365** (November 2026) don't have the import either ([Decompilation §11.5](Decompilation.md#115-import), [§12.6](Decompilation.md#126-import), [§13.6](Decompilation.md#136-import), [§14.6](Decompilation.md#146-import), [§15.6](Decompilation.md#156-import)).

* None of `OUTLOOK.EXE`'s exports is about rules. Outlook 2016 has 74 exports, Outlook 2019, 2021 and Microsoft 365 have 77, and Outlook 2024 has 78.
* `OUTLOOK.EXE` has no `ImportRules` or `impmail` string. In Outlook 2016 it has no `HrImportRules` string either, and the resources have none of the Outlook Express strings.
