# Outlook Rules Wizard (.rwz) File Format

This document specifies the binary format Microsoft Outlook uses to store its rules. The same format is in the `.rwz` files that Outlook's Export Rules writes and in the copy of the rules Outlook keeps in the mailbox. The document is for anyone who wants to read or write these files, and it says which version of Outlook introduced each part of the format.

Microsoft doesn't publish the format. It was worked out from files written by Outlook, from Outlook's own code, and by running that code ([§1.5](#15-conventions)).

**How to read it.**

* [§1](#1-introduction) introduces rules, shows where Outlook stores them, and decodes a complete example file byte by byte.
* [§2](#2-common-data-types) defines the small building blocks used throughout.
* [§3](#3-format-versions) shows how to tell the versions of the format apart.
* [§4](#4-rulesheader)–[§8](#8-parameters) then define every structure, in the order they appear in a file.
* [§9](#9-versions-and-compatibility) explains how versions of Outlook read and write each other's rules.
* [§10](#10-reading-and-writing) sums up what readers and writers must do.
* [§1.4](#14-outlook-versions-at-a-glance) summarises what each version of Outlook changed.

**Companion documents.** This document covers what is needed to read and write rules files. What Outlook does with rules is described separately:

* [Running rules](Running.md): when Outlook runs rules, how each condition is tested and what each action does.
* [Exchange server rules](ServerRules.md): which rules Outlook uploads to the server, what the server copy holds, and how Outlook reads server rules back.
* [Outlook's copy of the rules](Storage.md): the rules message in the mailbox, and the rules Outlook creates and deletes itself.
* [The Rules Wizard](RulesWizard.md): which elements the editor offers, and its dialogs in each version.
* [Importing from Outlook Express](Import.md): how Outlook 98–2010 turn Outlook Express rules into Outlook rules.
* [Outlook bugs](OutlookBugs.md): mistakes in how Outlook reads, writes, converts or runs rules.
* [Decompilation notes](Decompilation.md): the evidence from Outlook's code, with the address of every function cited.

## Contents

* [1. Introduction](#1-introduction)
  * [1.1 Rules](#11-rules)
  * [1.2 Where rules are stored](#12-where-rules-are-stored)
  * [1.3 The format at a glance](#13-the-format-at-a-glance)
  * [1.4 Outlook versions at a glance](#14-outlook-versions-at-a-glance)
  * [1.5 Conventions](#15-conventions)
* [2. Common data types](#2-common-data-types)
  * [2.1 Count](#21-count)
  * [2.2 String](#22-string)
  * [2.3 Counted entry ID](#23-counted-entry-id)
  * [2.4 OleDateTime](#24-oledatetime)
  * [2.5 Object tag](#25-object-tag)
  * [2.6 GUID](#26-guid)
* [3. Format versions](#3-format-versions)
  * [3.1 Generations](#31-generations)
  * [3.2 Identifying the format](#32-identifying-the-format)
  * [3.3 Version stamps](#33-version-stamps)
  * [3.4 Version-dependent fields](#34-version-dependent-fields)
  * [3.5 Version 0 streams (G0s)](#35-version-0-streams-g0s)
* [4. RulesHeader](#4-rulesheader)
  * [4.1 Fields](#41-fields)
  * [4.2 Unknown1–3](#42-unknown13)
  * [4.3 ClearCategoriesRuleCreated](#43-clearcategoriesrulecreated)
  * [4.4 Server settings](#44-server-settings)
  * [4.5 Inbox Assistant settings](#45-inbox-assistant-settings)
  * [4.6 ExtraData](#46-extradata)
  * [4.7 Values written by each version](#47-values-written-by-each-version)
* [5. Rule](#5-rule)
  * [5.1 RuleHeader](#51-ruleheader)
  * [5.2 Rule flags](#52-rule-flags)
  * [5.3 Element](#53-element)
  * [5.4 Element order](#54-element-order)
  * [5.5 Rules from newer versions](#55-rules-from-newer-versions)
* [6. RulesFooter](#6-rulesfooter)
* [7. Elements](#7-elements)
  * [7.1 Identifiers](#71-identifiers)
  * [7.2 Mandatory](#72-mandatory)
  * [7.3 Conditions](#73-conditions)
  * [7.4 Actions](#74-actions)
  * [7.5 Exceptions](#75-exceptions)
  * [7.6 Identifiers outside the tables](#76-identifiers-outside-the-tables)
  * [7.7 Element definitions](#77-element-definitions)
* [8. Parameters](#8-parameters)
* [9. Versions and compatibility](#9-versions-and-compatibility)
  * [9.1 Version words](#91-version-words)
  * [9.2 A rule's own version](#92-a-rules-own-version)
  * [9.3 Upgrading rules](#93-upgrading-rules)
  * [9.4 Exporting to older formats](#94-exporting-to-older-formats)
  * [9.5 How Outlook 2000 chooses the stamp](#95-how-outlook-2000-chooses-the-stamp)
* [10. Reading and writing](#10-reading-and-writing)
  * [10.1 Reading](#101-reading)
  * [10.2 Writing](#102-writing)
* [Appendix A. Open questions](#appendix-a-open-questions)

## 1. Introduction

### 1.1 Rules

An Outlook [rule](https://support.microsoft.com/en-us/office/manage-email-messages-by-using-rules-c24f5dea-9465-4df4-ad17-a50704d66c59) is a set of conditions, actions and exceptions that Outlook applies to messages as they arrive or are sent. Outlook shows a rule as a sentence:

```
Apply this rule after the message arrives
from Hugh Bellamy
and with 'invoice' in the subject
move it to the Finance folder
except if it is marked as High importance
```

Each line is an **element**: a condition, an action or an exception, identified by a number ([§7](#7-elements)). Most elements have **parameters**, the values the user fills in, such as the people, the words or the folder ([§8](#8-parameters)). A rules file holds any number of rules:

```
Rules file (.rwz)
├── Rule 1
│   ├── Conditions
│   ├── Actions
│   └── Exceptions
├── Rule 2
│   └── …
└── Rule N
```

Rules began in Outlook 97 as the *Rules Wizard* [add-in](https://www.computerhope.com/download/updates.htm) (`RULESWIZ.DLL`), and were [built into Outlook](https://www.slipstick.com/outlook/rules/rules-wizard/) from Outlook 98 onwards. The format has kept the same shape since Outlook 97. Later versions added fields and elements, and Outlook 2002 switched strings to UTF-16. Outlook 2003 renamed the Rules Wizard **Rules and Alerts**.

Rules run in one of two places. When every part of a rule can be expressed as an Exchange server rule, Outlook also uploads it to the server, which then runs it even while Outlook is closed. A rule with an element only Outlook can carry out, such as playing a sound, is **client-only**: it runs only while Outlook is running ([Exchange server rules](ServerRules.md)).

### 1.2 Where rules are stored

Where Outlook stores rules [depends on its version](https://www.itprotoday.com/email-and-calendaring/how-do-you-delete-and-recreate-corrupt-outlook-rules):

* **Outlook 2002 and later** store rules in the mailbox or PST. The rules are the [`PidTagRwRulesStream`](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxprops/f1fbd19a-9b2c-4c16-a07b-2242b2c0dece) (`PR_RW_RULES_STREAM`, `0x68020102`) property of a [message](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxorule/950a82ff-acde-40b3-8f2f-fc46ceb7a182) named `Outlook Rules Organizer`, whose message class is `IPM.RuleOrganizer`. The message is in the [associated contents table](https://learn.microsoft.com/en-us/office/client-developer/outlook/mapi/contents-tables) of the Inbox ([Storage §1](Storage.md#1-the-rules-message)).

  Outlook 2019–2024 and Microsoft 365 can also keep a second message of class `IPM.RuleOrganizer.ClientRules`, with the same subject and the same format, when two Office feature flags are on:
  * in Outlook 2019 one of them is off by default, so by default it doesn't use the message;
  * in Outlook 2021 both are on by default, so it does;
  * in Outlook 2024 and Microsoft 365 both are always on ([Storage §1.1](Storage.md#11-the-clientrules-message)).

  ![Rules Stream](assets/RulesStream.png)

* **Outlook 2000 and earlier** store rules on disk, at `%APPDATA%\Microsoft\Outlook\<ProfileName>.rwz`.
  * Outlook 97 keeps the file in the Windows directory instead, at `<Windows directory>\<ProfileName>.rwz`, and makes the profile name a safe file name first ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
  * Outlook 98 keeps the file at `%APPDATA%\Microsoft\Outlook\<ProfileName>.RWZ`. Its own copy has the layout of its exports, with a turned-off rule named `#NET FOLDERS#` first, except in a copy saved with "Update Exchange server" set to Manually ([Storage §4](Storage.md#4-outlook-98s-rules-file)).
  * Outlook 97's own copy, called its *profile copy* in this document, uses a different layout from the files it exports ([§3.1](#31-generations)).
  * When a store has no rules message yet, Outlook 2002, 2003 and 2007 import this file once and save the rules into the store. Outlook 2010–2024 and Microsoft 365 don't: a store without a rules message starts with no rules of its own ([Storage §1](Storage.md#1-the-rules-message)).

Users can also export rules to a `.rwz` file and import them again. Outlook 97 exports and imports only its bare G0 layout ([Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97)). When exporting, Outlook 2003 and later offer to write the file in the current format or in a format for Outlook 2002, 2000 or 98 ([§9.4](#94-exporting-to-older-formats)):

![Rules Export](assets/RulesExport.png)

`.rwz` files and the `PidTagRwRulesStream` property hold the same format, which the Exchange server treats as [client-specific and opaque](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxorule/ee0fd52b-1161-49b8-adab-6b8c2e31c3f3). At the same version the two differ only in the rules' version stamps ([§9.2](#92-a-rules-own-version)). This document calls either one a *rules stream*.

### 1.3 The format at a glance

A rules stream is a header, the rules, and a footer:

```
Stream   := RulesHeader  Rule[NumberOfRules]  RulesFooter
Rule     := RuleHeader   Element[NumberOfElements]
Element  := ObjectTag  Identifier  NumberOfParameters  Parameter[NumberOfParameters]
```

* The **RulesHeader** ([§4](#4-rulesheader)) holds the version stamp that identifies the format ([§3](#3-format-versions)), some settings, and the number of rules.
* Each **rule** ([§5](#5-rule)) has a header with its name and state, then its elements.
* Each **element** has an identifier ([§7](#7-elements)) and parameters whose layout depends on the identifier ([§8](#8-parameters)).
* The **RulesFooter** ([§6](#6-rulesfooter)) holds the last template directory used and the time the rules were last synchronized with the Exchange server.

The oldest layout, Outlook 97's exports, has no header or footer: only the rule count and the rules ([§3.1](#31-generations)).

**An example.** The smallest Outlook 2010 stream holds one enabled rule named `RULENAME`, applied "after the message arrives":

```
00 00 14 00                         VersionStamp        0x00140000 (v14)
00 00 14 06                         WriterVersion       index 6, stamp 0x140000
00 00 00 00 ×3                      Unknown1–3
00 00 00 00                         ClearCategoriesRuleCreated
00 00 00 00  00 00 00 00            ServerRulesOutOfDate, ServerUpdateMode
01 00 00 00                         PromptToConvertInboxAssistantRules
01 00 00 00                         ConvertInboxAssistantRules
00 00 00 00                         ExtraDataSize = 0
01 00                               NumberOfRules = 1
  00 00 14 00                       Rule.VersionStamp
  08 52 00 55 00 … 45 00            Name = StringW "RULENAME"
  01 00 00 00                       Enabled
  00 00 00 00 ×4                    RunError, ServerRule, Flags, ServerRuleId
  36 00 00 00                       DataSize = 54
  02 00                             NumberOfElements = 2
  FF FF 00 00 0C 00 "CRuleElement"  new-class tag, schema 0
    90 01 00 00  01 00 00 00        Identifier 0x190, 1 parameter
    00 00 00 00  01 00 00 00          Reserved, Flags = after received
  01 80                             class tag 1
    64 00 00 00  01 00 00 00        Identifier 0x064, 1 parameter
    00 00 00 00  01 00 00 00          Reserved, Value = 1
00 00 00 00                         TemplateDirectoryLength = 0
02 00 00 00  00 00 … 00             Timestamp: null
00 00 00 00                         Unknown
```

**Where the shape comes from.** The format is what Microsoft's MFC library writes when it serializes objects with [`CArchive`](https://learn.microsoft.com/en-us/cpp/mfc/reference/carchive-class), as Outlook 97 used it ([Decompilation §2.1](Decompilation.md#21-archive-and-object-tags)). That explains its less obvious parts:

* Each element is preceded by an object tag that names its class, `CRuleElement` ([§2.5](#25-object-tag)). Rules have no tag.
* Counts, strings and dates use MFC's encodings ([§2.1](#21-count), [§2.2](#22-string), [§2.4](#24-oledatetime)).
* Parameters have no tag: the element's identifier alone decides their layout ([§8](#8-parameters)).
* Outlook 98 and later write the same bytes without MFC.

### 1.4 Outlook versions at a glance

| Version | Version stamp written | Changes to the format | New elements ([§7.1](#71-identifiers)) |
|---|---|---|---|
| Outlook 97 | `970102` for its own copy; exports have none | The first version. Its own copy uses the G1 layout and its exports the bare G0 layout ([§3.1](#31-generations)). One word or phrase per word condition ([§5.3](#53-element)), and rule names carry the wizard template ([§5.1](#51-ruleheader)). | The first elements |
| Outlook 98 | `970812` | Adds the rule Flags field and the folder's SecondaryStore ([§3.4](#34-version-dependent-fields)). Drops the template from rule names, and sets RunError after every action ([§5.1](#51-ruleheader)). | The message header, junk mail, Net Folders and "stop processing more rules" |
| Outlook 2000 | `970812`, or `980413` once a rule needs it ([§9.5](#95-how-outlook-2000-chooses-the-stamp)) | Several words per word condition ([§5.3](#53-element)). Marks the rules it creates itself with Flags ([§5.2](#52-rule-flags)). | Account, relevance, redirect, server reply, forward as attachment, print, start application and permanently delete |
| Outlook 2002 | `1000000` | The G2 layout: UTF-16 strings, a version word and extra data in the header, and a version, server ID and size in each rule ([§3.1](#31-generations)). Keeps rules from newer versions unparsed ([§5.5](#55-rules-from-newer-versions)). Adds rules upgrades and three export file types ([§9.3](#93-upgrading-rules), [§9.4](#94-exporting-to-older-formats)). | "On this computer only", the address book, scripts and "mark it as read" |
| Outlook 2003 | `1100000` | Reads and writes each rule at its own version ([§9.2](#92-a-rules-own-version)). Four export file types, one of which can write a version-0 stream by accident ([§3.5](#35-version-0-streams-g0s)). | Meeting invitations, Alert E-mail, Desktop Alerts and coloured flags |
| Outlook 2007 | `1200000` | Sets ClearCategoriesRuleCreated ([§4.3](#43-clearcategoriesrulecreated)). Starts new rules at 1000000 ([§9.2](#92-a-rules-own-version)). | InfoPath forms, RSS feeds, "any category", follow-up flags and "clear message's categories" |
| Outlook 2010 | `0x140000` (1310720) | Writes RunError as `0` or `1` ([§5.1](#51-ruleheader)). Caps the default export at `0x140000` ([§9.4](#94-exporting-to-older-formats)). | The retention policy action. Drops two hidden actions |
| Outlook 2013 and 2016 | `0x140000` | The same format, but reads the relevance elements' parameters as plain Strings ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md)). | None |
| Outlook 2019–2024 | `0x140000` | The same layout. Keeps the header's Inbox Assistant fields and the footer's Unknown as `0` or `1` ([§4.5](#45-inbox-assistant-settings), [§6](#6-rulesfooter)). | None |
| Microsoft 365 (16.0.20625.20142, November 2026) | `0x140000` | Writes the same bytes as Outlook 2024 ([Decompilation §15](Decompilation.md#15-microsoft-365)). | None |

These later changes aren't in the format:

* **Unsafe actions.** Outlook 2016's later updates, Outlook 2019–2024 and Microsoft 365 refuse "start application" and "run a script" unless unsafe actions are allowed ([Running §6](Running.md#6-unsafe-actions)).
* **A second rules message.** Outlook 2019 and later can keep one, `IPM.RuleOrganizer.ClientRules` ([§1.2](#12-where-rules-are-stored)).
* **Microsoft 365** can now refuse rules that forward or redirect messages, a feature that is off by default ([Rules Wizard §3](RulesWizard.md#3-dialogs-by-version)). It also passes over a server rule of version 1000000 or later whose first action isn't an `OP_DEFER_ACTION` ([Server rules §5](ServerRules.md#5-reading-server-rules-back)).

A version stamp is a 24-bit number that identifies the format version. Up to Outlook 2000 it is a build date (`970812` is 12 August 1997), and Outlook 2002–2007 use the major version × 100000 (`1000000` is version 10). Outlook 2010 switched to the major version written as hex digits, so its stamp is `0x140000` for version 14 ([§3.3](#33-version-stamps)).

### 1.5 Conventions

* All integers are **little-endian**.
* `u8`, `u16` and `u32` are unsigned integers of 1, 2 and 4 bytes. `i32` is a signed 32-bit integer and `f64` is an IEEE 754 double.
* Structures are packed. There is no alignment padding anywhere in the stream.
* Field sizes are given in a Size column, in bytes. "Variable" means the size depends on the content.
* **ANSI** text is 8-bit characters in the writer's code page, in practice ASCII or Windows-1252. **UTF-16** means UTF-16 little-endian, with no byte order mark and no terminating NUL unless stated otherwise.
* Element identifiers are written in hex (`0x00CB`). Version stamps up to 1200000 are written in decimal, as Outlook defines them, and later ones in hex (`0x140000`).
* MAY, SHOULD, MUST, SHOULD NOT and MUST NOT are used as in [RFC 2119](https://www.rfc-editor.org/rfc/rfc2119).

**How each statement is known.** Every statement was established in one of these ways:

| Marker | Meaning |
|---|---|
| *(none)* | **Verified.** Checked against every sample file (below). |
| An Outlook version | Read from that version's code, or seen by running it. A statement such as "Outlook 2002–2016 discard Unknown1" means that every version studied in that range was checked and behaves the same way. The evidence is in the [Decompilation notes](Decompilation.md). |
| **[Inferred]** | Consistent with all samples and code, but the *meaning* comes from interpretation (for example, a match with an MFC or MAPI structure), not observation. |
| **[Unknown]** | The field's layout is known but its meaning is not. Observed values are listed. |

**The samples** are the 350 files in `Tests/OutlookRulesReaderTests/Resources` outside its corpora and its `Bugs` folder. Outlook 97, 98, 2000, 2003, 2007 and 2019 wrote most of them. Outlook 2002, 2003, 2007 and 2010 wrote the ones in `OwnCopy`.

**The corpora** are three more sets, 3,847 files in all, made by running Outlook 97, 98 and 2000: `Outlook97Corpus`, `Outlook98Corpus` and `Outlook2000Corpus`. Counts such as "in 3 rules" are of the samples, unless the text names a corpus.

**The versions studied** are Outlook 97, 98, 2000, 2002, 2003, 2007, 2010, 2013, 2016, 2019, 2021 and 2024, and Microsoft 365 (Current Channel, November 2026) ([Decompilation §1.1](Decompilation.md#11-binaries)).

* A range such as "Outlook 2010–2024" means every studied version in it: here 2010, 2013, 2016, 2019, 2021 and 2024.
* A range that ends at 2024 doesn't include Microsoft 365, which is named separately. It was studied mostly by comparing it with Outlook 2024 ([Decompilation §15](Decompilation.md#15-microsoft-365)).
* Where the text says a version was **not traced**, that version reads and writes the same bytes, but the behaviour described wasn't looked for in its code.

**The Checked column.** The element and parameter pages, and [What has been checked](Coverage.md), give each version a row with one of these words:

| Checked | Meaning |
|---|---|
| Ran it | Outlook's own code was run, and the behaviour was seen. |
| Sample | Files written by that version were read and written back byte for byte. |
| Read the code | Read from that version's code without running it. |
| Not checked | The version has the feature, but it hasn't been looked at. |
| Not in this version | The version doesn't have the feature. |

When a row is known in more than one way, it gives the first that applies: Ran it, then Sample, then Read the code.

Writers SHOULD reproduce observed values for fields marked [Unknown]. Readers SHOULD accept any value.

---

## 2. Common data types

### 2.1 Count

A count written with MFC's `CArchive::WriteCount`:

| Field | Size | Description |
|---|---|---|
| Count16 | 2 | The count, if it is less than `0xFFFF`. |
| Count32 | 4, optional | Present only if Count16 is `0xFFFF`. The count. |

RulesHeader.NumberOfRules, RuleHeader.NumberOfElements and FormParameter.NumberOfProperties are counts. No sample has a count of 65535 or more.

* **Outlook 97** writes all three with `WriteCount`, and reads both forms ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).
  * It writes the 6-byte form only for 65535 or more. When it was run, a list of 65534 document properties got Count16 `0xFFFE`, and a list of 65535 got Count16 `0xFFFF` and Count32 `65535`.
  * It writes a small count that it read in the 6-byte form back in the 2-byte form.
* **Every later version** writes the same bytes. Outlook 98 to 2016 were run with 65534, 65535 and 65536 elements in a rule. Outlook 97, 2019–2024 and Microsoft 365 keep one of each element ([§5.4](#54-element-order)), so they were run with 65534 and 65535 rules ([Decompilation §22.35](Decompilation.md#2235-long-strings-and-large-counts)).

### 2.2 String

A length-prefixed string. The same prefix encodes two kinds of character data:

* **String8**: the characters are ANSI, and the length counts bytes.
* **StringW**: the characters are UTF-16, and the length counts UTF-16 code units, not bytes or grapheme clusters.

In this document, **String** means "String8 in the ANSI generations and StringW in the Unicode generation" ([§3.1](#31-generations)). Outlook 2002–2024 and Microsoft 365 decide this per version: a String is UTF-16 from version 1000000 and ANSI below it. StringW and String8 mean that encoding in every generation.

| Field | Size | Description |
|---|---|---|
| Length | 1 | Number of characters if less than `0xFF`. |
| Length16 | 2, optional | Present only if Length is `0xFF`. Number of characters. In Outlook 97's formats `0xFFFE` is MFC's Unicode marker (below), and `0xFFFF` means that Length32 follows. |
| Length32 | 4, optional | Only in Outlook 97's formats (G0 and 970102), and only if Length16 is `0xFFFF`. Number of characters. |
| Value | variable | The characters. There is no NUL terminator. |

Writers MUST use the shortest encoding:

| Characters | Outlook 97's formats | Later formats |
|---|---|---|
| 0–254 | Length | Length |
| 255–65533 | Length and Length16 | Length and Length16 |
| 65534 and 65535 | Length, Length16 and Length32 | Length and Length16 |
| 65536 or more | Length, Length16 and Length32 | Can't be written |

**Later versions.** Outlook 98 and later read and write only Length and Length16, whatever the file's format, so a string of theirs has at most 65535 characters. A writer of the later formats MUST NOT write more than 65535 characters ([Decompilation §2.1](Decompilation.md#21-archive-and-object-tags)).

* They write 65534 and 65535 characters as `FF FE FF` and `FF FF FF`, and have no Unicode marker.
* They misread an Outlook 97 string that has Length32 ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files)).
* A longer text can still reach them, as the name of a rule on the Exchange server. Outlook 98 to 2007 then write the low 16 bits of its length and all of its characters, and can't read the rules again ([Outlook bugs §74](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read)). Outlook 2010 and later cut the name to 65535 characters.

**Outlook 97.** Export Rules and its own copy write rule names of 65533 characters with Length16, and of 65534 and 65535 characters with Length32 ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**MFC's other forms.** MFC writes a `0xFF 0xFFFE` marker before Unicode `CString`s. No version writes that marker in this format: the format generation alone decides whether a string is ANSI or UTF-16. Outlook 97 still reads MFC's other forms when it loads an export:

* a rule name of `0xFF`, `0xFFFE`, a length and UTF-16 characters loads, turned into ANSI ("résumé" with `é` as `0xE9`);
* a short rule name with the 4-byte length (`0xFF`, `0xFFFF`, then Length32) loads too;
* Export Rules writes both names back with a 1-byte length, as ANSI ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**The code page.** A String8 is in the ANSI code page of the computer that wrote it. Nothing in the file names that code page, so a reader has to know it from elsewhere.

On Windows with a Japanese code page (932), every version writes Japanese text in the ANSI generations as its 932 bytes ([Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server)):

* The length counts bytes, not characters. 予算会議 (four characters) is written as `08 97 5C 8E 5A 89 EF 8B 63`.
* The trail byte `5C` of 予, which has the value of a backslash, is written unchanged.
* Lengths and offsets that depend on a string's size, such as those in an address block ([AddressParameter](Parameters/AddressParameter.md)), change with it.
* A rule with only Latin text is written byte for byte the same on code pages 932 and 1252.
* When Outlook 2002 or later exports to an ANSI format, it writes a question mark for each letter that the code page doesn't have ([Outlook bugs §77](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000)).

### 2.3 Counted entry ID

| Field | Size | Description |
|---|---|---|
| Size | 4 | Length of EntryID in bytes. |
| EntryID | Size | A MAPI entry ID ([MS-OXCDATA](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxcdata) §2.2). |

### 2.4 OleDateTime

The serialized form of an MFC `COleDateTime` (12 bytes).

| Field | Size | Description |
|---|---|---|
| Status | 4 | `0` = valid, `1` = invalid, `2` = null. Samples have only `0` and `2`. Outlook 97 writes `1` in the footer Timestamp after the user picks Server in the conflict dialog with no rules on the server ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). |
| Date | 8 | An OLE Automation date (`f64`). |

When Status is null, Date is `0.0`. Dates before 1899-12-30 are negative, and their fractional part still counts the time of day forward from midnight: `-1.25` is 1899-12-29 06:00 ([MS-OAUT](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-oaut)).

### 2.5 Object tag

Every rule element is preceded by an MFC object tag (`u16`):

| Value | Meaning |
|---|---|
| `0xFFFF` | **New class** (`wNewClassTag`). A class descriptor follows: Schema (`u16`, always `0`), NameLength (`u16`, always `12`), Name (NameLength ANSI bytes, always `CRuleElement`). |
| `0x8001` | **Class reference** (`wClassTag \| 1`). The object's class is entry 1 of the archive's class map, which is `CRuleElement`. |

The class descriptor is written once per stream, before the first element of the first rule. Every later element in the stream, including the first element of rules 2…N, uses `0x8001`. A rule with zero elements writes no tag.

MFC can also emit `0x7FFF` (big object tag) and object back-references (`0x0001`–`0x7FFE`). Neither has been observed. Readers MAY treat them as corruption.

How Outlook handles tags:

* **Reading in Outlook 97.** Outlook 97 reads tags as MFC does.
  * It refuses the stream when a class reference names an entry that doesn't exist, or an entry that is an object rather than a class ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
  * It refuses the stream when the class descriptor's Schema isn't `0`, `CRuleElement`'s own, with "contains an incorrect schema." ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)). Readers of Outlook 97's formats SHOULD refuse it too.
  * It also refuses a stream whose first tag is `0x8001`, with no class descriptor before it. It accepts one that repeats the descriptor.
  * An object back-reference to the class entry (`0x0001`) makes it fail without a message.
  * The null tag `0x0000` stands for an empty slot with nothing after it, so the bytes that follow are read as the next tag. Outlook 97 ends when it next goes through the rule's elements ([Outlook bugs §4](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list)).
* **Reading.** Outlook 98–2024 and Microsoft 365 are looser than MFC.
  * After `0xFFFF` they read Schema, NameLength and the name without checking any of them.
  * They treat **any** other tag as a reference to `CRuleElement`, `0x0000` included. A stream can therefore repeat the class descriptor, or have `0x8001` or `0x0001` as its first tag.
* **Writing.** Outlook 2000–2024 and Microsoft 365 write the class descriptor once per archive, before the stream's first element, and `0x8001` after that.
* **Empty slots.** No version writes an empty slot, and no sample contains one ([Outlook bugs §4](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list)).
  * Saving a rule whose element list has one ends Outlook before anything is written.
  * When a file has the null tag `0x0000` and then nothing for the empty slot, Outlook 98 and later read the next bytes as an element and refuse the file.

### 2.6 GUID

16 bytes, laid out as a Windows `GUID` ([MS-DTYP](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-dtyp) §2.3.4).

---

## 3. Format versions

### 3.1 Generations

The format has three layouts, called *generations* in this document:

* **G0** is the bare layout of Outlook 97's exports.
* **G1** is the ANSI layout of Outlook 97 to 2000.
* **G2** is the Unicode layout of Outlook 2002 and later.

A fourth, **G0s**, is a G1 stream at version 0, which Outlook 2003 writes only by accident ([§3.5](#35-version-0-streams-g0s)).

| Generation | First u32 | Written by | Strings |
|---|---|---|---|
| **G0** (Outlook 97 export) | anything not listed below | Outlook 97's Export Rules | ANSI |
| **G1** (ANSI) | `970102`, `970812`, `980413` | Outlook 97's profile copy; Outlook 98; Outlook 2000 (usually as `970812`, [§9.5](#95-how-outlook-2000-chooses-the-stamp)); Outlook 2002 and later exporting "for Outlook 98/2000" | ANSI |
| **G2** (Unicode) | `1000000`, `1100000`, `1200000`, `0x00140000` | Outlook 2002 and later | UTF-16 |
| **G0s** (version stamp 0) | `0x00000000` | Outlook 2003's Export Rules, when the rules were last saved by a newer Outlook ([§3.5](#35-version-0-streams-g0s)) | ANSI |

**G0** is Outlook 97's **Export Rules** format. The exporter writes the rule count with `CArchive::WriteCount` and then each rule, with no version stamp, header or footer. So the first 2 bytes are the rule count ([§2.1](#21-count)), and the next byte is the first rule name's length. Every Outlook 97 sample starts `01 00` (one rule).

**G1.** The rules Outlook 97 keeps for itself use the G1 layout with version stamp 970102 ([§3.3](#33-version-stamps)). That version lacks two fields that 970812 has ([§3.4](#34-version-dependent-fields)).

Field presence by generation:

| Structure / field | G0 | G0s | G1 (970102) | G1 (970812+) | G2 |
|---|---|---|---|---|---|
| RulesHeader.VersionStamp | – | ✓ (=0) | ✓ | ✓ | ✓ |
| RulesHeader.WriterVersion | – | – | – | – | ✓ |
| RulesHeader.Unknown1 … ConvertInboxAssistantRules | – | ✓ | ✓ | ✓ | ✓ |
| RulesHeader.ExtraDataSize, ExtraData | – | – | – | – | ✓ |
| RuleHeader.VersionStamp | – | – | – | – | ✓ |
| RuleHeader.Flags | – | – | – | ✓ | ✓ |
| RuleHeader.ServerRuleId, DataSize | – | – | – | – | ✓ |
| Folder parameter's SecondaryStore | – | – | – | ✓ | ✓ |
| DocumentProperty MatchIfMissing | ✓ | – | ✓ | ✓ | ✓ |
| RulesFooter | – | ✓ | ✓ | ✓ | ✓ |

### 3.2 Identifying the format

The first four bytes identify the generation. A G0 stream can only begin with four zero bytes if it has no rules, and then it is only 2 bytes long (`00 00`). Readers MUST therefore treat a stream shorter than 4 bytes as G0.

Readers SHOULD identify the format by **range** rather than by exact stamp, as Outlook does. Later builds of a version may then write slightly different stamps, and Outlook 2010–2024 and Microsoft 365 already know `0x150000`.

A G0 stream's first four bytes are its rule count, then the first rule name's length and first character (or the Enabled field when the name is empty). They are therefore either below 960706 or at least `0x01000000`, never inside a stamp range:

| First u32 | Format |
|---|---|
| `0` | G0s |
| below 960706, or `0x01000000` and above | G0 |
| 960706 – 970811 | G1, Outlook 97 profile layout (no rule Flags or folder SecondaryStore) |
| 970812 – 980412 | G1, Outlook 98 |
| 980413 – 999999 | G1, Outlook 2000 |
| 1000000 – 1099999 | G2, Outlook 2002 |
| 1100000 – 1199999 | G2, Outlook 2003 |
| 1200000 – `0x13FFFF` | G2, Outlook 2007 |
| `0x140000` – `0xFFFFFF` | G2, Outlook 2010 and later |

Stamps 960706–970811 also cover pre-release builds whose footer or folder fields differ ([§3.4](#34-version-dependent-fields)). No such file has been seen.

How each version of Outlook recognises a stream:

* **Outlook 97** accepts its own copy at versions 960706 to 970102 and rejects any other. It then deletes the file and starts again with no rules ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
* **Outlook 98** accepts any stamp from 960706 to 970812, and imports an unsigned (G0) file as version 970102. It refuses its own copy at any other stamp with "bad schema".
  * When it was run, it imported Outlook 97's export of every element with every value ([Rules Wizard §12.3](RulesWizard.md#123-export-import-and-options)). That includes the document properties' MatchIfMissing, which only streams of version 970102 or later have.
* **Outlook 2000** refuses stamps of 1000000 or more, and some G0 files, such as one whose first rule's name starts with "É" ([Outlook bugs §57](OutlookBugs.md#57-outlook-2000-cant-import-some-outlook-97-files)).
  * It finds no rules in a file stamped `0x140000` or `0x150000`, and says nothing. Outlook 97 and 98 do the same ([Outlook bugs §58](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing)).
  * Import Rules asks before it takes a file whose stamp is newer than the version it saves at, which is 970812 or 980413 ([§9.5](#95-how-outlook-2000-chooses-the-stamp)). It loads its own file at any lower stamp without asking.
* **Outlook 2002–2024 and Microsoft 365** treat a first u32 with any of its top four bits set (`0x10000000` or more) as G0, which they read as version 970102. Some G0 files start with a lower value, and these versions can't load them ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files)).

**Newer stamps.** From Outlook 2002, each version has a newest stamp. It reads any stamp above that with its own layout, and saves its own copy with the stamp it read. It keeps rules whose own stamp is newer unparsed ([§5.5](#55-rules-from-newer-versions)). This was seen by running each version ([Decompilation §22.21](Decompilation.md#2221-files-made-for-one-question)). The newest stamps are:

| Version | Newest stamp |
|---|---|
| Outlook 2002 | 1000000 |
| Outlook 2003 | 1100000 |
| Outlook 2007 | 1200000 |
| Outlook 2010–2024 and Microsoft 365 | `0x140000` |

The Outlook 2010 layout is the Outlook 2002 layout. Outlook 2013–2024 and Microsoft 365 read a stream stamped `0x150000` with it too.

**A stamp that doesn't match the file.** Outlook reads the fields that the stamp calls for, whatever the file holds. Below 970812 it doesn't expect the rule Flags field ([§5.1](#51-ruleheader)).

So in an Outlook 98 file with an older stamp, Outlook reads the first rule's Flags, which is `0`, as the rule's number of elements. The rule keeps its name but has no conditions and no actions, and the bytes after it are misread:

* A file with two rules is refused, because the second rule can't be read.
* A file with one rule may still load, as an empty rule.

These results are for files that Outlook 98 exported at 970812, given an older stamp:

| Version | Two rules | One rule |
|---|---|---|
| Outlook 97, as its own file | Refused | Empty at 960706. Refused at 960705, 970101 and 970102 |
| Outlook 98, Import Rules | Refused, or no rules at `0` | Empty from 960706 to 970811. Refused at 960705, and no rules at `0` |
| Outlook 2000, Import Rules | Refused | Empty from `0` to 970811 |
| Outlook 2002–2024 and Microsoft 365, Import Rules | Refused | Empty from `0` to 960706. Refused from 970101 to 970811 |

A stamp that is slightly too new does no harm here. Outlook 2000 and later loaded both files whole at 970813 and 980412.

### 3.3 Version stamps

Outlook identifies format versions with 24-bit *version stamps*. Up to Outlook 2000 a stamp is a `YYMMDD` build date. From Outlook 2002 it is the product's major version × 100000. From Outlook 2010 it is the major version written as hex digits (`0x14` = 14).

| Index | Stamp (decimal) | Stamp (hex) | Meaning |
|---|---|---|---|
| — | 960706 | `0x0EA8C2` | The oldest version Outlook 97 accepts ([§3.2](#32-identifying-the-format)). |
| — | 960723 | `0x0EA8D3` | Footer TemplateDirectory added. |
| — | 960820 | `0x0EA934` | Footer Timestamp added. |
| — | 960918 | `0x0EA996` | "Version 960918" is the text for the Rules Wizard's About dialog in Outlook 97. Outlook 98 and 2000 still have the text, but not the dialog. Never written to files. |
| — | 960925 | `0x0EA99D` | Footer Unknown added. |
| 0 | 970102 | `0x0ECD76` | **Outlook 97.** The stamp of Outlook 97's own copy of the rules (G1); its exports (G0) have none. Adds DocumentProperty MatchIfMissing ([§3.4](#34-version-dependent-fields)). Never observed in a sample. |
| — | 970718 | `0x0ECFDE` | Folder parameter SecondaryStore added. |
| 1 | 970812 | `0x0ED03C` | **Outlook 98.** Adds the rule Flags field ([§3.4](#34-version-dependent-fields)). |
| 2 | 980413 | `0x0EF5BD` | **Outlook 2000.** Adds no fields: the layout is the same as 970812, but Outlook 2000 reads NumberOfParameters as a count ([§5.3](#53-element)) and defines more elements ([§7](#7-elements)). Outlook 2000 only writes this stamp once the rules need it; otherwise it writes 970812 ([§9.5](#95-how-outlook-2000-chooses-the-stamp)). |
| 3 | 1000000 | `0x0F4240` | **Outlook 2002** (v10). Adds WriterVersion, the header's extra data, and the rule header's VersionStamp, ServerRuleId and DataSize, and switches strings to UTF-16. Outlook 2002 writes at most this stamp, and doesn't move older rules to it by itself ([§9.3](#93-upgrading-rules)). |
| 4 | 1100000 | `0x10C8E0` | **Outlook 2003** (v11). Adds no fields: the layout is the same as 1000000. Outlook 2003 writes at most this stamp. It adds elements that need it ([§9.4](#94-exporting-to-older-formats)) and the rule without an element list ([§5.5](#55-rules-from-newer-versions)). |
| 5 | 1200000 | `0x124F80` | **Outlook 2007** (v12). Adds no fields. Outlook 2007 writes at most this stamp, and adds elements that need it. |
| 6 | 1310720 | `0x140000` | **Outlook 2010** (v14) and later. Adds no fields: the layout is the same as 1000000. Outlook 2010–2024 and Microsoft 365 write at most this stamp, and Outlook 2010 adds the element that needs it, `0x0153` ("apply retention policy: *retention policy*"). |
| 7 | 1376256 | `0x150000` | v15 (Outlook 2013). Never written and never observed in a file (below). |

**The stamp `0x150000`** is in the tables of stamps of Outlook 2010–2024 and Microsoft 365. Those from Outlook 2013 on still write `0x140000`, and read this stamp with the Outlook 2002 layout ([§3.2](#32-identifying-the-format), [§5.5](#55-rules-from-newer-versions)). No version studied gives it a layout of its own, so readers can treat it as G2.

**Outlook's table of stamps.** From Outlook 2002 on, Outlook keeps a table of the stamps it knows, and records a stamp's position in that table next to the stamp in its version words ([§9.1](#91-version-words)). The Index column is that position. The tables differ by version:

| Version | Table |
|---|---|
| Outlook 2002 | Indices 0–5 as above, then 1300000 at index 6 (a v13 that never shipped). |
| Outlook 2003 | The same as Outlook 2002's, ending with a `0` at index 7. |
| Outlook 2007 | `0x140000` at index 6, then `0` at index 7. So Outlook 2007 knew Outlook 2010's stamp before Outlook 2010 existed. |
| Outlook 2010–2024 and Microsoft 365 | All eight stamps above, with `0x150000` at index 7, ending with a `0` at index 8. |

### 3.4 Version-dependent fields

Within a generation, a few fields are present only from a given version. Outlook reads and writes these fields only when the stream's version is at least the stamp shown:

| Since | Field | Section |
|---|---|---|
| 960723 | Footer TemplateDirectory | [§6](#6-rulesfooter) |
| 960820 | Footer Timestamp | [§6](#6-rulesfooter) |
| 960925 | Footer Unknown | [§6](#6-rulesfooter) |
| 970102 | DocumentProperty MatchIfMissing | [FormParameter](Parameters/FormParameter.md) |
| 970718 | Folder parameter SecondaryStore | [FolderParameter](Parameters/FolderParameter.md) |
| 970812 | RuleHeader Flags | [§5.1](#51-ruleheader) |

There is one exception: Outlook 2007–2024 and Microsoft 365 always read MatchIfMissing, whatever the stamp. No other field depends on the version. The generations of [§3.1](#31-generations) differ in more ways than this, because Outlook 2002 also changed the string encoding and the rule header.

**A stamp below 970102.** A file with document properties and no MatchIfMissing was loaded with the stamps `0`, 960706 and 970101. Outlook 2000, 2002 and 2003 read it. Outlook 2007–2024 and Microsoft 365 refused it with `0x800300FD` ([Outlook bugs §45](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties)).

Unsigned (G0) streams count as version 970102. G0s streams are version 0, so they have none of these fields except the footer, which Outlook always writes but reads only from 960723 ([§3.5](#35-version-0-streams-g0s)).

### 3.5 Version 0 streams (G0s)

Two samples (`Versions/Outlook2003/*`) start with a version stamp of 0. Outlook 2002–2024 and Microsoft 365 can all write such a file by accident, when a newer Outlook last saved the rules.

**When it happens.** Export Rules' first file type, "Rules Wizard rules", writes the stamp at WriterVersion's index in the version's own table ([§9.1](#91-version-words)). When WriterVersion holds a stamp that the table doesn't have, the entry there is `0`, and so is the file's stamp:

| Version | Stamps in WriterVersion that give a file stamped 0 |
|---|---|
| Outlook 2002 and 2003 | `0x140000`, from Outlook 2010 and later, and `0x150000` |
| Outlook 2007 | `0x150000` |
| Outlook 2002–2024 and Microsoft 365 | Any stamp that no version uses, such as 1234567 |

The other file types always write their own stamps ([§9.4](#94-exporting-to-older-formats)).

**The layout.** It is G1 without the fields that need a newer stamp ([§3.4](#34-version-dependent-fields)):

* no WriterVersion or ExtraData;
* no rule VersionStamp, Flags, ServerRuleId or DataSize;
* no folder SecondaryStore or DocumentProperty MatchIfMissing;
* ANSI strings;
* `0` for both server settings, and the value that Outlook loaded for ClearCategoriesRuleCreated;
* a whole footer, which the writer always adds.

**Importing it.** Outlook 2000 and later import the rules, with or without the footer. Outlook 2002 and later don't read the footer. Outlook 2007 and later can't import a rule with document properties, because they expect MatchIfMissing ([Outlook bugs §45](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties)). Outlook 97 and 98 find no rules in the file ([§3.2](#32-identifying-the-format)).

**Checked.** The function that saves an export was run in Outlook 2002–2024 and Microsoft 365. Each wrote the same bytes for rules with words, a form, a folder and a document property ([Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version)).

---

## 4. RulesHeader

### 4.1 Fields

| Field | Size | Generations | Description |
|---|---|---|---|
| VersionStamp | 4 | G0s, G1, G2 | The format's version stamp ([§3.3](#33-version-stamps)), or `0` in G0s. Writers converting between formats SHOULD write the stamp of the target format; readers SHOULD preserve an unrecognised stamp within a known range ([§3.2](#32-identifying-the-format)). |
| WriterVersion | 4 | G2 | A version word for the rules as a whole ([§9.1](#91-version-words)). Bits 0–23: the version stamp the rules have been brought up to, normally the stamp of the newest Outlook that saved them. Bits 24–31: that stamp's index in Outlook's table of stamps. |
| Unknown1 | 4 | not G0 | **[Unknown]** Writers SHOULD write `0`; readers MUST accept any value ([§4.2](#42-unknown13)). |
| Unknown2 | 4 | not G0 | As Unknown1. |
| Unknown3 | 4 | not G0 | As Unknown1. |
| ClearCategoriesRuleCreated | 4 | not G0 | Flags, of which only bit `0x1` is known: Outlook 2007 has created its "Clear categories on mail (recommended)" rule ([§4.3](#43-clearcategoriesrulecreated)). Readers MUST accept any value. |
| ServerRulesOutOfDate | 4 | not G0 | `1` when the copy of the rules on the Exchange server needs updating ([§4.4](#44-server-settings)). |
| ServerUpdateMode | 4 | not G0 | How Outlook 97–2000 update the server: `1` = Manually, `2` = Automatically, `0` = not set ([§4.4](#44-server-settings)). |
| PromptToConvertInboxAssistantRules | 4 | not G0 | `1` = ask whether to convert the Exchange Inbox Assistant's rules ([§4.5](#45-inbox-assistant-settings)). |
| ConvertInboxAssistantRules | 4 | not G0 | The last answer to that prompt: `1` = Yes (convert), `0` = No ([§4.5](#45-inbox-assistant-settings)). Readers MUST accept both. |
| ExtraDataSize | 4 | G2 | Number of bytes of ExtraData. Always `0` observed. |
| ExtraData | ExtraDataSize | G2 | Readers MUST skip it and SHOULD preserve it ([§4.6](#46-extradata)). |
| NumberOfRules | 2 (or 6) | all | Number of Rule structures that follow, as a Count ([§2.1](#21-count)). It MUST be right: Outlook 2002–2024 and Microsoft 365 refuse a file with another number of rules. |

The header is 38 bytes in G0s and G1, 46 bytes plus ExtraDataSize in G2, and 2 bytes in G0. Outlook 2000–2024 and Microsoft 365 read and write the fields in this order.

### 4.2 Unknown1–3

Unknown1–3 are always `0` in the samples, but values of `1` have been seen in the copy of the rules stored in the mailbox. No version studied gives them a meaning:

* **Outlook 97–2000** load and save Unknown1–3 unchanged. Nothing else reads or writes them, and new profiles start with `0`.
* **Outlook 2002–2024 and Microsoft 365** discard Unknown1 when loading and always write `0`. They still load and save Unknown2 and Unknown3 unchanged.
* **Outlook 2007–2024 and Microsoft 365** only load, save and copy Unknown2 and Unknown3, and a new profile starts them at `0`. So they only preserve them ([Decompilation §2.4](Decompilation.md#24-rulesheader)).

Outlook 2019–2024 and Microsoft 365 don't write them either. What wrote the `1`s in the mailbox is still unknown; a version after the Microsoft 365 build studied is the most likely source ([Appendix A](#appendix-a-open-questions)).

### 4.3 ClearCategoriesRuleCreated

ClearCategoriesRuleCreated says that Outlook has made its "Clear categories on mail (recommended)" rule ([Storage §2.2](Storage.md#22-the-clear-categories-on-mail-rule)):

* **Outlook 97–2003** only preserve it, and new profiles get `0`.
* **Outlook 2007 and 2010** set bit `0x1` once they have created the rule, or found that they shouldn't, and clear it if the user turns the feature off.
* **Outlook 2013–2024 and Microsoft 365** no longer make the rule, so they only keep a `1` they find.

Every sample with `1` was written by Outlook 2007 (stamp 1200000), by Outlook 2010 or later over rules that had been through Outlook 2007, or by Outlook 2003 exporting such rules (the G0s samples).

### 4.4 Server settings

* **ServerRulesOutOfDate** is `1` when the copy of the rules on the Exchange server needs updating ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)).
* **ServerUpdateMode** records the "Update server" option of the Rules Wizard's Options dialog in Outlook 97–2000 ("Update Exchange server" in Outlook 98 and 2000). With `0`, Outlook 97's Rules Wizard window never updates the server ([Server rules §2](ServerRules.md#2-uploading-rules)).
* **Outlook 2002–2024 and Microsoft 365** discard both fields when loading and write `0` for both. No "Update server" option was found in the resources of Outlook 2003–2024.

**What Outlook 97, 98 and 2000 save.** ServerUpdateMode is `1` for Manually and `2` for Automatically. The table shows ServerRulesOutOfDate and then ServerUpdateMode in Outlook's own copy, for a file that had ServerRulesOutOfDate `1` before ([Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server)):

| What the user does before OK | Outlook 97 | Outlook 98 and 2000 |
|---|---|---|
| Changes a rule, with automatic updates | `0`, `2` | `0`, `2` |
| Changes a rule, with manual updates | `1`, `1` | `0`, `1`, although the server doesn't have the change |
| Clicks Update Now, with manual updates | `1`, `1` | `0`, `1` |
| Chooses Manually and clicks Update Now | `1`, `1` | `0`, `2`, the setting from before |
| Goes back to Automatically | `0`, `2` | `0`, `2` |

After Update Now, an export from Outlook 98 or 2000 has `1` and `1`.

### 4.5 Inbox Assistant settings

Before Outlook, Exchange users kept server rules with the Exchange client's *Inbox Assistant*. Outlook offers to convert them into its own rules ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). Both fields are `1` in every sample. Outlook 97 and 98 also wrote `0` when they were run.

* **PromptToConvertInboxAssistantRules** is the option "Prompt to convert Inbox Assistant rules" of Outlook 97 and 98. With `0`, Outlook 97 never converts them. Outlook 2000's Options dialog has no such option.
* **ConvertInboxAssistantRules** is the last answer to the prompt. Outlook 97 and 98 start the prompt on that answer.
* Outlook 97 and 98 save an answer of No only when OK also saves a change to the rules. Until Outlook is closed, they go by the answer even when it wasn't saved. Closing the prompt with Esc changes neither field.
* **Outlook 2002–2016** only keep both fields: they load, save and copy them unchanged. No such option was found in the resources of Outlook 2003–2024.
* **Outlook 2019–2024 and Microsoft 365** keep each field as `0` or `1`: they load any non-zero value as `1` and write back `0` or `1`. So a value other than `0` or `1` doesn't survive a save.

### 4.6 ExtraData

No version studied puts data in ExtraData. **[Inferred]** It is room for later versions to add header data that older ones keep.

* Outlook 2002–2024 and Microsoft 365 load these bytes and write them back unchanged, and nothing else reads them.
* When Outlook 2002 copies the rules in memory, the copy loses them; Outlook 2003 and later keep them. A change that the user makes in the Rules Wizard window keeps them in every version, Outlook 2002 included.
* Outlook 2010–2024 and Microsoft 365 write nothing of their own there: they write ExtraDataSize `0` when they hold no bytes.
* In Outlook 2019–2024 and Microsoft 365 only loading and copying set it, and a new profile has none.

### 4.7 Values written by each version

What a new profile starts with:

| Version | VersionStamp | Unknown1–3, ClearCategoriesRuleCreated | ServerRulesOutOfDate, ServerUpdateMode | Inbox Assistant fields |
|---|---|---|---|---|
| Outlook 98 and 2000 | 970812 | `0` | `0`, `2` (Automatically) | `1`, `1` |
| Outlook 2002 | 1000000, WriterVersion `0x000F4240` (index 0) | `0` (Unknown1 always written as `0`) | always written as `0` | `1`, `1` |
| Outlook 2003 | 1100000, WriterVersion `0x0010C8E0` | `0` | always written as `0` | `1`, `1` |
| Outlook 2007 | 1200000, WriterVersion `0x00124F80` (index 0) | `0` | always written as `0` | `1`, `1` |
| Outlook 2010–2024 and Microsoft 365 | `0x140000`, WriterVersion `0x00140000` (index 0, [§9.1](#91-version-words)) | `0` | always written as `0` | `1`, `1` |

The row for Outlook 98 and 2000 was seen by running them in a new profile with an Exchange mailbox:

* The files Outlook 98 wrote, its own copy and its exports, had these values until the user's settings or the server changed them ([Storage §4](Storage.md#4-outlook-98s-rules-file)). What it writes with "Update Exchange server" set to Manually is in [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date).
* With automatic updates, every file Outlook 2000 wrote had these values, apart from the VersionStamp of rules that need a higher one ([§9.5](#95-how-outlook-2000-chooses-the-stamp)).

ClearCategoriesRuleCreated, ServerRulesOutOfDate and ServerUpdateMode in the samples depend on the writer, not the target format:

| Writer | ClearCategoriesRuleCreated | ServerRulesOutOfDate, ServerUpdateMode |
|---|---|---|
| Outlook 98 and 2000 | `0` | `1`, `2` in the samples. `0`, `2` when they were run with an Exchange mailbox and automatic updates |
| Outlook 98 set to Manually | `0` | `1`, `1` |
| Outlook 2002 and 2003 | kept | `0`, `0` |
| Outlook 2007 | `1` once it has made its Clear categories rule | `0`, `0` |
| Outlook 2010 and later | `0` or a kept `1`. Outlook 2010 also sets `1` as Outlook 2007 does ([§4.3](#43-clearcategoriesrulecreated)) | `0`, `0` |

With automatic updates, Outlook 98 and 2000 wrote `0`, `0` and `2` in these three fields in their own copies and in every export, including exports made before the first upload.

---

## 5. Rule

```
Rule := RuleHeader  Element[RuleHeader.NumberOfElements]
```

### 5.1 RuleHeader

| Field | Size | Generations | Description |
|---|---|---|---|
| VersionStamp | 4 | G2 | The rule's own version word, laid out like RulesHeader.WriterVersion ([§9.1](#91-version-words)). The rest of the rule is laid out for this version ([§9.2](#92-a-rules-own-version)). Always equal to RulesHeader.VersionStamp in the samples. Readers SHOULD honour it; writers SHOULD write the stream's stamp. |
| Name | variable | all | String (String8 in G0, G0s and G1; StringW in G2). Outlook's own dialogs take names of up to 256 characters (below). May hold a template name after a tab (below). |
| Enabled | 4 | all | `1` = enabled, `0` = disabled. Readers SHOULD treat any non-zero value as enabled. New rules default to enabled. Outlook 98 can write `3` in the last rule of a file it saves after a failed save ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)). |
| RunError | 4 | all | Non-zero after the rule failed while Outlook was running it on the client (below). Readers SHOULD treat any non-zero value as an error. |
| ServerRule | 4 | all | `1` once the rule has been saved to the Exchange server's rules table (below). Usually `0`; `1` in 3 rules written by Outlook 2010 or later. |
| Flags | 4 | G1 (970812+), G2 | `0` for rules the user creates. Outlook sets bits on rules it creates itself ([§5.2](#52-rule-flags)). |
| ServerRuleId | 4 | G2 | The ID of the rule's copy on the Exchange server. `0` for rules never saved to the server (below). Observed `0`, `1` and `2`, non-zero exactly when ServerRule is `1`. |
| DataSize | 4 | G2 | Number of bytes from the end of this field to the end of the rule: NumberOfElements, every object tag, and every element. It matches in every sample. `0` means the rule has **no element list** ([§5.5](#55-rules-from-newer-versions)). Readers MUST accept a DataSize of `0`. |
| NumberOfElements | 2 (or 6) | all | Number of elements in this rule, as a Count ([§2.1](#21-count)). Absent when DataSize is `0`. |

**Name and template.** Outlook 97 writes `<rule name>` TAB `<template name>`, where the template is the wizard template the rule was made from, for example `Forward within 20 days\tBuild as I go`.

* Every Outlook 97 sample has the tab, and samples from later versions sometimes do.
* Outlook 97 adds the tab to a name it read without one, so such a name gets a trailing tab when Outlook 97 saves it.
* The Rules Wizard and Rename accept names of up to 256 characters in every version. Outlook 97 counts them before it adds the template. Rename keeps a tab that is pasted into a name ([Rules Wizard §6](RulesWizard.md#6-renaming-a-rule-in-outlook-97)).
* Outlook 98's wizard keeps the first 256 characters of a name ([Rules Wizard §12.7](RulesWizard.md#127-names-back-cancel-and-turn-on-this-rule)).
* The Rename dialog of Outlook 98–2024 and Microsoft 365 has a limit of 256 characters too.
* A file can hold a longer name ([§2.2](#22-string)).
* Outlook 98–2024 and Microsoft 365 split the name at the first tab when loading and save only the part before it. So they drop the template name, and they would cut such a name at its own tab.
  * Outlook 98 and 2000 keep the template's name in memory, also from an imported file. When the user modifies the rule, the wizard's first page has that template chosen. A name that isn't in their list shows the first row, "Check messages when they arrive".
  * Outlook 2002 always shows its first template, "Move new messages from someone".
  * When it was run, Outlook 97's rule names, imported and exported again, had lost the tab and the template name ([Rules Wizard §12.3](RulesWizard.md#123-export-import-and-options)).

**Unusual values.** Enabled, RunError and ServerRule should be `0` or `1`. When a file has another value, such as `2` or `0xFFFFFFFF`, Outlook loads the rule and writes these values back:

| Versions | Enabled | RunError | ServerRule |
|---|---|---|---|
| Outlook 97 and 2000 | Unchanged | Unchanged | Unchanged |
| Outlook 98 | Changed by its Rules Wizard window (below) | Unchanged | Unchanged |
| Outlook 2002–2007 | `0` or `1` | Unchanged | Unchanged |
| Outlook 2010–2024 and Microsoft 365 | `0` or `1` | `0` or `1` | Unchanged |

When the Rules Wizard window is closed with OK, Outlook 98 turns an Enabled of `2` into `0`, so the rule is off. It turns `3` into `1`, and `0xFFFFFFFF` into `3` ([Decompilation §22.18](Decompilation.md#2218-unusual-field-values)).

**RunError.** Every version sets this after each action: `1` when it failed and `0` when it succeeded. So a rule that failed has `0` again once a later action, or its next run, succeeds ([Decompilation §22.37](Decompilation.md#2237-a-failing-action-in-every-version)). How each version sets it is in [Running §5](Running.md#5-errors).

**ServerRule.** Outlook sets it to `1` once it has written the rule to the Exchange server's rules table, and back to `0` when that fails or the server rules are rebuilt ([Server rules §2](ServerRules.md#2-uploading-rules)).

Every version was run to see when the value changes ([Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server)):

* **After an upload**, every rule for received messages has `1`, including the rules that only Outlook can run and Outlook 98's turned-off `#NET FOLDERS#` rule ([Storage §4](Storage.md#4-outlook-98s-rules-file)). Rules for sent messages keep `0`.
* **Export Rules** writes the value the rule has at that moment, which is `0` before the first upload and `1` after it. Outlook 97, 2007 and 2010 can upload the rules as the window opens, so their exports can have `1` before the user has clicked OK.
* **With "Update Exchange server" set to Manually** in Outlook 97, 98 and 2000, OK uploads nothing, and every rule has `0`. Update Now, or going back to Automatically, uploads the rules and sets `1` ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)).
* **After Server in the conflict question**, the rules read back have `1` once OK has saved them. In an export made before that, Outlook 97 and 98 write `0` ([Server rules §6.3](ServerRules.md#63-what-each-answer-does)).
* **After a refused upload**, the rules that Outlook turns off have `0` ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).

**Flags** ([§5.2](#52-rule-flags)).

* Outlook 98–2024 and Microsoft 365 read and write it only for streams of version 970812 or later, which is why Outlook 97's formats don't have it ([§3.4](#34-version-dependent-fields)).
* Outlook 98–2024 and Microsoft 365 clear Flags to `0` when the user edits a rule that has bit `0x1` or `0x2` set, so those bits **[Inferred]** mark errors that editing fixes.
* Outlook 98 and 2000 copy it to and from offset `0x18` of the rule's server copy (`PR_RULE_PROVIDER_DATA`, [Server rules §2](ServerRules.md#2-uploading-rules)).
* From Outlook 2002, the provider data of a rule below version 1000000 holds the whole rule instead, and a later rule is in the data of its deferred action ([Server rules §2.1](ServerRules.md#21-provider-data)).

**ServerRuleId.** A number Outlook 2002 and later give a rule when they first save it to the server. They store it at offset 4 of the server rule's provider data, and use it to match local rules with server rules. Importing a rules file clears it ([Server rules §2](ServerRules.md#2-uploading-rules)).

* Up to Outlook 2016 a new server rule gets the number after the highest ID on the server.
* Outlook 2019–2024 and Microsoft 365 first reuse the lowest number that no server rule has, so a deleted rule's number can come back ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).

**VersionStamp and DataSize.** A rule's version decides the layout of the rest of the rule ([§9.2](#92-a-rules-own-version)). DataSize lets a reader skip a rule whose version or elements it doesn't know ([§5.5](#55-rules-from-newer-versions)).

### 5.2 Rule flags

Outlook 98, 2000 and 2002 create some rules themselves and set their Flags: three junk-mail rules, and in Outlook 2000 and 2002 the Download Options rule. They then look for them by flag, not by name, which is why a renamed rule is still recognised. A copy of a rule has Flags `0` and is turned off, in every version from Outlook 98 on.

| Bit | Rule | Elements |
|---|---|---|
| `0x01`, `0x02` | **[Unknown]** | None. No version from Outlook 98 to 2024, nor Microsoft 365, sets these bits (below). |
| `0x08` | Junk e-mail rule | Condition `0x00EB` (junk senders), action `0x012C` ("move it to the *specified* folder"). |
| `0x10` | Adult content rule | Condition `0x00EC` (adult content senders), action `0x012C`. |
| `0x20` | "Exception List" rule | Condition `0x00E9` (senders on my Exception List), action `0x0143` (don't search for commercial or adult content). |
| `0x40` | The Download Options rule, "Large Message Rule" | Condition `0x00E0` (size), actions `0x0130` and `0x012C`, and up to three exceptions, `0x01F7`, `0x01FE` and `0x01FC` ([Storage §2.4](Storage.md#24-the-download-options-rule)). |

**Where the elements come from.** Outlook 98, 2000 and 2002 made the first three rules with these elements when they were run ([Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002)). Outlook 98's files are in `Outlook98Corpus/JunkFilter/`. The samples `ExceptionList/Outlook2000_ExceptionList_*.rwz` hold the `0x20` rule as Outlook 2000 creates it. Outlook 2000 and 2002 made the Download Options rule when their dialog was run.

**Bits `0x01` and `0x02`.**

* **Outlook 98 and 2000** only clear all the flags when the user edits a rule with either bit set, and carry the bits unchanged to and from the server copy of the rule ([§5.1](#51-ruleheader)).
* **Outlook 2003–2024 and Microsoft 365** tolerate bad rules that have them: if reading the elements of a rule with either bit set fails, Outlook moves back to where the elements began and carries on instead of failing the load.
  * It doesn't then skip DataSize bytes, so this only works when the rule is the last thing in the stream, as when Outlook reads one rule from a server rule's provider data.
  * In a rules stream, the next rule would be read from the wrong place.
* **Outlook 98–2024 and Microsoft 365** also take Flags from a server rule that they rebuild. They are at offset `0x18` of `PR_RULE_PROVIDER_DATA` ([Server rules §2.1](ServerRules.md#21-provider-data)).
  * So bits that Outlook 98 or 2000 wrote there can come back.
  * Outlook 98 to 2016 copy everything from that offset, and longer data ends them ([Outlook bugs §68](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data)).

No version up to Outlook 2024, nor Microsoft 365, sets the bits, so another writer sets them: **[Inferred]** a later Outlook or an Exchange client ([Appendix A](#appendix-a-open-questions)).

Which of these rules each version creates, keeps or deletes is described in [Storage §2](Storage.md#2-rules-outlook-creates-itself).

### 5.3 Element

| Field | Size | Description |
|---|---|---|
| ObjectTag | 2 (+ class descriptor) | See [§2.5](#25-object-tag). |
| Identifier | 4 | Element identifier ([§7](#7-elements)). |
| NumberOfParameters | 4 | Number of parameter structures that follow (below). |
| Parameters | variable | NumberOfParameters parameters. Their layout depends on Identifier ([§8](#8-parameters)). |

Parameter counts:

* "Simple" elements, such as "sent only to me" and "delete it", have **0** parameters.
* Most elements have **1** parameter.
* Word-list elements ([WordParameter](Parameters/WordParameter.md)) have **one parameter per word or phrase**. The condition matches if any of them matches.
* A simple element with a non-zero count is invalid. Every version reads one anyway: a Reserved field and one String ([§2.2](#22-string)), which it never uses. It saves them back with NumberOfParameters `1`, and treats Reserved as in any other parameter ([§8](#8-parameters)). Readers SHOULD read them so ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it), [§22.18](Decompilation.md#2218-unusual-field-values)).

**NumberOfParameters over time.**

* Outlook 97 and 98 write `1` if the element has a parameter and `0` if not, and read any non-zero value as "has a parameter". Outlook 98's word parameter holds a single string.
* Outlook 97 saves a non-zero value as `1`. Given `0` on an element that has a parameter, it reads the parameter's first bytes as the next element's object tag, so writers MUST NOT write `0` there ([§2.5](#25-object-tag)).
* From Outlook 2000 on, Outlook **reads the field as a count** and reads that many parameters.
* Outlook 2000–2024 and Microsoft 365 write the number of parameters, except that at version 970812 exactly they write at most `1` and only the first parameter ([§9.5](#95-how-outlook-2000-chooses-the-stamp)).

Files that store several words as several parameters therefore need Outlook 2000 or later. Outlook 2000 says the same when the user gives a condition several words ([§9.5](#95-how-outlook-2000-chooses-the-stamp)).

**Elements Outlook doesn't know.**

* Outlook 97 refuses the whole stream when an identifier isn't in its tables ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
* In Outlook 98–2024 and Microsoft 365, an identifier that isn't in Outlook's tables makes the whole load fail, except `0x00EA` (older form of junk senders), which is read as `0x00EB` ([§7.6](#76-identifiers-outside-the-tables)).
* Outlook 2010–2024 and Microsoft 365 no longer define `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), so a stream containing either fails to load in them.

A reader can't skip an unknown element on its own, because its parameter layout is unknown. In G2 it can skip the whole rule using DataSize ([§5.5](#55-rules-from-newer-versions)).

**Elements Outlook drops.** Outlook 2003 and 2007 also drop some elements they know when loading: those whose rule-set mask lacks bit `0x2`, which are only `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). Outlook 2010–2024 and Microsoft 365 don't have the mask, so they drop none.

### 5.4 Element order

Every rule observed starts with:

1. `0x0190`: when the rule runs, "Apply this rule *after the message arrives*" ([EventParameter](Parameters/EventParameter.md)), and
2. `0x0064` ("for each *message*"): which kinds of item it applies to, "for each *message*" ([ItemTypeParameter](Parameters/ItemTypeParameter.md)).

These are followed by conditions, then actions, then exceptions. Outlook 97 keeps each group in a fixed order, whatever order the user ticks the elements in, and sorts the elements of every rule it loads ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)):

* **Conditions:** `0x00C8`, `0x00C9`, `0x00E2`, `0x00E3`, `0x00CA`, `0x00CB`, `0x00CC`, `0x00E5`, `0x00E6`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00D0`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00DC`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E1`, `0x00E4`.
* **Actions:** the client-only actions first, then the ones the server can run, ending with the folder and delete actions: `0x0136`, `0x0130`, `0x012F`, `0x0131`, `0x0132`, `0x0133`, `0x0137`, `0x0138`, `0x013E`, `0x013A`, `0x013B`, `0x013C`, `0x012E`, `0x013F`, `0x012C`, `0x0139`, `0x012D`, `0x0140`.
* **Exceptions:** `0x01F4`, `0x01F5`, `0x020E`, `0x01F6`, `0x020F`, `0x01F7`, `0x01F8`, `0x0211`, `0x0212`, `0x01F9`, `0x01FA`, `0x01FB`, `0x01FC`, `0x01FE`, `0x01FF`, `0x0203`, `0x0208`, `0x020A`, `0x020B`, `0x020C`, `0x020D`, `0x0210`.

Every sample rule, from every version, has Outlook 97's elements in this order. When a rule arrives in another order, every version sorts its conditions, actions and exceptions, but not at the same step:

| Versions | When the elements are sorted |
|---|---|
| Outlook 97 | On loading its own rules file, and on importing |
| Outlook 98–2016 | When the Rules Wizard window opens and copies the rules. Loading and saving without the window keep the file's order |
| Outlook 2019–2024 and Microsoft 365 | On loading, in the longer order below |

So a file that Outlook 98 to 2016 export from the window is sorted. Their own copy of the rules is sorted once the user changes something and clicks OK.

A rule that has the same element twice loses the second one at the same step, in every version.

**When a rule runs,** every version runs its actions in the sorted order, even while the file keeps another ([Running §2](Running.md#2-processing-the-rules)). It tests the conditions and exceptions in a different order, which doesn't depend on the file either ([Running §3.1](Running.md#31-the-order-of-the-tests)).

Readers SHOULD NOT depend on this order. Writers SHOULD write Outlook 97's elements in this order: Outlook writes them so, and Outlook 97 sorts any other order when it loads the file.

Writers MUST write `0x0190` ("apply this rule *after the message arrives*") and `0x0064` ("for each *message*") first. Every version studied defines both elements, and every rule it writes starts with them.

**Outlook 2019–2024 and Microsoft 365** sort the elements of every rule they load, in an import and in their own copy ([Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions), [§13.9](Decompilation.md#139-running-its-load-and-save-functions), [§14.9](Decompilation.md#149-running-its-load-and-save-functions), [§15.9](Decompilation.md#159-running-its-load-and-save-functions)). They write them in this order, after `0x0190` and `0x0064`:

* **Conditions:** `0x00C8`, `0x00C9`, `0x00E2`, `0x00E3`, `0x00CA`, `0x00EE`, `0x00CB`, `0x00CC`, `0x00E5`, `0x00E6`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00E8`, `0x00D0`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00F6`, `0x00DC`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E1`, `0x00E4`, `0x00F5`, `0x00F7`, `0x00F4`, `0x00E7`, `0x00E9`, `0x00EB`, `0x00EC`, `0x00ED`, `0x00F0`, `0x00F1`, `0x00F3`, `0x00EF`.
* **Actions:** `0x0136`, `0x0130`, `0x0149`, `0x0148`, `0x012F`, `0x0146`, `0x0131`, `0x0150`, `0x0151`, `0x0132`, `0x0152`, `0x0133`, `0x0137`, `0x0138`, `0x013E`, `0x013A`, `0x013B`, `0x013C`, `0x012E`, `0x0144`, `0x0147`, `0x013F`, `0x012C`, `0x0139`, `0x012D`, `0x014A`, `0x0140`, `0x0141`, `0x0143`, `0x0145`, `0x014B`, `0x014C`, `0x014F`, `0x0153`.
* **Exceptions:** `0x0214`, `0x01F4`, `0x01F5`, `0x020E`, `0x01F6`, `0x020F`, `0x01F7`, `0x01F8`, `0x0211`, `0x0212`, `0x01F9`, `0x01FA`, `0x01FB`, `0x0213`, `0x01FC`, `0x01FE`, `0x01FF`, `0x0203`, `0x021A`, `0x0208`, `0x020A`, `0x020B`, `0x020C`, `0x020D`, `0x0210`, `0x0219`, `0x021B`, `0x0218`, `0x0215`, `0x0216`.
* **"stop processing more rules"** (`0x0142`) comes last, after the exceptions.

No version needs `0x0190` when it reads. Each loads a rule without it, or a rule with no elements at all, and saves it back unchanged ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it), [§22.18](Decompilation.md#2218-unusual-field-values)). Readers SHOULD accept such a rule.

### 5.5 Rules from newer versions

In G2, DataSize lets an older version keep rules it can't read:

* **Outlook 2002** parses a rule's elements only when the rule's version is 1000000 or older. It stores the DataSize bytes of a newer rule unparsed, but doesn't write them back: its own copy keeps the rule's header fields and has no elements ([Outlook bugs §48](OutlookBugs.md#48-outlook-2002-to-2024-and-microsoft-365-export-a-newer-rule-without-its-conditions-and-actions)).
* **Outlook 2003** keeps rules newer than 1100000 unparsed, **Outlook 2007** rules newer than 1200000, and **Outlook 2010–2024** and **Microsoft 365** rules newer than `0x140000`. So Outlook 2013–2024 keep a rule stamped `0x150000` as bytes. All of them write the bytes back unchanged in their own copy.
* **Export Rules** in all of these versions writes such a rule without its elements ([Outlook bugs §48](OutlookBugs.md#48-outlook-2002-to-2024-and-microsoft-365-export-a-newer-rule-without-its-conditions-and-actions)).

Outlook doesn't run a rule it keeps unparsed ([Running §2](Running.md#2-processing-the-rules)) and doesn't upload it to the server. Outlook 2002 to 2016 turn such a rule off when they upload the other rules ([Outlook bugs §62](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook)).

Readers SHOULD do the same: keep a rule whose version is newer than they support, or that contains an element they don't know, as bytes, and write it back unchanged.

**A wrong DataSize.** Outlook uses DataSize only to skip a rule it can't read. When it reads the elements it goes by NumberOfElements, and a DataSize that doesn't match them makes no difference. The exception is `0`, which means that there is no element list. Readers SHOULD ignore a DataSize other than `0` that doesn't match a rule whose elements they can read.

**No element list.** When DataSize is `0`, NumberOfElements and the elements are absent and the next rule follows at once. Outlook 2003 and later write one rule this way, the Download Options rule (Flags `0x40`, [§5.2](#52-rule-flags)), and only at version 1100000. At later versions they write its elements.

These results are for files of two rules, the first with DataSize `0`. They were loaded at each version that the Outlook version can parse:

| Version | Elements left out | Elements still there |
|---|---|---|
| Outlook 2002 | Refused | Loads whole. It ignores the `0` |
| Outlook 2003–2024 and Microsoft 365 | Loads. The first rule has no elements | Refused. The elements are read as the next rule |

---

## 6. RulesFooter

| Field | Size | Description |
|---|---|---|
| TemplateDirectoryLength | 4 | Number of characters in TemplateDirectory. Outlook keeps it ≤ 260 (`MAX_PATH`). |
| TemplateDirectory | variable | The directory used most recently in the "reply using template" browse dialog, for example `C:\Users\<user>\AppData\Roaming\Microsoft\Templates`. Often empty. ANSI bytes in G0s and G1; UTF-16 code units in G2. No length prefix (unlike [§2.2](#22-string)) and no NUL terminator. Writers MUST keep it under 260 characters (below). |
| Timestamp | 12 | An OleDateTime ([§2.4](#24-oledatetime)): when the rules were last synchronized with the Exchange server. Null if they never have been (below). |
| Unknown | 4 | Writers MUST write `0`; it is `0` in every sample (below). |

The footer is absent in G0. After the footer the stream MUST end: no sample has trailing bytes. Every version ignores bytes after the end of its own copy, and drops them when it saves.

**A footer that is cut short or missing.** Not every version reads the footer:

| Version | An imported file | Its own copy |
|---|---|---|
| Outlook 97 | Its imports have no footer | Loaded or refused, depending on where the file ends |
| Outlook 98 | Loaded. It doesn't read the footer | Refused |
| Outlook 2000 | Loaded | Loaded |
| Outlook 2002–2024 and Microsoft 365 | Refused with `0x800300FD` | Refused |

**When Outlook reads the footer.** Every stream with a version stamp has all three fields. Outlook 97–2024 and Microsoft 365 read each one only if the stream's version is new enough: TemplateDirectory from 960723, Timestamp from 960820, and Unknown from 960925 ([§3.4](#34-version-dependent-fields)). This matters only for G0s streams (version 0). Outlook 2003 reads them without the footer, though it writes one ([§3.5](#35-version-0-streams-g0s)).

**TemplateDirectory.** Every version stores the folder of the template that the user chose for "reply using *a specific template*", with no final backslash. Only Outlook 97 and 98 start the next dialog there ([TemplateParameter](Parameters/TemplateParameter.md#in-the-rules-wizard)).

**TemplateDirectory length.** Outlook 97 reads at most 259 bytes into a 260-byte buffer, so writers MUST keep it under 260 characters.

* **A longer directory.** Outlook 97 doesn't skip the rest. It reads Timestamp and Unknown from the directory's remaining characters, shows no message, and saves the shortened directory and those values.
  * Outlook 2000–2024 and Microsoft 365 read at most 260 characters. They don't skip the rest either, so the following fields are read from the wrong place.
* **A line break.** Outlook 97's read also stops at a line break. Outlook 98–2024 and Microsoft 365 don't stop there, and keep a directory that has one.
  * In Outlook 97, a directory ending in CR LF or LF, `C:\TEMPLATES\r\n` (length 14) or `C:\TEMPLATES\n` (13), loads with the fields after it in place. The next save writes `C:\TEMPLATES` with length 12.

**Unknown.** Outlook 97–2016 load and save it unchanged, and nothing else reads or writes it. Outlook 2019–2024 and Microsoft 365 keep it as `0` or `1`: they load any non-zero value as `1` and write back `0` or `1`.

**Timestamp.** Outlook writes the time it last uploaded the rules to the Exchange server, and compares it with the server's rules to notice changes made elsewhere ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

* Outlook 97 compares it when its Rules Wizard window opens. For a stream too old to have one (before 960820), it writes a valid timestamp of `0.0` (1899-12-30), not a null one.
* Outlook 98 and later write a valid timestamp of `-109205.0` (1601-01-01) for a file that has none, such as an Outlook 97 export.
* Outlook 97 writes back the time it read, unchanged.
* Outlook 98 and every later version round it to the nearest minute. They write an invalid time (Status `1`) as a valid one, and a null time always with the Date `0.0`. This was seen by running each version ([Decompilation §2.8](Decompilation.md#28-rulesfooter)).

Observed values:

* Status is null in 233 of the 304 samples that have a footer: those rules were never synchronized with an Exchange server.
* A valid timestamp of `-109205.0` is 1601-01-01 00:00, the `FILETIME` epoch. It is a zero `FILETIME` converted to an OLE date, and means "never saved".
* Outlook's own copy has the time of the last upload. This was seen in every version ([Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server)).
* An export made before the first upload has the Timestamp that Outlook loaded, such as `-109205.0`. An export made after an upload has the own copy's. Outlook 97's exports have no footer.
* With "Update Exchange server" set to Manually, Outlook 97, 98 and 2000 give their own copy the time of the session that saved it, though nothing was uploaded.
* After a conflict between Outlook's rules and the server's, the Timestamp depends on the answer and the version ([Server rules §6.3](ServerRules.md#63-what-each-answer-does)).
* Twelve samples hold `-649728.2264`, about the year 120 AD. **[Inferred]** This is garbage: an uninitialised value or a conversion bug.

---

## 7. Elements

### 7.1 Identifiers

Identifiers are grouped by range:

| Range | Group |
|---|---|
| `0x0064` ("for each *message*"), `0x0190` ("apply this rule *after the message arrives*") | Mandatory |
| `0x00C8`–`0x012B` (200–299) | Conditions |
| `0x012C`–`0x018F` (300–399) | Actions |
| `0x01F4`–`0x0257` (500–599) | Exceptions |

Which elements each version knows:

| Version | Conditions | Actions | Exceptions |
|---|---|---|---|
| Outlook 97 | `0x00C8`–`0x00E6` | `0x012C`–`0x0140` | `0x01F4`–`0x0212` |
| Outlook 98 | to `0x00EC` ("containing adult content or from *Adult Content Senders*") | to `0x0143` ("Do not search message for commercial or adult content") | to `0x0213` ("except if the message header contains *specific words*") |
| Outlook 2000 | to `0x00EE` ("through the *specified* account") | to `0x014A` ("permanently delete it") | adds `0x0214` ("except through the *specified* account") |
| Outlook 2002 | to `0x00F0` ("sender is in *specified* Address Book") | to `0x014C` ("mark it as read") | to `0x0215` ("except if sender is in *specified* Address Book") |
| Outlook 2003 | adds `0x00F1` ("which is a meeting invitation or update"), `0x00F3` ("which is an *Alert E-mail*") | adds `0x014D`–`0x0150` | adds `0x0216` ("except if it is a meeting invitation or update") |
| Outlook 2007 | adds `0x00F4`–`0x00F7` | adds `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories") | adds `0x0218`–`0x021B` |
| Outlook 2010 | no change | adds `0x0153` ("apply retention policy: *retention policy*"); drops `0x014D` ("have server reply using *a specific message*"), `0x014E` ("notify me using a .NET notification") | no change |
| Outlook 2013 | no change, but `0x00ED` ("with a relevance *in a specific range*") is switched off | no change, but `0x0145` ("add *number* to relevance") is switched off | no change |
| Outlook 2016–2024 and Microsoft 365 | no change | no change | no change |

Outlook 97 also defines `0x0064` ("for each *message*") and `0x0190` ("apply this rule *after the message arrives*"), as does every later version. The definition tables of each version are in [Decompilation notes](Decompilation.md#3-outlook-97-ruleswizdll).

For conditions `0x00C8`–`0x00E6`, the matching exception is the condition's identifier + 300 (`0x012C`). After that the exception numbers are assigned in sequence and the +300 relationship breaks:

* `0x00E8` ("with *specific words* in the message header") → `0x0213` ("except if the message header contains *specific words*");
* `0x00EE` ("through the *specified* account") → `0x0214` ("except through the *specified* account");
* `0x00F0` ("sender is in *specified* Address Book") → `0x0215` ("except if sender is in *specified* Address Book");
* and so on ([§7.5](#75-exceptions)).

Each element has a page of its own ([Elements](Elements/README.md)): its UI text, its parameter, the versions that define it, whether it makes a rule client-only, how each version runs it, its server form and the samples that contain it. The tables below list the elements and their parameters.

### 7.2 Mandatory

| ID | Meaning | Parameter |
|---|---|---|
| [`0x0064`](Elements/0x0064.md) | "For each *message*": which kinds of item the rule applies to. | [ItemTypeParameter](Parameters/ItemTypeParameter.md) |
| [`0x0190`](Elements/0x0190.md) | "Apply this rule *after the message arrives*": when the rule runs. | [EventParameter](Parameters/EventParameter.md) |

Every version studied defines both, and every rule it writes starts with them ([§5.4](#54-element-order)).

### 7.3 Conditions

| ID | UI text | Parameter |
|---|---|---|
| [`0x00C8`](Elements/0x00C8.md) | where my name is in the To box ("sent directly to me" in Outlook 97 and 98) | — |
| [`0x00C9`](Elements/0x00C9.md) | sent only to me | — |
| [`0x00CA`](Elements/0x00CA.md) | where my name is not in the To box | — |
| [`0x00CB`](Elements/0x00CB.md) | from *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x00CC`](Elements/0x00CC.md) | sent to *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x00CD`](Elements/0x00CD.md) | with *specific words* in the subject | [WordParameter](Parameters/WordParameter.md) |
| [`0x00CE`](Elements/0x00CE.md) | with *specific words* in the body | [WordParameter](Parameters/WordParameter.md) |
| [`0x00CF`](Elements/0x00CF.md) | with *specific words* in the subject or body | [WordParameter](Parameters/WordParameter.md) |
| [`0x00D0`](Elements/0x00D0.md) | flagged for *action* | [FlagParameter](Parameters/FlagParameter.md) |
| [`0x00D2`](Elements/0x00D2.md) | marked as *importance* | [ImportanceParameter](Parameters/ImportanceParameter.md) |
| [`0x00D3`](Elements/0x00D3.md) | marked as *sensitivity* | [SensitivityParameter](Parameters/SensitivityParameter.md) |
| [`0x00D4`](Elements/0x00D4.md) | where my name is in the To box and it is a meeting | — |
| [`0x00D5`](Elements/0x00D5.md) | where my name is not in the To box and it is a meeting | — |
| [`0x00D7`](Elements/0x00D7.md) | assigned to *category* category | [CategoryParameter](Parameters/CategoryParameter.md) |
| [`0x00DA`](Elements/0x00DA.md) | sent to *people or public group* as Cc | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x00DB`](Elements/0x00DB.md) | sent to *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x00DC`](Elements/0x00DC.md) | which is an automatic reply ("which is an Out of Office message" before Outlook 2010) | — |
| [`0x00DE`](Elements/0x00DE.md) | which has an attachment | — |
| [`0x00DF`](Elements/0x00DF.md) | with *selected properties* of documents or forms | [FormParameter](Parameters/FormParameter.md) |
| [`0x00E0`](Elements/0x00E0.md) | with a size *in a specific range* | [SizeParameter](Parameters/SizeParameter.md) |
| [`0x00E1`](Elements/0x00E1.md) | received *in a specific date span* | [TimeParameter](Parameters/TimeParameter.md) |
| [`0x00E2`](Elements/0x00E2.md) | where my name is in the Cc box | — |
| [`0x00E3`](Elements/0x00E3.md) | where my name is in the To or Cc box | — |
| [`0x00E4`](Elements/0x00E4.md) | uses the *form name* form | [FormTypeParameter](Parameters/FormTypeParameter.md) |
| [`0x00E5`](Elements/0x00E5.md) | with *specific words* in the recipient's address | [WordParameter](Parameters/WordParameter.md) |
| [`0x00E6`](Elements/0x00E6.md) | with *specific words* in the sender's address | [WordParameter](Parameters/WordParameter.md) |
| [`0x00E7`](Elements/0x00E7.md) | *none* (Net Folders) | — |
| [`0x00E8`](Elements/0x00E8.md) | with *specific words* in the message header | [WordParameter](Parameters/WordParameter.md) |
| [`0x00E9`](Elements/0x00E9.md) | from senders on my *Exception List* | [SendersListParameter](Parameters/SendersListParameter.md) |
| [`0x00EA`](Elements/0x00EA.md) | *older form of `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*")* | [SendersListParameter](Parameters/SendersListParameter.md) |
| [`0x00EB`](Elements/0x00EB.md) | suspected to be junk e-mail or from *Junk Senders* | [SendersListParameter](Parameters/SendersListParameter.md) |
| [`0x00EC`](Elements/0x00EC.md) | containing adult content or from *Adult Content Senders* | [SendersListParameter](Parameters/SendersListParameter.md) |
| [`0x00ED`](Elements/0x00ED.md) | with a relevance *in a specific range* | [RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md) |
| [`0x00EE`](Elements/0x00EE.md) | through the *specified* account | [AccountParameter](Parameters/AccountParameter.md) |
| [`0x00EF`](Elements/0x00EF.md) | on this computer only ("on this machine only" in Outlook 2002–2007) | [ProfileStampParameter](Parameters/ProfileStampParameter.md) |
| [`0x00F0`](Elements/0x00F0.md) | sender is in *specified* Address Book | [AddressBookParameter](Parameters/AddressBookParameter.md) |
| [`0x00F1`](Elements/0x00F1.md) | which is a meeting invitation or update | — |
| [`0x00F3`](Elements/0x00F3.md) | which is an *Alert E-mail* | [AlertParameter](Parameters/AlertParameter.md) |
| [`0x00F4`](Elements/0x00F4.md) | of the *specific* form type (InfoPath) | [FormTypeParameter](Parameters/FormTypeParameter.md) |
| [`0x00F5`](Elements/0x00F5.md) | from RSS Feeds with *specified text* in the title | [StringParameter](Parameters/StringParameter.md) |
| [`0x00F6`](Elements/0x00F6.md) | assigned to any category | — |
| [`0x00F7`](Elements/0x00F7.md) | from any RSS Feed | — |

### 7.4 Actions

| ID | UI text | Parameter |
|---|---|---|
| [`0x012C`](Elements/0x012C.md) | move it to the *specified* folder | [FolderParameter](Parameters/FolderParameter.md) |
| [`0x012D`](Elements/0x012D.md) | delete it | — |
| [`0x012E`](Elements/0x012E.md) | forward it to *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x012F`](Elements/0x012F.md) | reply using *a specific template* | [TemplateParameter](Parameters/TemplateParameter.md) |
| [`0x0130`](Elements/0x0130.md) | display *a specific message* in the New Item Alert window ("notify me using …" in Outlook 97–2002) | [MessageParameter](Parameters/MessageParameter.md) |
| [`0x0131`](Elements/0x0131.md) | flag message for *action in a number of days* | [FlagParameter](Parameters/FlagParameter.md) |
| [`0x0132`](Elements/0x0132.md) | clear the Message Flag | — |
| [`0x0133`](Elements/0x0133.md) | assign it to the *category* category | [CategoryParameter](Parameters/CategoryParameter.md) |
| [`0x0136`](Elements/0x0136.md) | play *a sound* | [SoundParameter](Parameters/SoundParameter.md) |
| [`0x0137`](Elements/0x0137.md) | mark it as *importance* | [ImportanceParameter](Parameters/ImportanceParameter.md) |
| [`0x0138`](Elements/0x0138.md) | mark it as *sensitivity* | [SensitivityParameter](Parameters/SensitivityParameter.md) |
| [`0x0139`](Elements/0x0139.md) | move a copy to the *specified* folder | [FolderParameter](Parameters/FolderParameter.md) |
| [`0x013A`](Elements/0x013A.md) | notify me when it is read | — |
| [`0x013B`](Elements/0x013B.md) | notify me when it is delivered | — |
| [`0x013C`](Elements/0x013C.md) | Cc the message to *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x013E`](Elements/0x013E.md) | defer delivery by *a number of* minutes | [DeferParameter](Parameters/DeferParameter.md) |
| [`0x013F`](Elements/0x013F.md) | perform *a custom action* | [CustomActionParameter](Parameters/CustomActionParameter.md) |
| [`0x0140`](Elements/0x0140.md) | *none* | — |
| [`0x0141`](Elements/0x0141.md) | *none* (Net Folders) | — |
| [`0x0142`](Elements/0x0142.md) | stop processing more rules | — |
| [`0x0143`](Elements/0x0143.md) | Do not search message for commercial or adult content | — |
| [`0x0144`](Elements/0x0144.md) | redirect it to *people or public group* | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x0145`](Elements/0x0145.md) | add *number* to relevance | [RelevanceParameter](Parameters/RelevanceParameter.md) |
| [`0x0146`](Elements/0x0146.md) | have server reply using *a specific message* | [ServerReplyParameter](Parameters/ServerReplyParameter.md) |
| [`0x0147`](Elements/0x0147.md) | forward it to *people or public group* as an attachment | [AddressParameter](Parameters/AddressParameter.md) |
| [`0x0148`](Elements/0x0148.md) | print it | — |
| [`0x0149`](Elements/0x0149.md) | start *application* | [ApplicationParameter](Parameters/ApplicationParameter.md) |
| [`0x014A`](Elements/0x014A.md) | permanently delete it | — |
| [`0x014B`](Elements/0x014B.md) | run *a script* | [ScriptParameter](Parameters/ScriptParameter.md) |
| [`0x014C`](Elements/0x014C.md) | mark it as read | — |
| [`0x014D`](Elements/0x014D.md) | have server reply using *a specific message* | [StringParameter](Parameters/StringParameter.md) |
| [`0x014E`](Elements/0x014E.md) | notify me using a .NET notification | — |
| [`0x014F`](Elements/0x014F.md) | display a Desktop Alert | — |
| [`0x0150`](Elements/0x0150.md) | flag message with *a colored flag* | [FlagColorParameter](Parameters/FlagColorParameter.md) |
| [`0x0151`](Elements/0x0151.md) | flag message for *follow up at this time* | [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md) |
| [`0x0152`](Elements/0x0152.md) | clear message's categories | — |
| [`0x0153`](Elements/0x0153.md) | apply retention policy: *retention policy* | [RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md) |

### 7.5 Exceptions

Every exception has the same parameter layout as its condition, and is defined in exactly the same versions. The conditions without an exception are:

* `0x00E7` (Net Folders);
* `0x00E9` ("from senders on my *Exception List*");
* `0x00EA` (older form of junk senders), which no version defines ([§7.6](#76-identifiers-outside-the-tables));
* `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*");
* `0x00EC` ("containing adult content or from *Adult Content Senders*");
* `0x00ED` ("with a relevance *in a specific range*");
* `0x00EF` ("on this computer only");
* `0x00F3` ("which is an *Alert E-mail*").

Outlook words an exception as its condition after "except", for example "except if sent only to me" and "except if the subject contains *specific words*".

| Exception | UI text | Condition |
|---|---|---|
| `0x01F4` | except where my name is in the To box | [`0x00C8`](Elements/0x00C8.md) |
| `0x01F5` | except if sent only to me | [`0x00C9`](Elements/0x00C9.md) |
| `0x01F6` | except where my name is not in the To box | [`0x00CA`](Elements/0x00CA.md) |
| `0x01F7` | except if from *people or public group* | [`0x00CB`](Elements/0x00CB.md) |
| `0x01F8` | except if sent to *people or public group* | [`0x00CC`](Elements/0x00CC.md) |
| `0x01F9` | except if the subject contains *specific words* | [`0x00CD`](Elements/0x00CD.md) |
| `0x01FA` | except if the body contains *specific words* | [`0x00CE`](Elements/0x00CE.md) |
| `0x01FB` | except if the subject or body contains *specific words* | [`0x00CF`](Elements/0x00CF.md) |
| `0x01FC` | except if it is flagged for *action* | [`0x00D0`](Elements/0x00D0.md) |
| `0x01FE` | except if it is marked as *importance* | [`0x00D2`](Elements/0x00D2.md) |
| `0x01FF` | except if it is marked as *sensitivity* | [`0x00D3`](Elements/0x00D3.md) |
| `0x0203` | except if assigned to *category* category | [`0x00D7`](Elements/0x00D7.md) |
| `0x0208` | except if it is an automatic reply | [`0x00DC`](Elements/0x00DC.md) |
| `0x020A` | except if it has an attachment | [`0x00DE`](Elements/0x00DE.md) |
| `0x020B` | except with *selected properties* of documents or forms | [`0x00DF`](Elements/0x00DF.md) |
| `0x020C` | except with a size *in a specific range* | [`0x00E0`](Elements/0x00E0.md) |
| `0x020D` | except if received *in a specific date span* | [`0x00E1`](Elements/0x00E1.md) |
| `0x020E` | except where my name is in the Cc box | [`0x00E2`](Elements/0x00E2.md) |
| `0x020F` | except if my name is in the To or Cc box | [`0x00E3`](Elements/0x00E3.md) |
| `0x0210` | except if it uses the *form name* form | [`0x00E4`](Elements/0x00E4.md) |
| `0x0211` | except with *specific words* in the recipient's address | [`0x00E5`](Elements/0x00E5.md) |
| `0x0212` | except with *specific words* in the sender's address | [`0x00E6`](Elements/0x00E6.md) |
| `0x0213` | except if the message header contains *specific words* | [`0x00E8`](Elements/0x00E8.md) |
| `0x0214` | except through the *specified* account | [`0x00EE`](Elements/0x00EE.md) |
| `0x0215` | except if sender is in *specified* Address Book | [`0x00F0`](Elements/0x00F0.md) |
| `0x0216` | except if it is a meeting invitation or update | [`0x00F1`](Elements/0x00F1.md) |
| `0x0218` | except if it is of the *specific* form type (InfoPath) | [`0x00F4`](Elements/0x00F4.md) |
| `0x0219` | except if it is from RSS Feeds with *specified text* in the title | [`0x00F5`](Elements/0x00F5.md) |
| `0x021A` | except if assigned to any category | [`0x00F6`](Elements/0x00F6.md) |
| `0x021B` | except if from any RSS Feed | [`0x00F7`](Elements/0x00F7.md) |

### 7.6 Identifiers outside the tables

Some identifiers are handled by Outlook but aren't in any version's definition table, so no version can load a rule that contains them.

**Conditions without a definition.** The code that runs rules in Outlook 97 and in Outlook 2000–2003 tests four conditions, and their exceptions, that the wizard can't create:

| Condition | What it tests | Exception | Also tested by Outlook 2007–2024 and Microsoft 365 |
|---|---|---|---|
| [`0x00D4`](Elements/0x00D4.md) | where my name is in the To box and it is a meeting | `0x0200` | No |
| [`0x00D5`](Elements/0x00D5.md) | where my name is not in the To box and it is a meeting | `0x0201` | No |
| [`0x00DA`](Elements/0x00DA.md) | sent to *people or public group* as Cc | `0x0206` | Yes |
| [`0x00DB`](Elements/0x00DB.md) | sent to *people or public group* | `0x0207` | Yes |

The conditions' pages give the tests. A rule with one of them can't be loaded, so the tests never run:

* **Outlook 97** refuses the rules file with "has a bad format." ([Storage §3](Storage.md#3-outlook-97s-rules-file)) and refuses to import such a file.
* **Outlook 98** doesn't define them either. Its Import Rules said "The file you are trying to import has an improper format. No rules were added." for each. It said so for files with `0x00DD`, `0x0209` and `0x013D` too. It refused its own rules file with `0x00D4` ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

Readers SHOULD still accept these identifiers.

**Server rules and running.** When it builds server rules and runs rules, Outlook also handles a few identifiers that no definition table has, such as `0x0134` and `0x0135`. None of them can appear in a file Outlook loads ([Server rules §3](ServerRules.md#3-server-forms-of-elements)).

**`0x00EA` (older form of junk senders)** is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") by Outlook 98–2024 and Microsoft 365 ([§7.3](#73-conditions)). Any other unknown identifier makes the load fail ([§5.3](#53-element)).

### 7.7 Element definitions

Outlook keeps a *definition* for each element: its group, the layout of its parameters, the masks that decide where the Rules Wizard offers it, whether it is client-only, and its UI text. Definitions aren't written to the file, but two things about them matter to readers and writers:

* The definition decides the layout of the element's parameters ([§8](#8-parameters)); nothing in the file says which layout follows.
* Outlook 2003 and 2007 discard an element whose *rule-set mask* lacks bit `0x2` when they load a file ([§5.3](#53-element)). Only the hidden actions `0x014D` and `0x014E` have such a mask, so neither ever appears in a rule they save. Outlook 2010 removes the mask.

The rest is described in [Rules Wizard §1](RulesWizard.md#1-element-definitions).

---

## 8. Parameters

An element's parameters follow its NumberOfParameters ([§5.3](#53-element)). The element's identifier alone decides their layout, so nothing in the file says which layout follows ([§1.3](#13-the-format-at-a-glance)). The parameter names are this document's.

**Reserved.** Every parameter starts with a 4-byte **Reserved** field. Writers MUST write `0`; it is `0` in every parameter read from the samples and the corpora. No version studied gives it a meaning. They differ in what they write after loading another value:

| Version | Reserved after a save |
|---|---|
| Outlook 97 and 98 | `0` |
| Outlook 2000–2016 | The value that was loaded |
| Outlook 2019–2024 and Microsoft 365 | `0` |

This was seen by giving every version the same rules ([Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version)).

**Strings.** A String parameter is UTF-16 from version 1000000 and ANSI below it, whatever the element (Outlook 2002–2024 and Microsoft 365). String8 parameters are ANSI in every generation.

**Checked versions.** Every version studied reads and writes the parameters it defines with these layouts. Where a version changed which layout an element uses, the parameter's page says so.

* Outlook 97 wrote its own samples back byte for byte.
* The files that Outlook 98 and 2000 wrote when they were run have these layouts.
* The functions of Outlook 2002–2024 and Microsoft 365 that load and save rules were run on the samples ([Coverage](Coverage.md)).

**At a glance.** Each parameter has a page of its own ([Parameters](Parameters/README.md)), and each element's row in [§7](#7-elements) names its parameter.

| Parameter | Fields after Reserved | Used by |
|---|---|---|
| [EventParameter](Parameters/EventParameter.md) | Flags | "apply this rule *after the message arrives*" |
| [ItemTypeParameter](Parameters/ItemTypeParameter.md) | ItemTypes | "for each *message*" |
| [WordParameter](Parameters/WordParameter.md) | String | the word conditions and exceptions |
| [AddressParameter](Parameters/AddressParameter.md) | address list, MatchAny, IsCc | "from", "sent to", forward, Cc and redirect |
| [ImportanceParameter](Parameters/ImportanceParameter.md) | `u32` | importance |
| [SensitivityParameter](Parameters/SensitivityParameter.md) | `u32` | sensitivity |
| [CategoryParameter](Parameters/CategoryParameter.md) | String | categories |
| [FormParameter](Parameters/FormParameter.md) | String, document properties, message classes | "with *selected properties* of documents or forms" |
| [SizeParameter](Parameters/SizeParameter.md) | two `u32` | size |
| [TimeParameter](Parameters/TimeParameter.md) | two flags and dates | date span |
| [FormTypeParameter](Parameters/FormTypeParameter.md) | String, String8 | form, InfoPath form type |
| [SendersListParameter](Parameters/SendersListParameter.md) | String | the junk-mail lists |
| [RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md) | two `u32` | relevance range |
| [AccountParameter](Parameters/AccountParameter.md) | String, String8 | account |
| [ProfileStampParameter](Parameters/ProfileStampParameter.md) | GUID | "on this computer only" |
| [AddressBookParameter](Parameters/AddressBookParameter.md) | entry ID, String | address book |
| [AlertParameter](Parameters/AlertParameter.md) | String | Alert E-mail |
| [FolderParameter](Parameters/FolderParameter.md) | two entry IDs, String, `u32` | move or copy to a folder |
| [TemplateParameter](Parameters/TemplateParameter.md) | String | reply template |
| [SoundParameter](Parameters/SoundParameter.md) | String | sound |
| [ApplicationParameter](Parameters/ApplicationParameter.md) | String | application |
| [StringParameter](Parameters/StringParameter.md) | String | RSS feed name, hidden server reply |
| [MessageParameter](Parameters/MessageParameter.md) | String | alert message |
| [FlagParameter](Parameters/FlagParameter.md) | Days, String, IsCondition | "flag message for *action in a number of days*" and "flagged for *action*" |
| [DeferParameter](Parameters/DeferParameter.md) | `u32` | defer delivery |
| [CustomActionParameter](Parameters/CustomActionParameter.md) | four Strings | custom action |
| [RelevanceParameter](Parameters/RelevanceParameter.md) | `u32` | add to relevance |
| [ServerReplyParameter](Parameters/ServerReplyParameter.md) | entry ID, String | server reply |
| [ScriptParameter](Parameters/ScriptParameter.md) | two Strings | run a script |
| [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md) | `u32`, String | follow-up flag |
| [RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md) | GUID, String | retention policy |
| [FlagColorParameter](Parameters/FlagColorParameter.md) | `u32` | coloured flag |

Each parameter's page lists its fields after Reserved.

---

## 9. Versions and compatibility

### 9.1 Version words

From Outlook 2002, Outlook keeps two kinds of version in a G2 stream: RulesHeader.WriterVersion for the rules as a whole ([§4.1](#41-fields)), and RuleHeader.VersionStamp for each rule ([§5.1](#51-ruleheader)). Both are **version words**:

| Bits | Meaning |
|---|---|
| 0–23 | A version stamp ([§3.3](#33-version-stamps)). |
| 24–31 | That stamp's index in the writer's table of stamps. |

The index lets versions with different stamp schemes compare versions. A stamp missing from the reader's table gets the table's length as its index, and the table's entry there is `0`:

| Version | WriterVersion of a new profile | Index of an unknown stamp |
|---|---|---|
| Outlook 2002 | `0x000F4240` (stamp 1000000, index 0) | 7 |
| Outlook 2003 | `0x0010C8E0` (index 0) | 7 |
| Outlook 2007 | `0x00124F80` (index 0) | 7 |
| Outlook 2010–2024 and Microsoft 365 | `0x00140000` (index 0) | 8 |

* **Loading.** Every version from Outlook 2002 works out the index again when the table's entry there is below the low 24 bits. The new index is the position of the same stamp in the table, or that of the table's last entry when the stamp isn't there. For example, Outlook 2002 and 2003 both load `0x000F4240` as `0x030F4240` and `0x03140000` as `0x07140000` ([Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version)).
* **Outlook 2002** raises both parts when it upgrades the rules ([§9.3](#93-upgrading-rules)), and uses the stamp at the index as the default format for Export Rules ([§9.4](#94-exporting-to-older-formats)).
  * That load raises the index in WriterVersion, but not in the rules' own VersionStamps ([§9.2](#92-a-rules-own-version)).
  * A store with no rules message yet starts at index 0. So until Outlook has loaded a saved rules message, Export Rules writes the format of 970102 by default. Outlook 2003 does the same, and Outlook 2007 and later write 1000000.
* **Outlook 2003** does the same. With a stamp it doesn't know, such as Outlook 2010's `0x140000`, its default export then writes a G0s stream ([§3.5](#35-version-0-streams-g0s)).
* **Outlook 2007** knows Outlook 2010's stamp, because its table has `0x140000` at index 6.
* **Outlook 2010–2024 and Microsoft 365** handle the word the same way, with a table that is one entry longer.
* **The first rule in a store.** Outlook 2002 and 2003 save WriterVersion with index 0. Outlook 2007 and later raise the index to 3 when the user adds a rule in Rules and Alerts, so they save `0x03124F80` or `0x03140000`. In every version the index becomes the program's own (3 to 6) the next time Outlook reads the rules.

Observed WriterVersion values:

| Writer | Target (VersionStamp) | WriterVersion |
|---|---|---|
| Outlook 2007 | 1200000 or 1000000 | `0x05124F80` (index 5, stamp 1200000) |
| Outlook 2007 (one file, `FormsException.rwz`) | 1000000 | `0x03124F80` (index 3) |
| Outlook 2010 and later | `0x140000` or 1000000 | `0x06140000` (index 6, stamp `0x140000`) |
| Outlook 2010 and later (`New732.rwz`) | 1000000 | `0x03140000` (index 3) |
| Outlook 2010 and later (`Outlook2003All.rwz`) | 1100000 | `0x04140000` (index 4) |

### 9.2 A rule's own version

In G2, each rule carries its own version, and the rest of the rule is laid out for that version. A rule with an older stamp keeps that version's layout: for example, ANSI strings below 1000000. So one stream can mix layouts. In an export, a rule below 1000000 has no ServerRuleId or DataSize either. In Outlook's own copy it has a VersionStamp and a ServerRuleId, and no DataSize.

**Which version a rule is read and written at.**

* **Outlook 2002** uses the rule's stamp as it is when reading. When writing, it uses the older of the stream's version and the rule's.
* **Outlook 2003–2024 and Microsoft 365** use the rule's stamp for both reading and writing, except when exporting, which uses the target version. Rules newer than their own version stay unparsed ([§5.5](#55-rules-from-newer-versions)).

**Which version a rule starts at.**

* **Outlook 2002 and 2003** give a new rule the store's WriterVersion word ([§9.1](#91-version-words)). In a store with rules from Outlook 98, that is `0x010ED03C`.
  * In a store with no rules message yet, that word has index 0, and the rule still has it after Outlook has saved and loaded it.
  * Outlook 2002 takes such a rule for one of 970102. When an element that needs 980413 or 1000000 is added to it, Outlook asks about earlier versions, though the rule is already stamped 1000000. Outlook 2003 goes by the stamp and doesn't ask.
* **Outlook 2007–2024 and Microsoft 365** give a new rule `0x030F4240`, which is 1000000 with its index. They raise the store's WriterVersion to that too when it is lower, even if the user has just said No to upgrading the rules.
  * Next to rules of an earlier program, a rule made with Create Rule is different. After Yes to the upgrade, the new rule has 1000000 with the index of the program's own version (`0x050F4240` in Outlook 2007, `0x060F4240` later). After No it has `0x030F4240`, and WriterVersion stays as it was.
* **The Clear categories rule** that Outlook 2007 and 2010 make themselves gets 1200000 ([§4.3](#43-clearcategoriesrulecreated)). Later versions don't make it.
* **A rule rebuilt from a server rule** gets the version its actions need ([Server rules §5](ServerRules.md#5-reading-server-rules-back)):
  * `0x030F4240`, which is 1000000 with its index, for "move it to" and other actions that the server has too (Outlook 2002 and later);
  * `0x05124F80`, which is 1200000 with its index, for "clear message's categories" (Outlook 2007 and later);
  * `0x06140000`, which is `0x140000` with its index, for a retention policy (Outlook 2010 and later).
  * A rule that the server holds with a copy of Outlook's own rule keeps the stamp in that copy.

**When a rule's version goes up.** This is the same in every version from Outlook 2002, except where the table says otherwise:

| The user | The rule's new version | Outlook asks first |
|---|---|---|
| Gives a word condition a second text | 980413, if it was lower | Yes. No leaves the rule as it was |
| Ticks an element that needs 1000000, such as "mark it as read" | 1000000 if it was lower, with index 3 in any case | When the rule's own version is lower, whatever WriterVersion is ([Rules Wizard §3.6](RulesWizard.md#36-questions-and-warnings-about-an-element)) |
| Accepts the upgrade of all the rules ([§9.3](#93-upgrading-rules)) | The program's own | Yes |

Outlook 2002 writes the raised 980413 with index 0, and later versions with index 2.

**Outlook's own copy and exports.** The rules in the mailbox are loaded and saved in a different mode from Export Rules and Import Rules (Outlook 2002–2024 and Microsoft 365):

* **Outlook's own copy** reads and writes every rule's VersionStamp and ServerRuleId, whatever the version. The rest of each rule follows its own stamp.
* **Export Rules** writes those two fields only from version 1000000, and writes the target version as each rule's VersionStamp. It leaves out the rules the target version can't hold ([§9.4](#94-exporting-to-older-formats)).
* **Import Rules** reads those two fields only from 1000000, and clears ServerRuleId. It also puts the importing computer's ID in every "on this computer only" (`0x00EF`).
* **An imported rule keeps its stamp.** A rule from an Outlook 97 file keeps 970102 in Outlook's own copy, in Outlook 2002 and every later version.
* **Outlook 2002 also lays out an exported rule for its own stamp.** An Outlook 97 rule has no Flags field even in an export with a later stamp ([Outlook bugs §42](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)).
* **The `ClientRules` message of Outlook 2019–2024 and Microsoft 365** ([Storage §1.1](Storage.md#11-the-clientrules-message)) uses a fourth mode. It writes like Outlook's own copy. When loading, it clears ServerRuleId, as Import Rules does, and keeps only the rules the Exchange server can't hold, in practice rules on sent messages.

So at the same G2 version, the mailbox copy and an export differ only in the rules' VersionStamps. The mailbox copy keeps each rule's own stamp (for example 1000000 for a new rule until it is upgraded), and an export writes the target stamp.

In the samples, every export has rule stamps equal to the header's. The samples of the mailbox copy (`OwnCopy/`) also hold older ones: rules that Outlook 2007 took over from an Outlook 98 file are stamped 970812 under a header of 1200000.

### 9.3 Upgrading rules

Outlook doesn't move rules to its own version by itself. The user does it with "Upgrade Now" in the Rules Wizard's Options dialog. When WriterVersion is below the version's own stamp, this gives WriterVersion and every rule's VersionStamp that stamp and its index. Otherwise nothing changes, not even a rule with an older stamp of its own:

| Version | Upgrades to |
|---|---|
| Outlook 2002 | 1000000 |
| Outlook 2003 | 1100000 |
| Outlook 2007 | 1200000 |
| Outlook 2010–2024 and Microsoft 365 | `0x140000`, never `0x150000` |

**Outlook 2002.** The Options dialog has a "Rules upgrade" section: "We recommend that you upgrade your rules for better performance, unless you also use a previous version of Outlook". Its button is enabled only while the rules are older, and asks the user to confirm. The button and the offer below go by the stamp and not its index, so they leave rules stamped 1000000 with index 0 as they are ([§9.1](#91-version-words)).

**Later versions** have the button too, enabled while WriterVersion is below the version's own stamp in the table above. From Outlook 2010 the dialog's advice reads "unless you also use Outlook 2002 or earlier".

**Rules below 1000000.** Outlook 2002–2024 and Microsoft 365 offer the upgrade themselves when they open the Rules Wizard or Rules and Alerts on such rules:

| Answer | What happens |
|---|---|
| Yes | The rules are raised to the program's own version. |
| No | The rules stay as they are, and the window opens. |
| Cancel | The window doesn't open. |

* A store without rules is raised without a question. So is one that holds only the hidden rule `#NET FOLDERS#`.
* Outlook 2002 and later also ask when the user chooses Create Rule. After Cancel, Create Rule doesn't open. After Yes, the rules are raised once the new rule is saved, and cancelling Create Rule leaves them as they were. After No, Outlook 2003 and later ask again at Advanced Options.
* Run Rules Now doesn't ask, in any version.
* Two commands that make a rule without the Rules Wizard ask too: the Organize pane in Outlook 2002 to 2007 ([Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane)) and Always Move Messages from Outlook 2010 ([Rules Wizard §14.6](RulesWizard.md#146-always-move-messages)). After No they add the new rule and leave the others as they are.

### 9.4 Exporting to older formats

When Outlook exports to an older format, it leaves out the rules that the format can't hold. Rules are dropped whole, never partially. For example, `Outlook2007_RunScript_98.rwz`, `…_FlagForFollowUp_2000.rwz` and `…_DisplayDesktopAlert_98.rwz` all contain zero rules. As a result, parameters that only exist in G2 are always written as UTF-16 in practice.

Two things decide whether a rule is written:

* **The rule's own stamp** ([§9.2](#92-a-rules-own-version)). A rule whose stamp is no newer than the format is always written, whatever its elements are.
* **Its elements.** A rule with a newer stamp is written only if the format can hold every one of its elements.

So a rule imported from an Outlook 2000 file (980413) with "through the *specified* account" is written to an Outlook 2000 export, and the same rule from an Outlook 2002 file (1000000) is left out. This was seen in every version from Outlook 2003, with thirteen elements in rules of up to five stamps ([Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version)).

Outlook decides with a table of the version each element needs. These are Outlook 2003's rows, with the ones Outlook 2007 and 2010 added. An element that isn't listed fits any version:

| Version needed | Elements |
|---|---|
| 980413 | `0x00ED` ("with a relevance *in a specific range*"), `0x0144`–`0x014A` |
| 1000000 | `0x00EE`–`0x00F0`, `0x014B` ("run *a script*"), `0x014C` ("mark it as read"), `0x0214` ("except through the *specified* account") |
| 1100000 | `0x00F1` ("which is a meeting invitation or update"), `0x00F3` ("which is an *Alert E-mail*"), `0x014F` ("display a Desktop Alert"), `0x0150` ("flag message with *a colored flag*"), `0x0216` ("except if it is a meeting invitation or update") |
| 1200000 | `0x00F4`–`0x00F7`, `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories"), `0x0218`–`0x021B` (Outlook 2007) |
| `0x140000` | `0x0153` ("apply retention policy: *retention policy*") (Outlook 2010) |

The tables of Outlook 2013–2024 and Microsoft 365 are the same as Outlook 2010's, except that they no longer list `0x00ED` and `0x0145` ("add *number* to relevance") at 980413, so those two fit any version.

Two cases aren't what you would expect from the table:

* **The account condition** (`0x00EE`, `0x0214`) came with Outlook 2000, but the table has it at 1000000. So Outlook 2003 and later leave it out of an Outlook 2000 export unless the rule's own stamp is 980413 or older. Outlook 2000 itself decides differently ([§9.5](#95-how-outlook-2000-chooses-the-stamp)).
* **Outlook 2002** has the same table up to 1000000. It leaves out more than the table says, because of a bug: it goes by the rule's own stamp alone. A rule at 1000000 with an element of the 980413 row isn't written to the Outlook 2000 format either ([Outlook bugs §43](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)).

**File types.** Export Rules offers these, and each writes the stamp given here:

| File type | Offered by | Stamp |
|---|---|---|
| "Rules Wizard rules (\*.rwz)" | Every version | None in Outlook 97, 970812 in Outlook 98 and 980413 in Outlook 2000. From Outlook 2002, the stamp at WriterVersion's index ([§9.1](#91-version-words)) |
| "Outlook 2002 Compatible Rules Wizard rules" | Outlook 2003–2024 and Microsoft 365 | 1000000 |
| "Outlook 2000 Compatible Rules Wizard rules" | Outlook 2002–2024 and Microsoft 365 | 980413 |
| "Outlook 98 Compatible Rules Wizard rules" | Outlook 2000–2024 and Microsoft 365 | 970812 |

* Import Rules offers the same types.
* From Outlook 98, both dialogs also have "All Files". They are titled "Save Exported Rules as" and "Import Rules from". Outlook 97's are titled "Save As" and "Open".
* The first type gives stamp 0, the G0s layout, for a WriterVersion whose stamp the version doesn't know ([§3.5](#35-version-0-streams-g0s)).
* From Outlook 2007, the first type writes no newer stamp than the version's own. This matters for rules last saved by a newer Outlook:
  * Outlook 2007 exports rules with a WriterVersion of `0x140000` at 1200000;
  * Outlook 2010–2024 and Microsoft 365 export rules with a WriterVersion of `0x150000` at `0x140000`.
* Outlook 2002 and 2003 have no such limit. Both write 1200000 or 1300000 when WriterVersion has that stamp, and Outlook 2002 also writes 1100000.

**Values that aren't set.** Export Rules stops with an error message when an element of a rule lacks its value ([Rules Wizard §3.1](RulesWizard.md#31-missing-values-and-run-rules-now)):

* Outlook 97 to 2002 look for this only after the user has changed a value in the window. Otherwise they write the rule.
* Outlook 2003–2024 and Microsoft 365 always look.

### 9.5 How Outlook 2000 chooses the stamp

Outlook 2000 keeps a "save version" with its rules and writes that stamp, not its own. A new profile starts at 970812, and goes to 980413 once the user makes a rule that needs it. What follows was seen by running Outlook 2000 ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)), except where it says it was read from the code.

**Loading.** When Outlook loads its own rules file and the file's stamp is higher than 970812, the save version becomes that stamp. After a file with a lower stamp it stays at 970812.

**Rules that need 980413** use an element that Outlook 98 doesn't have (`0x00ED`, `0x00EE`, `0x0144`–`0x014A` and `0x0214`), or a word condition with more than one word. This was seen with `0x0144`, `0x0147`, `0x0148`, `0x0149` and `0x014A`, and with two words in each of the six elements that take several ([WordParameter](Parameters/WordParameter.md#in-the-rules-wizard)). The rest of the list was seen in exports, where Outlook 2000 leaves a rule with one of these elements out of an older format.

While the save version is below 980413, Outlook asks before the user makes such a rule:

| What the user does | When it asks | The question |
|---|---|---|
| Uses one of those elements | As soon as the action is ticked | "You are creating a rule that will be incompatible with versions of Outlook earlier than Outlook 2000. If you create this rule, you cannot use your rules with Outlook 98 and earlier versions. … Are you sure you want to create this rule?" |
| Gives several words | When OK closes the dialog where they are typed | "You are creating a rule that searches for multiple words or phrases. If you create this rule you cannot use your rules with previous versions of Outlook. … Are you sure you want to create this rule?" |

Yes makes the save version 980413 for good. It stays there when the rule is deleted. No to several words leaves the condition without a value.

**Importing** a file never lowers the save version. Importing one with a higher stamp asks first, and No imports nothing:

| The file's stamp | What Outlook 2000 says |
|---|---|
| 980413 | "The Rules Wizard is trying to import a rule that was created by Outlook 2000. If you import this rule, you cannot use your rules with Outlook 98 and earlier versions. … Do you want to import this rule?" |
| 980412 or 980414 | "The Rules Wizard is trying to import a rule that will update your rules. If you import this rule, you may not be able use your rules with previous versions of Outlook. … Do you want to import this rule?" |
| 1000000 | Refuses it: "Could not import rules.  The rules were created with a later version." |

Outlook 2002 and later import a file stamped 980412 or 980414 without a question.

After Yes, the save version becomes the file's stamp only when the user presses OK in the Rules Wizard window.

* An export made before OK still has the lower stamp, so it leaves out the imported rules that need the higher one.
* Outlook's own copy, which OK writes, has the file's stamp, 980412 and 980414 included, and holds the rules.

**Saving.**

* At a version below 980413, Outlook leaves out every rule that contains an Outlook 2000-only element, and NumberOfRules counts only the rules written.
* At exactly 970812, each element is written with at most one parameter: NumberOfParameters is `1` and only the first parameter follows ([§5.3](#53-element)).

**Exporting.** Export offers two file types: "Rules Wizard rules (\*.rwz)" uses the current save version, and "Outlook 98 Compatible Rules Wizard rules (\*.rwz)" uses 970812. The second was chosen with a "print it" rule and a rule with two words in the window. It left out the first rule and kept one word of the second. With only the "print it" rule, it wrote a file with no rules.

That is why most streams written by Outlook 2000 carry 970812. In the samples, the Outlook 2000 files saved with the default settings are 970812, except the one with the Outlook 2000-only "print it" action (980413). The same rules exported for Outlook 98 have 970812, and that "print it" file has no rules at all.

Outlook 2002 and later replace the save version with WriterVersion ([§9.1](#91-version-words)) and each rule's own VersionStamp ([§9.2](#92-a-rules-own-version)). They keep the per-element version check: a rule is left out of an export to a version that can't hold its elements ([§9.4](#94-exporting-to-older-formats)), and an export at exactly 970812 writes at most one parameter per element.

Outlook 2007's samples exported "for Outlook 98" have one word for a condition that has two words in the exports for later versions. Writers that target Outlook 97 or 98 SHOULD write at most one parameter per element, because those versions read only one ([§5.3](#53-element)).

---

## 10. Reading and writing

### 10.1 Reading

1. If the stream is shorter than 4 bytes, it is G0. Otherwise identify the generation and version from the first u32 ([§3.2](#32-identifying-the-format)).
2. Read the RulesHeader for that generation ([§4](#4-rulesheader)). In G0 only the rule count is present.
3. For each rule, read the RuleHeader ([§5.1](#51-ruleheader)). Its fields depend on the generation and version ([§3.4](#34-version-dependent-fields)), and in G2 on the rule's own version ([§9.2](#92-a-rules-own-version)).
4. In G2, use DataSize to find the end of the rule. If the rule's version is newer than the reader supports, or the rule contains an element the reader doesn't know, keep the rule's bytes and move on ([§5.5](#55-rules-from-newer-versions)). A DataSize of `0` means the rule has no elements.
5. Read each element: the object tag ([§2.5](#25-object-tag)), the identifier ([§7](#7-elements)), NumberOfParameters, and the parameters for that identifier ([§8](#8-parameters)). Strings are ANSI or UTF-16 by generation ([§2.2](#22-string)).
6. Except in G0, read the RulesFooter ([§6](#6-rulesfooter)). The stream should then end.

In outline, for a stream whose rules all have the stream's version, as in every exported file:

```
if length < 4 or first u32 is not 0 and outside 960706–0xFFFFFF:   // G0 (§3.2)
    version = 970102; unicode = false
    count = Count                                                   // no header
else:
    version = u32 (VersionStamp; 0 in G0s); unicode = version >= 1000000
    if unicode: WriterVersion = u32
    Unknown1, Unknown2, Unknown3, ClearCategoriesRuleCreated = u32 × 4
    ServerRulesOutOfDate, ServerUpdateMode = u32 × 2
    PromptToConvertInboxAssistantRules, ConvertInboxAssistantRules = u32 × 2
    if unicode: ExtraData = u32 size, then that many bytes
    count = Count

repeat count:                                                       // §5
    if unicode: RuleVersionStamp = u32
    Name = String; Enabled, RunError, ServerRule = u32 × 3
    if version >= 970812: Flags = u32
    if unicode: ServerRuleId = u32; DataSize = u32
    if not (unicode and DataSize == 0):
        repeat Count:                                               // §5.3
            tag = u16; if tag == 0xFFFF: u16 schema, u16 length, class name
            Identifier = u32; n = u32
            repeat n: parameter for Identifier                      // §8

if not G0:                                                          // §6
    TemplateDirectory = u32 length, then characters
    Timestamp = OleDateTime
    Unknown = u32
```

String means String8 when `unicode` is false and StringW when it is true ([§2.2](#22-string)). Parameters check the version too: DocumentProperty's MatchIfMissing needs 970102 and FolderParameter's SecondaryStore needs 970718 ([§3.4](#34-version-dependent-fields)). Every stamped stream has the whole footer, including G0s, though Outlook's own reader only reads footer fields from 960723 on ([§6](#6-rulesfooter)). Outlook's own copy in the mailbox can give each rule a different version ([§9.2](#92-a-rules-own-version)).

Readers SHOULD be lenient where Outlook is:

* Treat any non-zero Enabled as enabled and any non-zero RunError as an error.
* Accept any value in the [Unknown] fields.
* Ignore `SPropValue.AlignPad` and `AdrEntry.Reserved1`.
* Accept zero or one Reserved parameter on `0x00F7` ("from any RSS Feed") and `0x021B` ("except if from any RSS Feed").
* Read `0x00EA` (older form of junk senders) as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*").

### 10.2 Writing

To produce a stream that Outlook accepts:

1. Choose a generation and VersionStamp. Unless backward compatibility is needed, write G2 with VersionStamp `0x00140000` and WriterVersion `0x06140000`.
2. Header Unknown1–3 and ClearCategoriesRuleCreated = `0`, ServerRulesOutOfDate = `0`, ServerUpdateMode = `0`, PromptToConvertInboxAssistantRules = `1`, ConvertInboxAssistantRules = `1`, ExtraDataSize = `0` with no ExtraData.
3. For each rule, write RuleHeader.VersionStamp = the stream's VersionStamp, and compute DataSize as defined in [§5.1](#51-ruleheader).
4. Write `CRuleElement`'s class descriptor before the stream's first element, and `0x8001` before every other element.
5. Every rule MUST begin with elements `0x0190` ("apply this rule *after the message arrives*") and `0x0064` ("for each *message*").
6. Write all Reserved fields as `0`. Write SPropValue.AlignPad and AdrEntry.Reserved1 as `0`, or preserve the original values.
7. Write the footer with Status = null (`2`) and Date = `0.0` unless a real timestamp is known.
8. When writing an older format, follow [§9.4](#94-exporting-to-older-formats) and [§9.5](#95-how-outlook-2000-chooses-the-stamp): leave out rules that use elements the format doesn't have, and write at most one parameter per element for Outlook 97 and 98.

---

## Appendix A. Open questions

The details of each search are in [Decompilation notes](Decompilation.md#appendix-open-questions). None of these can be answered from the versions studied. Each item says why.

1. **RulesHeader Unknown1–3 and the footer's Unknown.**
   * Outlook 97–2016 only preserve them (Outlook 2002 and later discard Unknown1).
   * Outlook 2007–2016 only load, save and copy them ([§4.2](#42-unknown13)).
   * Outlook 2019–2024 also only preserve Unknown2 and Unknown3, and keep the footer's Unknown as `0` or `1` ([§6](#6-rulesfooter)). Microsoft 365 is the same.
   * So no version studied writes a `1` it didn't read, and what wrote the `1`s reported in the mailbox copy is outside them: **[Inferred]** most likely a version after the Microsoft 365 build studied.
2. **DocumentProperty Unknown1.** It is always `1`. Every version writes `1` in the records it creates, and no version from Outlook 97 to Microsoft 365 reads it. So Outlook's behaviour can't show what it means ([FormParameter](Parameters/FormParameter.md)).
3. **Rule Flags bits `0x1` and `0x2`.** Outlook 97–2024 and Microsoft 365 never set them.
   * Outlook 2010–2024 and Microsoft 365 can still take them from offset `0x18` of an Outlook 98 or 2000 server rule's provider data.
   * Outlook 2003–2024 and Microsoft 365 forgive errors in single rules that have them.
   * Every version from Outlook 98 to Microsoft 365 clears all the flags when the user edits such a rule ([§5.2](#52-rule-flags)).
   * This supports the guess that they mark errors. But nothing studied writes them, so whatever sets them is outside the versions studied: **[Inferred]** a later Outlook or an Exchange client.
4. **The second extra flag in each element definition.**
   * Outlook 97's definitions have two flags that Outlook 97, 98 and 2000 never use ([Decompilation §3.1](Decompilation.md#31-element-definitions)).
   * Outlook 97–2003 never read the second, and Outlook 2003 and later no longer keep it, so later versions can't use it either.
   * Outlook 2010 changes it for 41 elements, but that still has no effect, and Microsoft 365's records are the same as Outlook 2024's.
   * The first means "the wizard may offer this element" ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
5. **Bit `0x1` of the rule-set mask** that Outlook 2003 added ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
   * Outlook 2003 and 2007 never use it, and the Out of Office rules don't explain it ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).
   * Only `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have it, and nothing creates them.
   * Outlook 2010 removes the mask, `0x014D` and `0x014E` altogether, and Outlook 2013–2024 and Microsoft 365 don't have them either.
   * So the only versions that have the bit never use it.
