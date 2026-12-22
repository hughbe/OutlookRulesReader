# Outlook Rules: Decompilation Notes

This is the companion to the [Outlook Rules Wizard (.rwz) File Format](Rules.md) specification and the documents on Outlook's behaviour that go with it ([Running rules](Running.md), [Exchange server rules](ServerRules.md), [Outlook's copy of the rules](Storage.md), [The Rules Wizard](RulesWizard.md) and [Importing from Outlook Express](Import.md)). Those documents describe the format and how each version of Outlook behaves. This document keeps the evidence for those statements that comes from Outlook's own code: which binaries were studied, the addresses of the functions, data tables and vtables involved, and how each finding was reached, so that the work can be checked and continued.

[§2](#2-notes-by-topic) follows the specification's order: each subsection starts with a link to the section it supports. [§3](#3-outlook-97-ruleswizdll)–[§15](#15-microsoft-365) hold the findings for each version of Outlook, as they were traced. The [open questions](#appendix-open-questions) at the end record what is still unknown and what was searched.

## Contents

* [1. Sources and method](#1-sources-and-method)
  * [1.1 Binaries](#11-binaries)
  * [1.2 Addresses](#12-addresses)
  * [1.3 Markers](#13-markers)
* [2. Notes by topic](#2-notes-by-topic)
  * [2.1 Archive and object tags](#21-archive-and-object-tags)
  * [2.2 Format detection](#22-format-detection)
  * [2.3 Version tables and version-dependent fields](#23-version-tables-and-version-dependent-fields)
  * [2.4 RulesHeader](#24-rulesheader)
  * [2.5 RuleHeader](#25-ruleheader)
  * [2.6 Rule flags and Outlook's own rules](#26-rule-flags-and-outlooks-own-rules)
  * [2.7 Elements](#27-elements)
  * [2.8 RulesFooter](#28-rulesfooter)
  * [2.9 Parameters](#29-parameters)
  * [2.10 Versions and compatibility](#210-versions-and-compatibility)
  * [2.11 How Outlook uses rules](#211-how-outlook-uses-rules)
* [3. Outlook 97 (RULESWIZ.DLL)](#3-outlook-97-ruleswizdll)
  * [3.1 Element definitions](#31-element-definitions)
  * [3.2 Parameter classes](#32-parameter-classes)
  * [3.3 Server rules](#33-server-rules)
  * [3.4 The rule evaluator](#34-the-rule-evaluator)
  * [3.5 Saving and exporting](#35-saving-and-exporting)
  * [3.6 Checked by running it](#36-checked-by-running-it)
  * [3.7 Outlook 97's side of the extension](#37-outlook-97s-side-of-the-extension)
* [4. Outlook 98](#4-outlook-98)
  * [4.1 Server forms of elements](#41-server-forms-of-elements)
  * [4.2 Exchange server rules](#42-exchange-server-rules)
  * [4.3 Client and server rules conflict](#43-client-and-server-rules-conflict)
  * [4.4 Running client rules](#44-running-client-rules)
  * [4.5 Checked by running it](#45-checked-by-running-it)
  * [4.6 Running rules and the Exchange server](#46-running-rules-and-the-exchange-server)
  * [4.7 Making rules, files, conversion and failures](#47-making-rules-files-conversion-and-failures)
  * [4.8 The junk filter, the assistants and size bounds](#48-the-junk-filter-the-assistants-and-size-bounds)
* [5. Outlook 2000](#5-outlook-2000)
  * [5.1 The English build](#51-the-english-build)
  * [5.2 Checked by running it](#52-checked-by-running-it)
  * [5.3 Running rules and the Exchange server](#53-running-rules-and-the-exchange-server)
* [6. Outlook 2002](#6-outlook-2002)
  * [6.1 Format](#61-format)
  * [6.2 Definitions and parameters](#62-definitions-and-parameters)
  * [6.3 Exchange server rules](#63-exchange-server-rules)
  * [6.4 Running client rules](#64-running-client-rules)
  * [6.5 Rules Wizard UI](#65-rules-wizard-ui)
  * [6.6 Outlook Express rule import](#66-outlook-express-rule-import)
  * [6.7 Running its load and save functions](#67-running-its-load-and-save-functions)
  * [6.8 Where the rules are kept](#68-where-the-rules-are-kept)
  * [6.9 Evidence for each element](#69-evidence-for-each-element)
* [7. Outlook 2003](#7-outlook-2003)
  * [7.1 Format](#71-format)
  * [7.2 Definitions and parameters](#72-definitions-and-parameters)
  * [7.3 Exchange server rules](#73-exchange-server-rules)
  * [7.4 Running client rules](#74-running-client-rules)
  * [7.5 Import](#75-import)
  * [7.6 Rules and Alerts dialogs](#76-rules-and-alerts-dialogs)
  * [7.7 The rules message and Cached Exchange Mode](#77-the-rules-message-and-cached-exchange-mode)
  * [7.8 Evaluating conditions on the client](#78-evaluating-conditions-on-the-client)
  * [7.9 Out of Office rules](#79-out-of-office-rules)
  * [7.10 Running its load and save functions](#710-running-its-load-and-save-functions)
  * [7.11 Evidence for each element](#711-evidence-for-each-element)
* [8. Outlook 2007](#8-outlook-2007)
  * [8.1 Format](#81-format)
  * [8.2 The "Clear categories on mail" rule](#82-the-clear-categories-on-mail-rule)
  * [8.3 Definitions and parameters](#83-definitions-and-parameters)
  * [8.4 Exchange server rules](#84-exchange-server-rules)
  * [8.5 Running client rules](#85-running-client-rules)
  * [8.6 Import](#86-import)
  * [8.7 Rules and Alerts dialogs](#87-rules-and-alerts-dialogs)
  * [8.8 Unchanged from Outlook 2003](#88-unchanged-from-outlook-2003)
  * [8.9 Running its load and save functions](#89-running-its-load-and-save-functions)
  * [8.10 Evidence for each element](#810-evidence-for-each-element)
* [9. Outlook 2010](#9-outlook-2010)
  * [9.1 Format](#91-format)
  * [9.2 Definitions and parameters](#92-definitions-and-parameters)
  * [9.3 Exchange server rules](#93-exchange-server-rules)
  * [9.4 Running client rules](#94-running-client-rules)
  * [9.5 Import](#95-import)
  * [9.6 Rules and Alerts dialogs](#96-rules-and-alerts-dialogs)
  * [9.7 Unchanged from Outlook 2007](#97-unchanged-from-outlook-2007)
  * [9.8 Running its load and save functions](#98-running-its-load-and-save-functions)
  * [9.9 Evidence for each element](#99-evidence-for-each-element)
* [10. Outlook 2013](#10-outlook-2013)
  * [10.1 Format](#101-format)
  * [10.2 Definitions and parameters](#102-definitions-and-parameters)
  * [10.3 Exchange server rules](#103-exchange-server-rules)
  * [10.4 Running client rules](#104-running-client-rules)
  * [10.5 Import](#105-import)
  * [10.6 Rules and Alerts dialogs](#106-rules-and-alerts-dialogs)
  * [10.7 Unchanged from Outlook 2010](#107-unchanged-from-outlook-2010)
* [11. Outlook 2016](#11-outlook-2016)
  * [11.1 Format](#111-format)
  * [11.2 Definitions and parameters](#112-definitions-and-parameters)
  * [11.3 Exchange server rules](#113-exchange-server-rules)
  * [11.4 Running client rules](#114-running-client-rules)
  * [11.5 Import](#115-import)
  * [11.6 Rules and Alerts dialogs](#116-rules-and-alerts-dialogs)
  * [11.7 The 2021 update](#117-the-2021-update)
  * [11.8 Unchanged from Outlook 2013](#118-unchanged-from-outlook-2013)
* [12. Outlook 2019](#12-outlook-2019)
  * [12.1 Format](#121-format)
  * [12.2 The ClientRules message](#122-the-clientrules-message)
  * [12.3 Definitions and parameters](#123-definitions-and-parameters)
  * [12.4 Exchange server rules](#124-exchange-server-rules)
  * [12.5 Running client rules](#125-running-client-rules)
  * [12.6 Import](#126-import)
  * [12.7 Rules and Alerts dialogs](#127-rules-and-alerts-dialogs)
  * [12.8 Unchanged from Outlook 2016](#128-unchanged-from-outlook-2016)
* [13. Outlook 2021](#13-outlook-2021)
  * [13.1 Format](#131-format)
  * [13.2 The ClientRules message](#132-the-clientrules-message)
  * [13.3 Definitions and parameters](#133-definitions-and-parameters)
  * [13.4 Exchange server rules](#134-exchange-server-rules)
  * [13.5 Running client rules](#135-running-client-rules)
  * [13.6 Import](#136-import)
  * [13.7 Rules and Alerts dialogs](#137-rules-and-alerts-dialogs)
  * [13.8 Unchanged from Outlook 2019](#138-unchanged-from-outlook-2019)
* [14. Outlook 2024](#14-outlook-2024)
  * [14.1 Format](#141-format)
  * [14.2 The ClientRules message](#142-the-clientrules-message)
  * [14.3 Definitions and parameters](#143-definitions-and-parameters)
  * [14.4 Exchange server rules](#144-exchange-server-rules)
  * [14.5 Running client rules](#145-running-client-rules)
  * [14.6 Import](#146-import)
  * [14.7 Rules and Alerts dialogs](#147-rules-and-alerts-dialogs)
  * [14.8 Unchanged from Outlook 2021](#148-unchanged-from-outlook-2021)
* [15. Microsoft 365](#15-microsoft-365)
  * [15.1 Format](#151-format)
  * [15.2 The ClientRules message](#152-the-clientrules-message)
  * [15.3 Definitions and parameters](#153-definitions-and-parameters)
  * [15.4 Exchange server rules](#154-exchange-server-rules)
  * [15.5 Running client rules](#155-running-client-rules)
  * [15.6 Import](#156-import)
  * [15.7 Rules and Alerts dialogs](#157-rules-and-alerts-dialogs)
  * [15.8 Not traced](#158-not-traced)
* [16. Exchange's assistants (EMSUIX32.DLL)](#16-exchanges-assistants-emsuix32dll)
  * [16.1 Dialogs and the rule list](#161-dialogs-and-the-rule-list)
  * [16.2 Rule properties and saving](#162-rule-properties-and-saving)
  * [16.3 Conditions](#163-conditions)
  * [16.4 Advanced conditions](#164-advanced-conditions)
  * [16.5 Actions](#165-actions)
  * [16.6 Deferred actions](#166-deferred-actions)
  * [16.7 Outlook 97 converting these rules](#167-outlook-97-converting-these-rules)
  * [16.8 On the server](#168-on-the-server)
  * [16.9 The assistants' windows in Outlook 97](#169-the-assistants-windows-in-outlook-97)
* [17. Outlook 97's Delegate Access extension (DLGSETP.DLL)](#17-outlook-97s-delegate-access-extension-dlgsetpdll)
* [Appendix. Open questions](#appendix-open-questions)

## 1. Sources and method

### 1.1 Binaries

| Version | Binaries studied | Findings |
|---|---|---|
| Outlook 97 | The Rules Wizard add-in, `docs/Internals/RULESWIZ.DLL`, disassembled. This shows how Outlook 97 writes and uses each field. From the Outlook 97 CD: `OUTLLIB.DLL` 8.01, `OUTLOOK.EXE`, `MSO97.DLL`, the type library `msoutl8.olb`, `outlook.srg`, the extension configuration files in `Addins`, Exchange's client extension `EMSUIX32.DLL` 5.0.1457.3 (its Windows 95 and Windows NT builds), Outlook's Delegate Access extension `DLGSETP.DLL` 8.0, and the Exchange client's `EXCHNG32.EXE`. | [§3](#3-outlook-97-ruleswizdll), [§17](#17-outlook-97s-delegate-access-extension-dlgsetpdll) |
| Outlook 98 | `OUTLLIB.DLL` from the Outlook 98 CD. | [§4](#4-outlook-98) |
| Outlook 2000 | `OUTLLIB.DLL` and its Turkish resource DLL `1055/OUTLLIBR.DLL` from an Outlook 2000 CD. The English CD's Outlook 2000 (`OUTLLIB.DLL` 9.0.0.2711) was run. | [§5](#5-outlook-2000) |
| Outlook 2002 | `OUTLLIB.DLL` and `IMPMAIL.DLL` from an English Outlook 2002 CD. | [§6](#6-outlook-2002) |
| Outlook 2003 | `OUTLLIB.DLL` and `OUTLLIBR.DLL` from an English Office 2003 DVD. | [§7](#7-outlook-2003) |
| Outlook 2007 | `OUTLOOK.EXE`, which now holds the rules code, and `OUTLLIBR.DLL` from an English Office 2007 Ultimate DVD. | [§8](#8-outlook-2007) |
| Outlook 2010 | The 32-bit `OUTLOOK.EXE` 14.0.4760.1000, `OUTLLIBR.DLL` and `IMPMAIL.DLL` from an English Office 2010 Professional Plus SP2 ISO. | [§9](#9-outlook-2010) |
| Outlook 2013 | The 32-bit `OUTLOOK.EXE` 15.0.4420.1017, `OLMAPI32.DLL` and `OUTLLIBR.DLL` from an English Office 2013 Professional Plus ISO, with the update build 15.0.4517.1509 compared against it. | [§10](#10-outlook-2013) |
| Outlook 2016 | The 64-bit `OUTLOOK.EXE` 16.0.4266.1001, `OLMAPI32.DLL` and `OUTLLIBR.DLL` from a repacked Office 2016 Professional Plus ISO (all signed by Microsoft), with the update build 16.0.5149.1000 compared against it. | [§11](#11-outlook-2016) |
| Outlook 2019 | The 64-bit `OUTLOOK.EXE` 16.0.12026.20320, `OLMAPI32.DLL`, `OUTLLIBR.DLL`, `MAPIR.DLL` and `Mso20Win32Client.dll`, rebuilt from the Click-to-Run streams of a repacked Office 2019 ISO (all signed by Microsoft). | [§12](#12-outlook-2019) |
| Outlook 2021 | The 64-bit `OUTLOOK.EXE` and `OLMAPI32.DLL` 16.0.14334.21048, `OUTLLIBR.DLL`, `MAPIR.DLL` and `Mso20Win32Client.dll`, rebuilt from byte ranges fetched from Microsoft's Click-to-Run CDN (Office LTSC 2021; all signed by Microsoft). | [§13](#13-outlook-2021) |
| Outlook 2024 | The 64-bit `OUTLOOK.EXE`, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.17932.21140 and `MAPIR.DLL`, rebuilt from byte ranges fetched from Microsoft's Click-to-Run CDN (Office LTSC 2024; all signed by Microsoft). | [§14](#14-outlook-2024) |
| Microsoft 365 | The 64-bit `OUTLOOK.EXE` 16.0.20625.20142, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.20625.20102 and `MAPIR.DLL` 16.0.20625.20044, rebuilt from blocks fetched from Microsoft's Click-to-Run CDN (Current Channel, November 2026; all signed by Microsoft). | [§15](#15-microsoft-365) |

Each version's section says where its files came from and how they were extracted. An earlier analysis's element names and client-only flags are in [Rules §7.8](Rules.md#78-element-names-and-server-support). Notes from a disassembly of a modern 64-bit Outlook build were kept in `docs/Internals/RWZ Decompilation Notes.docx`. The file has since been removed; it is still in the repository's history, last in commit `0adf141`.

### 1.2 Addresses

Addresses are virtual addresses in the binary named, at its preferred image base, so they can be looked up directly in a disassembler.

* Outlook 2003's `OUTLLIB.DLL` is based at `0x30040000`, and Outlook 2007's and 2010's `OUTLOOK.EXE` at `0x30000000`.
* Outlook 2013's `OUTLOOK.EXE` is based at `0x400000`, so none of its addresses can be compared with earlier ones. Its functions were matched to Outlook 2010's by their constants, strings and imports, by the ULS trace tags they pass to Office's logging, and by comparing the instructions reachable through all their branches ([§10](#10-outlook-2013)).
* Outlook 2016's `OUTLOOK.EXE` is a 64-bit image based at `0x140000000`; its functions were matched to Outlook 2013's by the same trace tags and by their constants, and its switches by sending every ID through both versions ([§11](#11-outlook-2016)).
* Outlook 2019's is also based at `0x140000000`, but none of its addresses match Outlook 2016's; it was matched to Outlook 2016 in the same way ([§12](#12-outlook-2019)).
* Outlook 2021's is based there too, and was matched to Outlook 2019's in the same way ([§13](#13-outlook-2021)); so was Outlook 2024's, to Outlook 2021's ([§14](#14-outlook-2024)), and Microsoft 365's, to Outlook 2024's ([§15](#15-microsoft-365)).

Offsets such as `+0x64` are offsets into an object in memory, and vtable slots are given as offsets too (`+0x18`). The *kind* of a parameter is the number an element's definition uses to pick its parameter class. Kinds are internal: they are never written to the file.

### 1.3 Markers

Each note is marked with the version whose code it was read from. Every binary listed in [§1.1](#11-binaries) was disassembled.

| Marker | Version | Findings |
|---|---|---|
| **[O97]** | Outlook 97's Rules Wizard (`docs/Internals/RULESWIZ.DLL`). This shows how Outlook 97 writes and uses the field; later versions are assumed to keep the meaning wherever the samples agree. | [§3](#3-outlook-97-ruleswizdll) |
| **[O98]** | Outlook 98 | [§4](#4-outlook-98) |
| **[O2000]** | Outlook 2000 | [§5](#5-outlook-2000) |
| **[O2002]** | Outlook 2002 | [§6](#6-outlook-2002), and [§6.6](#66-outlook-express-rule-import) for the import |
| **[O2003]** | Outlook 2003 | [§7](#7-outlook-2003) |
| **[O2007]** | Outlook 2007 | [§8](#8-outlook-2007) |
| **[O2010]** | Outlook 2010 | [§9](#9-outlook-2010) |
| **[O2013]** | Outlook 2013, with the update build 15.0.4517.1509 compared against it | [§10](#10-outlook-2013) |
| **[O2016]** | Outlook 2016, with the update build 16.0.5149.1000 compared against it | [§11](#11-outlook-2016) |
| **[O2019]** | Outlook 2019 | [§12](#12-outlook-2019) |
| **[O2021]** | Outlook 2021 | [§13](#13-outlook-2021) |
| **[O2024]** | Outlook 2024 | [§14](#14-outlook-2024) |
| **[O365]** | Microsoft 365, Current Channel (November 2026) | [§15](#15-microsoft-365) |

A marker can name a range of versions, such as **[O2002–2016]**: the statement was checked in the code of every version studied in that range (97, 98, 2000, 2002, 2003, 2007, 2010, 2013, 2016, 2019, 2021 and 2024), and the behaviour is the same in all of them. Where a note says a later version was **not traced**, that version reads and writes the same bytes but the behaviour described was not looked for in its code.

Outlook 2003's code was checked against every structure in the specification ([§7](#7-outlook-2003)), Outlook 2007's against the ones [§8](#8-outlook-2007) lists, Outlook 2010's against the ones [§9](#9-outlook-2010) lists, Outlook 2013's against the ones [§10](#10-outlook-2013) lists, Outlook 2016's against the ones [§11](#11-outlook-2016) lists, Outlook 2019's against the ones [§12](#12-outlook-2019) lists, Outlook 2021's against the ones [§13](#13-outlook-2021) lists, and Outlook 2024's against the ones [§14](#14-outlook-2024) lists.

In §2, a range that runs to 2021 or 2024 gives the addresses up to Outlook 2019; the later counterparts are in [§13](#13-outlook-2021) and [§14](#14-outlook-2024), whose last tables map the main functions from one version to the next. Microsoft 365 was compared only with Outlook 2024, and only for what [§15](#15-microsoft-365) lists, so no range in §2 runs to it. [§15](#15-microsoft-365)'s last table maps its main functions, and [§15.8](#158-not-traced) lists what wasn't checked.

---

## 2. Notes by topic

### 2.1 Archive and object tags

Supports [Rules §1.3](Rules.md#13-the-format-at-a-glance) and [Rules §2.5](Rules.md#25-object-tag).

* **[O97]** Outlook 97's `RULESWIZ.DLL` statically links MFC and contains the class names `CObject`, `CArchive`, `CRule`, `CRuleComponent` and `CRuleElement` ([§3](#3-outlook-97-ruleswizdll)).
  * Rule elements are `CObject`s of class `CRuleElement` (runtime-class schema 0), written with `CArchive::WriteObject`, which is why each has an object tag.
  * A rule (`CRule`) writes its name, Enabled, RunError and ServerRule, then its element list, a `CObList`, with `CObList::Serialize` (so NumberOfElements is an MFC count). `CRule` isn't written as an object, so it has no tag.
  * `CRuleElement::Serialize` writes the element ID and a has-parameter flag, and then calls the parameter object's own `Serialize`.
  * Counts use `CArchive::WriteCount`, strings `CString`'s length encoding, and dates `operator<<(CArchive&, COleDateTime)`.
* **[O97]** Parameter objects all derive from one base class, whose `Serialize` writes the Reserved field ([§2.9](#29-parameters)). Each element's definition says which parameter class to create, so the class is never written. Most string parameters (words, categories, paths, messages) share a single "Reserved + CString" class.
* **[O98–2024]** Outlook 98 and later no longer use MFC's `CArchive`, but their own archive classes write the same bytes ([Rules §2.5](Rules.md#25-object-tag), [§4](#4-outlook-98)).

**[O2000]** Outlook 2000 no longer uses MFC's `CArchive`, but its own archive class writes the same bytes. Its writer emits the class descriptor once per archive (a flag on the archive object) and `0x8001` after that. Its reader is looser than MFC's: after `0xFFFF` it reads Schema, NameLength and the name into a 456-byte buffer without checking the name, and it treats **any** other tag as a reference to `CRuleElement`.

* **[O2002–2013]** Outlook 2002–2013 read tags the same way. When they write a rule whose element list has an empty slot, they write the null tag `0x0000` with nothing after it, which their own reader would then misread. No sample contains one.
* **[O2007]** Outlook 2007 (`0x307E5ADA`) reads the class name into a 260-byte buffer, still without checking it, and writes the null tag at `0x3070D3A8`.
* **[O2010–2013]** Outlook 2010 and 2013 read and write tags in their element lists (Outlook 2010: `0x3015EA55`; Outlook 2013: `0xEEF119`), writing `0xFFFF`, the schema and the class name for the first element and the class tag `0x8001` for the others (`0x3015EBE3`). For an empty slot they write the null tag `0x0000` (Outlook 2010: `0x303D2432`; Outlook 2013: `0xEEF304`), and Outlook 2010's reader (`0x3015EAD9`) has no case for that tag.
* **[O2016]** Outlook 2016's element list (`0x1410191E8`) writes the tags in the same way: `0xFFFF` and the class name for the first element (`0x1410192AD`), `0x8001` for the others (`0x1410193B5`), and the null tag for an empty slot (`0x1410192C1`).

### 2.2 Format detection

Supports [Rules §3.2](Rules.md#32-identifying-the-format) and [Rules §3.5](Rules.md#35-version-0-streams-g0s).

* **[O2002]** Outlook 2002 tests differently: a first u32 with any of its top four bits set (`0x10000000` or more) is G0, which it reads as version 970102. Any stamp above 1000000 is read with the Outlook 2002 layout, and rules whose own stamp is newer are kept unparsed ([Rules §5.1](Rules.md#51-ruleheader)).
* **[O2003]** Outlook 2003 does the same with 1100000 in place of 1000000: any stamp above 1100000 is read with the Outlook 2003 layout and kept as 1100000.
* **[O2007]** Outlook 2007 does the same with 1200000.
* **[O2010–2024]** Outlook 2010–2024 do the same with `0x140000` (Outlook 2010: `0x302E66CD`; Outlook 2013: `0xEF10EF`; Outlook 2016: `0x141017FE8`; Outlook 2019: `0x141573DD4`): a G0 stream is read as 970102, and any stamp above `0x140000` is read with the Outlook 2010 layout, which is the Outlook 2002 layout ([§9.1](#91-format), [§10.1](#101-format), [§11.1](#111-format), [§12.1](#121-format)). So Outlook 2013–2019 read a stream stamped `0x150000` with that layout too.

**G0s** has two samples (`Versions/Outlook2003/*`). The layout is G1 with VersionStamp = 0 and without the rule's Flags. The missing field follows from its version stamp: rule Flags are only read and written when the version is 970812 or later, and 0 is below that **[O98–2016]**.

**[O2003]** Outlook 2003's Export Rules writes it.

* Its default file type, "Rules Wizard rules", uses the stamp at WriterVersion's index in its version table ([Rules §4](Rules.md#4-rulesheader)).
* When WriterVersion holds a stamp the table doesn't have, such as Outlook 2010's `0x140000`, the index is the table's length, 7, and the entry there is the table's terminating `0`.
* Outlook then writes the whole file at version 0: no WriterVersion or ExtraData, no rule VersionStamp, Flags, ServerRuleId or DataSize, no folder SecondaryStore or DocumentProperty MatchIfMissing ([Rules §3.4](Rules.md#34-version-dependent-fields)), ANSI strings, and the footer, which its writer always adds.
* Neither G0s sample has a folder or document property to confirm the last two.

The rest of the G0s header fits too: Outlook 2003 writes both server settings as `0` and keeps ClearCategoriesRuleCreated as it found it, here `1`, which Outlook 2007 had set and Outlook 2010 kept ([Rules §4](Rules.md#4-rulesheader)). Outlook 2003 imports such a file at version 0, reading the same fields, but stops before the footer, which its loader only reads from version 960723 on ([Rules §6](Rules.md#6-rulesfooter)).

### 2.3 Version tables and version-dependent fields

Supports [Rules §3.3](Rules.md#33-version-stamps) and [Rules §3.4](Rules.md#34-version-dependent-fields).

v15 (Outlook 2013). Known to Outlook; never observed in a file.

* **[O2010]** Outlook 2010's table already has it.
* **[O2013]** Outlook 2013's table has it too, but nothing in Outlook 2013 writes it: Outlook 2013 still writes `0x140000`, keeps a rule stamped `0x150000` unparsed, and reads a stream stamped `0x150000` with the Outlook 2002 layout ([§10.1](#101-format)).
* **[O2016]** Outlook 2016's table (`0x1417E0860`) is the same, and Outlook 2016 handles `0x150000` as Outlook 2013 does; no code in RTM or the 2021 update uses the value ([§11.1](#111-format)).
* **[O2019]** So is Outlook 2019's (`0x141E9A4C0`), and no code in it uses the value either ([§12.1](#121-format)).
* **[O2021]** So is Outlook 2021's (`0x141F33CA0`) ([§13.1](#131-format)).
* **[O2024]** So is Outlook 2024's (`0x142016258`) ([§14.1](#141-format)).

Indices 0–7 match the order of a table found in a disassembly of a modern 64-bit Outlook build (the notes described in [§1](#1-sources-and-method)).

* Outlook 2002 has the same table up to index 5, then 1300000 at index 6 (a v13 that never shipped) **[O2002]**.
* Outlook 2003's table is the same as Outlook 2002's, ending with a `0` at index 7 **[O2003]**.
* Outlook 2007's table already has `0x140000` at index 6, as later versions do, so it knows Outlook 2010's stamp before Outlook 2010 existed **[O2007]**.
* Outlook 2010's table (`0x302219C4`) has all eight stamps, with `0x150000` at index 7, and ends with a `0` at index 8 **[O2010]**.
* Outlook 2013's table (`0x8AFA78`) is the same **[O2013]**, and so is Outlook 2016's (`0x1417E0860`) **[O2016]**.

The index is used by RulesHeader.WriterVersion ([Rules §4](Rules.md#4-rulesheader)) and the rule header's VersionStamp ([Rules §5.1](Rules.md#51-ruleheader)).

Unsigned (G0) streams count as version 970102. Every later version reads and writes the same fields under the same checks **[O97–2024]**:

* Outlook 2002 at `0x34AB9A4F`–`0x34AB9B28` (footer), `0x34AAA497` (document properties), `0x34AA9896` (folder) and `0x34AB88BC` (rule Flags);
* Outlook 2003 at `0x306194E5`–`0x306195BE` (footer);
* Outlook 2007 at `0x3078B94C`–`0x3078BA39` (footer), `0x304E106F` (document properties), `0x307E5F6B` (folder) and `0x309ACF12` (rule Flags);
* Outlook 2010 at `0x302E68BF`–`0x302E6963` (footer), `0x309EE5EE` (document properties), `0x309ECBAF` (folder) and `0x3015E6F3` (rule Flags);
* Outlook 2013 at `0xEF13DF`–`0xEF1511` (footer), `0xEE3963` (document properties), `0xEFD324` (folder) and `0xEF092C` (rule Flags);
* Outlook 2016 at `0x14101842F`–`0x1410185BD` (footer), `0x141006EBA` (document properties), `0x14102A632` (folder) and `0x141019B16` (rule Flags);
* Outlook 2019 at `0x14157411E`–`0x14157423F` (footer), `0x141562E13` (document properties), `0x14158ACAB` (folder) and `0x141575D9C` (rule Flags).

G0s streams are version 0, so they have none of these fields except the footer, which Outlook 2003 always writes but reads only from 960723.

### 2.4 RulesHeader

Supports [Rules §4](Rules.md#4-rulesheader).

**[O2000–2024]** Outlook 2000 and later read and write these fields in the same order (Outlook 2010: load `0x302E66CD`, save `0x3015E14E`; Outlook 2013: load `0xEF10EF`, save `0xEF1986`; Outlook 2016: load `0x141017FE8`, save `0x141018C20`; Outlook 2019: load `0x141573DD4`, save `0x141574EF8`).

New profiles: Outlook 2013's constructor is `0x570EE1`. The other versions' constructors are given in their sections: Outlook 2002 `0x3463EA33` ([§6.1](#61-format)), Outlook 2003 `0x300C3BF4` ([§7.1](#71-format)), Outlook 2007 `0x309BAFBC` ([§8.1](#81-format)) and Outlook 2010 `0x3015BB87` ([§9.1](#91-format)).

* **PromptToConvertInboxAssistantRules.** **[O97]** The "Prompt to convert Inbox Assistant rules" option: `1` = ask whether to convert the old Exchange Inbox Assistant rules found on the server. Cleared by "Do not prompt me again". Always `1` observed.
  * **[O98]** Outlook 98 has the same option and prompt ([§4.2](#42-exchange-server-rules)).
  * **[O2000]** Outlook 2000's Options dialog (2322) no longer has the option, but the prompt (dialog 2323) is unchanged, so "Do not prompt me again" still clears it.
  * **[O2002–2016]** Only kept: Outlook 2002 and later load, save and copy it unchanged (Outlook 2016: `+0x38` and `+0x3C`, copied at `0x14101775E`–`0x141017767`). No such option was found in Outlook 2003's, 2007's, 2010's, 2013's or 2016's resources.
  * **[O2019]** Outlook 2019 keeps both fields as bytes (`+0x38` and `+0x39`): it loads any non-zero value as `1` (`0x14157401A`, `0x141574047`) and writes back `0` or `1` (`0x1415751B3`, `0x1415751EB`). New profiles still get `1` for both (`0x140343A6B`). So a stream that holds another value comes back from Outlook 2019 with `1` ([§12.1](#121-format)).
  * **[O2021]** Outlook 2021 does the same (its loader and saver have the same code, [§13.1](#131-format)).
  * **[O2024]** So does Outlook 2024 (loader `0x140B2C6F0`, at `0x140B2CAD4` and `0x140B2CB29`; new profiles `0x140487C80`; [§14.1](#141-format)).
* **ConvertInboxAssistantRules.** **[O97]** The last answer to that prompt: `1` = Yes (convert), `0` = No. Always `1` observed, but `0` is valid. Readers MUST accept both.
  * **[O98]** **[O2000]** Outlook 98 and 2000 still show the prompt (dialog 2323, with Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead").
  * **[O2002–2016]** Only kept, as PromptToConvertInboxAssistantRules.
  * **[O2019]** Kept as `0` or `1`, as PromptToConvertInboxAssistantRules.
  * **[O2021]** The same in Outlook 2021.
  * **[O2024]** And in Outlook 2024.

**Unknown1–3.**

* **[O97–2000]** Outlook 97–2000 load and save Unknown1–3 and ClearCategoriesRuleCreated unchanged; nothing else reads or writes them, and new profiles start with 0.
* **[O2002–2024]** Outlook 2002–2024 discard Unknown1 when loading and always write `0` (Outlook 2016: `0x141018197`, `0x141018CE9`; Outlook 2019: `0x141573DD4`, `0x141574EF8`). They still load and save Unknown2 and Unknown3 unchanged.
* **[O2007–2010]** Outlook 2007 and 2010 keep Unknown2 and Unknown3 at `+0x2C` and `+0x30` of the rules object.
  * Besides the loader and saver, only two routines use them: the constructor for new profiles, which sets them to `0` (Outlook 2007: `0x309BAFBC`; Outlook 2010's constructor `0x3015BB87` doesn't set them, but its allocator `0x30009ADF` fills the object with zeros), and the routine that copies the rules object, which copies them (Outlook 2007: `0x304E7AF6`; Outlook 2010: `0x30A04CD2`).
  * So both versions only preserve them.
  * **[Inferred]** The search looked for code that reads or writes those offsets near the other header fields (`+0x20`, `+0x24`, `+0x28`, `+0x4C`), so a use in an unrelated routine could still be missed.
* **[O2013]** Outlook 2013 keeps Unknown2 and Unknown3 at the same offsets (loader `0xEF1235`; the copy routine `0xEF1D89` has the same instructions as Outlook 2010's). A search of its rules code for code that touches `+0x2C`, `+0x30` or `+0x38` together with the stamp and WriterVersion (`+0x48`, `+0x4C`) found only the loader, saver and copy routine, apart from constructors that zero other objects (for example `0xED565B`, `0xF00111`). So Outlook 2013 also only preserves them.
  * **[O2016]** Outlook 2016 keeps Unknown2 and Unknown3 at `+0x40` and `+0x44` (loader `0x1410181CB`, `0x1410181FF`; saver `0x141018D1E`, `0x141018D55`; copied as one 8-byte value at `0x141017743`). Its constructor doesn't set them, but both allocators zero the object (`0x14001C4A8`), so a new profile has `0`. A search of the rules code for other code that uses `+0x40`, `+0x44` or `+0x4C` of an object together with WriterVersion (`+0x6C`) found only the saver and the copy routine (the loader reads into these fields by address). So Outlook 2016 also only preserves them.
  * **[O2019]** Outlook 2019 keeps them at `+0x3C` and `+0x40` and copies them as one 8-byte value ([§12.1](#121-format)); a new profile still has `0`. The search described in [§14.8](#148-unchanged-from-outlook-2021) finds only the loader (`0x141573DD4`), the saver (`0x141574EF8`), the copy routine (`0x141573618`) and the constructor (`0x140343A30`) using them as the rules object does. The one other match without a size conflict is layout code (`0x141789650`), as in Outlook 2021 and 2024.
  * **[O2021]** The same in Outlook 2021, where a search of the rules code found no other use ([§13.1](#131-format)).
  * **[O2024]** Outlook 2024's loader, saver and copy routine handle them in the same way, and the same search found no other use ([§14.8](#148-unchanged-from-outlook-2021)).
  * **[O365]** Neither did the search of Microsoft 365 ([§15.1](#151-format)).

**ClearCategoriesRuleCreated.** This field was called Unknown4 before Outlook 2007 explained it.

* **[O97–2003]** Outlook 97–2003 only preserve the field (new profiles get 0).
* **[O2007]** Bit `0x1` records that Outlook 2007 has created its "Clear categories on mail (recommended)" rule ([§8.2](#82-the-clear-categories-on-mail-rule)). Outlook 2010 and later keep a `1` they find.
* **[O2010]** Outlook 2010 runs the same code as Outlook 2007 (`0x3015D25F`): it creates the same rule, still with VersionStamp 1200000, and sets, keeps or clears the bit in the same cases. Every sample with `1` was written by Outlook 2007 (stamp 1200000), by Outlook 2010+ over rules that had been through Outlook 2007, or by Outlook 2003 exporting such rules (the G0s samples).
* **[O2013]** Outlook 2013 still loads and saves the field (`+0x20`, loaded at `0xEF1279`), but no longer makes the rule: the registry value `AcceptCategories` and the rule's name (string 30009) are gone, and the code after loading (`0x570F68`) no longer calls a routine like `0x3015D25F`. So it keeps a `1` it finds. In Outlook 2013's rules code the only writes to it are the new-profile constructor (`0`, `0x570F29`), the loader and the copy routines, so nothing in Outlook 2013 sets the bit.
* **[O2016]** Outlook 2016 still loads, saves and copies the field (`+0x34`: `0x141018227`, `0x141018D8C`, `0x141017758`), new profiles get `0` (`0x14019F097`), and it has no `AcceptCategories` value, so it doesn't make the rule either.

**Server settings.**

* **ServerRulesOutOfDate** **[O97]** is set by the Options dialog's OK (`0x1003B08E`) and when the window's update can't open the mailbox's rules table (`0x1003AC5C`), cleared after the update reaches the mailbox (`0x1003AB7B`), and read only when the Rules Wizard window starts up (`0x1003886E`), which then updates the server when updates are automatic. The command's other upload (`0x1000C508`) sets it when an upload fails and clears it otherwise. Both were run ([§3.6](#36-checked-by-running-it)).
* **ServerUpdateMode** **[O97]** **[O98]** **[O2000]** (Outlook 98's and 2000's Options dialogs still have the setting, with Update Now): `1` = Manually (only when the user clicks "Update Now"), `2` = Automatically. `0` = not set, as written by Outlook 2010+. In Outlook 97, switching from Manually to Automatically doesn't upload at once: OK in the Options dialog sets ServerRulesOutOfDate, so the window uploads when it next opens, or when OK saves a change. Update Now uploads at once. Outlook 98 and 2000 weren't run.
* **[O2002–2024]** Outlook 2002–2024 discard ServerRulesOutOfDate and ServerUpdateMode when loading and write `0` for both (Outlook 2016: read into a scratch value at `0x14101825E` and `0x141018292`, written as `0` at `0x141018DC3` and `0x141018DF8`; Outlook 2019: the same in `0x141573DD4` and `0x141574EF8`), which is why later writers have `(…, 0, 0)` below. No "Update server" option was found in Outlook 2003's, 2007's, 2010's, 2013's or 2016's resources.

**ExtraData.** **[O2002–2024]** Outlook 2002–2024 load these bytes and write them back unchanged, and nothing else reads them.

* **[O2002]** Outlook 2002's routine that copies the header (`0x34AB9F95`) leaves them out: its loader keeps them at `+0x4C`, which the copy routine never touches.
* **[O2003–2024]** From Outlook 2003 the copy routine copies them too (Outlook 2003: `0x3061A0D1`, ExtraData at `+0x58`, copied from `0x3061A160`; Outlook 2007: `0x304E7AF6`, copied from `0x304E7AC8`, continuing at `0x302857CC`; Outlook 2010: `0x30A04CD2`, copied at `0x30A04DC2`–`0x30A04E00`; Outlook 2013: `0xEF1D89`, copied at `0xEF1E77`–`0xEF1ECD`; Outlook 2016: `0x1410176B8`, ExtraData at `+0x78`, copied from `0x141017825`; Outlook 2019: `0x141573618`, ExtraData at `+0x80`, copied from `0x141573764`).
  * Outlook 2010–2016 write nothing of their own there: their savers write ExtraDataSize `0` when they hold no bytes (Outlook 2010: `0x3015E2AE`; Outlook 2013: `0xEF1B23`; Outlook 2016: `0x141018EB7`).

* **[O2019–2024]** Outlook 2019–2024 keep ExtraData as a pointer at `+0x80` to its size and bytes. Their savers write ExtraDataSize `0` when the pointer is null (Outlook 2019: `0x141575232`). A search looked for code that stores a pointer at `+0x80` of an object it also uses with WriterVersion (`+0x74`) as a 4-byte value. It found 11 functions in Outlook 2019, 17 in Outlook 2021 and 16 in Outlook 2024. These are the rules object's:
  * the loader (Outlook 2019: `0x1415740B5`; Outlook 2021: `0x14158EBC7`);
  * the copy routine (Outlook 2019: `0x14157379A`; Outlook 2021: `0x14158E310`; Outlook 2024: `0x14174652A`);
  * the new-profile constructor, which stores null (Outlook 2019: `0x140343A96`; Outlook 2021: `0x1402D1538`; Outlook 2024: `0x140487CA7`).

  Outlook 2024's loader stores the pointer through a register it doesn't use with WriterVersion (`0x140B2D084`), so the search doesn't list it. The other functions use `+0x38`, `+0x40`, `+0x48`, `+0x70` or `+0x88` with sizes the rules object doesn't have. One of Outlook 2024's (`0x141B1B388`) copies an object field by field, and that object's `+0x78` and `+0x90` are 8-byte values, which the rules object doesn't have either.
* **[O365]** Microsoft 365 is the same. The search found 18 functions. The rules object's are the copy routine (`0x1414927B4`) and the constructor (`0x140489DC7`); the loader (`0x14098467C`) isn't listed either. The field-by-field copy is `0x140EAA854`.

So no version from Outlook 2010 on writes ExtraData of its own. **[Inferred]** Room for later versions to add header data that older ones keep.

**Values by writer.** (0 or kept `1`, 0, 0). **[O2010]** Outlook 2010 sets `1` once it has made the Clear categories rule, as Outlook 2007 does. **[O2013]** Outlook 2013 no longer makes the rule, so it only keeps a `1` it finds ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)). **[O2016]** So does Outlook 2016.

### 2.5 RuleHeader

Supports [Rules §5.1](Rules.md#51-ruleheader) and [Rules §9.2](Rules.md#92-a-rules-own-version).

* **VersionStamp.**
  * **[O2002]** The rest of the rule uses this stamp: a rule with an older stamp keeps that version's layout (for example ANSI strings and no ServerRuleId or DataSize below 1000000). When reading, Outlook 2002 uses the rule's stamp as it is; when writing, it uses the older of the stream's version and the rule's (`0x34AB87A5`). Outlook raises a rule's version when the user accepts a prompt that the rule needs a newer one, and when it upgrades all the rules.
  * **[O2003–2024]** Outlook 2003–2024 use the rule's stamp for both reading and writing, except when exporting, which uses the target version (Outlook 2007: `0x309ACE81`; Outlook 2010: `0x3015EA19`; Outlook 2013: in the rule serializer `0xEF0770`; Outlook 2016: `0x141019868`, where mode bit `0x4` writes the target version; Outlook 2019: the rule list `0x141576340` gives each rule the target stamp while it writes it). They keep rules newer than their own version (1100000, 1200000, `0x140000`, and `0x140000` again for Outlook 2013–2019) unparsed.
  * **[O2003]** New rules start at 970812 (rule constructor, `0x30617E7D`) and are raised as Outlook 2002's are.
  * **[O2007]** New rules start at 1000000 instead (`0x309AC7DD`), and the rule Outlook 2007 creates itself gets 1200000 ([§8.2](#82-the-clear-categories-on-mail-rule)). A rule below 980413 whose word condition has more than one word is raised to 980413 (`0x304EBAE9`).
  * **[O2010]** New rules still start at 1000000 (rule constructor `0x3015D5F7`, which also sets the in-memory state to `9`: enabled). The Clear categories rule still gets 1200000, and a rule rebuilt from a server rule with a retention-policy action gets `0x140000` ([§9.3](#93-exchange-server-rules)).
  * **[O2013]** Outlook 2013's rule constructor (`0xEEFF33`) also starts new rules at 1000000 with state `9`, and a rule rebuilt with a retention-policy action still gets `0x140000` (`0xEE48FB`). It no longer makes the Clear categories rule ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)).
  * **[O2016]** Outlook 2016's rule constructor also starts new rules at 1000000 with state `9` (`0x1410160C9`), and a rule rebuilt with a retention-policy action still gets `0x140000` (`0x141007617`). It doesn't make the Clear categories rule either.
  * **[O2019]** Nor does Outlook 2019: new rules start at 1000000 with state `9` (`0x141571D91`, `0x141571DC6`), and a rebuilt retention-policy rule gets `0x140000` (`0x141563623`).
  * **[O2021]** Nor does Outlook 2021 (`0x14158C9F9`, `0x14157585C`).
  * **[O2024]** New rules in Outlook 2024 also start at state `9` (`0x14098B0BF`), and its rebuild routine is the same as Outlook 2021's (`0x140989794`).
* **Name.**
  * **[O97]** Outlook 97 writes `<rule name>` TAB `<template name>`, where the template is the wizard template the rule was made from, for example `Forward within 20 days\tBuild as I go`. Every Outlook 97 sample has the tab; samples from later versions sometimes do.
  * **[O98–2024]** Outlook 98 and later split the name at the first tab when loading and save only the part before it, so they drop the template name (Outlook 98: `0x6E454A6A`, which keeps the template name in memory at rule `+0x48`; Outlook 2003: `0x30618C1A`; Outlook 2007: `0x308B2E88`; Outlook 2010: `0x3015E65F`; Outlook 2013: `0xEF081A`; Outlook 2016: `wcschr` for the tab at `0x141019951`; Outlook 2019: at `0x141575C15`).
* **RunError.**
  * **[O97]** New rules get `0`; Outlook 97 copies and saves it but never reads it.
  * **[O98]** Read from the code: Outlook 98 runs the actions one by one (`0x6E408F3B`), and after each stores the action's result in RunError and sets Enabled to whether the action succeeded; the remaining actions still run, and a later success resets both fields. Run, a "move it to" rule whose folder had been deleted was listed in the Rules in Error window, and the next export had the rule with Enabled `0` and RunError `1`, in Personal Folders and on the Exchange server ([§4.6](#46-running-rules-and-the-exchange-server)). A reply whose template had been deleted sent nothing, showed nothing, and left Enabled `1` and RunError `0`. No run stored an HRESULT. Readers SHOULD treat any non-zero RunError as an error.
  * **[O2000]** When an action of a client rule fails, Outlook 2000 sets this field to `1`, turns the rule off (Enabled = `0`) and shows an error message naming the rule. A rule that runs without error gets `0`.
  * **[O2002]** Outlook 2002 does the same as Outlook 2000, but adds the rule to a "Rules in Error" window instead of showing a message, and doesn't turn a rule back on when it later runs without error.
  * **[O2002–2007]** Outlook 2002–2007 run the actions one by one and, after each, set RunError to whether that action failed (Outlook 2002: `0x34AA0749`; Outlook 2003: setter `0x30335DAB` called at `0x305FD240`; Outlook 2007: `0x30569244`). When an action fails they also turn the rule off and add it to the "Rules in Error" list. Because the field is set after every action, a later action that succeeds sets it back to `0`, though the rule stays off.
  * **[O2010–2024]** Outlook 2010–2024 do the same (Outlook 2010: `0x309E322E`; Outlook 2013: `0xEDEE04`; Outlook 2016: `0x140FFF1BA`; Outlook 2019: `0x14155B80E`–`0x14155B82E`, inline), through a rule method (Outlook 2013: `+0x50`, `0xEEFD12`; Outlook 2016: `+0x90`, `0x14101A8A8`), but no longer keep RunError as a separate word.
    * Like Enabled (bit `0x8`), it is a bit (`0x10`) of the rule's in-memory state (Outlook 2010 and 2013: `+0x64`; Outlook 2016: `+0x9C`).
    * Loading sets the bit for any non-zero value, and saving writes `1` or `0` (Outlook 2010: `0x3015E6AE`; Outlook 2013: in `0xEF0770`; Outlook 2016: `0x141019AD6`). So any other non-zero value, such as an error code, is written back as `1`.
* **ServerRule.** **[O97]** Outlook 97 serializes the rule and writes `PR_RULE_PROVIDER_DATA`, `PR_RULE_STATE` and the other server-rule properties through MAPI, then sets this to `1`. It is cleared again if saving fails or the server rules are reset. **[O98–2007]** Later versions read and write the field in the same place, and every version sets it through a one-line setter called only from the server-rules code. In every version the setter is called to:
  * set `1` once a rule's server copy has been written;
  * set `0` when that fails or the rule isn't uploaded;
  * reset every rule to `0` before the server rules are rebuilt.

  **[O98]** Setter `0x6E76D301` (rule `+0x6C`), called four times: the upload loop sets `1` after writing a row (`0x6E777097`) and `0` on failure (`0x6E77742B`).
  **[O2000]** Setter `0x3A5256A5` (rule `+0x6C`), called seven times, including the same upload pair (`0x3A5254E8` sets `1`, `0x3A87E7CD` sets `0`) and a loop that sets `0` (`0x3A8831CF`).

  * Two more calls set `1` (`0x3A87EB61`, `0x3A87ECE4`; the second also enables the rule). Both are in the routine that builds local rules from the rows of the server's rules table (`0x3A87E8C4`).
  * The second is on the branch that copies Flags from offset `0x18` of `PR_RULE_PROVIDER_DATA` (`0x3A87EC0E`–`0x3A87EC2B`, `cb` − `0x18` bytes into a 4-byte value, as in Outlook 2010 and 2013, [Rules §5.2](Rules.md#52-rule-flags)), turns the rule on when `PR_RULE_STATE` has `ST_ENABLED` (`0x3A87ECCD`), sets ServerRule, and then tests `ST_EXIT_LEVEL` (`0x3A87ECE9`) to add "stop processing more rules".
  * The first is on the other branch (chosen at `0x3A87EA6C`), which puts the data into a memory stream (`CreateStreamOnHGlobal`) and builds a new rule object from it (`0x3A52653E`) before setting ServerRule.
    * The stream holds the rule embedded at offset `0x10`: `cb` − `0x18` bytes from there are written into it (`0x3A87EAED`), it is rewound (`0x3A87EB0A`), and the new rule loads itself from it through rule method `+0x5C` at the version found at offset 0 (`0x3A87EB54`).
    * Before that, the version goes through the rules file's version check (`0x3A529056`, at `0x3A87EA99`), and a version it refuses skips the row (`0x3A87EF03`).
    * The branch is taken only when offset 0 isn't `1` and the routine's fifth argument is `0` (`0x3A87EA6C`).
    * Of its two callers, `0x3A8842E3`, which holds the conflict check (`0x3A884321`), passes `0` (`0x3A884424`); `0x3A87EF33` (called at `0x3A884643`) passes `1`, so it always takes the Flags branch.

  **[O2002]** Setter `0x34AB9555` (rule `+0x70`), called six times:
  * `0x34AC445C` sets every rule to `0`;
  * `0x34AC70F8` sets `1` once the rule's server actions are built;
  * `0x34AC72AC` sets `1` if saving the server rule (`0x34ABAFD0`) succeeded, else `0`;
  * `0x34AC7E96` sets `1` after the server row is written;
  * `0x34AC8045` sets `1` on a rule Outlook builds from a server rule it didn't create, naming it from `PR_RULE_NAME` (or a generated name, string `0x180088`) and enabling it if the server rule's `ST_ENABLED` bit is set;
  * `0x34AC830A` sets `0` on a rule the upload loop skips (stamp above 1000000, among other checks).

  **[O2003]** Rule `+0xA4`. The setter is shared with unrelated classes by identical-code folding (`0x301DEED1`).

  * It has the same six callers as Outlook 2002: `0x3062582D` (all `0`), `0x3062BC3C`, `0x3062BE3E` (save at `0x3061A780`), `0x30629D98`, `0x3062A9E8` (server rule Outlook didn't create) and `0x3062C094`.
  * Besides the serializer and copy routine, one other routine reads ServerRule (`0x30619E21`). When the junk-mail options (`0x305FA19B`) or Download options (`0x305FE8BF`) save their own special rule, it keeps the stored rule unchanged if its ServerRule and Enabled match the new one. Otherwise it replaces the rule and marks the rules changed (collection `+0x54`).
  * The code at `0x3062E65C` reads an account-settings row, not ServerRule.

  **[O2007]** Rule `+0x90`, setter `0x3004459A` (also shared by folding). The same pattern appears at `0x304DC30B` (all `0`), `0x304EFFC2` (server rule Outlook didn't create), `0x306658D0`, `0x3099D357` and `0x3099D426` (`1`). The skip path is at `0x302891C1`, for stamps above 1200000.
  **[O2010]** Rule `+0x74`, setter `0x3013FB51` (shared by folding; 12 callers, six in the rules code). `0x30A1C9D3` sets every rule to `0`; `0x30A22475` sets `1` once the server actions are built; `0x30A226F6` sets `1` if saving the server rule succeeded, else `0`; `0x30A20E55` and `0x30A229B7` set `1`; `0x30A22E12` is the skip path, which tests for stamps above `0x140000` (`0x30A22D38`).
  **[O2013]** Rule `+0x74` again, setter `0xA55B7C` (shared by folding; 8 callers, six in the rules code). `0xF25C4A` sets every rule to `0`; `0xEF69C7` sets `1` once the server actions are built (in the server-rule builder `0xEF63E6`); `0xEF6C55` sets `1` if saving the server rule succeeded, else `0`; `0xEF6E11` and `0xEF70DE` set `1` (the second in the routine that rebuilds a rule from a server rule, `0xEF6E48`); `0xEF77F3` sets `0` on the skip path, which tests for stamps above `0x140000` (`0xEF7720`). These match Outlook 2010's six.
  * **[O2016]** Rule `+0xB4`, setter `0x1408B8F10` (shared by folding), with six callers, all in the rules code, that match Outlook 2013's six:
    * `0x1410635FC` sets every rule to `0` (in `0x141063580`, the counterpart of Outlook 2013's `0xF25BF1`);
    * `0x141020180` sets it once the server actions are built (in the server-rule builder `0x14101F9DC`);
    * `0x14102044B` sets `1` or `0` from the result of saving the server rule;
    * `0x141021C6C` and `0x1410217A1` set it when a rule is rebuilt from a server rule;
    * `0x1410245FF` sets `0` on the skip path, which tests for stamps above `0x140000` (`0x14102456C`).
  * **[O2019]** Outlook 2019 keeps ServerRule at `+0xAC` and writes it directly, in the same places: the reset of every rule (`0x1415C4142`), the server-rule builder (`0x14158056E`, `0x141580646`), after saving a server rule (`0x141584B3E`; `0x1415851DA` in the older routine), and rebuilding a rule from a server rule (`0x14158101C`, `0x1415813C2`). The rule copy routine also copies it (`0x141573538`).
  * **[O2021]** Outlook 2021 writes it in the same places (for example `0x1415B28FA`, `0x1415B884F`, `0x1415B91E5`, `0x1415BC86D`; copy `0x14158E09C`).
  * **[O2024]** Outlook 2024's builder, read-back, rebuild and copy routine have the same code as Outlook 2021's ([§14.1](#141-format), [§14.4](#144-exchange-server-rules)).
* **Flags.**
  * **[O98–2024]** Outlook 98 and later read and write it only for streams of version 970812 or later (Outlook 2016: `0x141019B16`; Outlook 2019: `0x141575D9C`), which is why Outlook 97 exports don't have it ([Rules §3.4](Rules.md#34-version-dependent-fields)).
  * **[O98]** **[O2000]** Outlook 98 and 2000 copy it to and from offset `0x18` of the rule's Exchange server rule (`PR_RULE_PROVIDER_DATA`). **[O2002]** From Outlook 2002 the provider data embeds the whole rule instead ([§4](#4-outlook-98)).
  * **[O98]** **[O2000]** Outlook 98 and 2000 clear it to `0` when the user edits a rule that has bit `0x1` or `0x2` set, so those bits **[Inferred]** mark errors that editing fixes.
  * **[O2002]** Outlook 2002 still does (`0x34ABD8AB`, in a rules-dialog command handler for control `0x3025`).
  * **[O2003–2024]** So do Outlook 2003 (`0x3061DA1C`), 2007 (`0x304E8DDB`), 2010 (`0x30A09494`), 2013 (`0xF140C9`), 2016 (`0x141049DD2`, after OK or control `0x3025`, `0x141049DA3`) and 2019 (`0x1415AAA0F`, control `0x3025` at `0x1415AA9D6`), in the handler for the same control. Outlook 2003–2024 also forgive read errors in rules with these bits (Outlook 2016: `0x141019E08`) ([Rules §5.2](Rules.md#52-rule-flags)). The other bits mark rules that Outlook 2000 and later create themselves and find again by their flag.
* **ServerRuleId.** **[O2002]** When Outlook 2002 first saves a rule to the server it gives it the next number from a counter. The counter isn't stored anywhere: when Outlook reads the server's rules it sets it to the highest ID found in their provider data. It also stores the number at offset 4 of the rule's `PR_RULE_PROVIDER_DATA`, and uses it to match local rules with server rules. Importing a rules file clears it.
  * **[O2003–2007]** Outlook 2003 and 2007 give a rule with ServerRuleId `0` the next number from the counter when they build its server rule (Outlook 2003: `0x3062BC41`; Outlook 2007: `0x3099D35C`), and their import mode clears it (Outlook 2007: `0x307E59B7`; Outlook 2010: `0x303D2628`; [§7.3](#73-exchange-server-rules), [§7.7](#77-the-rules-message-and-cached-exchange-mode)).
    * When they read the server's rules they reset the counter to `0` and raise it to the highest ID at offset 4 of the provider data, as Outlook 2002 does (Outlook 2003: `0x300C5DBB`, raised at `0x302AF8BE`; Outlook 2007: `0x308B3338`).
  * **[O2010]** Outlook 2010 uses ServerRuleId (rule `+0x68`) to match a deferred action message to its rule (`0x309E8720`). Its counter works like Outlook 2007's: a rule with ServerRuleId `0` gets the next number when its server rule is built (`0x30A2247A`), and reading the server's rules resets the counter to `0` (`0x3016B7D8`) and raises it to the highest ID at offset 4 of the provider data (`0x303D2CBA`).
  * **[O2013]** Outlook 2013 still matches deferred action messages by ServerRuleId (`0xEE0DB7`) and gives a rule the next number when its server rule is built (`0xEF69D0`). When it reads the server's rules (`0x59929E`) it resets the counter to `0` (`0x5992C7`) and raises it to the highest ID at offset 4 of the provider data (`0x7EDA81`), as Outlook 2010 does.
  * **[O2016]** So does Outlook 2016: it matches deferred action messages by ServerRuleId for rules from 1000000 to `0x140000` (`0x14100365E`), gives a rule the next number when its server rule is built (`0x141020198`–`0x1410201A1`, counter at `+0x124`), and when it reads the server's rules (`0x1401A01F0`) resets the counter to `0` (`0x1401A022B`) and raises it to the highest ID at offset 4 of the provider data (`0x14051D90A`).
  * **[O2019]** Outlook 2019 changes how numbers are given out.
    * When it reads the server's rules (`0x140245754`), it sets the next number to `1` and records each ID it finds in a set of free ranges, so the numbers between used IDs stay free (`0x14157E390`).
    * A new server rule gets the lowest free number, and only when none is free the next number after the highest (`0x141580271`–`0x1415802E4`). So the ID of a deleted rule is given to the next new rule.
    * A rule whose ServerRuleId is `0` is matched to its server rule by `PR_RULE_SEQUENCE` instead (`0x141577FE5`–`0x141577FEF`), and loading in mode `2` or `8` clears ServerRuleId ([§12.4](#124-exchange-server-rules)).
    * Outlook 2019 matches deferred action messages as Outlook 2016 does ([§12.5](#125-running-client-rules)).
  * **[O2021]** Outlook 2021 gives out numbers in the same way (allocator `0x1415B5370`), and adds a step that gives a server rule without a ServerRuleId a new one ([§13.4](#134-exchange-server-rules)).
  * **[O2024]** So does Outlook 2024, whose allocator is now inline in the server write (`0x14176E46E`–`0x14176E4E0`); there the new step no longer depends on a setting ([§14.4](#144-exchange-server-rules)).
* **DataSize.**
  * **[O2002]** It lets an older version keep rules it can't read. Outlook 2002 parses the elements only when the rule's version is 1000000. For a newer rule it stores the DataSize bytes unparsed and writes them back unchanged.
  * **[O2003]** Outlook 2003 does the same for rules newer than 1100000.
  * **[O2007]** Outlook 2007 does the same for rules newer than 1200000.
  * **[O2010–2024]** Outlook 2010–2024 do the same for rules newer than `0x140000` (Outlook 2010: `0x303D2631`; Outlook 2013: `0xEF09B9`; Outlook 2016: `0x141019BD1`; Outlook 2019: in `0x141575B24`). So Outlook 2013–2024 keep a rule stamped `0x150000` as bytes.
  * **No element list.** When DataSize is `0`, NumberOfElements and the elements are absent and the next rule follows at once.
    * **[O2003]** Outlook 2003 writes the Download Options rule (Flags `0x40`, [Rules §5.2](Rules.md#52-rule-flags)) this way at version 1100000, and skips that rule's element list when reading it at that version.
    * **[O2007–2024]** Outlook 2007–2024 do this only at exactly 1100000 (Outlook 2010: `0x3015EA39`; Outlook 2013: in `0xEF0770`; Outlook 2016: `0x141019DF9`; Outlook 2019: `0x1415760BC`); at later versions they write the rule's elements.

### 2.6 Rule flags and Outlook's own rules

Supports [Rules §5.2](Rules.md#52-rule-flags).

**Bits `0x01` and `0x02`.** **[O98–2010]** No version up to Outlook 2010 sets these bits (in Outlook 2010, the few writes of `1` to offset `0x70` found near the rules code are to other objects). Outlook 98 and 2000 never set them. They only clear all the flags when the user edits a rule with either bit set, and carry the bits unchanged to and from the server copy of the rule. So another writer sets them: **[Inferred]** a later Outlook or an Exchange client.

* **[O2003]** Outlook 2003 doesn't set them either, but tolerates bad rules that have them: if reading the elements of a rule with either bit set fails, it moves back to where the elements began and carries on instead of failing the load. It doesn't then skip DataSize bytes, so this only works when the rule is the last thing in the stream, as when Outlook reads one rule from a server rule's provider data (`0x30622D34`). In a rules stream the next rule would be read from the wrong place.
* **[O2007–2013]** Outlook 2007–2013 do the same (Outlook 2007: `0x308B2F95`; Outlook 2010: `0x303D274B`; Outlook 2013: `0xEF0B6D`).
* **[O2010–2016]** Outlook 2010–2016 still take Flags from a server rule in one case.
  * When the last argument of the routine that rebuilds a rule from a server rule is `0`, it copies `PR_RULE_PROVIDER_DATA` from offset `0x18` on into the Flags value with `memcpy`, `cb` − `0x18` bytes into 4 bytes, and stores it in the rule (Outlook 2010: `0x30A22801`, stored at `0x30A22A57`; Outlook 2013: `0xEF6EF7`, stored at `0xEF7188`; Outlook 2016: `0x141021517`–`0x14102152B`, stored at `0x14102188A`).
  * Offset `0x18` is where Outlook 98 and 2000 keep Flags in a server rule, so bits written there by those versions can come back. Provider data longer than `0x1C` bytes would overrun the 4-byte value.
* **[O2013]** Outlook 2013 itself doesn't set them: none of the 44 stores of `1`, `2`, `3` or `5` to `+0x70` anywhere in `OUTLOOK.EXE` is in or next to rules code (no rule vtable, rule method or rules trace tag nearby; for example `0xF00CB4`).
* **[O2016]** Neither does Outlook 2016. Of the 14 stores of `1`, `2`, `3` or `5` to `+0xB0` (Flags in Outlook 2016) in `OUTLOOK.EXE`, the only one in the rules code (`0x141035D36`) is to a wizard object, which holds the rule at `+0x30`.
* **[O2019]** Nor does Outlook 2019: none of the constant stores to `+0xA8` (Flags in Outlook 2019) is in the rules code. Its rebuild routine (`0x141580D28`) still copies Flags from offset `0x18` of a server rule's provider data, but copies at most 4 bytes (`0x141580DC3`–`0x141580DE7`, stored at `0x141581128`).
* **[O2021]** The same in Outlook 2021: its one constant store to `+0xA8` in the rules code (`0x1415693E0`) is to another object, and the rebuild routine (`0x1415B8F20`) caps the copy at `0x1415B8FC1`.
* **[O2024]** Outlook 2024's rebuild routine (`0x140989794`) has the same code, and none of its constant stores to `+0xA8` that set bit `0x1` or `0x2` is to a rule ([§14.8](#148-unchanged-from-outlook-2021)).
* **[O365]** Nor is any of Microsoft 365's ([§15.1](#151-format)).

**[O98]** **[O2000]** **[O2002]** Outlook 98, 2000 and 2002 create some rules themselves and set their flags (Outlook 2003 and 2007 keep only the last, see below): three junk-mail rules, which Outlook 2000 and 2002 make from a built-in table, and in Outlook 2000 and 2002 the Download Options rule. Outlook 98's three were seen by running it ([§4.8](#48-the-junk-filter-the-assistants-and-size-bounds)). They then look for them by flag, not by name, which is why a renamed rule is still recognised. Copying a rule in the Rules Wizard clears all flags on the copy:

When Outlook reads a rule back from the Exchange server, the rule's MAPI state maps onto elements: `ST_ENABLED` becomes Enabled, and `ST_EXIT_LEVEL` adds the action `0x0142` (stop processing more rules) **[O98–2002]**. Outlook 2000 copies Flags from offset `0x18` of `PR_RULE_PROVIDER_DATA` ([§4](#4-outlook-98)). From Outlook 2002 the rule, Flags included, comes back from the copy embedded in the provider data **[O2002–2003]** ([§6.3](#63-exchange-server-rules), [§7.3](#73-exchange-server-rules)).

**[O2003]** Outlook 2003 replaced these junk-mail rules with its Junk E-mail Filter. Every time it saves the rules, it first deletes each rule with Flags `0x08`, `0x10` or `0x20`, and each rule containing condition `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` ("containing adult content or from *Adult Content Senders*"). It still keeps the Download Options rule (`0x40`), but at version 1100000 it writes that rule with no element list (DataSize `0`, [Rules §5.1](Rules.md#51-ruleheader)).

* **[O2007]** Outlook 2007 deletes the same junk-mail rules on every save (`0x309CD433`) and keeps the Download Options rule, writing its elements at 1200000. It also creates one new rule of its own, which it finds by its elements rather than by a flag ([§8.2](#82-the-clear-categories-on-mail-rule)).
* **[O2007]** Outlook 2007's save loop (`0x309AD4CF`) has no test of a rule's name.
* **[O2010]** Outlook 2010's save loop (`0x3015DFE7`) deletes the same junk-mail rules (test `0x3015E020`), keeps the Download Options rule, and also deletes every rule whose name starts with `#NET` (`0x3015E09E`, which compares the first 4 characters with `#NET FOLDERS#` through `MSO.DLL` ordinal 5098). That includes the hidden rule of Outlook 98's and 2000's Net Folders, `#NET FOLDERS#` ([Rules §7.3](Rules.md#73-conditions), `0x00E7`).
* **[O2013]** Outlook 2013 does the same inside its save routine (`0xEF155D`), with the same tests (`0xEF0580`; `0xEF0561`, which also compares 4 characters, through ordinal 491).
* **[O2016]** So does Outlook 2016 (`0x14101864C`): the junk-mail test is `0x14101A698` (Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`), and the name test compares 4 characters through `Mso30Win32Client.dll` ordinal 114 (`0x1410188B0`–`0x1410188BD`).

### 2.7 Elements

Supports [Rules §5.3](Rules.md#53-element) and [Rules §7](Rules.md#7-elements).

**NumberOfParameters.** Number of parameter structures that follow.

* **[O97]** **[O98]** Outlook 97 and 98 write `1` if the element has a parameter object and `0` if not, and read any non-zero value as "has a parameter"; Outlook 98's word parameter holds a single string.
* **[O2000–2024]** From Outlook 2000 on, Outlook **reads the field as a count** and reads that many parameters.
  * It writes the number of parameters, except that at version 970812 exactly it writes at most `1` and only the first parameter ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp); Outlook 2007: `0x309AC3D9`; Outlook 2010: `0x3015EE4E`; Outlook 2013: `0xEF3781`; Outlook 2016: `0x14101CECE`; Outlook 2019: `0x14157973D`).
  * Files that store several words as several parameters, as Outlook 2007 does even when exporting "for Outlook 98", therefore need Outlook 2000 or later **[Inferred]**.

* **[O2000–2024]** An identifier that isn't in Outlook's tables makes the whole load fail, except `0x00EA` (older form of junk senders), which is read as `0x00EB` (Outlook 2007: `0x307E5C27`, failing with error `0x00380069` at `0x307E5C54`; Outlook 2010: `0x3015ED3D`, the same error at `0x303D2D70`; Outlook 2013: `0xEF3822`, the same error at `0xEF3850`; Outlook 2016: `0x14101CFC0`, the same error at `0x14101CFEC`; Outlook 2019: `0x141579830`, the same error at `0x141579860`).
* **[O2010–2024]** Outlook 2010–2024 no longer define `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), so a stream containing either now fails to load.
* **[O2013]** Outlook 2013 still defines the relevance elements `0x00ED` ("with a relevance *in a specific range*") and `0x0145` ("add *number* to relevance"), and Outlook 2016 does too **[O2016]**, but they read their parameters with the plain String class ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md)). A reader can't skip an unknown element on its own, because the parameter layout is unknown; in G2 it can skip the whole rule using DataSize.

**[O2003–2007]** Outlook 2003 and 2007 also drop some elements they know: those whose rule-set mask lacks bit `0x2` ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). **[O2010–2013]** Outlook 2010 and 2013 drop none: their element lists (Outlook 2010: `0x3015EA55`; Outlook 2013: `0xEEF119`) add every element they read. **[O2016]** Outlook 2016's definitions have no mask either ([§11.2](#112-definitions-and-parameters)).

**Versions defining each element.**

* The "Param" column refers to [Rules §8](Rules.md#8-parameters). "—" means the element has no parameters.
* "Client" marks elements that make a rule client-only ([Rules §7.8](Rules.md#78-element-names-and-server-support)).
* "Defined in" lists the versions whose element definition tables contain the element (Outlook 97: [§3.1](#31-element-definitions); later versions: the tables in §4, §5, §6.2, §7.2, §8.3, §9.2, §10.2 and §11.2). "—" means no table from Outlook 97 to 2016 has it.
* **[O97–2024]** Every version defines both, and every rule it writes starts with them ([Rules §5.4](Rules.md#54-element-order); Outlook 2019 adds `0x0190` and then `0x0064` to every new rule in `0x141573BCC`).
* Every exception has the same parameter layout as its condition, and is defined in exactly the same versions **[O97–2024]**.

**Notes on conditions** (from the specification's table, with the evidence):

* **`0x00D4` ("where my name is in the To box and it is a meeting").** Never created by the Rules Wizard; supported by Outlook 97's evaluator ([§3.4](#34-the-rule-evaluator)).
* **`0x00D5` ("where my name is not in the To box and it is a meeting").** As `0x00D4` ("where my name is in the To box and it is a meeting").
* **`0x00DA` ("sent to *people or public group* as Cc").** As `0x00D4` ("where my name is in the To box and it is a meeting"). No version reads or writes its parameter; **[Inferred]** an AddressParameter, from the evaluator and the server-rule builder reading the element's parameter as an address list ([§3.4](#34-the-rule-evaluator)).
* **`0x00DB` ("sent to *people or public group*").** As `0x00DA` ("sent to *people or public group* as Cc"), but the same test as `0x00CC` ("sent to *people or public group*").
* **`0x00DC`.** **[O2003–2010]** Matches messages whose `PR_MESSAGE_CLASS` is `IPM.Note.Rules.OofTemplate.Microsoft`, ignoring case (`lstrcmpiA`), on the client and in the server form (Outlook 2007: `0x304E4BD8`, `0x30665A9E`; Outlook 2010: `0x309F8EE8`, `0x30A217B4`): the class of the Exchange Out of Office template, which Exchange's auto-replies carry.
  * **[O2010]** The UI text becomes "which is an automatic reply".
  * **[O2013]** Outlook 2013's client case is the same (`0xEDE78A`) and keeps the class name; its server form is the same too (`0xEF8932`: a content restriction on `PR_MESSAGE_CLASS` (`0x001A001E`) with flags `0x10000`).
  * **[O2016]** Outlook 2016's client case is still its own (`0x140FFF718`), and it still has the class name (`0x141580110`). Its server form is the same too (`0x141022CD8`, called from the server condition builder at `0x1410209DD`: a content restriction on `PR_MESSAGE_CLASS` (`0x001A001E`) with flags `0x10000`, `0x141022D10`).
* **`0x00E4` ("uses the *form name* form").** **[O2016]** **[O2019]** Outlook 2016 and 2019 still test it on the client: the test (Outlook 2016: `0x141012CF0`; Outlook 2019: `0x14156F08C`, with the same trace tag and structure) compares the message class with each form's class. **[O2021]** So does Outlook 2021 (`0x141582E64`). **[O2024]** So does Outlook 2024 (`0x14173D338`).
* **`0x00E7`.** Only seen in the hidden `#NET FOLDERS#` rule created by Outlook 98/2000 Net Folders (`NetFolders/Outlook2000_NetFolders_Default.rwz`). Outlook 98 defines it with no parameter, the text "(none)" and empty masks, so the wizard never offers it **[O98]**. It means "the subject begins with `#NET FOLDERS#`": Outlook 98 and 2000 turn it into a prefix content restriction on `PR_SUBJECT` **[O98]** **[O2000]**, and Outlook 98's client test, when run, was case-sensitive ([§4.7](#47-making-rules-files-conversion-and-failures)). Net Folders' own messages carry that subject.
* **`0x00E8` ("with *specific words* in the message header").** Added in Outlook 98 **[O98]**.
* **`0x00E9` ("from senders on my *Exception List*").** Junk-mail feature of Outlook 98/2000. Parameter kind `0x18` **[O98]**.
  * **[O98–2000]** Matches every message when Outlook 98 or 2000 runs rules. Its case in the condition switch only returns 1 (Outlook 98: `0x6E408F07`; Outlook 2000: `0x3A8739AF`, reached through the index bytes at `0x3A873BB7` and the table at `0x3A873B3B`). Outlook 98 did this when run ([§4.7](#47-making-rules-files-conversion-and-failures)).
  * **[O2002]** Never matches when Outlook 2002 runs rules ([§6.4](#64-running-client-rules)).
  * **[O2003]** Removed in 2003, which still reads it but deletes rules that use it when it saves ([Rules §5.2](Rules.md#52-rule-flags)), and never matches it, or `0x00EA`–`0x00EC`, when running rules.
  * **[O2007]** Outlook 2007 still deletes such rules when it saves.
  * **[O2010–2016]** Outlook 2010–2016 still define it and delete such rules when they save, but its UI text is gone (the definition points to "(none)"); they read the parameter with the plain String class ([SendersListParameter](Parameters/SendersListParameter.md)) and never match it (Outlook 2013: `0xEDE865`; Outlook 2016: `0x140FFF877`).
* **`0x00EA` (older form of junk senders).** Not in Outlook 98's or 2000's tables, but both read it as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") **[O98]** **[O2000]**. Outlook 98 did this when it imported a file ([§4.7](#47-making-rules-files-conversion-and-failures)). **[Inferred]** From pre-release Outlook 98 builds.
* **`0x00EB` ("suspected to be junk e-mail or from *Junk Senders*").** Added in Outlook 98, removed in 2003 (as `0x00E9`, and in Outlook 2010 and 2013 likewise). Parameter kind `0x1A` **[O98]**.
* **`0x00EC` ("containing adult content or from *Adult Content Senders*").** Added in Outlook 98, removed in 2003 (as `0x00E9`, and in Outlook 2010 and 2013 likewise). Parameter kind `0x1B` **[O98]**.
* **`0x00ED` ("with a relevance *in a specific range*").** Added in Outlook 2000 **[O2000]**. Hidden unless `HKCU\Software\Microsoft\Office\8.0\Outlook\Relevance` exists.
  * **[O2002–2010]** Its test reads the message's relevance property (`0x1084`, `PT_LONG`) from the list of properties Outlook fetches for each message, and matches when the value is between the parameter's two numbers, inclusive, compared as unsigned numbers (Outlook 2002: case `0x34AA02A1`, message method `+0xDC`, `0x34AB356A`, entry `0x35` of the list `0x34BA298C`; Outlook 2003: case `0x305FC2B4`, `+0xE8`, `0x306112E9`, entry `0x35` of `0x30712D0C`; Outlook 2007: case `0x30281DB3`, `+0xF0`, `0x304E4D88`, entry `0x31` of `0x30AB409C`; Outlook 2010 RTM: `0x309F999E`, entry `0x30` of `0x30D2C9CC`).
  * **[O2010]** Outlook 2010 RTM still has its own condition case for it (`0x30254FEF`), but its definition method `+0x18` refuses it ([§9](#9-outlook-2010)).
  * **[O2013]** Outlook 2013 switches it off: it still defines it, but with parameter kind `0` and empty masks, so the wizard never offers it and its parameter is read with the plain String class ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md)). Its condition case only raises a debug assertion and fails (`0xEDE865`).
  * **[O2016]** Outlook 2016 is the same (definition unchanged; case `0x140FFF877`, which calls the assertion helper `0x140254FE0` and then the default case).
* **`0x00EE` ("through the *specified* account").** Added in Outlook 2000 **[O2000]**. Offered only for incoming mail until Outlook 2002 allowed it on sent mail too **[O2002]**.
* **`0x00EF` ("on this computer only").** Added in Outlook 2002 (parameter kind `0x21`) **[O2002]**.
* **`0x00F0` ("sender is in *specified* Address Book").** Added in Outlook 2002 (kind `0x22`) **[O2002]**. Outlook 2003 to 2007 add `0x00EF` ("on this computer only") with it. Outlook 2002 doesn't ([§6.9](#69-evidence-for-each-element)).
* **`0x00F1` ("which is a meeting invitation or update").** Added in Outlook 2003 **[O2003]**.
* **`0x00F3` ("which is an *Alert E-mail*").** Added in Outlook 2003 (parameter kind `0x26`) **[O2003]**. Created only from an Office alert source. **[O2007]** Still kind `0x26`. **[O2010–2024]** Parameter kind `0x25` in Outlook 2010–2024; Outlook 2010 renumbers the kinds above `0x23` ([§9.2](#92-definitions-and-parameters)).
* **`0x00F4` ("of the *specific* form type (InfoPath)").** Requires InfoPath. Added in Outlook 2007 (parameter kind `0x29`: Reserved, String, String8) **[O2007]**.
  * **[O2010–2024]** Kind `0x28`.
  * **[O2016]** Outlook 2016's wizard no longer hides it, or its exception `0x0218`, when InfoPath isn't available: the InfoPath test is gone from the definition methods ([§11.2](#112-definitions-and-parameters)). Its run-time test is gone too: the condition never matches and the exception never excludes a message ([§11.4](#114-running-client-rules)).
  * **[O2019]** The same in Outlook 2019 ([§12.5](#125-running-client-rules)).
  * **[O2021]** And in Outlook 2021 ([§13.5](#135-running-client-rules)).
  * **[O2024]** And in Outlook 2024 ([§14.5](#145-running-client-rules)).
* **`0x00F5` ("from RSS feeds with *specified text* in the title").** Added in Outlook 2007 (parameter kind `0x2A`, the plain String class) **[O2007]**. Matches the feed's name exactly, ignoring case, not words in the item's title ([§8.5](#85-running-client-rules)). **[O2010–2024]** Kind `0x29`.
* **`0x00F6` ("assigned to any category").** Added in Outlook 2007 **[O2007]**.
* **`0x00F7` ("from any RSS feed").** Added in Outlook 2007 **[O2007]**. Its definition has parameter kind `0x2B`, whose class holds only Reserved, but the wizard creates the element without one, so it is written with NumberOfParameters `0` (as in the sample). Outlook reads a parameter if the count says there is one: readers SHOULD accept zero or one 4-byte Reserved parameter. Its exception `0x021B` ("except if from any RSS feed") is the same. **[O2010–2024]** Kind `0x2A`, the same class.

**Notes on actions:**

* **`0x012F` ("reply using *a specific template*").** Path to an `.oft` file.
* **`0x0131` ("flag message for *action in a number of days*").** Pre-2007 flag. **[O2007–2024]** Outlook 2007–2024 offer it only for rules on sent messages; `0x0151` ("flag message for *follow up at this time*") replaces it for received mail.
* **`0x0137` ("mark it as *importance*").** **[O2013]** Offered only when the store doesn't support a certain interface (definition method `+0x2C`, [§10.2](#102-definitions-and-parameters)), which **[Inferred]** only Exchange ActiveSync stores support.
  * **[O2016]** Outlook 2016 makes the same test (definition method `+0x50`, `0x1410257D0`, [§11.2](#112-definitions-and-parameters)).
  * **[O2019]** So does Outlook 2019 (method `+0x58`, `0x141586480`, [§12.3](#123-definitions-and-parameters)).
  * **[O2021]** So does Outlook 2021 (`0x1415C8930`).
  * **[O2024]** So does Outlook 2024 (`0x14177A148`, [§14.3](#143-definitions-and-parameters)).
* **`0x013A` ("notify me when it is read").** Sent-mail rules.
* **`0x013B` ("notify me when it is delivered").** Sent-mail rules.
* **`0x013C` ("Cc the message to *people or public group*").** Sent-mail rules.
* **`0x013E` ("defer delivery by *a number of* minutes").** Sent-mail rules.
* **`0x013F` ("perform *a custom action*").** Reported as removed in Outlook 2010.
  * **[O2010]** Outlook 2010 RTM still defines it (with its UI text "perform %s" and "a custom action"), still has the "Select Custom Action" dialog (2309), and still runs it (`0x309E309B`, calling `0x309F926B`), so that removal, if any, came after the RTM build.
  * **[O2013]** Outlook 2013 removes it in practice: it still defines it and reads and writes its parameter, but its definition method `+0x18` refuses it (`0xEF99F8`), its action case is the default one (no handler, `0xEDF4DB`), and "Select Custom Action" (2309) and the text "a custom action" are gone ([§10](#10-outlook-2013)).
  * **[O2016]** Outlook 2016 is the same: "may this element be used" refuses it (`0x1410258E7`), the hide test hides it (`0x14102593C`), and its action case is the default one (`0x1410007D5`).
  * **[O2019]** So does Outlook 2019 (`0x141586599`, `0x141586680`, `0x14155CCE3`).
  * **[O2021]** So does Outlook 2021 (`0x1415C8800`, `0x1415C88F0`, `0x141562D47`).
  * **[O2024]** So does Outlook 2024 (the same methods, `0x140AB1D50` and `0x14177A300`, and the default case `0x140B36E36`).
* **`0x0140` (hidden, no text).** **[O97]** Defined by Outlook 97 with no UI text, no parameter and every flag clear: a hidden or retired action.
* **`0x0141`.** Only seen in the hidden `#NET FOLDERS#` rule, with `0x00E7`. Defined by Outlook 98 as client-only, with empty masks **[O98]**.
  * **[O2000]** It hands the message to Net Folders: Outlook 2000 moves it into a folder whose entry ID is kept in the Net Folders folder property (`0x60010102`), schedules Net Folders to process it, and stops processing more rules.
  * **[O2002]** Outlook 2002's case (`0x34AA0A2B`, in the action switch `0x34AA0951`, table `0x34AA0E49`) only sets the stop flag: it no longer hands the message to Net Folders.
  * **[O2003–2007]** Outlook 2003 (`0x305FD012`) and 2007 (`0x30282105`) still stop processing more rules after it.
  * **[O2010–2024]** Outlook 2010–2024 no longer do anything for it: the case only raises a debug assertion (Outlook 2010: `0x309E2D1D`, shared with `0x0143`; Outlook 2013: `0xEDF161`, shared with `0x0143` and `0x0145`; Outlook 2016: `0x14100032F`, shared with the same two; Outlook 2019: `0x14155C91B`, likewise).
    * Outlook 2010–2024 also delete every rule whose name starts with `#NET`, including the `#NET FOLDERS#` rule, whenever they save ([Rules §5.2](Rules.md#52-rule-flags)), and remove any server rule whose name starts with `#NET` when they read the server's rules ([§9.3](#93-exchange-server-rules), [§10.3](#103-exchange-server-rules)).
* **`0x0142` ("stop processing more rules").** Added in Outlook 98 **[O98]**. When Outlook 98 imports an Exchange server rule that has `ST_EXIT_LEVEL` set, it adds this action. **[O2000]** **[O2002]** Outlook 2000 and 2002 do the same ([Rules §5.2](Rules.md#52-rule-flags)), and send this action to the server as `ST_EXIT_LEVEL` (Outlook 2000: `0x3A52534B`; [§6.3](#63-exchange-server-rules)).
* **`0x0143` ("do not search message for commercial or adult content").** Added in Outlook 98 with empty masks, so only the junk-mail feature creates it **[O98]** (run: [§4.8](#48-the-junk-filter-the-assistants-and-size-bounds)). Removed in 2003.
  * **[O2000–2002]** Outlook 2000 and 2002 send it to the default case of their action switches, with `0x0134`, `0x0135`, `0x013D` and `0x0140` (Outlook 2000: switch `0x3A873EF9`, table `0x3A8741E2`, default `0x3A873F5A`; Outlook 2002: default `0x34AA0A8B`). The default case does nothing, and because the error value stays `0` (set at `0x3A873E7C` and `0x34AA0909`), it reports no error.
  * **[O2003–2007]** Outlook 2003 and 2007 still define it but do nothing for it ([§7.4](#74-running-client-rules); Outlook 2007: `0x304DCC68`).
  * **[O2010–2024]** Outlook 2010–2024 still define it, without its UI text, and do nothing for it (Outlook 2016: `0x14100032F`; Outlook 2019: `0x14155C91B`).
* **`0x0144` ("redirect it to *people or public group*").** Added in Outlook 2000 **[O2000]**.
* **`0x0145` ("add *number* to relevance").** Added in Outlook 2000 **[O2000]**. Hidden; see `0x00ED` ("with a relevance *in a specific range*").
  * **[O2000–2010]** It adds the parameter's number to the message's relevance property (`0x1084`), the entry `0x00ED` tests, and sets the property to the sum (Outlook 2000: message method `+0xC0`, `0x3A87984D`, entry `0x35` of `0x3A8E9214`; Outlook 2002: case `0x34AA0B44`, `+0xC4`, `0x34AB51FF`; Outlook 2003: `+0xD0`, `0x30611A1B`, [§7.4](#74-running-client-rules); Outlook 2007: case `0x30282234`, `+0xD0`, `0x306599F1`; Outlook 2010 RTM: case `0x309E2E9E`, `0x309FA329`; the 2010 update: `0x309B6D90`, `0x309CEDD9`).
  * **[O2010]** Outlook 2010 RTM's definition method `+0x18` refuses it ([§9](#9-outlook-2010)).
  * **[O2013]** Outlook 2013 switches it off as it does `0x00ED`: parameter kind `0`, empty masks, the parameter read with the plain String class, and an action case that only raises a debug assertion (`0xEDF161`).
  * **[O2016]** Outlook 2016 is the same (case `0x14100032F`).
* **`0x0146` ("have server reply using *a specific message*").** Added in Outlook 2000 **[O2000]**.
* **`0x0147` ("forward it to *people or public group* as an attachment").** Added in Outlook 2000 **[O2000]**.
* **`0x0148` ("print it").** Added in Outlook 2000 **[O2000]**.
* **`0x0149` ("start *application*").** Added in Outlook 2000 **[O2000]**. Hidden in Outlook 2016+.
  * **[O2019]** Outlook 2019 refuses it unless `EnableUnsafeClientMailRules` is set, as Outlook 2016's 2021 update does: the wizard leaves it out, and a rule that contains it gets RunError ([§12.3](#123-definitions-and-parameters)). Its action case is still there (`0x14155CBA8`).
  * **[O2021]** The same in Outlook 2021 (case `0x141562C37`).
  * **[O2024]** The same in Outlook 2024 (case `0x140B36D13`).
* **`0x014A` ("permanently delete it").** Added in Outlook 2000 **[O2000]**. Outlook 2007's samples have `0x0142` ("stop processing more rules") after it. Outlook 2000, when run, saved a rule with it and no `0x0142` (§5.2).
* **`0x014B` ("run *a script*").** Added in Outlook 2002 (kind `0x23`) **[O2002]**. Hidden in Outlook 2016+. **[O2019]** Treated like `0x0149` in Outlook 2019; its action case is still there (`0x14155CBD2`). **[O2021]** The same in Outlook 2021 (case `0x141562C5D`). **[O2024]** The same in Outlook 2024 (case `0x140B36D3B`).
* **`0x014C` ("mark it as read").** Added in Outlook 2002 **[O2002]**.
* **`0x014D` ("have server reply using *a specific message*").** **[O2003]** A hidden twin of `0x0146` ("have server reply using *a specific message*") with the same text, defined by Outlook 2003 with parameter kind `0x24` (Reserved and one String), event mask `0x2` and no item types. Outlook 2003 discards it when loading ([Rules Wizard §1](RulesWizard.md#1-element-definitions)), so it never appears in a rule it saves.
  * **[O2007]** Outlook 2007 still defines and discards it, and still runs it like "reply using a template". Never observed in a file.
  * **[O2010–2024]** No longer defined, so a stream holding it fails to load, and its action case is the default one (no handler; Outlook 2016: `0x1410007D5`; Outlook 2019: `0x14155CCE3`).
* **`0x014E` ("notify me using a .NET notification").** **[O2003–2007]** Hidden, with no parameter and empty masks. Discarded when loading, as `0x014D` ("have server reply using *a specific message*"), and has no handler. Never observed in a file. **[O2010–2024]** No longer defined, as `0x014D`.
* **`0x014F` ("display a Desktop Alert").** Added in Outlook 2003 **[O2003]**.
* **`0x0150` ("flag message with *a colored flag*").** Added in Outlook 2003 (parameter kind `0x25`) **[O2003]**. Never observed in a file. **[O2007–2024]** Outlook 2007–2024 still read and run it but hide it: its event mask is empty, so the wizard no longer offers it. **[O2010–2024]** Kind `0x24`.
* **`0x0151` ("flag message for *follow up at this time*").** Added in Outlook 2007 (parameter kind `0x28`) **[O2007]**. **[O2010–2024]** Kind `0x27`.
* **`0x0152` ("clear message's categories").** Added in Outlook 2007 **[O2007]**.
* **`0x0153` ("apply retention policy: *retention policy*").** **[O2010]** Added in Outlook 2010 (parameter kind `0x2B`), and the only element that needs version `0x140000` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Offered only when retention policies are available (definition method `+0x2C`, `0x30A2C1D7`). It sets the message's `PR_POLICY_TAG` and `PR_RETENTION_PERIOD`, on the client and on the server ([§9.3](#93-exchange-server-rules), [§9.4](#94-running-client-rules)).
  * **[O2013]** Outlook 2013 is the same (availability `0xEAF066`, client case `0xEDF4CC`, server form `0xEF9174`; [§10](#10-outlook-2013)).
  * **[O2016]** So is Outlook 2016 (availability `0x140FBC7E0`, client case `0x1410007C7`, server form `0x141023936`; [§11](#11-outlook-2016)).
  * **[O2019]** So is Outlook 2019 (availability `0x14150F1EC`, client case `0x14155CCD3`, server form `0x141582930`; [§12](#12-outlook-2019)).
  * **[O2021]** So is Outlook 2021 (client case `0x141562D3A`, server form `0x1415BABD4`; [§13](#13-outlook-2021)).
  * **[O2024]** So is Outlook 2024 (availability tested inline in `0x14177A320`, client case `0x140B36E26`; [§14](#14-outlook-2024)).

**Rule-set mask** ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).

**[O2003]** Each of Outlook 2003's element definitions has a mask of the kinds of rule set the element belongs to, and Outlook's own rules always use kind `2`. The mask isn't written to the file, but it decides which elements survive loading:

* After reading an element whose mask lacks bit `0x2`, Outlook discards it and doesn't add it to the rule. Only the hidden actions `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have such a mask (`1`). Nothing in `OUTLLIB.DLL` creates either of them: they appear only in the definition table, so Outlook 2003 can neither make nor keep them.
* The rule's mask also switches off one more check: the Rules Wizard offers only elements whose mask overlaps the rule's (`0x306053CE`), and in a rule set without bit `0x1`, Outlook treats `0x0136` (play a sound), `0x0149` (start application), `0x014B` (run a script), `0x00EE`/`0x0214` (account), `0x00F0`/`0x0215` (address book), and moving or copying to some folders, as tied to this computer, and links them to the condition "on this computer only" (`0x00EF`, check at `0x3061AB45`).

**[Inferred]** Bit `0x1` marks rules that run on the server: no element there depends on the computer, and `0x014D` ("have server reply using *a specific message*") is the only element whose event mask is `0x2`, the event bit that §3.1 suggests was meant for "after the server receives the message". Nothing in Outlook 2003 or 2007 supports this guess, though ([§7.9](#79-out-of-office-rules)).

**[O2007]** Outlook 2007 still drops these elements ([§8.1](#81-format)).

* **[O2010]** Outlook 2010 removes the rule-set mask.
  * Its definition records still have the field, but it is `0` in every record, the code that builds the definition objects (`0x3015B718`) no longer copies it, the element-list reader no longer takes a mask or drops elements, and the two elements with mask `1`, `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), are gone from the tables ([§9.2](#92-definitions-and-parameters)).
  * Outlook 2010 also clears event bit `0x2` in every definition ([EventParameter](Parameters/EventParameter.md)).
  * So the whole mechanism this section describes is gone, and with it any use of bit `0x1`.
* **[O2013]** Outlook 2013's records are the same: the mask is `0` in every record, and the two elements are still gone ([§10.2](#102-definitions-and-parameters)).
* **[O2016]** So are Outlook 2016's.

**Exporting** ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

**[O2003]** Outlook 2003 decides with a table of the version each element needs; every other element fits any version:

* 1200000: `0x00F4`–`0x00F7`, `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories"), `0x0218`–`0x021B` **[O2007]**
* `0x140000`: `0x0153` ("apply retention policy: *retention policy*") **[O2010]** (table `0x30A2C032`, otherwise the same as Outlook 2007's: it still lists `0x00ED` at 980413, as `0xF3` − 6 at `0x30A2C055`, and `0x0144`–`0x014A`).
  * **[O2013]** Outlook 2013's (`0xEF9B1C`) has the same entries except that it no longer lists the relevance elements `0x00ED` and `0x0145`: only `0x0144` and `0x0146`–`0x014A` need 980413 (`0xEF9B5F`–`0xEF9B70`), so the relevance elements fit any version.
  * **[O2016]** Outlook 2016's (`0x141027978`) is the same as Outlook 2013's; sending every ID through it gives 980413 for `0x0144` and `0x0146`–`0x014A`, 1000000 for `0x00EE`–`0x00F0`, `0x014B`, `0x014C` and `0x0214`, 1100000 for `0x00F1`, `0x00F3`, `0x014F`, `0x0150` and `0x0216`, 1200000 for `0x00F4`–`0x00F7`, `0x0151`, `0x0152` and `0x0218`–`0x021B`, and `0x140000` for `0x0153`

The account condition (`0x00EE`, `0x0214`) came with Outlook 2000, but Outlook 2003 only exports it for Outlook 2002 and later.

* **[O2003–2024]** Export Rules offers four file types: "Rules Wizard rules (\*.rwz)" (the stamp at WriterVersion's index, [Rules §4](Rules.md#4-rulesheader)), and "Outlook 2002", "Outlook 2000" and "Outlook 98 Compatible Rules Wizard rules (\*.rwz)" (1000000, 980413 and 970812).
* **[O2010–2024]** Outlook 2010's, 2013's, 2016's and 2019's Export Rules (Outlook 2010: `0x30A08049`; Outlook 2013: `0xF11EFC`, cap at `0xF120F7`; Outlook 2016: `0x141049E74`, cap at `0x14104A051`; Outlook 2019: `0x1415AAAD0`, cap at `0x1415AAD02`) cap the first type at `0x140000`, so rules last upgraded by a newer Outlook (WriterVersion index 7, `0x150000`) are exported at `0x140000`.
  * A WriterVersion with an unknown stamp still gives index 8 and stamp `0`, the G0s layout ([Rules §3.1](Rules.md#31-generations)).
  * The dialog takes the file-type names from strings `0x18006B` and `0x18006C`, which Outlook 2010 has in `OUTLLIBR.DLL` (Outlook 2013: `0xF1208E`; where its strings are wasn't checked).

**Element names.** An earlier analysis of the format gave the elements these names ([Rules §7.8](Rules.md#78-element-names-and-server-support)).

| Element | Names in the earlier analysis |
|---|---|
| [`0x0064` for each *message*](Elements/0x0064.md) | `RuleElementUnknown0x64` |
| [`0x00C8` where my name is in the To box ("sent directly to me" in Outlook 97 and 98)](Elements/0x00C8.md) | `RuleElementNameInToBoxCondition`, `RuleElementNameInToBoxException` |
| [`0x00C9` sent only to me](Elements/0x00C9.md) | `RuleElementSentOnlyToMeCondition`, `RuleElementSentOnlyToMeException` |
| [`0x00CA` where my name is not in the To box](Elements/0x00CA.md) | `RuleElementNameNotInToBoxCondition`, `RuleElementNameNotInToBoxException` |
| [`0x00CB` from *people or public group*](Elements/0x00CB.md) | `RuleElementFromCondition`, `RuleElementFromException` |
| [`0x00CC` sent to *people or public group*](Elements/0x00CC.md) | `RuleElementSentToCondition`, `RuleElementToException` |
| [`0x00CD` with *specific words* in the subject](Elements/0x00CD.md) | `RuleElementSpecificWordsInSubjectCondition`, `RuleElementSpecificWordsInSubjectException` |
| [`0x00CE` with *specific words* in the body](Elements/0x00CE.md) | `RuleElementSpecificWordsInBodyCondition`, `RuleElementSpecificWordsInBodyException` |
| [`0x00CF` with *specific words* in the subject or body](Elements/0x00CF.md) | `RuleElementSpecificWordsInSubjectOrBodyCondition`, `RuleElementSpecificWordsInSubjectOrBodyException` |
| [`0x00D0` flagged for *action*](Elements/0x00D0.md) | `RuleElementFlaggedForActionCondition`, `RuleElementFlaggedForActionException` |
| [`0x00D2` marked as *importance*](Elements/0x00D2.md) | `RuleElementImportanceCondition`, `RuleElementImportanceException` |
| [`0x00D3` marked as *sensitivity*](Elements/0x00D3.md) | `RuleElementSensitivityCondition`, `RuleElementSensitivityException` |
| [`0x00D7` assigned to *category* category](Elements/0x00D7.md) | `RuleElementAssignedToCategoryCondition`, `RuleElementAssignedToCategoryException` |
| [`0x00DC` which is an automatic reply ("which is an Out of Office message" before Outlook 2010)](Elements/0x00DC.md) | `RuleElementAutomaticReplyCondition`, `RuleElementAutomaticReplyException` |
| [`0x00DE` which has an attachment](Elements/0x00DE.md) | `RuleElementHasAttachmentCondition`, `RuleElementHasAttachmentException` |
| [`0x00DF` with *selected properties* of documents or forms](Elements/0x00DF.md) | `RuleElementWithSelectedPropertiesOfDocumentOrFormsCondition`, `RuleElementWithSelectedPropertiesOfDocumentOrFormsException` |
| [`0x00E0` with a size *in a specific range*](Elements/0x00E0.md) | `RuleElementSizeInSpecificRangeCondition`, `RuleElementSizeInSpecificRangeException` |
| [`0x00E1` received *in a specific date span*](Elements/0x00E1.md) | `RuleElementReceivedInSpecificDateSpanCondition`, `RuleElementReceivedInSpecificDateSpanException` |
| [`0x00E2` where my name is in the Cc box](Elements/0x00E2.md) | `RuleElementNameInCcBoxCondition`, `RuleElementNameInCcBoxException` |
| [`0x00E3` where my name is in the To or Cc box](Elements/0x00E3.md) | `RuleElementNameInToOrCcBoxCondition`, `RuleElementNameInToOrCcBoxException` |
| [`0x00E4` uses the *form name* form](Elements/0x00E4.md) | `RuleElementUsesFormCondition`, `RuleElementUsesFormException` |
| [`0x00E5` with *specific words* in the recipient's address](Elements/0x00E5.md) | `RuleElementSpecificWordsInRecipientsAddressCondition`, `RuleElementSpecificWordsInRecipientsAddressException` |
| [`0x00E6` with *specific words* in the sender's address](Elements/0x00E6.md) | `RuleElementSpecificWordsInSendersAddressCondition`, `RuleElementSpecificWordsInSendersAddressException` |
| [`0x00E7` *none* (Net Folders)](Elements/0x00E7.md) | `0E7h` |
| [`0x00E8` with *specific words* in the message header](Elements/0x00E8.md) | `RuleElementSpecificWordsInMessageHeaderCondition`, `RuleElementSpecificWordsInMessageHeaderException` |
| [`0x00E9` from senders on my *Exception List*](Elements/0x00E9.md) | `RuleElementExceptionListCondition` |
| [`0x00EB` suspected to be junk e-mail or from *Junk Senders*](Elements/0x00EB.md) | `RuleElementJunkCondition` |
| [`0x00EC` containing adult content or from *Adult Content Senders*](Elements/0x00EC.md) | `RuleElementAdultCondition` |
| [`0x00ED` with a relevance *in a specific range*](Elements/0x00ED.md) | `RuleElementRelevanceInSpecificRangeCondition` |
| [`0x00EE` through the *specified* account](Elements/0x00EE.md) | `RuleElementThroughSpecifiedAccountCondition`, `RuleElementThroughSpecifiedAccountException` |
| [`0x00EF` on this computer only ("on this machine only" in Outlook 2002–2007)](Elements/0x00EF.md) | `RuleElementOnThisComputerOnlyCondition` |
| [`0x00F0` sender is in *specified* Address Book](Elements/0x00F0.md) | `RuleElementSenderInSpecifiedAddressBookCondition`, `RuleElementSenderInSpecifiedAddressBookException` |
| [`0x00F1` which is a meeting invitation or update](Elements/0x00F1.md) | `RuleElementWhichIsAMeetingInvitationOrInviteCondition`, `RuleElementWhichIsAMeetingInvitationOrInviteException` |
| [`0x00F3` which is an *Alert E-mail*](Elements/0x00F3.md) | `RuleElementUnknown0x0F3` |
| [`0x00F4` of the *specific* form type (InfoPath)](Elements/0x00F4.md) | `RuleElementSpecificInfoPathFormCondition`, `RuleElementSpecificInfoPathFormException` |
| [`0x00F5` from RSS feeds with *specified text* in the title](Elements/0x00F5.md) | `RuleElementFromRSSFeedsWithSpecifiedTextInTitleCondition`, `RuleElementFromRSSFeedsWithSpecifiedTextInTitleException` |
| [`0x00F6` assigned to any category](Elements/0x00F6.md) | `RuleElementAssignedToAnyCategoryCondition`, `RuleElementAssignedToAnyCategoryException` |
| [`0x00F7` from any RSS feed](Elements/0x00F7.md) | `RuleElementFromAnyRSSFeedCondition`, `RuleElementFromAnyRSSFeedException` |
| [`0x012C` move it to the *specified* folder](Elements/0x012C.md) | `RuleElementMoveToFolderAction` |
| [`0x012D` delete it](Elements/0x012D.md) | `RuleElementDeleteAction` |
| [`0x012E` forward it to *people or public group*](Elements/0x012E.md) | `RuleElementForwardAction` |
| [`0x012F` reply using *a specific template*](Elements/0x012F.md) | `RuleElementReplyUsingTemplateAction` |
| [`0x0130` display *a specific message* in the New Item Alert window ("notify me using …" in Outlook 97–2002)](Elements/0x0130.md) | `RuleElementDisplayMessageInNewItemAlertWindowAction` |
| [`0x0131` flag message for *action in a number of days*](Elements/0x0131.md) | `RuleElementFlagAction` |
| [`0x0132` clear the Message flag](Elements/0x0132.md) | `RuleElementClearFlagAction` |
| [`0x0133` assign it to the *category* category](Elements/0x0133.md) | `RuleElementAssignToCategoryAction`, which it marks as client-only |
| [`0x0136` play *a sound*](Elements/0x0136.md) | `RuleElementPlaySoundAction` |
| [`0x0137` mark it as *importance*](Elements/0x0137.md) | `RuleElementMarkImportanceAction` |
| [`0x0138` mark it as *sensitivity*](Elements/0x0138.md) | `RuleElementMarkSensitivityAction` |
| [`0x0139` move a copy to the *specified* folder](Elements/0x0139.md) | `RuleElementMoveCopyToFolderAction` |
| [`0x013A` notify me when it is read](Elements/0x013A.md) | `RuleElementNotifyReadAction` |
| [`0x013B` notify me when it is delivered](Elements/0x013B.md) | `RuleElementNotifyDeliveredAction` |
| [`0x013C` Cc the message to *people or public group*](Elements/0x013C.md) | `RuleElementCcAction` |
| [`0x013E` defer delivery by *a number of* minutes](Elements/0x013E.md) | `RuleElementDeferDeliveryAction` |
| [`0x013F` perform *a custom action*](Elements/0x013F.md) | `RuleElementPerformCustomActionAction` |
| [`0x0140` *none*](Elements/0x0140.md) | `140h` |
| [`0x0141` *none* (Net Folders)](Elements/0x0141.md) | `141h` |
| [`0x0142` stop processing more rules](Elements/0x0142.md) | `RuleElementStopProcessingMoreRulesAction` |
| [`0x0143` do not search message for commercial or adult content](Elements/0x0143.md) | `RuleElementDoNotSearchForCommercialOrAdultContentAction` |
| [`0x0144` redirect it to *people or public group*](Elements/0x0144.md) | `RuleElementRedirectAction` |
| [`0x0145` add *number* to relevance](Elements/0x0145.md) | `RuleElementAddToRelevanceAction` |
| [`0x0146` have server reply using *a specific message*](Elements/0x0146.md) | `RuleElementAutomaticReply` |
| [`0x0147` forward it to *people or public group* as an attachment](Elements/0x0147.md) | `RuleElementForwardAsAttachmentAction` |
| [`0x0148` print it](Elements/0x0148.md) | `RuleElementPrintAction` |
| [`0x0149` start *application*](Elements/0x0149.md) | `RuleElementStartApplicationAction` |
| [`0x014A` permanently delete it](Elements/0x014A.md) | `RuleElementPermanentlyDeleteAction` |
| [`0x014B` run *a script*](Elements/0x014B.md) | `RuleElementRunScriptAction` |
| [`0x014C` mark it as read](Elements/0x014C.md) | `RuleElementMarkAsReadAction` |
| [`0x014D` have server reply using *a specific message*](Elements/0x014D.md) | `14Dh` |
| [`0x014E` notify me using a .NET notification](Elements/0x014E.md) | `14Eh` |
| [`0x014F` display a Desktop Alert](Elements/0x014F.md) | `RuleElementDisplayDesktopAlertAction` |
| [`0x0150` flag message with *a colored flag* (`RuleElementFlagColorAction`)](Elements/0x0150.md) | `RuleElementFlagColorAction` |
| [`0x0151` flag message for *follow up at this time*](Elements/0x0151.md) | `RuleElementFlagForFollowUpAction` |
| [`0x0152` clear message's categories](Elements/0x0152.md) | `RuleElementClearCategoriesAction` |

### 2.8 RulesFooter

Supports [Rules §6](Rules.md#6-rulesfooter).

**Unknown.** MUST be `0` (all 291 footers).

* **[O97]** Loaded and saved unchanged; nothing else reads or writes it.
* **[O98]** Outlook 98 keeps it at `+0x2C` of its rules object, of which there is one (created by `0x6E4061E3` and kept at `0x6E84C54C`; constructor `0x6E454341`, vtable `0x6E41B850`).
  * The loader (`0x6E4547C2`) only reads it (`0x6E454955`, after the version check at `0x6E454949`).
  * A separate saver (`0x6E76A157`) writes the header at 970812 (`0x6E76A18A`) and the footer, with Unknown at `0x6E76A2DA`.
  * Both the profile save (`0x6E7692E2`, which writes the profile's rules property (`0x60030102`) of a profile section, calling the saver at `0x6E7693A9`) and Export Rules (`0x6E77B914`, at `0x6E77BB81`) use that saver.
  * Following the rules object from its getter, its global and its methods found no other use.
* **[O2000–2016]** Loaded and saved unchanged; nothing else reads or writes it.
* **[O2007–2010]** Outlook 2007 and 2010 keep it at `+0x38` of the rules object; apart from the loader and saver, only the code for new profiles (which leaves it `0`) and the copy routine use it ([Rules §4.2](Rules.md#42-unknown13)).
* **[O2013]** Outlook 2013's loader and saver handle it in the same place (`0xEF10EF`, `0xEF1986`), and the search described in [Rules §4.2](Rules.md#42-unknown13) found no other use.
* **[O2016]** Outlook 2016 keeps it at `+0x4C` (loader `0x1410185BF`, saver `0x141019166`, copy routine `0x141017777`), and the same kind of search found no other use.
* **[O2019]** Outlook 2019 keeps it as a byte (`+0x48`): it loads any non-zero value as `1` (`0x141574277`) and writes back `0` or `1` (`0x14157544D`). So a non-zero value other than `1` comes back as `1` ([§12.1](#121-format)).
* **[O2021]** The same in Outlook 2021.
* **[O2024]** The same in Outlook 2024 (`0x140B2CBCA`), where the same search found no other use ([§14.8](#148-unchanged-from-outlook-2021)).
* **[O365]** Microsoft 365 uses it nowhere else either ([§15.1](#151-format)).

* **[O97]** Outlook 97's loader reads each footer field only if the stream's version is new enough: TemplateDirectory from 960723, Timestamp from 960820, and Unknown from 960925 ([Rules §3.3](Rules.md#33-version-stamps)). Every stream with a version stamp is newer than that, so all three are always present.
* **[O98–2016]** Every later version applies the same three checks ([Rules §3.4](Rules.md#34-version-dependent-fields)); G0s streams (version 0) are the one case where they matter, and Outlook 2003 reads them without the footer ([Rules §3.1](Rules.md#31-generations)).

* **[O97]** Outlook 97 reads at most 259 bytes into a 260-byte buffer, so writers MUST keep it under 260 characters.
* **[O2000–2024]** Outlook 2000 and later read at most 260 characters; if the length is larger, they don't skip the rest, and the following fields are read from the wrong place (Outlook 2003: `0x30619532`, Outlook 2007: `0x3078B9B6`, Outlook 2010: `0x303AAE4C`, Outlook 2013: `0xEF1442`, Outlook 2016: `0x1410184A5`, Outlook 2019: in `0x141573DD4`).

* **[O97]** When the Rules Wizard window saves, it supplies this timestamp; other saves write the stored value again. The window's start-up compares it with the server's (§3.6). `RULESWIZ.DLL` also has the message "Your client rules have been modified more recently than your Exchange Server rules", which no code uses.
* **[O98]** Outlook 98 is the first version to compare: when it reads the server rules it finds the newest provider-data timestamp and shows a conflict dialog when they disagree with this field ([§4.3](#43-client-and-server-rules-conflict)).
* **[O2002]** Outlook 2002 keeps it in memory as minutes since 1601-01-01 (OLE days × 1440 + 157255200). It uses `0x5AE980E0` for "none", and writes that value as a null OleDateTime. When it reads the server rules, it finds the newest timestamp in their provider data ([§4](#4-outlook-98)) and compares it with this field. If they differ, it asks: "The rules on this machine do not match the rules on your Exchange server. Only one set of rules can be kept. You will usually want to keep the rules on the server. Which rules do you want to keep?" (Client / Server).
* **[O2003–2007]** Outlook 2003 and 2007 keep the "none" value `0x5AE980E0` and the same prompt.
  * The same pass that sets the ServerRuleId counter also finds the newest provider-data timestamp, in minutes, starting from "none" (Outlook 2003: `0x300C5DBB`; Outlook 2007: `0x308B3193`).
  * The comparison is a method of the server-rules object (Outlook 2003: `0x300C5855`, vtable slot `+0x1C`; Outlook 2007: `0x309ABB3E`).
    * It counts the local rules that can go to the server and compares this field with the newest server timestamp.
    * Any difference counts, whichever side is newer.
    * If neither side has anything, nothing happens.
    * If the two differ (in one mode also when only the local side has rules), Outlook shows the prompt, but only on its main thread; elsewhere it gives up (`E_ABORT`).
    * The prompt's buttons are Client (ID 1: keep the local rules and this timestamp), Server (ID 3: take the server's rules and timestamp) and Cancel (ID 2: give up).
    * The comparison takes a flag word.
* **[O2003]** In Outlook 2003 the flag word is passed down from the function that finds or creates a store's rules object (`0x300C1890`, through `0x300C18B6`, `0x300C3C57` and `0x300C4936`).
  * There, bit `0x8` skips the check and bit `0x2` marks the call from saving, which also clears bit `0x1` (`0x30619CFA`).
  * Bit `0x1` changes what happens when a side is empty.
  * Every caller passes `0` or `4`, but `0x300C3C57` sets bit `0x1` itself (`0x300C3C7D`) before passing the word, by address, to `0x300C4936` (`0x300C3D53`), which hands it to the comparison (`0x300C4A7E`). So every load of a store's rules compares with bit `0x1` set, and only the save path clears it.
* **[O2007]** Outlook 2007 rewords the prompt: "The rules on this computer do not match the rules on Microsoft Exchange. …".
  * Outlook 2007's callers have the same structure as Outlook 2003's: the save path clears bit `0x1` and sets `0x2` (`0x309EBF35`), and every flag value passed down (through `0x30A28A12`, `0x30A28A3F` and `0x309EBC50` to `0x309BB0C3`) is `0`, `4`, `0x10` or `0x1C`.
  * The callers of `0x30A28A12` that pass a register pass one set to `0` (for example `0x303A9473`, `0x304DD4B8`, reached from `0x304DD468`, and `0x30575B5F`), and its retry (`0x3099E6C3`, from `0x30A28A30`) only clears bit `0x8`.
  * But the routine that loads a store's rules (`0x309EBC50`) sets bit `0x1` itself (`0x309EBC83`) and passes the word by address to `0x309BB0C3` (`0x309EBD6E`), which hands it to the comparison (`0x309BB170`).
  * What bit `0x1` changes in the comparison (`0x309ABB3E`), which counts the local rules that can go to the server (`[ebp + 0xC]`) and all local rules (`[ebp − 4]`): when neither side has anything, nothing happens (`0x309ABBEA`).
    * Without the bit (`0x3099DF83`), a server with rules is compared by timestamp (`0x3070DA4F`), and local rules alone are kept without asking (`0x3099DF8B`).
    * With it (`0x3078BB55`), local rules that can go to the server cause the prompt when the server has none (`0x3078BB90`) or the timestamps differ (`0x3078BB94`); when none can, the prompt appears if there are other local rules (`0x3078BB5F`), and otherwise the server's rules are taken without asking (`0x3078BBAD`).
* **[O2007–2010]** Outlook 2007's and 2010's comparisons have the same branches as Outlook 2003's (Outlook 2010: `0x303AB45E`, main-thread check `0x303AB4B8`, prompt `0x303AB4FB`). Both also test bit `0x10` just before the prompt (Outlook 2007: `0x3078BB44`; Outlook 2010: `0x303AB4E2`); in Outlook 2010 it makes the comparison give up with `E_ABORT` instead of asking.
* **[O2010]** Outlook 2010 keeps the "none" value (`0x302E69EE`) and the reworded prompt (dialog 234).
  * The comparison (`0x3016B6B2`) is slot `+0x20` of the server-rules object (vtable `0x30223CE4`). It is called from `0x3015C5BD`, which skips it when bit `0x8` is set (`0x3015C51E`).
  * The save path clears bit `0x1` and sets `0x2` (`0x3015DE2E`).
  * The load path passes its flags down from `0x3015A022` (through `0x3015A0F8`, `0x3015B9F0` and `0x3015BC2B`).
    * Every caller of `0x3015A022` passes `0`, `4` or `0x1C`; the ones that pass a register pass one the function keeps at `0`.
    * But `0x3015BC2B` sets bit `0x1` itself (`0x3015BC62`) and passes the word to `0x3015C4D8` (`0x3015BD2E`), whose call at `0x3015C5BD` hands it to the comparison.
    * If the first load fails, `0x3015A022` tries again with bit `0x8` cleared (`0x3015C402`).
* **[O2013]** Outlook 2013 keeps the "none" value (`0x570FAC`), dialog 234 and the prompt's text.
  * Its comparison (`0x5991AF`) is slot `+0x20` of the server-rules object (vtable `0x62D3E4`) and has the same branches as Outlook 2010's: bit `0x1` at `0x7ED86B`, the main-thread check at `0x7ED8C1` (`E_ABORT` elsewhere, with the same trace tag as Outlook 2010, `0x6F787077`, at `0x7ED8CF`), bit `0x10` at `0x7ED8EA`, then the prompt.
  * It is called from `0x57154C`, which skips it when bit `0x8` is set (`0x571594`, call at `0x5715FE`).
  * The save path clears bit `0x1` and sets `0x2` (`0xEF16A5`).
  * The load path (`0x56F491`) retries with bit `0x8` cleared if the first load fails (`0x571524`), and every one of its 15 callers passes `0`, `4` or `0x1C` (the ones that pass a register pass one the function has set to `0`).
  * But the load path sets bit `0x1` itself (`0x570F9F`, in `0x570F68`), as Outlook 2010's does.
  * The read pass is `0x59929E`; it starts the newest timestamp at "none" (`0x5992B7`) and raises it at `0x7EDA69`.
* **[O2016]** Outlook 2016's comparison (`0x1401A0060`) has the same branches: it matches the provider `RuleOrganizer` as a prefix, runs the read pass (`0x1401A01F0`), and in its cold part tests bit `0x1`, then the main-thread check (trace tag `0x6F787077`, `0x14051D6CC`), then bit `0x10` (`0x14051D6FD`), then shows the prompt (`0x141043B28`) and acts on the answers 1 and 3.
  * The read pass starts the newest timestamp at "none" (`0x1401A0225`) and raises it at `0x14051D8F9`; the routine that loads a store's rules (`0x14019F0D8`) starts the rules' own timestamp at "none" (`0x14019F155`), as Outlook 2013's does (`0x570FAC`), and sets bit `0x1` (`0x14019F148`).
* **[O2019]** Outlook 2019's comparison (`0x1402455C0`) has the same branches (bit `0x1` at `0x14078EF44`, the main-thread check at `0x14078EE9F`, bit `0x10` at `0x14078EF9D`, the prompt `0x1415A3FE8`), and its read pass starts the newest timestamp at "none" (`0x140245626`).
  * Its store load (`0x1402B2BB0`) sets bit `0x1` (`0x1402B2C10`) and passes the word to the comparison's caller (`0x1402B3F38`, at `0x1402B2D34`), which hands it on (`0x1402B404D`).
  * What Outlook does with the answer changed: when the server wins, it also loads its `ClientRules` message ([§12.2](#122-the-clientrules-message), [§12.4](#124-exchange-server-rules)).
* **[O2021]** Outlook 2021's comparison (`0x140369C60`) and store load (bit `0x1` at `0x1402D162D`) have the same code ([§13.4](#134-exchange-server-rules)), and because the `ClientRules` features are on by default there, loading that message is its default behaviour ([§13.2](#132-the-clientrules-message)).
* **[O2024]** Outlook 2024's comparison (`0x14031F830`) has the same branches ([§14.4](#144-exchange-server-rules)); its store load sets bit `0x1` (`0x1403D90A2`) and passes the word to the comparison's caller (`0x1403D92EB`), and there the `ClientRules` features are always on ([§14.2](#142-the-clientrules-message)).

### 2.9 Parameters

Supports [Rules §8](Rules.md#8-parameters).

**Class and dialog names.** An earlier analysis of the format gave the parameters these class and dialog names, matched to parameters by name only **[Inferred]**. They aren't in the binaries of Outlook 97, 2013–2024 or Microsoft 365, and Outlook 98–2010 weren't searched, so where the analysis found them is unknown ([Rules §7.8](Rules.md#78-element-names-and-server-support)).

| Parameter | Name in the earlier analysis |
|---|---|
| [ItemTypeParameter](Parameters/ItemTypeParameter.md) | `CItemParameter` |
| [WordParameter](Parameters/WordParameter.md) | `CWordParameter` |
| [ImportanceParameter](Parameters/ImportanceParameter.md) | `CImportanceDialog` |
| [SensitivityParameter](Parameters/SensitivityParameter.md) | `CSensitivityDialog` |
| [CategoryParameter](Parameters/CategoryParameter.md) | `CCategoryParameter` |
| [FormParameter](Parameters/FormParameter.md) | `CFormParameter`, with the dialogs `CFormPropertiesDialog` and `CFormsDialog` |
| [SizeParameter](Parameters/SizeParameter.md) | `CSizeParameter` |
| [TimeParameter](Parameters/TimeParameter.md) | `CTimeParameter` |
| [FormTypeParameter](Parameters/FormTypeParameter.md) | `CInfoPathFormTypeParameter` (InfoPath) |
| [AccountParameter](Parameters/AccountParameter.md) | `CAccountParameter` |
| [AddressBookParameter](Parameters/AddressBookParameter.md) | `CABContListDialog` |
| [FolderParameter](Parameters/FolderParameter.md) | `CFolderParameter` |
| [TemplateParameter](Parameters/TemplateParameter.md) | `CTemplateParameter` |
| [ApplicationParameter](Parameters/ApplicationParameter.md) | `CLaunchFileParameter` |
| [MessageParameter](Parameters/MessageParameter.md) | `CMessageParameter` |
| [DeferParameter](Parameters/DeferParameter.md) | `CDeferDialog` |
| [RelevanceParameter](Parameters/RelevanceParameter.md) | `CRelevanceParameter` |
| [ServerReplyParameter](Parameters/ServerReplyParameter.md) | `CReplyServerParameter` |
| [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md) | `ToDoActionDlg` |
| [FlagColorParameter](Parameters/FlagColorParameter.md) | `CColorFlagParameter` |


Every parameter starts with a 4-byte **Reserved** field. It MUST be `0` (all 791 parameters observed).

* **[O97]** It is a field of the common parameter base class. The constructor sets it to `0`, the base `Serialize` writes it first, and the class has a virtual getter and setter for it. Nothing in Outlook 97 calls them, and no parameter class reads or writes the field directly: it is reserved.
* **[O98]** Outlook 98's base class (vtable `0x6E405FD0`) is the same: its `Serialize` (`0x6E454D4B`) writes the field first, and it still has the getter and setter (slots `0x8` and `0xC`). The getter's code is shared with other classes, so its callers can't be told apart.
* **[O2000]** **[O2002]** Every parameter of Outlook 2000 and 2002 reads and writes it in the same place ([§5](#5-outlook-2000), [§6.2](#62-definitions-and-parameters)).
  * A search of the functions that read an element's parameter list (Outlook 2000: `+0x54`; Outlook 2002: `+0x58`) for calls through slots `+0xC` and `+0x10` found calls only on rules (the Run Rules Now dialog's list, `0x3A86E7E9`, `0x3A86EDFE`) and on MAPI objects, none on a parameter.
  * Outlook 2000's base class (vtable `0x3A52E090`) still has the getter (slot `+0xC`, `0x3A484E7C`) and setter (slot `+0x10`, `0x3A45F350`), and so does Outlook 2002's base class (vtable `0x347B402C`) still has the getter (slot `+0xC`, `0x3462E6C8`) and setter (slot `+0x10`, `0x345FEE8F`), as Outlook 98's does; both are shared with other classes, so their callers can't be told apart.
* **[O2003–2013]** Outlook 2003's, 2007's, 2010's and 2013's base classes still set it to `0` and serialize it, but no longer have the getter and setter, and nothing else reads it (Outlook 2003: vtable `0x30124B70`, `Serialize` `0x3061626A`; Outlook 2010: vtable `0x30220B5C`, `Serialize` `0x3015EE9C`; Outlook 2013: vtable `0x62D248`, `Serialize` `0xEEEADF`). Outlook 2013's String class writes the field with the `u32` helper itself (`0xEEEAF2`) rather than through the base `Serialize`, which gives the same bytes.
* **[O2016]** Outlook 2016's base `Serialize` (`0x141015E60`) still writes it first with the `u32` helper (`0x14029B7F0`), and its String class (`0x141015F34`) again writes it itself before the String (`0x14101E91C`). The base class's vtable (`0x1416CB558`) has the same eight slots as Outlook 2013's (`0x62D248`), matched one for one: the destructor, `Serialize`, two stubs that return `0` and one that returns `1`, two crash stubs and a forwarder. None of them reads or writes the field, so Outlook 2016 has no getter or setter for it either.
* **[O2016–2024]** In Outlook 2016–2024, every method in the vtables of the classes the parameter factory creates (its 36 groups) was searched for uses of the field (`+0x8`) through the object's own pointer. Only the serializers use it.
  * In Outlook 2016, three serializers write it themselves: the String class's (`0x141015F34`), `0x141015E70` and `0x141015E04`. Each of the 19 callers of the base `Serialize` is slot `+0x8` of a parameter class's vtable (for example the form-properties class's `0x14102B90C`, at `0x1416CD318`).
  * From Outlook 2019 the base `Serialize` is inlined, so every class's serializer writes the field itself (the String class: Outlook 2019 `0x141571C70`, Outlook 2021 `0x141588B50`, Outlook 2024 `0x140B717A0`).
  * The form-properties class has two vtables, `0x28` bytes apart. Its serializer is slot `+0x8` of the later one (Outlook 2019: vtable `0x141D53E60`, serializer `0x14158BDD0`).
  * A method that passes the object to another function wasn't followed into it.
* **[O365]** Microsoft 365 is the same (the String class `0x140D8AFF0`, the form-properties class `0x141B51230`).

**[O2010]** Outlook 2010 renumbers the parameter kinds above `0x23` but keeps each class: every kind maps to a class of the same object size as Outlook 2007's ([§9.2](#92-definitions-and-parameters)). Every class's serializer was checked field by field against the layouts below. Each one starts with the Reserved field (`0x3015EE9C`) and uses the same helpers for `u32` values (`0x3015E809`) and Strings (`0x3015E846`, UTF-16 from version 1000000).

* **[O2013]** Outlook 2013 keeps Outlook 2010's kinds and classes (factory `0xEF9BFA`, jump table `0xEFA2B7`), and every class's serializer writes the same fields in the same order, with the helpers `0x4864A7` (`u32`) and `0xEF4E37` (String). Two exceptions: kind `0x1C` (add to relevance) now creates the plain String class, and the relevance elements' definitions now have kind `0`, which also creates the plain String class ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md), [RelevanceParameter](Parameters/RelevanceParameter.md), [§10.2](#102-definitions-and-parameters)).
* **[O2016]** Outlook 2016's factory (`0x141025B7C`) sends every kind to the same group of cases as Outlook 2013's, so it has the same kinds, and every class's serializer writes the same fields in the same order, with the helpers `0x14029B7F0` (`u32`) and `0x14101E91C` (String). The classes were found from the factory's cases through their constructors and vtables, and each serializer's sequence of field writes and version checks was compared with Outlook 2013's ([§11.2](#112-definitions-and-parameters)).

**[EventParameter](Parameters/EventParameter.md) EventParameter.**

What each bit means was traced only in Outlook 97.

* **[O98–2024]** Every later version reads and writes this parameter the same way ([§4–12](#4-outlook-98)).
* **[O98]** Outlook 98's resources still offer all three choices, including "after the server receives the message".
* **[O2003–2016]** Outlook 2003's, 2007's, 2010's, 2013's and 2016's offer only "after the message arrives" and "after I send the message" (Outlook 2010 and 2013 name their blank-rule templates "Apply rule on messages I receive" and "Apply rule on messages I send").
* **[O2003–2010]** When a rule runs, `0x01` matches received messages and `0x04` sent ones, through the run mode ([§7.4](#74-running-client-rules); Outlook 2007: `0x303E73E6`; Outlook 2010: `0x30162959`).
* **[O2010]** Outlook 2010 clears event bit `0x2` from every element definition: masks that were `7` or `3` become `5` or `1`, and `0x014D` ("have server reply using *a specific message*"), the one element whose mask was only `0x2`, is gone ([§9.2](#92-definitions-and-parameters)).
* **[O2013]** Outlook 2013's masks are the same, except that `0x00ED` ("with a relevance *in a specific range*") and `0x0145` ("add *number* to relevance") have none at all ([§10.2](#102-definitions-and-parameters)). Its event test (`0xEEA58A`, mode at message `+0x164`) is the same: `0x01` matches in modes `0` and `4`, and `0x04` in mode `2`.
* **[O2016]** Outlook 2016's masks are the same as Outlook 2013's, and so is its event test (`0x14100E0C4`, mode at message `+0x190`, called from the case at `0x140FFFBF5`).

**[ItemTypeParameter](Parameters/ItemTypeParameter.md) ItemTypeParameter.**

**[O98–2024]** Every later version reads and writes this parameter the same way, and every sample uses `1`. **[O98–2002]** Their element definitions' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type ever uses. **[O2003–2024]** From Outlook 2003 every mask is `1` (or `0`), so "message" is the only item type left.

**[WordParameter](Parameters/WordParameter.md) WordParameter.**

Outlook 97 and 98 allow only **one phrase per condition** **[O97]** **[O98]**:

* the prompt is "Specify a word or phrase to search for…", typed into a single text box (the "Parameter Text" dialog);
* the element reads at most one parameter;
* Outlook 97 matches the whole phrase as a substring of the subject or body, ignoring case.

**[O98]** Outlook 98 lowercases the text and the word (`CharLowerA`) and does a substring search through its string-function table (`0x6E76F7AC`), so it also ignores case and word boundaries.

Several words per condition, stored as several parameters, came with Outlook 2000 **[O2000]**.

**[O2002]** Outlook 2002 uses `MSO.DLL` ordinal 1353 with mode `1`, as Outlook 2003 does (`0x34AB2E5A`).

* **[O2003]** Outlook 2003 matches if any parameter occurs anywhere in the text: a substring search with no word boundaries, through `MSO.DLL` ordinal 1353 with comparison mode `1`, which compares upper-cased characters, so it ignores case. An empty or missing subject or body never matches ([§7.8](#78-evaluating-conditions-on-the-client)).
* **[O2007–2010]** Outlook 2007 and 2010 are the same. Outlook 2007 uses ordinal 1353 with mode `1` (`0x304E4D6B`). Outlook 2010's test (`0x309F980B`) uses ordinal 9139 with mode `1` (`0x309F98D1`), which slides the word along the text and compares it at each position (`MSO.DLL` 14.0: `0x390F1B95`). Neither matches empty text (Outlook 2007: `0x304E4D24`; Outlook 2010: `0x309F988E`). For "subject or body" (`0x00CF`) Outlook 2010 tests the subject first, then the body (`0x30254E68`).
* **[O2013]** Outlook 2013's cases for the word conditions are the same (`0xEDE68F`–`0xEDE6D5`), and so is the test (`0xEE9972`, with the same trace tags as Outlook 2010's at `0xEE99C0` and `0xEE99EE`). It calls `MSO.DLL` ordinal 3761 with mode `1` (`0xEE9A39`), which slides the word along the text as Outlook 2010's ordinal 9139 does (`MSO.DLL` 15.0: `0x10074362`).
* **[O2016]** Outlook 2016's word cases are in the same groups as Outlook 2013's, and its test (`0x141014750`) calls `Mso30Win32Client.dll` ordinal 43 with mode `1` (`0x141014889`). That export (`0x180032CCC`) measures both strings and fails when the word is longer than the text.

**[AddressParameter](Parameters/AddressParameter.md) AddressParameter.**

This is a serialized MAPI `ADRLIST` **[O97]**. For each `ADRENTRY`, Outlook 97 writes `ulReserved1` and `cValues`, copies the property array into one block (MAPI `ScCopyProps`), relocates its pointers to offsets from 0 (`ScRelocProps`), and writes the block's size and bytes. The uninitialised bytes inside `SPropValue`s are copied as they were in memory.

**[O98]** Outlook 98 copies each entry's properties with `ScDupPropset` and relocates them with `ScRelocProps` (`0x6E778891`, `0x6E7788AA`; reading relocates at `0x6E778A1E`), loading both from MAPI by name. It has no conversion step, since every format it writes is ANSI.

**[O2000]** Outlook 2000 writes an entry with no values as BlockSize `0` and no block, and an empty address list as NumberOfEntries `0`. When showing the rule, it lists at most 10 names, and takes each name from a `PT_STRING8` PR_DISPLAY_NAME.

* **[O2002]** Outlook 2002 copies each entry's properties with `ScDupPropset` and relocates them with `ScRelocProps`, giving the same layout as Outlook 97. When writing a format older than 1000000 it first converts the properties with `HrConvertSPropValues`, **[Inferred]** to ANSI, so that older versions can read them.
* **[O2003–2010]** Outlook 2003 (`0x305FAAD9`, through function pointers it loads by name), Outlook 2007 (`0x307E5DF4`, MAPI ordinals 174 and 172) and Outlook 2010 (`0x309E0DC5`, `OLMAPI32.DLL` ordinals 174 and 172, and `HrConvertSPropValues` below 1000000 at `0x309E0EB9`) do the same.
* **[O2013]** Outlook 2013's serializer (`0xEFB573`) writes the same fields; it makes the same MAPI calls (`OLMAPI32.DLL` ordinals 174 and 172, and `HrConvertSPropValues` below 1000000, check at `0xEFB650`).
* **[O2016]** So does Outlook 2016's (`0x141028340`): `HrConvertSPropValues` below 1000000 (check at `0x141028467`, call at `0x1410284AA`), then `OLMAPI32.DLL` ordinals 174 (`0x1410284D9`) and 172 (`0x141028506`).

**[FlagParameter](Parameters/FlagParameter.md) FlagParameter, for the condition.**

Used by `0x00D0` ("flagged for *action*") and `0x01FC` ("except if it is flagged for *action*"). **[O97]** The same class as the flag action's, with IsCondition set (§3.2).

* **[O98–2007]** Every later version reads and writes this layout the same way.
* **[O2003]** Outlook 2003's parameter factory still sets IsCondition for the conditions (kind `0x11`, `0x306329E7`) and leaves it `0` for the action (kind `0x0C`).
  * Outlook 98's and 2000's factories set it the same way: the case for kind `0x11` calls the setter with `1` and the case for kind `0x0C` doesn't (Outlook 98: factory `0x6E406788`, cases `0x6E4AD640` and `0x6E4AD621`, setter `0x6E77E63E` at `+0x118`; Outlook 2000: cases `0x3A875187` and `0x3A875168`, setter `0x3A8825DC` at `+0x10C`);
  * Outlook 2002's factory (`0x34ACC25D`) does the same as Outlook 2003's: its case for kind `0x11` (`0x34ACC40C`) calls the IsCondition setter (`0x34AC8AE7`, `+0x18`) with `1`, and its case for kind `0x0C` (`0x34ACC3ED`) doesn't.
* **[O2007]** Outlook 2007's factory (`0x309AC257`) does the same as Outlook 2003's: its case for kind `0x11` (`0x308B2CAB`) calls the IsCondition setter (`0x30289CBB`, `+0x18`) with `1`, and its case for kind `0x0C` (`0x3070D089`) doesn't.
* **[O2010]** Outlook 2010 does the same: the factory's case for kind `0x11` sets IsCondition (`+0x18`) to `1` (`0x30255CBC`, setter `0x300A4611`), and the constructor leaves it `0` for kind `0x0C` (`0x30A29A7A`).
* **[O2013]** Outlook 2013 does the same: the case for kind `0x11` calls the setter with `1` (`0xEF9F54`).
* **[O2016]** So does Outlook 2016: both cases build the same class (`0x14102D6C0`), and only the case for kind `0x11` then calls the setter with `1` (`0x141025F92`, setter `0x140ED4960`).

**[ImportanceParameter](Parameters/ImportanceParameter.md) ImportanceParameter.**

**[O2003]** Outlook 2003 gives the action `0x0137` ("mark it as *importance*") its own parameter kind, `0x27`: the same class as the conditions' kind `0x06`, created with an in-memory flag set. The flag isn't written, so the layout is unchanged.

**[O2007]** Outlook 2007 also gives `0x0137` ("mark it as *importance*") kind `0x27` (its definition record), and its parameter factory still has that kind ([§8.3](#83-definitions-and-parameters)).

**[O2010]** Outlook 2010 renumbers it to `0x26`, still a class of the same size as kind `0x06`'s ([§9.2](#92-definitions-and-parameters)).

* **[O2013]** Outlook 2013 keeps kind `0x26`, which shares kind `0x06`'s code with a flag (`0xEF9E69`). New: it offers the action only when the store doesn't support the interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}`, which **[Inferred]** only Exchange ActiveSync stores support ([§10.2](#102-definitions-and-parameters)).
* **[O2016]** Outlook 2016 is the same: kind `0x26` builds kind `0x06`'s class (vtable `0x1416CD350`), and the availability test is still there ([§11.2](#112-definitions-and-parameters)).

**[FormParameter](Parameters/FormParameter.md) FormParameter.**

* **NumberOfProperties.** Number of DocumentProperty records that follow. **[O97]** Written by MFC `CArray::Serialize` with `CArchive::WriteCount` (`u16`, or `0xFFFF` + `u32`), which is why it is narrower than NumberOfClasses.
* **Unknown1.** **[Unknown]** Always `1`.
  * **[O97–2010]** Every constructor sets it to `1` (Outlook 98: the four from `0x6E789D93`; Outlook 2007: three; Outlook 2010: four, at `0x309EDD05`, `0x309EDD90`, `0x309EDE06` and `0x309EE113`).
  * **[O97]** **[O98]** **[O2000]** **[O2003]** Nothing but serializing and copying uses it (Outlook 98's copy routine: `0x6E78A2EC`): the matching code never reads it, and the Document or Form Properties dialog never changes it.
  * **[O2007]** Outlook 2007's matcher (`0x303AD79E` and its helpers) doesn't read `+0x34` either; its serializer (`0x304E1021`) and copy routine (`0x304E0C27`, field copy at `0x304E0B9D`) use it. So does the routine that creates a record from its arguments (`0x304E0D65`): it sets Unknown1 to `1` (`0x304E0CC2`) and MatchIfMissing to `0`, and is called for a form's fields from the Document or Form Properties dialog (`0x306554BF`) and from `0x304E2832`. A search of the functions that use the record's other fields (`+0x24`, `+0x30`, `+0x38`, `+0x48`) found no other use.
  * **[O2010]** In Outlook 2010 (object `+0x34`) only the constructors, the serializer (`0x309EE5A0`) and the copy routine (`0x309EE018`) use it. In Outlook 2002 only the constructors (for example `0x34AA9F10`), the copy routine (`0x34AA9F9D`) and the serializer (`0x34AAA467`) use it; the matcher (`0x34AB31E8`) doesn't read it.
  * **[O2013]** Outlook 2013's four constructors still set it to `1` (`0xEE31BA`, `0xEE322E`, `0xEE32A1`, `0xEE354C`); apart from them, only the serializer (`0xEE3915`) and the copy routine (`0xEE3C53`) use it. The matcher and the Document Properties dialog don't read `+0x34`.
  * **[O2016]** In Outlook 2016 the field is at `+0x40`, the fifth of the seven `u32` fields the item's serializer (`0x141006944`) writes in Outlook 2013's order.
    * The constructors still set it to `1` (`0x141005DCE`, `0x1410064D5`, `0x14100658A`), and so does a routine that creates a record (`0x1410066C0`, at `0x141006760`; called from the dialog code at `0x14103DD8E`).
    * Apart from them, only the serializer and the copy routine (`0x141005F38`, at `0x141006021`) use it.
    * The record class's vtable (`0x1417E05B8`) has three slots: the destructor (`0x1410070B8`), `0x141006F9C` and the serializer.
    * Every place in the code that indexes the array of records (record size `0xB0`), the matcher included, was checked, and none touches `+0x40`.
  * **[O2019]** **[O2021]** **[O2024]** The same check in Outlook 2019, 2021 and 2024 (record vtables: Outlook 2019 `0x141E06DF0`, Outlook 2021 `0x141E8A818`) found no use either: the only `+0x40` accesses near the records are the parameter's record count (for example Outlook 2019: `0x14158BC78`; Outlook 2024: `0x141735F51`). So no version reads Unknown1, and Outlook's code can't show what it means.
* **MatchIfMissing.** **[O97–2016]** `1`: if the message lacks this property, test the next property instead; any other value: a missing property fails the condition. Only present when the stream's version is 970102 or later: every format except G0s, which is version 0 **[O2003]**. G0 streams count as 970102. Always `0` in the samples, none of which uses a document property. See [FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing).

**[O2002]** When writing a format older than 1000000, Outlook 2002 changes a `PT_UNICODE` type in PropTag to `PT_STRING8`. When loading, it maps Field back to a property ID in the current store by name, so the stored ID only matters if the name isn't found.

* **[O2003–2010]** Outlook 2003 (`0x3060766B`), 2007 (`0x306556B5`) and 2010 (`0x309EE4DB`, which checks for `PT_UNICODE`, `0x1F`) make the same type change when writing below 1000000.
  1. When loading, they look Field up, ignoring case (`_wcsicmp`), in a table of the 26 Office document properties' menu texts (Outlook 2003: `0x306077C8`; Outlook 2007: `0x304E11B0`; Outlook 2010: `0x30220E80`, used at `0x309EE2B7`). Outlook 2010's table is identical to Outlook 2007's.
  2. On a match they use the property's internal name ([FormParameter: Office document properties](Parameters/FormParameter.md#office-document-properties)), and otherwise Field itself.
  3. They then call `GetIDsFromNames` with `MAPI_CREATE` on the default store's Inbox for that name in `PS_PUBLIC_STRINGS`, and replace PropTag's ID with the result, keeping its type (Outlook 2003: `0x30607627`; Outlook 2007: `0x304E0F53`; Outlook 2010: `0x309EE46A`). With `MAPI_CREATE` the name always gets an ID, so the stored ID is always replaced when the lookup succeeds.
* **[O2013]** Outlook 2013's serializer has the same trace tags at the same places (`0xEE3886`–`0xEE38BD` for the type change, `0xEE37F1`–`0xEE3840` for the lookup); its name table (`0xEE3A28`, used at `0xEE35BE` and `0xEE3647`) is identical to Outlook 2010's.
* **[O2016]** Outlook 2016's item serializer (`0x141006944`) has the same trace tags. It makes the `PT_UNICODE` change below 1000000 (`0x141006CC4`, `0x141006CC9`) and writes MatchIfMissing (`+0x54`) from 970102 (`0x141006EBA`).

* **[O97]** Non-zero: a message without this property counts as a match; `0`: it does not. Every constructor sets it to `0`, and the dialog has no control for it, so Outlook 97 never creates a non-zero value. Its matcher does honour one.
* **[O97–2007]** Every matcher from Outlook 97 on tests the properties in order and needs all of them to match.
  * MatchIfMissing changes that for the property and the one after it:
    * if the message has the property, Outlook tests it and **skips the next property**;
    * if the message doesn't have it, Outlook ignores it and tests the next property instead.
  * So a pair means "test the property under its first name, or under its other name if the first is missing".
  * A missing property without MatchIfMissing fails the condition.
  * The matchers test for MatchIfMissing equal to `1`, not just non-zero, so any other value behaves like `0` (Outlook 97: `0x1002DCC8`, run in [§3.4](#34-the-rule-evaluator); Outlook 98: `0x6E76FF44`; Outlook 2000: `0x3A877F18`; Outlook 2002: `0x34AB38D9`; Outlook 2003: matcher `0x30612940`, test at `0x30612C79`; Outlook 2007: `0x303AD79E`).
  * Only Outlook 2003 and later create pairs under two names.
* **[O2000]** Outlook 2000 never sets it either. Its Document Properties dialog keeps a non-zero value when it saves the list again, and adds a copy of that property with the tag of the property's other name (for example `Subject` and `Document Subject`) and MatchIfMissing `0`.
* **[O2003–2007]** Outlook 2003 and 2007 do set MatchIfMissing (Outlook 2007's constructor for Office document properties, [§8.8](#88-unchanged-from-outlook-2003)). When the user picks one of the Office document properties listed in [FormParameter: Office document properties](Parameters/FormParameter.md#office-document-properties) from the dialog's menu, the new property gets MatchIfMissing `1` (`0x30607080`, called from `0x3060A64A`), and saving the list adds the copy under the other name with MatchIfMissing `0` (`0x30607FA4`). Fields of a form get `0`.
  * **[O2010]** Outlook 2010 does the same, and still reads and writes MatchIfMissing under the same version check ([Rules §3.4](Rules.md#34-version-dependent-fields)).
    * The property object keeps MatchIfMissing at `+0x48`.
    * Its dialog loads each of the 26 Office document properties under both names (`0x309F04BA`): the internal name, shown with its menu text (string resources 31200–31225), and the display name, with an empty label.
    * It gets IDs for all 52 names with `GetIDsFromNames` and `MAPI_CREATE` (`0x309F0625`).
    * Choosing a property from the menu (command IDs from 4000, `0x309F1725`) creates it with MatchIfMissing `1` (`0x309EDDAE`), which also records its place in the table (`+0x4C`).
    * Fields of a form (command IDs from 5000, `0x309F1690`) and names typed in (`0x309F1A0A`) get `0` (`0x309EDD38`).
    * When the list is saved (`0x309EF172`), each property with MatchIfMissing set is followed by a copy under its other name with MatchIfMissing `0` (`0x309EE73C`).
  * **[O2013]** Outlook 2013 has the same constructors ([FormParameter](Parameters/FormParameter.md)) and the same list-saving code (`0xEE3479`). Its dialog does the same: choosing a property from the menu (command IDs from 4000, `0xF08F27`) creates it with MatchIfMissing `1` and its place in the table (`0xEE31D6`), and fields of a form (command IDs from 5000, `0xF08E8B`) get `0` (`0xEE3162`). It gets IDs for all 52 names with `GetIDsFromNames` and `MAPI_CREATE` (`0xF098A8`), and a name typed in (`0xF09DC6`) gets MatchIfMissing `0` (`0xF09DDC`, constructor `0xEE3162`), as in Outlook 2010.
  * **[O2016]** Outlook 2016's dialog functions have the same trace tags as these (`0x14103DD48`, `0x14103DDD4`, `0x14103AEF4`, `0x14103ACC8`); their reachable code has the same trace tags in the same order and the same constants, apart from structure sizes and offsets.
  * **[O2019]** Outlook 2019's (`0x14159DB20`, `0x14159ACEC`) have the same trace tags and constants as Outlook 2016's.
  * **[O2021]** So do Outlook 2021's (`0x141574000`, `0x141571560`).
  * **[O2024]** So do Outlook 2024's (`0x141735870`, `0x1417330C0`).

The table is at `0x306095B0`. The first property of a pair has the internal name's tag, and Field holds the menu text (string IDs `0x79E0`–`0x79F9`, which differ slightly from the display names, for example `Creation Time` and `Last Author`).

* **[O2007]** Outlook 2007's constructor for Office document properties still sets MatchIfMissing `1` ([§8.8](#88-unchanged-from-outlook-2003)); its table of the 26 properties used when loading (`0x304E11B0`) is identical to Outlook 2003's (`0x306077C8`).
  * Its dialog menu works as Outlook 2010's ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)): choosing a property from the menu (command IDs from 4000, `0x30655591`) creates it with MatchIfMissing `1` and its place in the table (`0x306555F2`), and fields of a form (command IDs from 5000, `0x30655483`) get `0` (`0x304E0D65`).
* **[O2010]** Outlook 2010's table (`0x30220E80`) is identical to Outlook 2007's. Its dialog offers each property from the menu by its internal name, with the text from string resources 31200–31225, and also loads the display names ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).
* **[O2013]** Outlook 2013's table (`0xEE3A28`) is identical to Outlook 2010's, and string resources 31200–31225 are unchanged.
* **[O2016]** Outlook 2016's string resources 31200–31225 are unchanged too.

**[O2003]** How Outlook 2003 compares each type (`0x30612940`):

* **[O2007–2010]** Outlook 2007's matcher (`0x303AD79E`, [FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)) and Outlook 2010's (`0x309FB4AE`) compare the same way where checked: "contains" uses `wcsstr` (Outlook 2007: `0x3065A1F4`; Outlook 2010: `0x309FB61C`), and integers are compared with NumberValue1 for `PT_I2` and NumberValue2 for `PT_LONG` as signed numbers (Outlook 2007: `0x3065A1C8`, `0x3065A212`; Outlook 2010: `0x309FB7B8`, `0x309FB75F`).
* **[O2007]** Outlook 2007's matcher handles the same property types as Outlook 2010's: its switch (`0x303AD658`) has cases for `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_UNICODE`, `PT_SYSTIME` and `PT_MV_UNICODE`, and its string comparison uses `_wcsicmp` for "is exactly" and `wcsstr` for the others (`0x30284A9B`, `0x30284ABA`).
  * Every branch was compared with Outlook 2010's and is the same:
    * NumberMatch's six tests on signed numbers (`PT_LONG` `0x3065A15F`, `PT_I2` `0x3065A1A6`);
    * the three string tests (`0x3065A1F4`, `0x30284ADF`, `0x303AD5BB`);
    * a `PT_MV_UNICODE` value joined with `;` (`0x303AD6CF`) and then tested the same way (`0x30284ABA`, `0x30284A9B`, `0x303AD748`);
    * BoolMatch (`0x3065A1DD`, `0x303AD58B`);
    * DateMatch (`0x3065A195`, `0x303AD5F2`);
    * `PT_ERROR` (`0x30284AEA`) with MatchIfMissing (`0x303AD762`, `0x30284B2F`).
* **[O2010]** Outlook 2010's other branches are as in Outlook 2003. Its matcher handles `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_UNICODE`, `PT_SYSTIME` and `PT_MV_UNICODE`, and reads MatchIfMissing from each property (`0x309FB51C`):

* StringMatch `0` is "contains" and `2` "does not contain" (`wcsstr`), and `1` is "is exactly" (`_wcsicmp`) (`0x309FB6C4`).
* A `PT_MV_UNICODE` value is joined with `;` (`0x309FB5A7`) and then compared in the same way.
* BoolMatch `0` matches a non-zero value and `1` zero (`0x309FB735`).
* DateMatch `0` matches dates before DateValue and `1` dates after it (`0x309FB680`).
* `PT_ERROR`, a property the message doesn't have, records that it is missing (`0x309FB753`) for MatchIfMissing ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).

* **[O2013]** Outlook 2013's matcher (`0xEE9B05`) reads MatchIfMissing in the same place (`0xEE9B75`), and every branch is the same as Outlook 2010's: `PT_LONG` (`0xEE9DE6`) and `PT_I2` (`0xEE9E74`) with NumberMatch's six tests, the strings (`0xEE9D2B`), `PT_MV_UNICODE` joined with `;` (`0xEE9BFF`), BoolMatch (`0xEE9DAC`), DateMatch (`0xEE9CE4`) and `PT_ERROR` (`0xEE9DD7`) with MatchIfMissing (`0xEE9EE0`).
* **[O2016]** Outlook 2016's matcher (`0x141012804`) has the same trace tags and constants (apart from its stack frame), and reads MatchIfMissing at `0x1410128AA`.
* **[O2019]** So does Outlook 2019's (`0x14156EB5C`, MatchIfMissing at `0x14156EB7B` and `0x14156EBFA`). Its only new constants come from a helper that Outlook 2016 calls and Outlook 2019 inlines (`0x14002956C`, which turns a `FILETIME` into minutes).
* **[O2021]** So does Outlook 2021's (`0x141582960`), which calls that helper again.
* **[O2024]** So does Outlook 2024's (`0x14173CE48`).

**[SendersListParameter](Parameters/SendersListParameter.md) SendersListParameter.**

**[O98]** Outlook 98's junk filter is a hidden rule that Outlook builds in memory (`0x6E408934`) rather than saving: one "perform a custom action" element (`0x013F`) whose location is `4.0;<Office path>\outlas.dll;1;00000101001100` and whose name is `AntiSpam`.

* `OUTLAS.DLL` (an Exchange client extension exporting `ScanMessage` and `HrGetAntiSpamList`) turns its built-in keyword lists into MAPI restrictions (`0x6E241F22` onwards): `SUBJECT` tests `PR_NORMALIZED_SUBJECT`, `BODY` `PR_BODY`, `HEADER` `PR_TRANSPORT_MESSAGE_HEADERS` and `FROM` `PR_SENDER_EMAIL_ADDRESS`, grouped with `BEGIN_AND`/`BEGIN_OR` tokens, one list for junk and one for adult content.
* The file `filters.txt` on the CD describes the same lists in prose.
* The sender lists are the files `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt`, edited through `OUTLAS.DLL`'s dialogs.

**[O98–2002]** The client test doesn't read the parameter.

* For `0x00EA` (older form of junk senders) and `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") it checks that the message's junk-mail property (`0x1083`, `PT_LONG`, one of the properties Outlook fetches for every message it runs rules on) is `1`, and for `0x00EC` ("containing adult content or from *Adult Content Senders*") that it is `2` (Outlook 98: `0x6E76FD4E`; Outlook 2002: `0x34AB3521`, tag array `0x34BA2988`).
* `0x00E9` ("from senders on my *Exception List*") matches every message in Outlook 98, 2000 and 2002 ([§2.7](#27-elements)).
* Outlook reads the junk-mail property (`0x1083`) from the message with `GetProps`, using the same static list as the other properties (Outlook 98: `0x6E4083F2`, list `0x6E84CE10`), so it is a property stored on the message.
* **[O98]** The junk filter writes it, with the tag taken from that list. `OUTLAS.DLL` calls a method of an object that Outlook gives it (`OUTLLIB.DLL` `0x6E77C5A9`), which sets item `0x30` of the property list at `0x6E84CE14`, whose tag is `0x10830003`. The call was seen in a run ([§4.8](#48-the-junk-filter-the-assistants-and-size-bounds)).

**[O2003–2024]** All four never match ([§7.8](#78-evaluating-conditions-on-the-client); Outlook 2010: the shared case `0x30254FDC`, which only raises a debug assertion; Outlook 2013: the same case, `0xEDE865`, which `0x00ED` now shares; Outlook 2016: `0x140FFF877`; Outlook 2019: `0x14155BF0C`).

**[O2010–2024]** Outlook 2010–2024 no longer have a class for kinds `0x18`–`0x1B`: the factory raises a debug assertion and creates the plain String class (Outlook 2010: `0x30255F80`; Outlook 2013: `0xEFA24A`; Outlook 2016: `0x141026256`, then `0x141026330`; Outlook 2019: `0x14158727A`), which reads the same single string. Their UI texts and the list names (`Exception List`, `Junk Senders`, `Adult Content Senders`) are gone from the resources.

**[RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md) RelevanceRangeParameter.**

* **[O2013]** Outlook 2013's definition of `0x00ED` ("with a relevance *in a specific range*") has parameter kind `0` instead of `0x14`. Its factory sends kind `0` to the default case, the plain String class (`0xEFA255`), so it reads and writes a `0x00ED` parameter as Reserved and one String, not this layout. Kind `0x14` still has its own class (`0xEFE8DA`), which nothing uses ([§10.2](#102-definitions-and-parameters)).
* **[O2016]** Outlook 2016 is the same: kind `0` takes the default case (`0x141026339`), and kind `0x14` still has its own class (serializer `0x14102D5E8`: Reserved and two `u32`s), which nothing uses.

**[AccountParameter](Parameters/AccountParameter.md) AccountParameter.**

* **AccountName.** String: ANSI in the Outlook 2000 format **[O2000]**, UTF-16 in G2.

* **[O2000]** Outlook 2000's account test (message method `+0x40`, `0x3A877427`) reads only the account stamp, the named property `PidLidInternetAccountStamp` (`0x8581` in `PSETID_Common`) as `PT_STRING8` (`0x3A87745D`), cuts it at its first U+0001 character (`0x3A8774A9`) and compares what is left exactly with the parameter's AccountStamp (getter `0x3A526C2D`, field `+0x14`; compared at `0x3A8774C6`).
* **[O2002]** Outlook 2002's test (`+0x40`, `0x34AB2B8F`) works as Outlook 2003's below: it reads `PidLidInternetAccountName` (`0x8580`) and `PidLidInternetAccountStamp` (`0x8581`) as `PT_UNICODE` (`0x34AB2BD6`), finds the account through the account manager (`0x3496D7F0`, at `0x34AB2C76`), and compares its `PROP_ACCT_MINI_UID` (`0x00030003`, `0x34AB2CDB`) with the parameter's number (`0x34AB2CF1`). When the message lacks them, it gets an account another way (`0x34640444`, `0x3463FA94`).
* **[O2002–2007]** AccountName is a String like any other: UTF-16 from version 1000000, ANSI below ([§6.1](#61-format)).
* **[O2003]** The account test (`0x30612234`) reads the message's account from the named properties `PidLidInternetAccountName` (`0x8580`) and `PidLidInternetAccountStamp` (`0x8581`) in `PSETID_Common` (`{00062008-0000-0000-C000-000000000046}`), looks the account up through Outlook's account manager, and compares the account's `PROP_ACCT_MINI_UID` (`0x00030003`) with the number the AccountParameter gives (`0x30612384`). So accounts are matched by ID, not by name.
* **[O2007]** Outlook 2007's test (`+0x3C`, `0x303AD3D5`) is the same: the two properties come from entries `0x48` and `0x49` of the message's property list, the account manager finds the account (`0x30A2C8AA`), and its `PROP_ACCT_MINI_UID` (`0x00030003`, read at `0x303AD3B4`) is compared at `0x303AD3C6`; the other way goes through `0x301005A9` and `0x30075C08`.
* **[O2010]** Outlook 2010's test (`0x309FAE3C`) also matches by ID: it gets the account's `PROP_ACCT_MINI_UID` (`0x00030003`, `0x309FAF97`) and compares it with the AccountParameter's number (`0x309FAFA9`).
* **[O2013]** Outlook 2013's test (`0xEE9696`) is the same.
* **[O2016]** So is Outlook 2016's (`0x14100EB68`: `PROP_ACCT_MINI_UID` (`0x00030003`) at `0x14100ED8D`, compared at `0x14100EDA5`).

**[ProfileStampParameter](Parameters/ProfileStampParameter.md) ProfileStampParameter.**

* **Stamp.** GUID identifying the machine that "this machine" refers to. Files exported from the same machine carry the same GUID.
  * **[O2002]** When Outlook 2002 uploads such a rule to Exchange, it appends this GUID to the rule's `PR_RULE_PROVIDER` as 32 uppercase hex digits. A deferred action from that rule is then handled only on the machine whose ID matches (see [§6](#6-outlook-2002)).
  * **[O2003]** The Outlook 2003 Exchange store provider uses this computer's ID to pick out its rules in Cached Exchange Mode ([§7.7](#77-the-rules-message-and-cached-exchange-mode)).

**[O2007]** Outlook 2007's test (`0x302C4746`) compares the GUID with this computer's ID (`0x30A79CA8`), as Outlook 2003 does, and it still exports `HrGetRulesMachineID`. When it builds a server rule, it makes the provider name as Outlook 2010 does: `RuleOrganizer`, then `2` if the version is 1000000 or later (`0x3099DC41`, `0x3065CEE8`), then the rule's GUID as 32 hex digits (`0x3099DC54` onwards).

* **[O2010]** Outlook 2010 no longer exports `HrGetRulesMachineID` (its only rules export is `HrImportRules`), but its test (`0x30254D10`) still compares the GUID with this computer's ID, which it works out once and keeps at `0x30D0C378` (`0x301491C4`).
  * When it builds a server rule (`0x30A053FE`), the provider name is `RuleOrganizer`, then `2` if the version is 1000000 or later (`0x30A054E1`), then the rule's own GUID as 32 hex digits (`0x30A05495`, through the same conversion `0x3014925C` that makes this computer's ID string at `0x30D360EC`).
  * The rules list marks a rule whose GUID isn't this computer's (`0x30A04229`, used at `0x30A0CA74` and `0x30A02164`).
* **[O2013]** Outlook 2013 exports no rules functions at all. Its condition case is the same (`0xEDE554`), and it builds the provider name the same way (`0xEF2D81`; `2` from 1000000 at `0xEF2E5E`; the GUID at `0xEF2E1E`).
* **[O2016]** Outlook 2016 exports no rules functions either. Its condition case is in the same group (`0x140FFFA62`), and it builds the provider name the same way (`0x14101AD90`: `2` from 1000000 at `0x14101AF37`–`0x14101AF4F`, then the GUID as 32 hex digits through `0x140181790`).

**[AddressBookParameter](Parameters/AddressBookParameter.md) AddressBookParameter.**

* **Name.** String **[O2002]**: UTF-16 in G2, ANSI if written in an older format.

* **[O2002–2007]** The address book test (Outlook 2002: message method `+0x8C`, `0x34AB5A45`; Outlook 2003: `0x30613410`; Outlook 2007: case `0x305694ED`, `+0x88`, `0x302F204D`) fails unless the message's sender address is `PR_SENDER_EMAIL_ADDRESS_W` (`0x0C1F001F`; Outlook 2002: `0x34AB5A90`; Outlook 2003: `0x30613459`; Outlook 2007: `0x302F20C9`).
  * It opens the chosen container (`OpenEntry` with `MAPI_BEST_ACCESS`; the object must be a container, type `4`), gets its contents table with `MAPI_UNICODE`, and matches if `FindRow` finds a row whose `PR_EMAIL_ADDRESS_W` (`0x3003001F`) is the sender's address and whose `PR_ADDRTYPE_W` (`0x3002001F`) is the message's `PR_SENDER_ADDRTYPE_W` (`0x0C1E001F`) (Outlook 2002: `0x34AB5B57`; Outlook 2003: `0x306134A6`, `0x306134B7`; Outlook 2007: `0x302F2118`, `0x302F2129`, `0x302F21A0`).
* **[O2003–2007]** Outlook 2003 and 2007 read and write the parameter as Outlook 2002 does ([§7.1](#71-format), [§8.1](#81-format)).
* **[O2010]** Outlook 2010's test (`0x309FCF13`) does the same with the same Unicode properties: `PR_SENDER_EMAIL_ADDRESS_W` (`0x0C1F001F`), `PR_EMAIL_ADDRESS_W` and `PR_ADDRTYPE_W`.
* **[O2013]** Outlook 2013's test (`0xEEA320`) is the same, with the same three properties.
* **[O2016]** So is Outlook 2016's (`0x141011CE0`: `PR_SENDER_EMAIL_ADDRESS` (`0x0C1F001F`) at `0x141011D90`, `PR_EMAIL_ADDRESS` (`0x3003001F`), `PR_ADDRTYPE` (`0x3002001F`)).

**[AlertParameter](Parameters/AlertParameter.md) AlertParameter.**

* **Name.** String **[O2003]**: UTF-16 in every format that can hold `0x00F3` ("which is an *Alert E-mail*"), which needs version 1100000. The alert's name, a U+0001 character, and the text that identifies messages from the alert.

* **[O2003]** Outlook 2003 splits Name at the last U+0001 (`MsoWzIndexRight`). It shows the part before it as the alert's name (`0x30633648`), and looks for the part after it in the message's transport headers (`0x306336A5`, [§7](#7-outlook-2003)). In the sample (`Conditions/AlertCondition`) the second part is a GUID: `Alert from "Home" about "Documents (All Changes)"` U+0001 `{1D7EAA7A-B10A-485D-A8E9-5B3D611597E1}`.
* **[O2007–2010]** Outlook 2007 and 2010 are the same. Outlook 2007 splits with `MsoWzIndexRight` (`0x304F5AB9`, `0x304F5B42`) and searches `PR_TRANSPORT_MESSAGE_HEADERS` with `MsoWzStrStr` (`0x304E4C28`). Outlook 2010's test (`0x309F9759`) gets the part after the last U+0001 with `wcsrchr` (parameter method `+0x10`, `0x30A2CDEF`) and searches `PR_TRANSPORT_MESSAGE_HEADERS_W` for it with `wcsstr` (`0x3042A5F8`), which is case-sensitive.
* **[O2013]** Outlook 2013's test (`0xEEA4F7`, called from the case at `0xEDE60A`) is the same. The parameter (kind `0x25`, vtable `0x62D4B8`, the String class's serializer) finds the last U+0001 with `wcsrchr` (method `+0x10`, `0xEFF990`), and the headers are searched with `wcsstr` (`0x9B2BC8`).
* **[O2016]** Outlook 2016 is the same: its test reads `PR_TRANSPORT_MESSAGE_HEADERS_W` (`0x14100EAF7`) and searches it with `wcsstr` (`0x14100EB3A`), and the parameter finds the last U+0001 with `wcsrchr` (`0x141029DA8`).

**[FolderParameter](Parameters/FolderParameter.md) FolderParameter.**

* **SecondaryStore.** Added in version 970718 **[O98–2024]** (Outlook 2010: `0x309ECB43`, which sets it to `0` when loading an older stream; Outlook 2013: `0xEFD2B8`, check at `0xEFD324`; Outlook 2016: `0x14102A53C`, check at `0x14102A632`; Outlook 2019: `0x14158AC20`, check at `0x14158ACAB`), so it is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0) **[O2003]**. What sets it is in [§9.9](#99-evidence-for-each-element).

**[TemplateParameter](Parameters/TemplateParameter.md) TemplateParameter.**

`CTemplateParameter`. Used by `0x012F` (template path). Outlook 97 makes it with kind `0x05`, a class of its own (§3.2).

**[MessageParameter](Parameters/MessageParameter.md) MessageParameter.**

`CMessageParameter`. Used by `0x0130` (alert message text). Outlook 97 makes it with kind `0x0A`, a class of its own (§3.2).

**[SoundParameter](Parameters/SoundParameter.md) SoundParameter.**

Used by `0x0136` (sound file). Outlook 97 makes it with kind `0x0D`, a class of its own (§3.2). Outlook 2000 moves it to kind `0x1F` ([§5](#5-outlook-2000)).

**[ApplicationParameter](Parameters/ApplicationParameter.md) ApplicationParameter.**

`CLaunchFileParameter`. Used by `0x0149` (application path), with kind `0x20` from Outlook 2000 ([§5](#5-outlook-2000)).

**[StringParameter](Parameters/StringParameter.md) StringParameter.**

The plain String class. Outlook 2003's hidden action `0x014D` ("have server reply using *a specific message*") has kind `0x24`, which makes it **[O2003]**.

**[O2007]** Outlook 2007 still defines `0x014D` ("have server reply using *a specific message*") and runs it like "reply using a template" ([§8.5](#85-running-client-rules)); its definition record gives it parameter kind `0x24`, as in Outlook 2003. **[O2010–2024]** Outlook 2010–2024 no longer define `0x014D`, and their kind `0x24` is the coloured-flag class ([FlagColorParameter](Parameters/FlagColorParameter.md)).

**[FlagParameter](Parameters/FlagParameter.md) FlagParameter.**

* **[O98–2007]** Every later version reads and writes this layout the same way.
* **[O2007–2024]** Outlook 2007–2024 offer `0x0131` ("flag message for *action in a number of days*") only for rules on sent messages ([Rules §7.4](Rules.md#74-actions)).
* **[O2010–2024]** The serializer for kinds `0x0C` and `0x11` (Outlook 2010: `0x30A299CC`; Outlook 2013: `0xEFEBFE`; Outlook 2016: `0x14102D97C`; Outlook 2019: `0x14158D7B0`) writes Days, Action and IsCondition in that order.

**[CustomActionParameter](Parameters/CustomActionParameter.md) CustomActionParameter.**

**[O2013]** Outlook 2013 still reads and writes this layout (kind `0x16`, serializer `0xEFC5B8`), but no longer runs the action ([Rules §7.4](Rules.md#74-actions)). **[O2016]** So does Outlook 2016 (serializer `0x1410295E4`), and it doesn't run the action either (default case `0x1410007D5`).

**[RelevanceParameter](Parameters/RelevanceParameter.md) RelevanceParameter.**

**[O2013]** Outlook 2013 has no class for this layout. Kind `0x1C` and the kind `0` that its definition of `0x0145` ("add *number* to relevance") now has both create the plain String class (`0xEFA255`), so a `0x0145` parameter is read and written as Reserved and one String ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md)). **[O2016]** Outlook 2016 is the same (default case `0x141026339`).

**[ServerReplyParameter](Parameters/ServerReplyParameter.md) ServerReplyParameter.**

* **Name.** String: ANSI in the Outlook 2000 format **[O2000]**, UTF-16 in G2.

* **[O2002–2007]** Name is a String like any other: UTF-16 from version 1000000, ANSI below ([§6.1](#61-format)).
  * The server reply action is in the server-rule tables ([§6.3](#63-exchange-server-rules), [§7.3](#73-exchange-server-rules)); its client handler is the reply-with-template handler in Outlook 2000 (`0x3A874036`), 2002 (`0x34AA0B0B`), 2003 ([§7.4](#74-running-client-rules)) and 2007.
  * Outlook 2007's action switch (`0x302F1676`, table `0x302F167D`) sends `0x012F`, `0x0146` and `0x014D` to one case (`0x30282195`).
  * That case calls message method `+0xBC` (`0x304E5D9A`), which uses the same trace tags as Outlook 2010's reply-with-template handler `0x309FE4BC` (`0x6F747767`, `0x6F747768`, `0x6F74776B`).
  * On failure the case logs `0x6F6B7262`, as Outlook 2010's case does.
* **[O2010–2024]** Outlook 2010–2024 run `0x0146` ("have server reply using *a specific message*") with the reply-with-template handler again (Outlook 2010: `0x309E2E0D`; Outlook 2013: `0xEDF25B`; Outlook 2016: `0x14100048A`; Outlook 2019: `0x14155CA27`; shared with `0x012F`) and still send it to the server ([§9.3](#93-exchange-server-rules), [§10.3](#103-exchange-server-rules), [§11.3](#113-exchange-server-rules)).

**[ScriptParameter](Parameters/ScriptParameter.md) ScriptParameter.**

* **Name.** String **[O2002]**: UTF-16 in G2, ANSI if written in an older format. **[O2003]** The full name of the VBA procedure to run, such as `Project1.CustomMailMessageRule`. This is the string Outlook passes to VBA and shows in the rule.
* **Function.** String, like Name. **[O2003]** A second string from the same macro-list entry. Outlook stores and copies it but doesn't use it to run the script. Observed equal to Name.

* **[O2002]** Read and written as described above. The script action (`0x34AA0CDE`) opens the message as an Outlook item (`0x34AA07A0`), gets the text through parameter method `+0x18` (`0x34AB13C0`), which returns Name (`+0x14`, the first String the serializer `0x34AB1381` writes), runs it through VBA (`0x348A4C76`), and on failure reports error `0x1E025C` quoting it, as Outlook 2003 does.
* **[O2003]** Read and written as in Outlook 2002 ([§7.1](#71-format)). The name is not split between the two strings. The parameter object (kind `0x23`, vtable `0x30125330`) holds Name at `+0x14` and Function at `+0x8`, and serializes them in that order (`0x3060FB69`).
* **Running it.** The script action (`0x305FCE68`) gets the text through the element (`0x3061EB3E`, parameter method `+0x10` = `0x3060023A`), which returns Name only, and calls VBA with it (`0x303F11A7`). If that fails, the error (`0x1E025C`) quotes Name.
* **Choosing it.** The "select script" dialog (`0x3060FEB0`) lists the procedures from a list Outlook reads from its VBA project (`0x303F14E6`). Each entry has two strings of up to 255 characters, and choosing one (`0x3060FD1B`) copies the second (entry `+0xC`) into Name (`+0x14`) and the first (entry `+0`) into Function (`+0x8`). Outlook 2002's `0x34AB1343` does the same. The current choice is found by comparing Name. With no procedures, both strings are cleared (`0x3060FB55`).

**[O2007]** Read and written as in Outlook 2002 ([§8.1](#81-format)). The script action (`0x303A9FA0`) opens the message as an Outlook item (message method `+0xB4`), gets the text through the element (`0x30650F3F`, parameter method `+0x10`) and runs it; on failure it reports error `0x1E025C`, as Outlook 2003 does.

**[O2010]** Kind `0x23`, vtable `0x302214D0`. Name is at `+0x14` and Function at `+0x8`, serialized in that order (`0x309F8704`). The script action (`0x309E2FC7`, through `0x309FC331`) gets the text through the element (`0x30A0A819`) and parameter method `+0x10` (`0x309FF958`), which returns Name, and reports error `0x1E025C` on failure. So Outlook 2003 to 2010 all run Name.

**[O2013]** Outlook 2013 is the same: kind `0x23` (vtable `0x62D618`), serialized in the same order (`0xEFDF2B`), and the script case (`0xEDF3E4`) reports error `0x1E025C` (`0xEDF42C`). **[O2016]** So is Outlook 2016: serializer `0x14102C16C`, script case `0x1410006E0`, error `0x1E025C` at `0x14100072A`.

**[FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md) FlagForFollowUpParameter.**

**[O2007–2010]** What the action does (Outlook 2007: `0x304E5750`; Outlook 2010: `0x309FC6B4`):

  * Values `1`–`6` look up a start and due date rule in a table (Outlook 2007: `0x30B64330`; Outlook 2010: `0x30DDFE88`, read at `0x309CA328`; indexed by FollowUp), so `5` and `6` are also valid, though the samples use only `1`–`4`. Outlook 2010's table names them "This Month" and "Next Month" (strings `0x2E016F`–`0x2E0175`).

**[O2010]** Kind `0x27`. The action's case (`0x309E2ECB`) calls `0x309FC6B4`, described above. It has the same branches: complete (`0x309FC83B`), no date (`0x309FC930`) and the dated values.

* **[O2013]** Kind `0x27` (serializer `0xEFF2E8`). The action's case (`0xEDF30B`) calls `0xEEBB92`, which has the same branches as Outlook 2010's: complete (`0xEEBD15`), no date (`0xEEBE06`) and the dated values.
* **[O2016]** Kind `0x27` again (serializer `0x14102E410`). The action's case (`0x1410005C3`) calls `0x141012220`, which has all 13 of `0xEEBB92`'s trace tags in the same order and the same branches: "complete" (`10`, `0x141012494`), "no date" (`7`, `0x141012621`) and the dated values.
  * It sets the same property slots in the same order: Outlook 2016 still calls setters for most of them, but writes slots `0x38`, `0x40`, `0x42`, `0x43` and `0x45` straight into the property array (slot × `0x18`, for example `0x141012363` and `0x141012600`), where Outlook 2013 calls a setter.
  * The values are the same: on "complete" slot `0x25` = `1`, `0x3F` = `2` and `0x41` = `1`; otherwise `0x25` = `2` and `0x33` = `6`.

**[RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md) RetentionPolicyParameter.**

**[O2010]** Kind `0x2B` (class vtable `0x30A0147C`, object size `0x28`), new in Outlook 2010.

* Its serializer (`0x30A01374`) writes Reserved, the 16-byte GUID and then Name as a String (so String8 below version 1000000, though `0x0153` itself needs `0x140000`).
* In memory the object also holds a retention period (`+0x24`), which isn't written: Outlook fills it in from the policy.
* The action sets the message's `PR_POLICY_TAG` (`0x30190102`) to PolicyId and `PR_RETENTION_PERIOD` (`0x301A0003`) to that period (`0x309FA596`).
* Its server form is two `OP_TAG` actions for the same two properties (`0x30A1F746`).
* The UI text is "apply retention policy: %s", with the placeholder "retention policy".

**[O2013]** The same: kind `0x2B` (vtable `0xEFB378`), serializer `0xEFE288`, action case `0xEDF4CC`, server form `0xEF9174`, and the same UI text. **[O2016]** The same again: kind `0x2B` (vtable `0x1416CD108`), serializer `0x14102C5E4`, action case `0x1410007C7`, server form `0x141023936`, and the same UI text.

**[FlagColorParameter](Parameters/FlagColorParameter.md) FlagColorParameter.**

* **Color.** **[O2003]** The flag colour, chosen from a list of six colours, `1`–`6`: a `PR_FLAG_ICON` value (`1` = purple … `6` = red), which the action writes to the message ([§7.4](#74-running-client-rules)). Outlook 2003 shows the colour's name, or nothing for `0`; a colour of `0` removes the colour.
  * **[O2007]** Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md)).
  * **[O2010–2024]** Kind `0x24` in Outlook 2010–2024 (class size `0xC` in the 32-bit builds; Outlook 2013's serializer: `0xEFC33D`; Outlook 2016's: `0x141029350`; Outlook 2019's: `0x141589DE0`).

### 2.10 Versions and compatibility

Supports [Rules §9](Rules.md#9-versions-and-compatibility).

**Version words** ([Rules §9.1](Rules.md#91-version-words)).

* **[O2002]** When loading, Outlook 2002 raises the index until its table entry is at least the low 24 bits. It raises both parts when it upgrades the rules, and uses the stamp at that index as the default format for "Export Rules".
* **[O2003]** Outlook 2003 does the same. A stamp it doesn't know, such as Outlook 2010's `0x140000`, gets index 7, whose table entry is `0`, so its default export then writes a G0s stream ([Rules §3.1](Rules.md#31-generations)). A new profile starts with `0x0010C8E0` (index 0) until the index is next set.
* **[O2007]** Outlook 2007's table has `0x140000` at index 6, so it knows Outlook 2010's stamp ([Rules §3.3](Rules.md#33-version-stamps)). Otherwise it handles the word as Outlook 2003 does: the loader (`0x3078B761`) recomputes the index when the table entry is below the low 24 bits, the index is the position of an exact match or the table's length, 7, for an unknown stamp (`0x309BB31C`), and the entry at index 7 is `0`. Its getter for the stamp at the index is `0x304DDCF4`, and "Upgrade Now" raises WriterVersion and every rule (`0x304EC800`).
* **[O2007–2024]** When the rules are below 1000000 and there are rules, Outlook asks before going on (message `0x390030`) and on Yes raises them to its own stamp: Outlook 2007 to 1200000 (`0x304EC7D3`), Outlook 2010 to `0x140000` (`0x30A19FA4`), and Outlook 2013 and 2016 also to `0x140000` (Outlook 2013: `0xF24A81`; Outlook 2016: `0x14106205E`, in `0x141061FE0`, which also fails with `MAPI_E_USER_CANCEL` on Cancel and raises the version without asking when there are no rules).
  * In Outlook 2010, Cancel fails with `MAPI_E_USER_CANCEL`, and with no rules the version is raised without asking (`0x30A19FD6`); Outlook 2007 handles them the same way (`0x304EC764`): Cancel fails with `MAPI_E_USER_CANCEL` (`0x304EC758`), and with no rules it raises the version without asking (`0x30287D06`).
  * One difference: when Outlook 2007 counts the rules, it doesn't count a first rule whose name starts with `#NET` (`0x304DC1F9`, comparing through `MSO.DLL` ordinal 639 at `0x3099DF4B`), so a profile holding only the Net Folders rule is raised without asking. Outlook 2010 counts every rule.
  * Outlook 2007 calls the prompt in four places.
    * Three match Outlook 2010's by their trace tags: next to the Create Rule code (`0x304DBA89`; Outlook 2010: `0x309DF763`), the folder pass of Run Rules Now (`0x304DD27C`; Outlook 2010: `0x309E4707`), and the Rules and Alerts code that loads a store's rules (`0x304E8655`; Outlook 2010: `0x30A073F3`).
    * The fourth (`0x3066846B`, reached from `0x3079CF7E` through `0x3028A116` and `0x304F53F2`) has no counterpart in Outlook 2010, whose code has none of its trace tags.
    * It is in `0x306683E9`, which sets up an object: it loads a store's rules (`0x30A28A12`, at `0x3066843A`), asks (`0x3066846B`), and then records "sent to" (`0x00CC`, `0x30668483`) or "from" (`0x00CB`, `0x30668499`), depending on its fourth argument.
    * It is called at `0x304F54EC`, and its chain of callers (`0x3028A116`, `0x3079CF7E`, the latter called at `0x3080BD9B` and `0x308DB28C`) passes `VARIANT`s (`VariantInit`, `VariantClear`).
    * **[Inferred]** It is the Organize pane's "Create a rule to always move messages from / sent to", which Outlook 2010 no longer has: Outlook 2007's resources name such rules `Move messages sent from <0w> to <1w>` and `Move messages sent to <0w> to <1w>`.
  * Outlook 2010 calls it (`0x30A19FA4`) after loading the rules in three places: the folder pass of Run Rules Now (`0x309E452B`, used as a callback at `0x309E48A7`), the Rules and Alerts code that loads a store's rules (`0x30A07380`, called at `0x30A09EFD`), and code next to the Create Rule dialog (`0x309DF763`; the dialog, 3002, is created at `0x309DFA12`).
* **[O2010]** Outlook 2010 handles the word the same way.
  * Its loader recomputes the index when the table entry is below the low 24 bits (`0x302E6770`), the index is the position of an exact match or the table's length, now 8, for an unknown stamp (`0x3015D6D2`), and the entry at index 8 is `0`.
  * The getter for the stamp at the index is `0x30A03F05`.
  * The upgrade routine (`0x30A04993`) raises WriterVersion and every rule to the stamp it is given; "Upgrade Now" passes `0x140000`, and the button is enabled only while WriterVersion is below `0x140000` (`0x30A00761`).
  * The Options dialog's advice now reads "unless you also use Outlook 2002 or earlier".
* **[O2013]** Outlook 2013 does the same. Its loader recomputes the index at `0xEF11F2`, an unknown stamp still gets index 8 (`0x570F50`), "Upgrade Now" still passes `0x140000` (`0xF0EDC1`) and is enabled only below it (`0xF0ED7B`), and the Options dialog (2322) is unchanged. So Outlook 2013 never raises rules to `0x150000`.
* **[O2016]** Outlook 2016 does the same. Its loader recomputes the index at `0x141018162`, an unknown stamp still gets index 8 (`0x14019F0C4`), and the routine that **[Inferred]** is "Upgrade Now" passes `0x140000` (`0x141043571`). It never raises rules to `0x150000` either. Outlook 2010–2016 start a new profile's WriterVersion at index 0 (Outlook 2016: `0x14019F095`), as Outlook 2003 does, and the loader raises it to 6 the next time it reads the rules ([§11.1](#111-format)).
* **[O2019]** Outlook 2019 does the same: the loader recomputes the index at `0x141573F02`–`0x141573F24`, the upgrade routine has `0x140000` built in (`0x141576E84`), and new profiles start at index 0 (`0x140343AC1`) ([§12.1](#121-format)).
* **[O2021]** So does Outlook 2021 (upgrade routine `0x141591568`, new profiles `0x1402D156C`).
* **[O2024]** So does Outlook 2024 (upgrade routine `0x14174823C`, new-profile constructor `0x140487C40`).

**Outlook 2000's save version** ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).

**[O2000]** Outlook 2000 keeps a "save version" with its rules and writes that stamp, not its own:

**[O2002–2016]** Outlook 2002 and later replace the save version with WriterVersion ([Rules §9.1](Rules.md#91-version-words)) and each rule's own VersionStamp ([Rules §5.1](Rules.md#51-ruleheader)). They keep the per-element version check: a rule is left out of an export to a version that can't hold its elements ([Rules §9.4](Rules.md#94-exporting-to-older-formats)), and an export at exactly 970812 writes at most one parameter per element ([Rules §5.3](Rules.md#53-element); Outlook 2010: `0x3015EE4E`; Outlook 2013: `0xEF3781`; Outlook 2016: `0x14101CECE`).

**Outlook's own copy (`PidTagRwRulesStream`) and exported `.rwz` files** ([Rules §9.2](Rules.md#92-a-rules-own-version)). In Outlook 2003 both are written by the same code with the same layout; only the mode differs (Outlook's own copy keeps rule VersionStamps and ServerRuleIds, [§7.7](#77-the-rules-message-and-cached-exchange-mode)).

* Outlook 2010 and 2013 work the same way. Their rule serializers take a mode (Outlook 2013: `0xEF0770`).
  * The rules in the mailbox are loaded and saved in mode `0` (Outlook 2010: `0x3015BD11`, `0x3015DEAE`; Outlook 2013: `0x7ED170`, `0xEF1785`), which writes every rule's VersionStamp and ServerRuleId whatever the version, as Outlook 2003's own-copy mode does.
  * Export Rules uses mode `4` (Outlook 2010: `0x30A081DE`; Outlook 2013: `0xF12230`): it writes those two fields only from 1000000, and writes the target version as each rule's VersionStamp (Outlook 2013: `0xEF079C`).
  * Import uses mode `2` (Outlook 2010: `0x30A09957`; Outlook 2013: `0xF12456`), which reads them only from 1000000 and clears ServerRuleId (Outlook 2013: `0xEF0988`).
* So at the same G2 version the two differ only in the rules' VersionStamps: the mailbox copy keeps each rule's own stamp (1000000 for a new rule until it is upgraded), and an export writes the target stamp. **[Inferred]** That is why every sample, all of them exports, has rule stamps equal to the header's.
* Outlook 2016 uses the same modes: the mailbox copy is loaded in mode `0` (`0x14051CAD2`), Import Rules uses mode `2` (`0x14104A4B5`) and Export Rules mode `4` (`0x14104A1AB`).
* So does Outlook 2019 (`0x1407CFC45`, `0x1415AB17A`, `0x1415AAE6B`), which adds mode `8` for its `ClientRules` message: it writes like mode `0` and, when loading, clears ServerRuleIds and keeps only the rules the server can't hold ([§12.2](#122-the-clientrules-message)).
* **[O365]** Microsoft 365 uses the same modes ([§15.1](#151-format)).

### 2.11 How Outlook uses rules

Supports [Running rules](Running.md), [Exchange server rules](ServerRules.md), [Outlook's copy of the rules](Storage.md), [The Rules Wizard](RulesWizard.md) and [Importing from Outlook Express](Import.md). The evidence for these is in the sections for each version, where it was traced:

* Outlook 97 [§3.3](#33-server-rules)–[§3.4](#34-the-rule-evaluator);
* Outlook 98 [§4.1](#41-server-forms-of-elements)–[§4.4](#44-running-client-rules);
* Outlook 2000 [§5](#5-outlook-2000);
* Outlook 2002 [§6.3](#63-exchange-server-rules)–[§6.6](#66-outlook-express-rule-import);
* Outlook 2003 [§7.3](#73-exchange-server-rules)–[§7.9](#79-out-of-office-rules);
* Outlook 2007 [§8.4](#84-exchange-server-rules)–[§8.7](#87-rules-and-alerts-dialogs);
* Outlook 2010 [§9.3](#93-exchange-server-rules)–[§9.6](#96-rules-and-alerts-dialogs);
* Outlook 2013 [§10.3](#103-exchange-server-rules)–[§10.6](#106-rules-and-alerts-dialogs).


**The definitions' extra fields** ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).

* **The flag at `+0x20`: "the wizard may offer this element"** ([§3.1](#31-element-definitions)). Outlook 97–2000 never read it.
  * In Outlook 2002 and 2003, a search of the virtual calls made on a definition reached through an element or the ID lookup (`0x306335E1`) found one reader: Outlook 2003 reads `+0x20` to build the description of `0x00F3` ("which is an *Alert E-mail*"), the one element where it is `0` (getter at vtable slot `0x4` of the definition class `0x30126BB0`, called at `0x30621993`).
  * Outlook 2010 and 2013 copy `+0x20` into the definition object (`+0x1C`; Outlook 2013: `0x570C2B`) and read it in definition slot `+0x4` (Outlook 2010: `0x30A2C259`; Outlook 2013: `0xEF9986`).
  * That method returns true when the flag is clear, which is only `0x00F3`'s case, and for the InfoPath elements (`0x00F4`, `0x0218`) when InfoPath isn't available; Outlook 2013's also returns true for `0x013F` ("perform *a custom action*").
  * So `+0x20` means "the wizard may offer this element", and slot `+0x4` says when it may not.
  * Its callers are the wizard's element lists (Outlook 2010: `0x309E50EC`, `0x309EBA06`; Outlook 2013: in `0xEFFAF4`, `0xF04FFE` and `0xF064E6`, for example `0xF0658A`).
  * For each definition, a list first asks slot `+0x18` whether the element may be used, and then leaves the element out if slot `+0x4` returns true, unless the rule already contains it.
  * They iterate the tables through `0xEFAE0B`, so a search for virtual calls on a definition reached from an element or the ID lookup doesn't find them.
  * **[O2016]** Outlook 2016's hide test (`0x141025930`) still returns true when the flag is clear and for `0x013F`, but no longer checks InfoPath, and its element list (`0x1410385B8`) asks "may this element be used" and then the hide test in the same way ([§11.2](#112-definitions-and-parameters)).
  * **[O2019]** Outlook 2019's hide test (`0x141586670`) is the same as Outlook 2016's, and its element list (`0x141597B78`) asks the same two methods in the same order ([§12.3](#123-definitions-and-parameters)).
  * **[O365]** Microsoft 365's hide test (`0x141B79A40`) has the same logic as Outlook 2024's, and its definition records are byte-identical to Outlook 2024's ([§15.3](#153-definitions-and-parameters)).
* **The field Outlook 2002 added: server-only actions** ([§6.2](#62-definitions-and-parameters)).
  * In Outlook 2002 and 2003 the definition's availability method calls its getter through the definition's own vtable (Outlook 2002: getter `0x34ACD593`, method `0x34ACC1AD`; Outlook 2003: definition object `+0x24`, getter `0x30632403` in vtable slot `0xC`, method `0x30632356` in slot `0x10`). With a non-zero argument the method refuses the elements whose field is set. The callers in Outlook 2003 weren't followed.
  * Outlook 2010 and 2013 still set it only for `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"); its getter is slot `0x14` of the definition class (`0x3010E2DC`, which is shared with other classes by folding; Outlook 2013: `0x45578E`).
  * In Outlook 2010 and 2013 the getter's caller is slot `+0x18`, the "may this element be used" check (Outlook 2010: `0x30A2C1AB`; Outlook 2013: `0xEF99F8`, call at `0xEF9A0C`): with a non-zero argument it refuses the elements whose field is set.
  * The wizard's element lists pass a flag of the wizard object (`+0x914`, set when the wizard is created, Outlook 2013: `0xF25103`).
    * The flag is "the rules object's state word (`+0x5C`) is `0x10`" (Outlook 2013: `0xF03D79`, `0xF13CBB`, `0xF14005`; rule method `+0x20` gets the same test at `0xF10203`).
    * Outlook sets `0x10` when opening the Inbox's server rules table (`PR_RULES_TABLE` as `IExchangeModifyTable`, Outlook 2013: `0x5718FA`) fails with `E_NOINTERFACE`, that is, when the store has no Exchange server rules (Outlook 2010: `0x3015C592`, set at `0x3015CF2E`; Outlook 2013: `0x5715D3`, set at `0x571D4C`).
    * The same state also skips the comparison with the server's rules (Outlook 2013: `0x5715A1`).
  * So the wizard hides redirect and server reply in a store without server rules, such as a PST. **[Inferred]** The field therefore marks the actions that only the Exchange server can carry out.
  * Outlook 2016 and 2019 pass the same flag: every routine that creates the wizard passes "the rules object's state is `0x10`" (Outlook 2016: wizard constructor `0x141062234`, flag at `+0xF7C`, callers testing the state at `0x141030794`, `0x141049CC8` and `0x14104AFC5`; Outlook 2019: constructor `0x1415C2D50`, flag at `+0x1094`, tests at `0x14159033A`, `0x1415AA905` and `0x1415ABDE5`), and the element lists pass that flag to "may this element be used" (Outlook 2016: `0x141038635`; Outlook 2019: `0x141597C0D`). So they also hide redirect and server reply in a store without server rules.
  * **[O2021]** Outlook 2021's element list (`0x14156B4A0`) passes the same flag (`+0x10C4`, [§13.3](#133-definitions-and-parameters)).
  * **[O2024]** So does Outlook 2024's (`0x14172E514`, [§14.3](#143-definitions-and-parameters)).
  * **[O365]** Microsoft 365's wizard tests state `0x10` in four places and passes the result to the same routine ([§15.3](#153-definitions-and-parameters)).
---
## 3. Outlook 97 (RULESWIZ.DLL)

`docs/Internals/RULESWIZ.DLL` is the Outlook 97 Rules Wizard add-in: a 32-bit DLL that statically links MFC. It was disassembled with `objdump`, starting from the MFC runtime-class records for `CRule`, `CRuleElement` and `CRuleComponent` and following their vtables. Code addresses are given so the work can be checked.

| Item | Address |
|---|---|
| `CRuleElement` runtime class (size `0x54`, schema 0) | `0x10084DF0` |
| `CRuleElement::Serialize` | `0x1003B475` |
| `CRule::Serialize` | `0x100334A9` |
| Parameter base `Serialize` (writes Reserved) | `0x10032DC9` |
| Parameter factory (definition kind → class) | `0x100492B6`, jump table `0x1006E2C0` |
| Element definition table, built in code | `0x1000629A`–`0x10008437` |
| Element ID → definition lookup | `0x1004A866` |
| Upload of rules to the Exchange server (sets ServerRule) | `0x10043185`, `0x10035A8D` |
| The Rules Wizard window's server update | `0x1003A9AF` |
| Uploading one rule: its restriction and actions | `0x10042E2F` |
| Counting and converting the Inbox Assistant's rules | `0x10044800`, `0x10044842` |

### 3.1 Element definitions

Outlook 97 builds one definition object per element. Its fields are:

* `+0x08`: a group letter: `C` for conditions, `A` actions, `X` exceptions, `E` for `0x0190` ("apply this rule *after the message arrives*"), `I` for `0x0064` ("for each *message*").
* `+0x0C`: the parameter kind.
* `+0x10`: the element's place in a rule: `0x3xx` for conditions, `0x4xx` for actions, `0x5xx` for exceptions. A rule keeps its elements sorted by it (§3.6). The getter is `0x1003B7C8`.
* `+0x18`: two packed 16-bit values ("Pair").
* `+0x1C`: the client-only flag. It matches the client-only column of [Rules §7.8](Rules.md#78-element-names-and-server-support) for every Outlook 97 element.
* `+0x20`, `+0x24`: two more flags.
  * Outlook 97 sets them in its constructors and copy constructor, but no code reads them: every read of those offsets in `RULESWIZ.DLL` belongs to another class **[O97]**.
  * No reader was found in Outlook 98 or 2000 either.
  * They have no effect on the file format.
  * In Outlook 2000's tables, `+0x24` is `0` for `0x00E3`–`0x00ED`, `0x013E`–`0x0143`, the exceptions `0x020F`–`0x0213` and the exception `0x020A` ("except if it has an attachment"), and `1` for every other element, including the ones Outlook 2000 added.
* `+0x28`: the string ID of the UI text, for example "with %s in the subject". Two more strings come from it: text + `0x3E8` is the placeholder shown underlined until a value is chosen ("specific words"), and text + `0x7D0` is the prompt in the edit dialog ("Specify a word or phrase to search for in the subject:").

The definition class is `CRuleComponent` (runtime class `0x10084F00`, size `0x30`). For `0x0064` ("for each *message*") the placeholder is "message" and the prompt is "Select a message type:".

Pair is a pair of masks that decide where the wizard offers an element **[O97]**:

* The first value is the **item types** the element applies to, matched against the rule's `0x0064` ("for each *message*") ItemTypes ([ItemTypeParameter](Parameters/ItemTypeParameter.md)).
* The second value is the **events** it can be used with, matched against the rule's `0x0190` ("apply this rule *after the message arrives*") flags ([EventParameter](Parameters/EventParameter.md)): `0x1` = arrives, `0x4` = sent.

The rule's own mask is built from those two elements. An element is offered, and a rule is consistent, only if both of its values overlap the rule's. For example, "notify me when it is read" and "Cc the message to" have events `4`, so they're only offered for rules on sent messages.

Bit `0x2` of either value is never set in the rule's mask by Outlook 97. In the item-type value it would be an item type Outlook 97 never defines. In the event value, the rule's events are copied as `0x1` → `0x1` and `0x4` → `0x4`, and the third event ("after the server receives", `0x8`) is never mapped. **[Inferred]** Bit `0x2` was meant for that third event.

| ID | Group | Kind | Pair | Client-only | `+0x20`/`+0x24` | Outlook 97 text |
|---|---|---|---|---|---|---|
| `0x0064` | I | `0x0E` item type | 7, 7 | | 1/1 | For each %s |
| `0x00C8` | C | — | 7, 3 | | 1/1 | sent directly to me |
| `0x00C9` | C | — | 7, 3 | | 1/1 | sent only to me |
| `0x00CA` | C | — | 7, 3 | | 1/1 | where my name is not in the To box |
| `0x00CB` | C | `0x01` address (OR) | 7, 3 | | 1/1 | from %s |
| `0x00CC` | C | `0x01` address (OR) | 7, 7 | | 1/1 | sent to %s |
| `0x00CD` | C | `0x09` words | 7, 7 | | 1/1 | with %s in the subject |
| `0x00CE` | C | `0x09` words | 5, 7 | | 1/1 | with %s in the body |
| `0x00CF` | C | `0x09` words | 5, 7 | | 1/1 | with %s in the subject or body |
| `0x00D0` | C | `0x11` flag (condition) | 1, 3 | | 1/1 | flagged for %s |
| `0x00D2` | C | `0x06` importance | 7, 7 | | 1/1 | marked as %s |
| `0x00D3` | C | `0x07` sensitivity | 7, 7 | | 1/1 | marked as %s |
| `0x00D7` | C | `0x08` category | 7, 7 | ✓ | 1/1 | assigned to %s |
| `0x00DC` | C | — | 7, 3 | | 1/1 | which is an Out of Office message |
| `0x00DE` | C | — | 1, 7 | | 1/1 | which has an attachment |
| `0x00DF` | C | `0x13` form properties | 1, 7 | ✓ | 1/1 | with %s of documents or forms |
| `0x00E0` | C | `0x14` size | 1, 7 | | 1/1 | with a size %s |
| `0x00E1` | C | `0x15` time | 1, 3 | | 1/1 | received %s |
| `0x00E2` | C | — | 7, 3 | | 1/1 | where my name is in the Cc box |
| `0x00E3` | C | — | 7, 3 | | 0/0 | where my name is in the To or Cc box |
| `0x00E4` | C | `0x17` form type | 1, 7 | | 1/0 | uses the %s form |
| `0x00E5` | C | `0x09` words | 1, 7 | ✓ | 1/0 | with %s in the recipient's address |
| `0x00E6` | C | `0x09` words | 1, 1 | | 1/0 | with %s in the sender's address |
| `0x012C` | A | `0x04` folder | 7, 3 | | 1/1 | move it to the %s folder |
| `0x012D` | A | — | 7, 3 | | 1/1 | delete it |
| `0x012E` | A | `0x02` address (AND) | 7, 3 | | 1/1 | forward it to %s |
| `0x012F` | A | `0x05` path | 7, 3 | ✓ | 1/1 | reply using %s |
| `0x0130` | A | `0x0A` message | 7, 3 | ✓ | 1/1 | notify me using %s |
| `0x0131` | A | `0x0C` flag (action) | 7, 7 | ✓ | 1/1 | flag message for %s |
| `0x0132` | A | — | 7, 3 | ✓ | 1/1 | clear the Message Flag |
| `0x0133` | A | `0x08` category | 7, 7 | ✓ | 1/1 | assign it to the %s category |
| `0x0136` | A | `0x0D` path | 7, 3 | ✓ | 1/1 | play %s |
| `0x0137` | A | `0x06` importance | 7, 7 | ✓ | 1/1 | mark it as %s |
| `0x0138` | A | `0x07` sensitivity | 7, 4 | ✓ | 1/1 | mark it as %s |
| `0x0139` | A | `0x04` folder | 7, 7 | | 1/1 | move a copy to the %s folder |
| `0x013A` | A | — | 7, 4 | ✓ | 1/1 | notify me when it is read |
| `0x013B` | A | — | 7, 4 | ✓ | 1/1 | notify me when it is delivered |
| `0x013C` | A | `0x10` address (AND, Cc) | 7, 4 | | 1/1 | Cc the message to %s |
| `0x013E` | A | `0x12` defer | 7, 4 | ✓ | 1/0 | defer delivery by %s minutes |
| `0x013F` | A | `0x16` custom action | 7, 7 | ✓ | 1/0 | perform %s |
| `0x0140` | A | — | 0, 0 | | 0/0 | *(none)* |
| `0x0190` | E | `0x0F` event | 7, 7 | | 1/1 | Apply this rule %s |

Each exception `0x01F4`–`0x0212` has the same kind as its condition (+300). Its text is the "except …" form, for example "except if sent directly to me".

### 3.2 Parameter classes

The parameter factory (`0x100492B6`) is a method of the element's definition. It switches on the definition's kind (`+0x0C`) through the jump table at `0x1006E2C0` and returns a new parameter object. The harness ran it for every element in Outlook 97's tables, reached through the application's definition tables (`0x1003DC79`, lookup `0x1004A866`), and read each object's vtable (`test_parameter_classes` in `tests/test_ruleswiz.py`). Elements with the same vtable are one class. Outlook 97 has no names for these classes: their runtime class is `CObject`'s.

| Vtable | Kinds | Elements (with their exceptions) | Layout after Reserved | Page |
|---|---|---|---|---|
| `0x100702E0` | `0x01`, `0x02`, `0x10` | `0x00CB`, `0x00CC`, `0x012E`, `0x013C` | ADRLIST, MatchAny, IsCc | [AddressParameter](Parameters/AddressParameter.md) |
| `0x100711C0` | `0x04` | `0x012C`, `0x0139` | [Rules §8](Rules.md#8-parameters) | [FolderParameter](Parameters/FolderParameter.md) |
| `0x10074040` | `0x05` | `0x012F` | one CString | [TemplateParameter](Parameters/TemplateParameter.md) |
| `0x100716A8` | `0x06` | `0x00D2`, `0x0137` | `u32` | [ImportanceParameter](Parameters/ImportanceParameter.md) |
| `0x100737C0` | `0x07` | `0x00D3`, `0x0138` | `u32` | [SensitivityParameter](Parameters/SensitivityParameter.md) |
| `0x100706D8` | `0x08` | `0x00D7`, `0x0133` | one CString | [CategoryParameter](Parameters/CategoryParameter.md) |
| `0x100743E0` | `0x09` | `0x00CD`, `0x00CE`, `0x00CF`, `0x00E5`, `0x00E6` | one CString | [WordParameter](Parameters/WordParameter.md) |
| `0x10071F28` | `0x0A` | `0x0130` | one CString | [MessageParameter](Parameters/MessageParameter.md) |
| `0x10074008` | `0x0C`, `0x11` | `0x0131`, `0x00D0` | Days, Action, IsCondition | [FlagParameter](Parameters/FlagParameter.md) |
| `0x10071028` | `0x0D` | `0x0136` | one CString | [SoundParameter](Parameters/SoundParameter.md) |
| `0x10071BC0` | `0x0E` | `0x0064` | ItemTypes, default `1` | [ItemTypeParameter](Parameters/ItemTypeParameter.md) |
| `0x10070EB8` | `0x0F` | `0x0190` | event Flags | [EventParameter](Parameters/EventParameter.md) |
| `0x10070B48` | `0x12` | `0x013E` | [Rules §8](Rules.md#8-parameters) | [DeferParameter](Parameters/DeferParameter.md) |
| `0x10071670` | `0x13` | `0x00DF` | CString, `CArray` of 112-byte document-property objects, then the message-class list | [FormParameter](Parameters/FormParameter.md) |
| `0x10073C40` | `0x14` | `0x00E0` | two `u32` | [SizeParameter](Parameters/SizeParameter.md) |
| `0x10074210` | `0x15` | `0x00E1` | [Rules §8](Rules.md#8-parameters) | [TimeParameter](Parameters/TimeParameter.md) |
| `0x100709F8` | `0x16` | `0x013F` | [Rules §8](Rules.md#8-parameters) | [CustomActionParameter](Parameters/CustomActionParameter.md) |
| `0x10074368` | `0x17` | `0x00E4` | [Rules §8](Rules.md#8-parameters) | [FormTypeParameter](Parameters/FormTypeParameter.md) |

The CString classes derive from one class (vtable `0x10070710`, constructor `0x10032D09`), which kinds `0x03` and `0x0B` create as it is; no element has those kinds. Kind `0`, which every element without a parameter has, gets it too: `0x00C8`, `0x00C9`, `0x00CA`, `0x00DC`, `0x00DE`, `0x00E2`, `0x00E3`, `0x012D`, `0x0132`, `0x013A`, `0x013B`, `0x0140`, `0x01F4`, `0x01F5`, `0x01F6`, `0x0208`, `0x020A`, `0x020E` and `0x020F` (`test_an_element_without_a_parameter_gets_the_plain_string_class`). So a non-zero NumberOfParameters on one of them makes Outlook 97 read Reserved and a CString (§3.6). The address kinds differ only in what the factory sets: MatchAny and IsCc. Kind `0x11`'s case sets IsCondition (`0x100460C3` with `1`), and kind `0x0C`'s doesn't.

### 3.3 Server rules

A rule can run on the Exchange server only if all three of these hold **[O97]**:

* it has at least one action;
* none of its elements is client-only (`+0x1C`); and
* it doesn't run "after I send the message" (event flag `0x4`).

Otherwise Outlook warns that the rule "is a client-only rule, and will process only when Outlook is running".

### 3.4 The rule evaluator

The client-side evaluator (`0x100122CF`) switches on the element ID and runs one test against the message.

* Message-class tests: "is a meeting" means `IPM.Appointment` or `IPM.Schedule.Meeting.Request`; "is a task" means `IPM.Task` or `IPM.TaskRequest`.
* "Sent directly to me" reads `PR_MESSAGE_TO_ME`, and "my name in the Cc box" reads `PR_MESSAGE_CC_ME`.

The evaluator also handles IDs that aren't in the definition table, so the wizard can't create them:

| ID | Exception | Test |
|---|---|---|
| `0x00D4` | `0x0200` ("except where my name is in the To box and it is a meeting") | my name is in the To box **and** it is a meeting |
| `0x00D5` | `0x0201` ("except where my name is not in the To box and it is a meeting") | my name is **not** in the To box **and** it is a meeting |
| `0x00DA` | `0x0206` ("except if sent to *people or public group* as Cc") | sent to the element's addresses as Cc recipients: the recipient test with `PR_RECIPIENT_TYPE` = 2 (`MAPI_CC`) |
| `0x00DB` | `0x0207` ("except if sent to *people or public group*") | sent to the element's addresses: the same recipient test as "sent to" (`0x00CC`), To and Cc recipients |

None of these IDs is in Outlook 97's definition table, so Outlook 97 can't load a file that contains them. Run with "my name in the To box" (`0x00C8`) changed to `0x00D4`, `0x00D5` or `0x0200`, or "sent to" (`0x00CC`) to `0x00DA` or `0x00DB`:

* it refused the rules file with "has a bad format." (§3.6);
* it refused an export with `0x00DA` in the Rules Wizard's Import with "The file you are trying to import has an improper format. No rules were added."

So `0x00DA` and `0x00DB` were also run with the ID changed in the evaluator instead (at `0x100122CF`), on a loaded "sent to" rule with its address list:

* `0x00DA` matched only a Cc recipient (`PR_RECIPIENT_TYPE` `2`) with the address's search key;
* `0x00DB` matched a To or a Cc recipient, as `0x00CC` does, and never a Bcc one;
* `0x0206` excepted only a Cc recipient, and `0x0207` To and Cc, as `0x01F8` does.

Readers SHOULD still accept them.

**Why Outlook 97 has no layout for `0x00DA` and `0x00DB`.** Read in the code, and run where it says so.

* The definition table is built at `0x1000625A` by 65 calls to the definition constructor `0x10008696`, each with a constant ID. None is `0x00DA`, `0x00DB`, `0x0206` or `0x0207`. A definition's own `Serialize` (`0x1004922A`) reads and writes only its kind (`+0x0C`), so no definition comes from data.
* An element (`CRuleElement`, vtable `0x10072FB8`) holds only its definition (`+4`) and its parameter (`+8`). Its ID is always the definition's (`0x1003B7FC`).
* The definition lookup (`0x1004A866`) returns 0 for an ID that isn't in the table. Every caller passes a constant that is in the table, except the file reader.
* The file reader (`CRuleElement::Serialize`, `0x1003B475`) reads the ID (`0x1003B4C1`) and looks it up (`0x1003B4D8`). With no definition (`0x1003B4E5`) it throws `CArchiveException` `badIndex` (`0x1003B513`), before it reads NumberOfParameters (`0x1003B544`). Otherwise it makes the parameter from the definition's kind (`0x1003B633`, `0x100492B6`, table `0x1006E2C0`). No code picks a parameter class by element ID.
* Run: Outlook 97 started with SentTo_Several's own copy, its `0x00CC` changed to `0x00DA` or `0x00DB`, once with its AddressParameter left in place and once with NumberOfParameters `0` and no parameter. All four showed "There was an error reading your rules:   has a bad format.", ran the block at `0x1003B4E7`, and then saved byte-identical files.
* The evaluator (switch `0x100122DC`, table `0x1006D590`) sends `0x00DA` to `0x10012475` and `0x00DB` to `0x1001233A`, the same case as `0x00CC`. Both read `[[element+8]+8]` as an `LPADRLIST` (`0x1002D0A5`, `0x1002D0CF`). Only AddressParameter (vtable `0x100702E0`) keeps an `ADRLIST` at `+8`.
* The server-rule builder (`0x10042E2F`, switch `0x100431DD`) sends `0x00DA` to `0x10043441` and `0x00DB` to `0x100432A7`, the same case as `0x00CC`. Both call `0x10042165`, which reads `[[element+8]+8]` as an `LPADRLIST` and builds a `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS` (`0x0E12000D`) with no `PR_RECIPIENT_TYPE` test. `0x0207` goes to `0x1004391D`, as `0x01F8` does: a `RES_NOT` around the same test. `0x0206` goes to `0x10043C91`: a `RES_NOT` around `0x10042326`, the "my name is in the Cc box" restriction that `0x00E2` and `0x020E` use, which reads no parameter.
* Converting a server rule back (`0x100278BC`) makes no element for a `PR_RECIPIENT_TYPE` test (`0x10027B00` jumps to `0x10027B79`). Run: Inbox Assistant rules testing `PR_RECIPIENT_TYPE` = `MAPI_CC` with Bob's search key in one `RES_AND` inside the `RES_SUBRESTRICTION`, in either order, or `MAPI_TO` with Bob, all converted to "sent to Bob Jones" (`0x00CC`, his entry's `PR_RECIPIENT_TYPE` `1`). A rule testing only `PR_RECIPIENT_TYPE` = `MAPI_CC` converted with no condition. No message was shown.

**Running it.** The harness (§3.6) runs the rules as the new-mail notification does (`0x1001A4C9`), through `0x10011FF6`: it builds a job (`0x100119A1`) from the session, the mode (`0` for an arriving message, `2` for a sent one), the store and the message, and runs it (`0x10011C56`).

* The job opens the address book (`IMAPISession::OpenAddressBook` with `AB_NO_DIALOG`) on every run.
* The run saves the message first (`SaveChanges(KEEP_OPEN_READWRITE)`).
* **The message wrapper.** The tests and actions are methods of a C++ wrapper around the message (vtable `0x10071CD8`, constructor at `0x1002B66E`). It reads 47 properties in one `GetProps`, among them `PR_ACCESS_LEVEL` (first), `PR_BODY`, `PR_DISPLAY_TO`, `PR_DISPLAY_CC`, `PR_IMPORTANCE`, `PR_MESSAGE_CLASS`, `PR_MESSAGE_FLAGS`, `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME`, `PR_SENSITIVITY`, `PR_SUBJECT`, `PR_MESSAGE_SIZE`, `PR_MESSAGE_DELIVERY_TIME` (entry 30), `PR_SENDER_SEARCH_KEY` (entry 44) and `PR_SENDER_ADDRTYPE` (entry 46), and six named properties: `Keywords` (`PS_PUBLIC_STRINGS`) and `PidLidFlagRequest` (`0x8530`), a named flag status (`0x8531`, a `PT_LONG`, not in MS-OXPROPS), `PidLidReminderSignalTime` (`0x8560`), `PidLidReminderTime` (`0x8502`) and `PidLidReminderSet` (`0x8503`) in `PSETID_Common`.
* **Conditions.** The evaluator's jump tables are `0x1006D590` (`0x00C9`–`0x00E6`) and `0x1006D608` (`0x01F4`–`0x0212`); each case calls a wrapper method with the element's parameter.
  * The date span is slot `+0x4C` (`0x1002E124`): it converts `PR_MESSAGE_DELIVERY_TIME` to an MFC `COleDateTime` and sets After to 23:59:59 and Before to 00:00:00 of their days (`0x100507EF`).
  * The sender's address is slot `+0x58` (`0x1002E467`): it compares `PR_SENDER_ADDRTYPE` with `SMTP` (`0x10084A10`) ignoring case (`0x10052B5B`), upper-cases the words (`0x1006054B`) and looks for them in `PR_SENDER_SEARCH_KEY` with MAPI32 ordinal 78 (`0x1002E500`), whose arguments (two property values and a fuzzy level, `1` here) and result match `FPropContainsProp`.
  * The recipient's address uses the same call on each recipient's search key (`0x1002E3DF`).
* **Document properties** (`0x00DF`, wrapper slot `+0x44`, `0x1002DBF6`).
  * The matcher switches on the property's type: `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_STRING8`, `PT_SYSTIME` and `PT_MV_STRING8`. Any other type goes straight to the next property (`0x1002DCC8`), so it matches.
  * A `PT_MV_STRING8` value is joined with `|` (`0x10084A0C`, `0x1002DD71`) before the string tests.
  * "Contains" and "does not contain" use a case-sensitive search (`0x10052D15`), and "is exactly" `_stricmp` (`0x10052B5B`).
  * Run with Outlook 97's sample, whose records are Title "is exactly" `Hello`, Last Saved Time "after" and Lines "not equal to" `2`:
    * a message matched only with all three right;
    * `hello` matched `Hello`;
    * a missing property failed.
  * With MatchIfMissing `1` on Title, a message without Title was tested on the other two; one with Title `Hello` matched whatever its Last Saved Time, which comes next.
  * With `7` on Lines, a message without Lines failed.
  * The pair Outlook 97's dialog writes for a document property, Author with MatchIfMissing `1` and then Author with `0`, "is exactly" `Smith` (`test_document_property_pair_needs_the_property`): a message without Author failed, `Smith` matched and `Jones` failed.
  * Title's record changed to other types gave:
    * `ell` contained in `shell` but not in `xHELLOx`, and not "not contained" in `SHELL`;
    * each NumberMatch test right for `4`, `5`, `6` and `-1` against `5`, `PT_I2` with NumberValue1 and `PT_LONG` with NumberValue2;
    * both DateMatch tests;
    * BoolMatch `0` matching `1` and `1` matching `0`;
    * any `PT_UNICODE` value matching;
    * the values `a` and `Hello` matching "is exactly" `a|hello` and "contains" `ell`, but not `a, Hello`.
  * An empty value adds a `|` only after the first non-empty text: `a`, empty, `b` matched `a||b`, and empty, `Hello` matched `Hello`.
* **Recipients and the address book.** The wrapper reads the recipients once and keeps them (slot `+0x118`, `0x1002C76A`; list at `+0x1AC`):
  1. `GetRecipientTable` with `MAPI_DEFERRED_ERRORS` (slot `+0x48`);
  2. `SetColumns` with `PR_ENTRYID`, `PR_SEARCH_KEY`, `PR_RECIPIENT_TYPE`, `PR_DISPLAY_NAME` and `PR_ADDRTYPE` (`0x10071C68`);
  3. `QueryRows(0x7FFFFFFF)`.

  If the job has an address book (`+0x19C`), it then calls `IAddrBook::PrepareRecips` with flags `0` and the same five tags (slot `+0x7C`, `0x1002C7E4`).
  * Run with every Outlook 97 sample, on an arriving and on a sent message, only `0x00C8`, `0x00C9`, `0x00CA`, `0x00CC`, `0x00E2`, `0x00E3` and `0x00E5` made these calls, and nothing else called the address book.
  * A recipient with only an entry ID was given its search key and address type by `PrepareRecips`.
  * With `PrepareRecips` failing, the conditions used the table's values.
* **The user.** `0x1002CAE1` gets the user's entry ID with `IMAPISession::QueryIdentity` (slot `+0x40`, `0x1002CB39`), opens it (`OpenEntry` with flags `0x18`, `0x1002CB92`) and keeps its `PR_DISPLAY_NAME`, `PR_EMAIL_ADDRESS` and `PR_SEARCH_KEY` (tags set from `0x1002CB1C`). Run with a message without `PR_MESSAGE_TO_ME` or `PR_MESSAGE_CC_ME`:
  * a recipient row of type `MAPI_TO` or `MAPI_CC` with the user's `PR_SEARCH_KEY` made `0x00C8` (`MAPI_TO`), `0x00E2` (`MAPI_CC`) and `0x00E3` (either) match, and `0x00CA` not match;
  * the same entry ID with another search key didn't count, nor did the search key in lower case;
  * `0x00C9` matched with the user as a To recipient and another To recipient when `PR_DISPLAY_TO` and `PR_DISPLAY_CC` were missing, and didn't match when `PR_DISPLAY_TO` held two names.
* **"Sent to".** For each recipient (loop from `0x1002C8D0`):
  1. The test first wants the recipient type and an exact search key.
  2. Failing that, it compares `PR_ADDRTYPE` with `CCMAIL` (`0x1008497C`) ignoring case (`0x10052B5B`, called at `0x1002C94C`).
  3. For a `CCMAIL` recipient it then wants a search key at least as long as the parameter's (`0x1002C97F`) whose first bytes, all but the parameter's last, are the same (`0x1002C984`).

  Run with the From sample's search key on a `CCMAIL` recipient:
  * the key with five more bytes matched;
  * without its NUL, three bytes shorter or in lower case, it didn't;
  * on an `SMTP` recipient only the exact key matched.

  "From" (`0x00CB`) has no such rule: a `CCMAIL` sender whose key lacked its NUL didn't match.

  The address type isn't checked for `PT_ERROR`. A recipient without one, in the table or from the address book, made the compare read the error value `MAPI_E_NOT_FOUND` as a string pointer and crash (`0x10052E69`), with the user's search key or another one, as To or Cc, and after a matching recipient. Inside Outlook 97 on the CD's Exchange client the same fault reached Outlook's unhandled exception filter, and Outlook 97 ended.
* **Actions.** The action switch is `0x100127F2` (jump table `0x1006D688`, `0x012C`–`0x013F`).
  * Delete only sets two fields of the job (`+4`, `+0x14`), which then moves the message to Deleted Items with `CopyMessages(MESSAGE_MOVE)`, calls `SetReadFlag(CLEAR_NRN_PENDING)` and `DeleteMessages`, and ends the run.
  * The others are wrapper methods: move `+0x80`, copy `+0x84`, forward `+0x8C`, reply `+0x90`, alert `+0x94`, category `+0x98`, clear flag `+0x9C`, flag `+0xA0`, importance `+0xB0`, read receipt `+0xB4`, delivery receipt `+0xB8`, Cc `+0xBC`, defer `+0xC4`, custom action `+0xCC`; play a sound is handled in the switch.
  * Cc finds the parameter's `PR_RECIPIENT_TYPE` with MAPI32 ordinal 138 (`0x10030297`), whose arguments match `PpropFindProp`, and adds the recipients with `ModifyRecipients(MODRECIP_ADD)`.
* **Saving the changes.**
  * The category action (`0x10030399` → `0x1002D857`) uses the message's Outlook object-model item when the wrapper has one (`+0x1A4`, read as a `SAFEARRAY`); without one it falls back to the `Keywords` property and records the change (`0x1002BC95`, state table at `+0xCC`).
  * The changes are written by wrapper slot `+0x114` (`0x1002BFB7`): it saves through the object-model item if there is one (`0x10030FFE`), and otherwise only if `PR_ACCESS_LEVEL` is `1` (`0x1002BFDF`): `SetProps` for changed properties, `DeleteProps` for removed ones (state `2`), then `SaveChanges(KEEP_OPEN_READWRITE)`.
* **The alert.** The alert (`0x100302BA`) passes the message to the application (`0x1003E3FB`), which shows it only through the alert window kept at `0x10084E48`.
  * `IExchExt::Install` (`0x1000B797`) creates that window, "New Messages of Interest", hidden, along with the Rules in Error window.
  * Run after `Install`:
    * the window's text box (control 3100, an `EDIT` control) got the parameter's text;
    * its list (control 3101, columns From, width 130, and Subject, width 102) got `LVM_INSERTITEMA` at item `0` with `PR_SENDER_NAME` and an `LPARAM` holding the message's, folder's and store's entry IDs, then `LVM_SETITEMA` with `PR_SUBJECT` in column 1;
    * the window got `ShowWindow`, `BringWindowToTop` and `SetForegroundWindow`.

    A second message also went in at item `0`, with three rows already there.
  * **A moved message** (the corpus's `Y_Run_AlertThenMove_SameMessage` and `Y_DAM_AlertAndMove`). The window is told when a rule moves a message, and compares the move with its rows (`0x100322A2`). Only the deferred-action path (`0x100177FF` to `0x100175AB`) gives the message's wrapper a folder entry ID, the store's receive folder; the path that runs rules as a message arrives gives none. Run both ways, the rows stayed: one row after an alert rule and then a move rule, and both rows after two deferred "notify me and move it to Projects" messages. Within one rule, the move ran before the alert.
    * When the compare matches (`IMAPISession::CompareEntryIDs` returns 1, `0x100322D2`), `0x1003220D` replaces the row's store, folder and message entry IDs with the getters `+0x104`, `+0xFC` and `+0x100` of the wrapper's vtable `0x10071CD8` (`0x1002C3ED`, `0x1002C584`, `0x1002C6C2`), each of which frees the old value first (`0x1002C400`, `0x1002C597`, `0x1002C6D5`).
    * Run in Outlook 97 (corpus case `R5B_DAM_AlertFirst`): the rules "Alert" and then "Alert and move", uploaded, and mail delivered while Outlook was closed. At start-up the first rule's alert added a row, the second rule's move replaced that row's entry IDs, and the second rule's alert added another row, so the window listed the message twice (read with `LVM_GETITEMTEXTA`).
  * Open (`IDOK`, `0x10032619`):
    1. takes the selected row;
    2. opens the store, the folder and the message (`0x100324FE`, `0x10032530`);
    3. calls `0x1003188E`: it reads `PR_ENTRYID`, `PR_PARENT_ENTRYID`, `PR_MESSAGE_FLAGS`, `PR_MSG_STATUS`, `PR_ACCESS`, `PR_MESSAGE_CLASS` and `PR_STORE_ENTRYID`, loads `wmsui32.dll` (`0x10084C8C`) and calls its ordinal 15 (`0x1003196B`, twelve arguments: `0`, the session, the store, the folder, the message, the entry ID's size and bytes, the message class, the flags, the status, the access with `5` set, and `0`).
  * Any warning from `GetProps`, or no such export, gives `0x80004005`, and Open then shows string `0xE74D`, "That message is no longer available;  it may have been deleted." (`0x100319BA`). A message without `PR_ACCESS`, `PR_MSG_STATUS` and `PR_MESSAGE_FLAGS` gave that message; with them, the stand-in ordinal 15 was called.
  * Close (3102) frees each row's data, sends `LVM_DELETEALLITEMS` and hides the window.
* **Reply using a template** (`0x1002F94D` onwards).
  * It gets `Outlook.Application` (`CLSIDFromProgID` and `CoCreateInstance` with `CLSCTX_LOCAL_SERVER`, `0x1003EF80`, `0x1003EF95`) and asks it for `IDispatch` without checking that it was created (`0x1003EF9E`); without the object the run crashed there.
  * Every call goes by name through `GetIDsOfNames` and `Invoke` (names at `0x10084A34`–`0x10084AE0`).
  * The harness gave it a stand-in object model that records each call. On an arriving message it called:
    1. `CreateItemFromTemplate` with the parameter's path;
    2. `Recipients`;
    3. `Add` with `PR_SENDER_EMAIL_ADDRESS` (or `PR_SENDER_NAME` when the message had no address, and an empty string with neither);
    4. `Resolve`;
    5. a get of `Subject`;
    6. a get and put of `Body` (only for a sender whose `PR_SENDER_ADDRTYPE` was `SMTP` or `smtp`, not `EX`, `MSMAIL` or none);
    7. a put of `DeleteAfterSubmit` as `True`;
    8. `Send`.
  * When `Resolve` gave `False`, it went on the same way.
  * When the template's subject was empty, it loaded string `0xE73D` ("RE: "), compared it with the start of the message's subject ignoring case (`0x1002FA3B`), and put "RE: " and the subject, or the subject alone if it already started that way.
  * The subject is `PR_NORMALIZED_SUBJECT`:
    * with only `PR_SUBJECT`, `PR_CONVERSATION_TOPIC` or `PR_SUBJECT_PREFIX` set to `Hello`, the reply's subject was "RE: ";
    * with `PR_NORMALIZED_SUBJECT` `Hello` it was "RE: Hello";
    * with `re: Hello` it stayed `re: Hello`.
  * A template subject that wasn't empty was kept.
  * **Reports.** `0x1002D596`, called only from the reply at `0x1002D496`, returns `1` (no reply) for a class whose first 7 characters are `REPORT.` (`0x100849A8`) and whose part from the last `.` is `.NDR`, `.DR`, `.IPNRN` or `.IPNNRN` (`0x100849A0`, `0x1008499C`, `0x10084994`, `0x1008498C`). These are the strings' only uses, so the forward has no such test: the corpus's `R4x_Forward_DelayedReport` forwarded a `REPORT.IPM.Note.Delayed`.
  * **Once per subject** (the corpus's `Y_Run_ReplyTemplate_SameSubject` and `Y_Run_ReplyTemplate_ManySubjects`). The key is the last 20 characters of the template's path and the last 20 of the subject, less a prefix of up to three letters and ": " (`0x1002D657`). It is stored before the template is opened (`0x1002D469`).
    * "Hello", "RE: Hello" and "Hello again" from Lee Park gave "RE: Hello" and "RE: Hello again".
    * The keys are kept in a table at `0x1003ED46`. With more than 800 (`0x320`, `0x1003EDAB`), each new key also goes into a second table at `+0xC4`. With more than 1,000 (`0x3E8`, `0x1003EDE9`), the first table is released and the second takes its place (`0x1003EE05`).
    * Run: "Hello 0000" to "Hello 1001", 1,002 subjects, got 1,002 replies. Then "Hello 0000", "Hello 0799" and "Hello 0800" got replies again, and "Hello 1001" didn't: the table then held "Hello 0801" to "Hello 1001".
  * Outlook 97's type library `msoutl8.olb` has every member these calls name, on the interfaces they are made on, and `outlook.srg` registers `Outlook.Application` as `{0006F033-0000-0000-C000-000000000046}`, a local server in `OUTLOOK.EXE`.
* **Actions that load a DLL.**
  * "Perform a custom action" loads the action's DLL (`LoadLibraryA`, `0x10015AA7`); when it can't be loaded, the action is skipped, and with a stand-in DLL it runs ([`0x013F`](Elements/0x013F.md#the-custom-action-interface)).
  * "Play a sound" checks the file (`OpenFile` with `OF_EXIST`, `0x10012941`), loads `WinMM.dll` (`0x1002B5E5`) and calls `PlaySoundA` with `SND_FILENAME`; the harness gives it a WinMM that records the call.
* **Results.** Every Outlook 97 condition sample was run with a "move a copy to the specified folder" action added, on messages built to match and not to match; every action sample was run on an arriving or sent message, as its event flags ask. The results are in [Running rules §2–§4](Running.md#2-processing-the-rules).
  * The sample of `0x00E1` ("received *in a specific date span*") has bounds of about the years 104 and 3695, and matched no date tried; with bounds of 1995 and 1997 the test behaved as described.

### 3.5 Saving and exporting

| Operation | Code | Layout written |
|---|---|---|
| Save | `0x1003E031` | VersionStamp `970102`; the eight header fields of [Rules §4](Rules.md#4-rulesheader) from the application's settings; `WriteCount` + each rule; then the footer (template directory length and bytes, timestamp, Unknown). Written to the rules file, not to the profile (§3.6). |
| Export Rules | `0x10039E30` | `WriteCount` + each rule (G0). |
| Load | `0x10001D13` | Rejects versions below 960706 or above 970102 (§3.6). |

This table used to call the first row "Save to the profile" and give the loader as `0x1000C713`. Running the DLL showed that the save writes only the rules file, and `0x1000C713` is a piece of the loader that the DLL's code layout keeps apart from the rest of it; the loader starts at `0x10001D13`.

### 3.6 Checked by running it

`RULESWIZ.DLL` was also run, in the x86 emulator of the WindowsHarness library (`windowsharness/ruleswiz.py`). Python code answers every Windows and MAPI call it makes, so none of it runs on a real system, except MAPI's property helpers (`ScCountProps`, `ScCopyProps`, `ScRelocProps`, `ScDupPropset`, `PropCopyMore`, `PpropFindProp`, `LPropCompareProp`, `FPropContainsProp`, `FtSubFt` and `FtMulDw`), which are Windows Messaging's own `MAPI32.DLL`, run beside it. The DLL's start-up (`DllMain`) runs first, and `0x100011E4` then gives MFC's application object, which holds the rules. A fake MAPI session supplies one profile section, whose properties are kept in Python, and an empty message-stores table.

**Loading** (`0x10001D13`, a method of the application object; its argument is the session).

* It opens the profile section (`IMAPISession::OpenProfileSection`, GUID at `0x10084E38`) and calls `0x1003EB29`, which reads the rules file into an `SPropValue` shaped like the profile's rules property (`0x60030102`) (the tag is set at `0x1003EC26`).
* The file's path comes from `0x1003EC4A`: `HrGetOneProp(PR_PROFILE_NAME)`, `GetWindowsDirectoryA`, `\` (`0x10084E98`), the profile name made safe by `0x1003EFB0`, and `.RWZ` (`0x10084E90`).
* Only when `0x1003EB29` fails does the loader read the profile's own copy, with `HrGetOneProp` of the profile's rules property (`0x60030102`) (`0x1000C75A`). Run with the stream in that property and no file, it loaded the stream.
* `0x1003EFB0` compares the name with the device names listed at `0x1006DE80` (`CON`, `CON:`, `CON::`, … `NUL::`) and, on a match, replaces its last character with `_` (`0x1003F042`).
  * The compare is case-sensitive.
  * It then replaces characters through the table at `0x1006DF40` (`0x1003F047`).
  * Run with test names, `.`, `,`, `:`, `"`, `*`, `?`, `/`, `\`, `<`, `>` and `|` became spaces, `CON` became `CO_`, `LPT1:` became `LPT1_`, and `nul` was kept.
* The version checks are at `0x1000C81E` (below 960706) and `0x1000C856` (above 970102). Each throws a `CArchiveException` with cause `badSchema` (7) and the text "your rules" (string `0xE763`), through `0x100644C0`. Run with streams at 960705, 960706, 970102, 970103 and 970812, only 960706 and 970102 loaded. An Outlook 97 export put in the file's place was refused too.
* The catch block (`0x1000CC10`) frees the list of rules read so far (`+0x1FC`) and builds the message from string `0xE760` and the exception's own text (string `0xF1B7`, "%1 contains an incorrect schema.").
  * It opens the profile section with `MAPI_MODIFY` and deletes the file (`0x1003EA60`).
  * It sets the application's fields `+0xDC`, `+0xFC`, `+0x100`, `+0x124` and `+0x128` to `0`, `+0xE0` to `2`, `+0xE4` and `+0xE8` to `1`, and the version (`+0x214`) to 970102; a save after this wrote the header fields `0`, `0`, `0`, `0`, `0`, `2`, `1`, `1` and no rules.
  * Then `0x1004199B` looks through the session's message-stores table (`GetMsgStoresTable` at `0x1001914F`, columns `PR_DEFAULT_STORE` and `PR_ENTRYID`) for the first Exchange mailbox, as an upload does (below), and, only if it finds one, runs dialog 199, "Updating the server" (`0x1000CD44`).
  * The message box comes last, with `MB_ICONEXCLAMATION`.
  * Run with an Exchange mailbox that wasn't the default store, next to a default Personal Folders store, and with two server rules, one from `RuleOrganizer` and one from `MSFT:MR` (`test_refusal_takes_outlook_s_rules_off_the_server`): the "Updating the server" dialog was created, one `ModifyTable` call removed the `RuleOrganizer` rule, and the other stayed. With only the Personal Folders store there was no dialog and no change.

**Saving** (`0x1003E031`, a method of the application object). Its arguments are the extension's `IExchExtCallback`, a flag and a `COleDateTime`; the Rules Wizard window passes `1` and its own timestamp (`0x10038473`). It gets the session with `IExchExtCallback::GetSession`, writes the stream into a memory file, and passes it to `0x1003EA93`, which deletes the rules file and writes it again (`DeleteFileA`, `CreateFileA`, `WriteFile`). No run set a property of the profile section.

**File errors** ([Storage §3](Storage.md#3-outlook-97s-rules-file), [Outlook bugs §25–§27](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk)). Run in Outlook 97 (the corpus's `R6a_*` cases), with a disk that was full or had a set number of free clusters, and with another program holding a file open or locking part of it.

* `0x1003EA93` (called from `0x1003E308`) calls `DeleteFileA`, then `CreateFileA` with `GENERIC_WRITE`, no sharing and `CREATE_NEW`, one `WriteFile` of the whole stream, and `CloseHandle`. It returns `E_FAIL` on a failure, and its caller `0x1003E031` doesn't look at the result. No run where the save failed showed a message.
  * Full disk, first save (`R6a_Save_DiskFull_First`): `OUTLOOK.RWZ` was left with 0 bytes.
  * Full disk, a save from 164 to 166 bytes, in one cluster (`R6a_Save_DiskFull_Rewrite`): it worked, because the delete freed the cluster first.
  * Full disk, a save from 621 bytes (one cluster) to 4506 bytes (two) (`R6a_Save_DiskFull_Grows`): the file was left with 0 bytes.
  * A read-only file, or one another program had open sharing reading and writing but not deletion (`R6a_Startup_ReadOnly`, `R6a_Startup_Locked_Held`, `R6a_Startup_ByteLocked`, and the corpus's `Save_ReadOnly`): `DeleteFileA` failed, then `CREATE_NEW` failed because the file existed, and the file kept its rules.
* `0x1003E031` has two callers (read in the code): `0x1000C43C` (Create Rule) and `0x10038473` (the window's OK). So nothing saves at start-up or exit; the corpus case `Exit` wrote nothing at File, Exit.
* The start-up load `0x1003EB29` calls `CreateFileA` with `GENERIC_READ`, `FILE_SHARE_READ` and `OPEN_EXISTING`, then `GetFileSize`, `MAPIAllocateBuffer` and one `ReadFile`. Any failure returns `E_FAIL`, and the loader reads the profile's rules property (`0x60030102`) instead (`0x1000C74B`).
  * `R6a_Startup_Locked`: another program had `OUTLOOK.RWZ` open for reading and writing, sharing both. Outlook's open, which shares only reading, failed, and Outlook started with no rules and no message. The rules had been uploaded, so the window showed the conflict (dialog 234). Client and Yes to "There are no rules in your current selection. Do you wish to proceed?" kept no rules; the other program closed the file, and a new rule and OK wrote a file with only that rule.
  * `R6a_Startup_Locked_Held`: the same, with Server, and the file kept open. The two rules for received messages came back, "delete it" as "move it to Deleted Items" with no template name; the one for sent messages didn't. OK couldn't replace the file.
  * `R6a_Startup_ByteLocked`: the file's first 16 bytes locked (`LockFile`) by a program that had it open for reading, sharing reading and writing. The open worked and `ReadFile` failed with `ERROR_LOCK_VIOLATION` (`0x1003EBFD`), and Outlook started with no rules.
  * `R6a_Startup_ReadOnly`: the rules loaded.
  * `R6a_Startup_EmptyFile`: a file of 0 bytes. The message was string `0xE760` followed by MFC's `0xF1B3` with an empty `%1`, "There was an error reading your rules:  An attempt was made to access  past its end.", and Outlook started with no rules. The next OK wrote a file of 164 bytes.
  * The allocation failures (`0x1003EB97`, `0x1003EBC1`) weren't run.
* Rules running on a full disk (`R6a_Run_MovePersonal_DiskFull`): "move it to Archive", Archive in Personal Folders, and a message with a body of 520,000 characters, which needs the Personal Folders file to grow. The copy failed (`0x10017219`), and `0x1001747A` added the row "Server-Requested Client Action" with the string at `0x10084368`, "  MoveCopy, Unable to create dest msg.". The Personal Folders file stayed at 32,768 bytes and the mail in the Inbox. Opened afterwards, the Rules Wizard window had the rule on. With room (`R6a_Run_MovePersonal_BigBody`), the mail was moved and the file grew to 655,360 bytes.
* The `CFile` and `CArchive` sides of MFC that these runs didn't take, and why:
  * `0x1006114A` (`WriteFile` succeeds with a short count): only Windows 95 does that on a full disk; Windows NT 4.0's `WriteFile` fails the whole write. It was taken on Windows 95 (`W95_Export_DiskFull`, `W95_Export_DiskFull_CutShort`; "The corpus's seventh round", below).
  * `0x10061179` (`SetFilePointer` fails): its only caller on a real file is `CArchive::Flush` when loading (`0x10063B1B`), which seeks back over the unread part of the buffer, so the position is never negative.
  * `0x1006120D` (`CloseHandle` fails): not caused by a full disk, a read-only file or a sharing violation.
  * `0x10061323` and `0x10061372` (`AfxFullPath`): `GetFullPathName` fails only for a name the file dialogs don't return, and `GetVolumeInformation` only for a drive that isn't ready, which wasn't run. `CFile::Open` ignores `AfxFullPath`'s result.
  * `0x10063F32` (a null object or a reference to an object already read): Outlook 97 writes every element as a new object, so only a file written by another program reaches it.
  * `0x10064AD6` (`GetWindowTextLength` returning -1) and `0x100653D5` (`CMemFile::GrowFile` with a grow size of `0`; the save's memory file grows by `0x400`, `0x1003E08D`) can't happen.
  * `0x10060E14` and `0x1006104A` (Import's open fails and throws): the Open dialog tests the file with the same access and sharing as Import's open, and refuses it first (`R6a_Import_HeldOpen`). Only a file locked or removed between the dialog and the open, or one whose permissions deny reading, reaches them.
  * The GDI and out-of-memory sides were left out.

**Round trip.** Each of the 39 Outlook 97 samples, which are exports, was put in the 970102 layout of §3.5: the stamp, the header fields `0`, `0`, `0`, `0`, `0`, `2`, `1`, `1`, the rules, and a footer with no template directory, a null timestamp and Unknown `0`.

Outlook 97 loaded every one with no message and saved it back byte for byte.

That includes the four address samples. Their blocks pack the data with no padding between values ([AddressParameter](Parameters/AddressParameter.md)): in `Outlook97_Cc.rwz` the display name is at `0x80`, the 55-byte entry ID at `0x88`, the address type at `0xBF`, the search key at `0xC4` and the address at `0xDB`, `0xED` bytes in all.

**More streams.** Streams built to test the specification's claims gave these results.

* **Footer fields** ([Rules §3.4](Rules.md#34-version-dependent-fields)). Every sample was built at 960706, 960722, 960723, 960819, 960820, 960924, 960925, 970101 and 970102, with only the footer fields the version should have. Every one loaded, and its rules came back unchanged. TemplateDirectory, Timestamp and Unknown were read from exactly 960723, 960820 and 960925. A stream without a Timestamp was saved with Status `0` and Date `0.0`.
* **MatchIfMissing** ([FormParameter](Parameters/FormParameter.md)). The Outlook 98 sample of `0x00DF` ("with *selected properties* of documents or forms"), without its rule Flags, has three DocumentProperty records.
  * At 970102 it loaded and saved back unchanged, with MatchIfMissing `0`, `1` or `0x12345678`.
  * At 970101 without the field it loaded. Outlook 97 kept that version, so its own copy was saved again at 970101 without the field, and Export Rules wrote the records without it (*The corpus's third round*, below). At 970101 with the field it was refused with "An attempt was made to access  past its end."
  * Its rule name has no tab, and Outlook 97 saved it with one ([Rules §5.1](Rules.md#51-ruleheader)).
* **TemplateDirectory length** ([Rules §6](Rules.md#6-rulesfooter)). With 258 or 259 characters it came back unchanged. With 260, 261 or 300, the next save wrote 259 characters, then a Timestamp and Unknown made of the bytes after them, with no message.
* **Rule header.** Enabled, RunError and ServerRule set to `2` or `0xFFFFFFFF` were saved back unchanged.
* **Counts** ([Rules §2.1](Rules.md#21-count)). A rule count or element count written as `0xFFFF` and a `u32` loaded, and the save wrote the 2-byte form.
  * Imported (corpus case `R5C_Import_WideCounts`): two rules with every count, the rule count, each element count and each document-property count, in the 6-byte form. Export Rules and Outlook 97's own copy wrote each as a `WORD`. The counts are read by `CArchive::ReadCount` (`0x10063C97`; called at `0x10024CFE`, `0x10024FD5`, `0x1002B175`, `0x1003A677`, `0x1004A93F` and others) and written by `CArchive::WriteCount` (`0x10063C31`).
  * Imported (harness case `R5C_Import_PropertyCounts`, whose 7.7 MB files aren't kept in the corpus): two rules whose `0x00DF` parameter held 65534 and 65535 copies of one DocumentProperty record. Export Rules wrote the file back byte for byte: Count16 `0xFFFE` for the first, and `0xFFFF` with Count32 `65535` for the second. OK wrote the same counts in Outlook 97's own copy.
* **Long strings** ([Rules §2.2](Rules.md#22-string)). Three rules whose names, with the tab and template, were 65533, 65534 and 65535 characters long, each written with Length32, were imported. Export Rules and Outlook 97's own copy wrote the first with `0xFF` and Length16, and the other two with `0xFF`, `0xFFFF` and Length32. The `CString` writer (`0x1006349F`) uses Length16 only below `0xFFFE`, and the reader (`0x10063620`) takes Length16 `0xFFFE` as the Unicode marker.
* **NumberOfParameters** ([Rules §5.3](Rules.md#53-element)). `2` and `0xFFFFFFFF` on `0x0190` were saved as `1`. With `0`, the parameter's first bytes (`00 00`) were read as a null object tag, so the rule's element list got an empty slot. A later step (called at `0x100335AB`) walks the list and calls a method of each element (`0x10033F43`), and stopped there on the null pointer.
* **A parameter on an element that takes none** ([Rules §5.3](Rules.md#53-element)). On `0x00DE` ("which has an attachment"), NumberOfParameters `0x100` followed by Reserved `7` and the CString "x" loaded with no message, and was saved as NumberOfParameters `1`, Reserved `0` and "x" (§3.2). A CString length past the end of the stream was refused with "An attempt was made to access  past its end." (`test_a_parameter_on_an_element_without_one_is_reserved_and_a_string`).
* **No `0x0190`** ([Rules §5.4](Rules.md#54-element-order)). `Outlook97_HasAttachment.rwz`'s rule with only `0x0064` and `0x00DE`, with only `0x00DE`, and with no elements each loaded with no message and was saved back byte for byte (`test_a_rule_without_its_event_element_loads_and_saves_unchanged`).
* **Address lists** ([AddressParameter](Parameters/AddressParameter.md), [Outlook bugs §16 and §17](OutlookBugs.md#16-outlook-97-and-98-read-an-address-value-from-outside-its-block)).
  * The loader relocates each entry with `ScRelocProps` (`0x10010B69`) and copies it with `ScDupPropset` (`0x100110AE`); the save copies it again with `ScDupPropset` (`0x10010944`) and turns the copy's pointers into offsets with `ScRelocProps` (`0x10010962`), then writes the size `ScRelocProps` gave as BlockSize (`0x10010984`) and that many bytes of the copy (`0x10010996`). No call's result is checked.
  * In `Outlook97_SentTo.rwz`, whose block is `0xF9` bytes, `PR_SEARCH_KEY` (`0x300B0102`)'s offset changed from `0xC8` to `0xD0`, `0xF0`, `0x7FFF` or `0x1000000` loaded with no message. The save wrote the offset as `0xC8`, and the key's 27 bytes from wherever it pointed: the bytes 8 further on in the block, the block's last 9 bytes and 18 bytes after it, or zeros from the emulator's memory (`test_a_search_key_past_its_block_is_saved_from_whatever_follows`).
  * With `PR_RECIPIENT_TYPE` (`0x0C150003`)'s type changed to `0`, `1`, `9` or `0x1000`, types MAPI's helpers refuse with `MAPI_E_INVALID_PARAMETER`, the stream loaded with no message: the loader's `ScRelocProps` and `ScDupPropset` both failed, and the entry was kept with a null property array (`0x100110B9`). In the save, `ScDupPropset` failed on that, `ScRelocProps` on the uninitialised pointer it was meant to return, and the uninitialised size was `0x10004800`. The memory file's `HeapReAlloc` grew it to that size, and the copy from the pointer, an address in the stack, faulted at `0x1006539C` where the stack's memory ended (`ESI` `0x01100000`). No handler in the save caught it. With the heap limited to 64 MB, the `HeapReAlloc` failed instead and MFC threw `CMemoryException` (`0x10053785`), also uncaught. Either way the rules file was unchanged (`test_an_address_property_mapi_refuses_makes_the_save_fail`).
  * `Outlook97_From.rwz` with 6 bytes of its address block repeated at 199 has a string pointing at `0xBFF08042` once relocated. Called from `MAPI32.DLL` (`0x6DB895D7`), `lstrlenA` of it returned 0, and the helpers refused the entry, at load and at save, as above; the save faulted at `0x1006539C` (`test_an_address_pointing_at_missing_memory_makes_the_save_fail`). The harness's `lstrlenA` returns 0 for a string that runs into missing memory, as ReactOS's `kernel32` does; Microsoft documents the same exception handling for `lstrcpyA`.
  * In the Rules Wizard (corpus cases `R5C_Import_RefusedEntry_Describe_Ends` and `R5C_Upload_RefusedEntry_Ends`): a rule "sent to" an address list whose only entry has `PR_RECIPIENT_TYPE` as `PT_UNSPECIFIED`, imported with Import Rules.
    * Imported alone, Import selected it, and its description read the entry's display name through the null property array at `0x10010C59` (a read of `0`). Nothing caught the access violation.
    * Imported after a plain rule, the window's OK uploaded rule A and the plain rule, and not the third, so Outlook showed the "not enough space" message and turned it off. The save then grew its memory file to `0x10004800` bytes and faulted at `0x1006539C` reading past the stack, which nothing caught.
    * With the emulated heap unable to give 256 MB, the memory file's growth failed instead: `CMemoryException` was thrown (`0x100653FE`), caught by the OK handler (`0x1000BC75`) and shown with `CException::ReportError` (`0x1006072E`) as "Out of memory.". Outlook went on, and the rules file was unchanged.
  * An entry with `cValues` `0` before Bob's entry, in "from Bob, sent to Bob" (corpus case `R5C_Upload_EmptyFirstEntry`): Import loaded it, Outlook 97's own copy kept the empty entry, and OK uploaded the same restriction as for the rule without it. The restriction is built by `0x10044DEC`, which skips entries with no values; `0x10044F6F` counts only the entries whose `cValues` isn't `0`.
  * Which types MAPI32.DLL's helpers take was found by running them on one property of each type (`test_property_helpers_match_windows_messaging` in the harness's `tests/test_mapi.py`, which checks the harness's own versions of them against it).
* **Class schema** ([Rules §2.5](Rules.md#25-object-tag)). In `Outlook97_HasAttachment.rwz`, the class descriptor's Schema `0` loaded; `1`, `2`, `7`, `0x7FFE`, `0x7FFF`, `0x8000`, `0x8001`, `0xFFFE` and `0xFFFF` were refused with "contains an incorrect schema.". The check is MFC's `CArchive::ReadClass`, linked into the DLL: it compares the Schema with the class's own, `0` without `VERSIONABLE_SCHEMA` (`0x100642D2`), and throws `badSchema` (7) on a difference (`0x1006439F`) (`test_only_schema_0_is_read`).
* **Element identifiers.** `0x7777`, `0x0191`, `0x00C7` and `0` in place of `0x0190` were refused with "has a bad format.", as were the conditions the evaluator tests but the table lacks (§3.4).
* **Object tags** ([Rules §2.5](Rules.md#25-object-tag)). In place of the second element's `0x8001`: `0x8005` and `0x0000` were refused with "has a bad format.", `0x8002` (the entry after the class, which is an object) with "Out of memory.", and `0x0001` stopped the run when Outlook 97 read the text of the class name ("CRuleElement") as a pointer.
* **Streams that end early.** `Outlook97_BodyContains.rwz`, in Outlook 97's own copy, cut at every length from 30 bytes to its end, 162 bytes, was refused with "An attempt was made to access  past its end." (71 lengths), "has a bad format." (16) or "contained an unexpected object." (14), was accepted (19), or stopped on a bad pointer (12).
  * The file is read whole into one block from `MAPIAllocateMore`, sized to the file.
  * MFC's archive fills its buffer from the stream in blocks, so a short read leaves old bytes in the buffer; which result a cut gives depends on them. A fill past the end copies nothing and reports no error: the cut at 63 bytes was accepted after about 150 such fills.
  * Cut at 63 bytes, inside the rule's header, the rule was loaded and saved with no elements and RunError and ServerRule `0x000E0000` (`test_a_stream_cut_inside_a_rule_keeps_the_rule`; [Outlook bugs §18](OutlookBugs.md#18-outlook-97-reads-past-the-end-of-a-rules-file)).
  * `Outlook97_NotifyDelivered.rwz` without bytes 12–15 of its header gave a rule count of `0x6C65`, read from the rule's name; the 27,749 rules were loaded and saved (`test_a_header_four_bytes_short_makes_tens_of_thousands_of_rules`).
  * `Outlook97_FormFieldsNotTested.rwz` cut at 157 bytes ends inside `0x00DF`'s form names. The count of names, read at `0x100261C8`, was `0xECD01`; the loop (`0x100261EC`–`0x1002623C`) reads each with `CArchive >> CString` (`0x10063588`) and copies it with `MAPIAllocateMore`. After 970,497 names the stream was refused with "has a bad format." (`test_a_string_count_from_past_the_end_reads_almost_a_million_strings`).
  * The old bytes don't come from memory left over from elsewhere. Run again with new heap blocks, the whole unused stack and 256 bytes after the file's block filled with three other patterns instead of zeros, every length gave the same result (`test_stream_cut_short_gives_the_same_result_whatever_is_in_memory` checks seven of them).

**The Rules Wizard dialog, Import Rules and Export Rules** ([Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97)).

* The dialog (template `0x8FC`, "Rules Wizard") is built by `0x1003776D`, which takes the parent window and the extension's `IExchExtCallback` and is called by the "Rules Wizard..." command (`0x1000C591`), then created with MFC's `CWnd::CreateDlgIndirect` (`0x1000491B`) instead of `DoModal` (`0x1005E383`), so no message loop runs.
  * Its initialisation (around `0x100386E4`) attaches the rule list box (control `0x3E8`, object `+0x108`, window `+0x124`), fills it from the rule list (`+0x164`, count `+0x170`; `0x10034CCD`) and asks the Office Assistant (application `+0xEC`) to move away from it (`0x1003E645`).
  * The harness has no Assistant, so it clears that pointer; every use of it checks for none.
* Import Rules is `0x1003A339` and Export Rules `0x10039B9A`, both methods of the dialog. The Options dialog (2322) reaches them through commands `0xC86` and `0xC85` (message map `0x100722B8`; handlers `0x10032A30` and `0x10032A20` call the dialog at their `+0x74`).
* Import runs a file dialog (filter string `0x7530`, flags `0x1804`), reads the file into a temporary list (`0x1003A4C6`–`0x1003A503`), and only if that works reads it again into the dialog's list (`0x1003A5E7`) and refreshes the list box.
  * A failure shows `0xE789`.
  * Run on Outlook 97's own copy (version 970102), an Outlook 98 file, garbage and a one-byte file, it showed `0xE789` and added nothing; an empty G0 file (`00 00`) added nothing with no message.
  * Import opens the file with the `CFile` constructor and `modeRead | shareDenyNone` (`0x40`), which is `CreateFileA` with `GENERIC_READ`, `FILE_SHARE_READ | FILE_SHARE_WRITE` and `OPEN_EXISTING`. Every exception during the import is caught at `0x1003A7DE`, which shows `0xE789`. Run (`R6a_Import_ByteLocked`): an export whose first 16 bytes another program had locked failed in `CFile::Read` (`0x100610FB`, `ERROR_LOCK_VIOLATION`), and Outlook showed `0xE789` and kept its rules. A file another program had open sharing nothing (`R6a_Import_HeldOpen`) was refused by the Open dialog's own sharing check, and Cancel closed it.
* Export checks the list box's count (`LB_GETCOUNT`, `0x10039BD1`) and shows `0xE78A` when it is 0.
  * It then runs a file dialog (filter `0x7531`), creates the file (`CFile` flags `0x1021`, failure message `0xE889`), and writes the count (`WriteCount`, `0x10039E7F`) and each rule (`0x10039ECC`).
  * The flags `0x1021` are `modeCreate | modeWrite | shareDenyWrite`, which `CFile::Open` turns into `CreateFileA` with `GENERIC_WRITE`, `FILE_SHARE_READ` and `CREATE_ALWAYS`. The rules go through a `CArchive` with a `0x1000`-byte buffer, written as it fills; there is no temporary file.
  * Run (`R6a_Export_HeldOpen`): over a file another program had open for reading, sharing only reading, the Save As dialog's own test passed, and after Yes to replacing it, the open failed with a sharing violation and `0xE889` was shown: "Unable to write to C:\HELD.RWZ; it is read-only or opened by someone else.". The file was unchanged.
  * A failed write throws `CFileException` (`0x10061136`), caught at `0x10039F9A`. The message is the fixed text at `0x10084DB8`, "Export:file open failed due to: " (used at `0x10039FBE`), followed by MFC's text for the cause. Run on a full disk (`R6a_Export_DiskFull`, a 108-byte export with no free space): "Export:file open failed due to: Disk full while accessing C:\FULL.RWZ." (MFC's `0xF1AD`), and a file of 0 bytes. With one free cluster (`R6a_Export_DiskFull_CutShort`, a 4450-byte export), the same message, and a file holding the export's first 4096 bytes, which end inside the eighth rule's name; the library's reader stops on it with `lengthOutOfRange`.
  * Before writing a rule it passes the result of a list-box call for the rule's position (`0x10066B59`, at `0x10039EB4`) to the rule's slot `+0x28` (`0x10039EBE`), which was not traced further.
* Every Outlook 97 sample imported into an empty dialog and exported again came back byte for byte: 37 at first, and the two folder samples once their store and folder were in the profile. The library's G0 output of all 330 samples imported too; the files that hold rules came back unchanged apart from the tab added to rule names.

**Folders** ([FolderParameter](Parameters/FolderParameter.md)). The check is `0x1001B68B`. It gets the session (`IExchExtCallback::GetSession`, `0x1001B772`) and opens the store from the parameter's store entry ID (`IMAPISession::OpenMsgStore`, flags `0x31`, `0x1001B797`), then the folder from its entry ID (`IMsgStore::OpenEntry` with `MAPI_MODIFY`, `0x1001B7C0`).

It goes on only if the folder's `PR_ACCESS` has bit `0x1` (`MAPI_ACCESS_MODIFY`, `0x1001B7F9`). It compares the store's `PR_IPM_SUBTREE_ENTRYID` with the folder's `PR_ENTRYID` through MAPI32 ordinal 80 (`0x1001B865`), whose two property-value arguments and zero result for "equal" match `LPropCompareProp`, and reads `PR_DISPLAY_NAME` from the store when they are equal and from the folder otherwise (`0x1001B871`–`0x1001B881`, `0x1001B959`). It then copies the name and both entry IDs into the parameter.

Run with no store, with the folder in its store, renamed, as the top of the store, and read-only: the folder was kept (with the name the store gave) in the second to fourth cases, and emptied, with the rule disabled and RunError set, in the first and last. A rule loaded from Outlook 97's own copy kept a folder whose store was gone, and lost it when the dialog opened. Inside Outlook 97 the same happened, on Personal Folders (a renamed folder, the IPM subtree, a folder entry ID the store doesn't have, and a folder in another Personal Folders file after Import Rules) and on the CD's Exchange client (a public folder whose `PR_ACCESS` had no `MAPI_ACCESS_MODIFY`, refused by the chooser and emptied when the window opened).

**Updating the Exchange server** ([Server rules §2](ServerRules.md#2-uploading-rules)). The harness gives the profile an Exchange mailbox with a rules table, opens the Rules Wizard window and calls its update, `0x1003A9AF`. The update returns at once when ServerUpdateMode (application `+0xE0`, read by `0x1003DC4A`) is `0`. Otherwise it builds a helper (constructor `0x1004177D`, given the extension's `IExchExtCallback`) and opens the mailbox (`0x1004199B`):

* `0x10041812` reads the stores table (`PR_DEFAULT_STORE`, `PR_ENTRYID`) and opens each store (flags `0x38`). It keeps the first whose `PR_MDB_PROVIDER` equals the GUID at `0x10084264` (`pbExchangeProviderPrimaryUserGuid`; compared by `0x10018EC4`), and caches the answer, even none, in `0x100880A0`–`0x100880A8`.
* `IMsgStore::GetReceiveFolder` gives the Inbox (`0x10041A2F`), and `0x100353EE` opens its `PR_RULES_TABLE` as `IExchangeModifyTable`.
* The old rows are found with a restriction on `PR_RULE_PROVIDER`, `FL_FULLSTRING | FL_IGNORECASE`, for `RuleOrganizer` (`0x100843B0`), and removed one per `ModifyTable` call.
  * The loop `0x100441E2` calls `0x10035951` with i = 0, 1, 2, … until it fails. `0x10035951` gets the table's position and row count (`QueryPosition`, vtable `+0x24`), fails when i isn't below the count, seeks row i from the beginning (`SeekRow`, `+0x28`), sets the columns at `0x10084D40` (`+0x1C`), reads one row (`QueryRows`, `+0x4C`) and removes it (`0x10035A61`). The table is opened and restricted once, before the loop.
  * Run with the CD's Exchange client, against a server whose rules table drops a removed row at once (`test_picking_server_reads_the_server_s_rules_back_through_the_exchange_client`, `test_rules_uploaded_with_the_file_s_timestamp_don_t_conflict`): with two old rules, the first was removed, and the second `QueryPosition` gave row count 1, so the loop stopped. With three, the first and third were removed.
* For each rule in the window's list (`+0x168`, an MFC list holding the `CRule` objects by value; Enabled, RunError and ServerRule are at `+0x58`, `+0x5C` and `+0x60`) that is turned on and runs on arriving mail, `0x10042E2F` builds the restriction (a switch on the element ID from `0x100431DD`) and the actions, and adds the row (`ModifyTable`, `0x10042FFF`).
  * The row builder `0x10035A8D` (called only from `0x1004316B`) sets `PR_RULE_SEQUENCE` from the global `0x10084D64` and adds one to it (`0x10035D0E`–`0x10035D1D`). No other instruction touches it, and it is `0` in the DLL's initialised data, so it starts at `0` when the DLL loads and is never reset. Run (corpus case `R4F_Sequence_ThreeUploads`, one Outlook process): Update Now gave (0, A); a second upload from the same window gave (1, B), (2, A); after the window was closed and opened again, the next gave (3, C), (4, B), (5, A). Outlook kept the DLL loaded when the window closed.
* A non-zero result means the rule failed: its ServerRule stays `0`, and when the rule's vtable method `+0x30` is true it is turned off through `+0x28`, which writes Enabled (`0x1003AB2F`–`0x1003AB3C`).
  * After the loop, if a rule failed and `+0x184` is clear, message `0xE890`; if `+0x184` is set, `0x1003B161` instead, which opens the table for `MSFT:TDX Rules` (`0x10084D74`), and the run showed message `0xE748`.
  * Then ServerRulesOutOfDate (application `+0xDC`) is set to `0` (`0x1003AB7B`, setter `0x1003DC29`), whatever happened.
* The first upload calls `CoCreateGuid` (`0x10016C09`) and stores the GUID in the profile with `SetProps` as the profile GUID (`0x60020048`), with "show rules for all profiles" (`0x6001000B`) set to true. `0x10016D15` works out the time 1,440 hours (`0x5A0`) before now with MAPI's `FtMulDw` and `FtSubFt` (MAPI32 ordinals 124 and 123, as named in the export table of the `MAPI32.DLL` on the Outlook 97 CD): `FtSubFt(local time now, 1,440 hours)`.
* The flagged condition's named property comes from `GetIDsFromNames` on the object `IExchExtCallback::GetObject` gives (`0x1002A23D`), for `Keywords` in `PS_PUBLIC_STRINGS` (`0x100848D4`, GUID `0x10071C38`) and `PidLidFlagRequest` (`0x8530` in `PSETID_Common`).

Every Outlook 97 sample but MoveToFolder, MoveCopyToFolder and FormFieldsNotTested was uploaded in Outlook 97 on Windows Messaging's MAPI and the CD's Exchange client (`tests/test_o97_real_upload.py`), and move and copy rules were made in the folder chooser. The rows are in [Server rules §2–§4](ServerRules.md#2-uploading-rules) and on the element pages.

**With the CD's Exchange client** ([Server rules §2](ServerRules.md#2-uploading-rules)). Outlook 97 was also run on a profile whose only service was Microsoft Exchange Server (`MSEMS`), with the CD's `EMSUI32.DLL`, `EMSABP32.DLL` and `EMSMDB32.DLL` in the emulator (`test_a_rule_made_in_the_rules_wizard_is_uploaded_as_a_server_rule`). They reached a server written in Python from Microsoft's protocol documents (MS-OXNSPI, MS-OXCRPC, MS-OXCROPS, MS-OXCDATA, MS-OXCSTOR, MS-OXCNOTIF and MS-OXORULE) over the emulator's RPC. **[Inferred]** What that server does with a request is the model's, not Exchange's.

* When the window opened, Outlook's two restrictions on the Inbox's rules table reached the server: `MSFT:TDX Rules` as a prefix, ignoring case, with the columns `PR_RULE_ID`, `PR_RULE_STATE` and `PR_RULE_PROVIDER`; and `RuleOrganizer` as the whole string, ignoring case, with `PR_RULE_ID` and `PR_RULE_PROVIDER_DATA`.
* New, "Build as I go", no condition, "delete it", Finish and OK uploaded one rule. Its `PR_RULE_STATE` was `0x11`, its condition `PR_MESSAGE_CLASS` exists, and its action `OP_MOVE` to Deleted Items.
* Its provider data was version 1, `0x18` bytes. The date at offset 8 was the time of the save, the same value as the rules file's footer Timestamp.
* A client-only rule ("delete it" and "clear the Message flag") uploaded as one `OP_DEFER_ACTION`, with provider data version 2 (`test_a_client_only_rule_runs_on_mail_delivered_while_outlook_runs`).
* Mail was then delivered while Outlook was running, and the server left a deferred action message for the rule. Told of both by push notification, Outlook opened the new message in the Inbox, set `PidLidReminderSet` false, removed `PR_FLAG_STATUS`, saved it and moved it to Deleted Items. Only then did it open the deferred action message, its `PR_CLIENT_ACTIONS` and the original (`PR_DAM_ORIGINAL_ENTRYID`), and delete the deferred action message.
* The same rule was then run on a profile whose default store was Personal Folders, with the Exchange service added (`test_mail_delivered_to_personal_folders_back_patches_the_deferred_action_message`). The spooler logged on to the mailbox, became its spooler (`RopSetSpooler`) and opened the Inbox's contents table.
  * When mail came, it opened the new message and read it as a FastTransfer stream (`RopFastTransferSourceCopyTo` with Level `0` and CopyFlags `0x100`, which MS-OXCFXICS doesn't list; then `RopFastTransferSourceGetBuffer`). It copied it to the Personal Folders Inbox.
  * It reads `PR_HAS_DAMS` (`0x3FEA000B`) of the copy (`0x6C0F52CF`, tested at `0x6C0F52EC`–`0x6C0F52FD`) and saves the copy (`0x6C0F53C4`). When `PR_HAS_DAMS` is true, it then reads the copy's `PR_SPOOLER_STATUS` and `PR_ENTRYID` (`0x6C0F5401`).
  * Then it sends `RopUpdateDeferredActionMessages` (`0x6C0E4084`, building the ROP at `0x6C0D5BCB`). ServerEntryId was the message's 21-byte server ID (Ours `1`, the Inbox's folder ID, the message ID, instance `0`). ClientEntryId was a `0` byte followed by the copy's 24-byte entry ID (`0x6C0E3CD9`).
  * When `PR_SPOOLER_STATUS` is `MAPI_E_OBJECT_DELETED`, the ClientEntryId is empty instead (`0x6C0F540B`–`0x6C0F5436`).
  * `RopDeleteMessages` for the server's copy (`0x6C0E4D1A`) is sent only when `PR_HAS_DAMS` isn't true (`0x6C0F5539`).
  * EMSMDB32 asks for `PR_DAM_ORIGINAL_ENTRYID` as `0x674100FB` (MS-OXORULE's PidTagDeferredActionMessageOriginalEntryId, a server ID), and for `PR_RULE_FOLDER_ENTRYID` as `0x67420014`, which MS-OXPROPS doesn't list. It maps them back at `0x6C0DB4A5`.
  * Outlook made a third logon to the mailbox for the Deferred Action Folder. The Rules Wizard skipped the deferred action message until its row changed to back-patched (`TABLE_ROW_MODIFIED`), then deleted it. Outlook ran the rule on the copy in Personal Folders and moved it to Deleted Items there.
  * The model's server removes its copy of the message when it back-patches, since the transport never deletes it; without that, the transport downloaded it again at every table notification.

**Converting Inbox Assistant rules** ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). The window's start-up (`0x10037D14`) builds the helper with the provider `all` (`0x10084D88`) and counts the Assistant's rules with `0x10044800`, a restriction `FL_PREFIX | FL_IGNORECASE` on `MSFT:TDX Rules` (`0x100354EA`).

`0x10035647` then reads the rows 50 at a time and counts those with `ST_ENABLED` whose provider contains `MSFT:TDX` (`0x10084D68`, `strstr` at `0x1003578E`), so the second test is with case.

If the count isn't `0` and the prompt flag (`0x1003DC5E`) is set, it shows dialog `0x913` with MFC's `DoModal` (`0x1005E383`; the harness answers it). The dialog's choice is at `+0xB0` (`0` = Yes), set from ConvertInboxAssistantRules through `0x1002725C` and read through `0x10027250`. "Do not prompt me again" is at `+0xAC`.

On OK the start-up saves the choice (`0x1003DC65`) and the prompt flag (`0x1003DC51`). These set the application's header fields. Run in Outlook 97, after No the window's OK with nothing changed didn't write the rules file; opening the window again asked again with No chosen, and after "Do not prompt me again" didn't ask (`test_declining_converts_nothing`). On Yes:

* It shows dialog `0x915` when there are 10 rules or more.
* It converts with `0x10044842`, which calls `0x10044240`. That reads each row and its `PR_RULE_PROVIDER_DATA` through `0x10035DD3`; a row whose provider data starts with `2` is read as an embedded rule (`0x100442DF`).
* It turns each row off with `0x1003587F`, which clears `ST_ENABLED` in the row's `PR_RULE_STATE` and writes it back with `ROW_MODIFY`. Run on the Inbox Assistant's own row (state `0x11`), it left `0x10`. It does so only when the provider's first 4 characters are `MSFT`, compared with case (`strncmp` at `0x1003588A`).
* Running with `MSFT:TDX OOF Rules` rules on the server: alone, an enabled one brought up no prompt; with an Inbox Assistant rule, only that rule was converted and turned off; a server update kept it; reading the server's rules back skipped it. A rule whose provider was `msft:tdx rules` wasn't counted alone; alongside an `MSFT:TDX Rules` rule it was converted and stayed on (`test_with_an_assistant_rule_a_lower_case_rule_is_converted_but_stays_on` and `test_out_of_office_and_lower_case_rules_alone_bring_no_prompt` in `tests/test_o97_real_conversion.py`, in Outlook 97 on real MAPI and the CD's Exchange client).
* It sets the window's `+0x184` and the application's changed flag (`+0x12C`).

The messages are `0xE88A`–`0xE88E` (the five reasons), `0xE741` ("Inbox Assistant rule #%d") and `0xE78B` ("Some Inbox Assistant rules could not be converted."). The actions are converted by `0x1002984E`, whose switch on the action type (table `0x1006DB0C`) sends `OP_OOF_REPLY` (4), `OP_BOUNCE` (6) and any type above 10 to its default case (`0x100298E6`). That builds element `0x013D` from the definition lookup `0x1004A856`, which returns `0`, since Outlook 97's table has no `0x013D`.

Adding the element to the rule (`0x10033989`) reads the definition's field `+0x10` through that null pointer, at `0x1003B7CB`; the same instruction runs without harm for every element that has a definition. With access violations delivered to the DLL's exception handlers as Windows delivers them, every handler on the chain passed it on: none of RULESWIZ.DLL's handlers takes it.

Outlook 97's `OUTLLIB.DLL` (8.01, from the Office 97 CD, SHA-256 `72465ee5…c008`) calls `IExchExtCommands::DoCommand` at `0x6E1E018D` with no exception frame, and its message loop `FMessageLoop` (`0x6E051A98`) has none. The DLL has no C++ exception handling and a single `__try` (`0x6E1D998E`), around a call into the DLL named under `Exchange\Client\Support`. `OUTLOOK.EXE` is a stub whose C runtime start-up wraps `RenInitInstance`, `FMessageLoop` and `RenExitInstance` and passes uncaught exceptions to `UnhandledExceptionFilter`. `MSO97.DLL` sets a filter of its own (`0x309997BF`, a `longjmp`) only for the length of one routine (`0x30800DB0`).

The crash was run from `OUTLOOK.EXE` (from the Outlook 97 CD, SHA-256 `57809fab…0c5a`), mapped beside `RULESWIZ.DLL`. Its start-up (`0x300010A2`) puts a frame around `WinMain` (`0x300017C6`), whose scope table (`0x300011C0`) has the filter `0x300018E3` (the C run-time's `_XcptFilter`, `0x30001F11`, which calls `UnhandledExceptionFilter`) and the handler `0x300018FE` (`_exit`, `0x30001E3D`).

It was run with `OUTLLIB.DLL` and `MSO97.DLL` themselves, from Outlook's own start-up and message loop, on Windows Messaging's own `MAPI32.DLL`, with a profile whose only service was the CD's Exchange client (`MSEMS`: `EMSMDB32.DLL`, `EMSABP32.DLL`, `EMSUI32.DLL`). Only the server was stood in for: the mailbox's Inbox had three rules of provider `MSFT:TDX Rules`, with provider data and names, the second with `OP_BOUNCE` (`test_after_the_crash_outlook_asks_again_and_fails_on_the_same_rule` in `tests/test_o97_real_conversion.py`). `OP_OOF_REPLY`, `OP_MARK_AS_READ` and the three bitmask tests ended Outlook at the same address (`test_an_action_without_an_element_ends_outlook`, `test_a_bitmask_other_than_the_attachment_ends_outlook`). The corpus runs two of them from the Rules Wizard's own prompt: `R5C_Convert_UnreadOnly_Ends`, a rule whose condition is the Advanced dialog's "Only unread items" (a `RES_BITMASK` of `MSGFLAG_READ`), and `R5C_Convert_MarkAsRead_Ends`, a rule "Delete alpha" and then a rule with `OP_MARK_AS_READ`. Both ended at `0x1003B7CB` reading `0x10`. In the second, "Delete alpha" had been turned off on the server (state `0`) and the failing rule kept state `1`. `UnhandledExceptionFilter` behaved as Windows' does with no debugger. The only top-level filter was the C++ run-time's in `RULESWIZ.DLL` (`0x10056E1F`, set at `0x100029D6`). It takes only C++ exceptions (`0xE06D7363` with `0x19930520`) and has no earlier filter to call, so it passed the access violation on, and `UnhandledExceptionFilter` returned `EXCEPTION_EXECUTE_HANDLER`.

Escape, then Tools and Rules Wizard (Alt, T, Z), opened the prompt, and Enter chose Yes. The access violation at `0x1003B7CB` (a read of `0x10`, with `RULESWIZ.DLL` relocated, as it is in Outlook) reached `UnhandledExceptionFilter`, and the start-up called `ExitProcess(0xC0000005)`. `RenExitInstance` wasn't called, no file was written, and the only server change was the first rule's `PR_RULE_STATE` set to `0`. The error mode was then `0x8001` (`SEM_FAILCRITICALERRORS | SEM_NOOPENFILEERRORBOX`). MFC's start-up in `RULESWIZ.DLL` sets it (`0x10003F2F`), and `MSO97.DLL` (image base `0x306C0000`) reads and puts it back (`0x3070FB2B`: `SetErrorMode(0)`, then the old mode). No module set `SEM_NOGPFAULTERRORBOX`, so Windows' error report was left on. Started again with the rules as the server then had them, Outlook prompted and failed at the same address, with no server change.

**Server rules Outlook 97 can't copy** ([Server rules §5 and §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Outlook bugs §30](OutlookBugs.md#30-outlook-97-and-98-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). The conversion loop (`0x10044240`) and the read-back both read each row through `0x10035DD3`, which copies the condition with `0x10019D9A` (Outlook 97's own copy of the Exchange SDK's restriction copier, with `0x1001A030`) and the actions with `HrCopyActions` (`0x100199E4`). A failure leaves the loop (the call at `0x100442CF`, `jl` to `0x1004475E`) with no message.

* The restriction copier returns `E_FAIL` for a `RES_OR` with RestrictCount `0` (`0x10019E4C`) and passes a child's failure up through `RES_AND` (`0x10019E33`), `RES_OR` (`0x10019E83`) and `RES_NOT` (`0x10019EBD`). A `RES_AND` with RestrictCount `0` fails at `0x10019DFC`, and `RES_SUBRESTRICTION` passes a child's failure up in the same way (both read in the code). A `RES_COMMENT` with no restriction fails at `0x10019F65` (to `0x1001A023`).
* A `RES_CONTENT` or `RES_PROPERTY` value is copied by size, and the size routine `0x10019201` refuses the types `0x0000`, `0x0008`, `0x0009`, `0x000D`, `0x00FB`, `0x00FD` and `0x00FE` (`0x10019EE8`, `0x10019F18`).
* `HrCopyActions` returns an error for `OP_DEFER_ACTION` with no data (`0x10019C4B`) and for `OP_MOVE` or `OP_COPY` with an empty FolderEID (`0x10019B44`).
* A `RES_COUNT` (`0x0B`) doesn't reach the copier: EMSMDB32 can't decode it from the server's reply, and `QueryRows` on the rules table fails (`0x10035F79` to `0x10035F7D`, `E_FAIL`).
* A null `PR_RULE_CONDITION` skips the copy (`0x10035FAD` copies only a restriction that isn't null).
* Run in Outlook 97 with the CD's Exchange client (the corpus's `R6c_Convert_*` cases), each with three Inbox Assistant rows written as another client would, the second the one under test: `R6c_Convert_EmptyOr`, `R6c_Convert_AndEmptyOr`, `R6c_Convert_OrEmptyOr`, `R6c_Convert_NotEmptyOr`, `R6c_Convert_CommentNoRestriction`, `R6c_Convert_Count`, `R6c_Convert_DeferNoData`, `R6c_Convert_MoveNoFolder`, `R6c_Convert_ServerIdValue` (`RES_PROPERTY` `RELOP_EQ` on `PidTagSentMailSvrEid`, `0x674000FB`, with a ServerId) and `R6c_Convert_ServerIdContent` (`RES_CONTENT` `FL_PREFIX` on the same). In each, "Delete alpha" was converted and turned off, the second and third rows stayed on, and no message was shown. `R6c_Convert_NoCondition`, with a null condition and `OP_DELETE` second, converted all three, the second as `0x012D` alone, and turned all three off.
* `R6c_ReadBack_EmptyOr`: the server had the profile's own uploaded rule "Bob Jones", then "Empty or" (an empty `RES_OR`) and "Beta" under `RuleOrganizer`, from another client. Server in the conflict kept "Bob Jones" and stopped at "Empty or" with no message. OK's upload removed rows 0 and 2 by position (the loop `0x100441E2` above), "Bob Jones" and "Beta", and added "Bob Jones" again, leaving "Empty or" and "Bob Jones".
* Sides that can't be reached from the wire, and why: a null child of `RES_NOT` (`0x10019E95`) or `RES_SUBRESTRICTION` (`0x10019F2F`) and a null value of `RES_CONTENT` (`0x10019ED0`) or `RES_PROPERTY` (`0x10019F00`), since MS-OXCDATA 2.12 always carries them; a type above `RES_COMMENT` (`0x10019DE4`), since EMSMDB32 can't decode one; a recipient with no properties (`0x10019CFF`), which MS-OXORULE 2.2.5.1.2.4.1 forbids; and `0x100199AE`, since both callers (`0x10036010`, `0x10035B84`) pass no parent. The forward's `CopyTo` problem array (`0x1002EFAA`) needs a server that reports a problem, which MS-OXCPRPT 3.2.5.8 gives no case for.

**When the Rules Wizard updates the server.** The harness runs the "Rules Wizard..." command as Outlook does: `ExchEntryPoint` makes the extension, `IExchExt::Install` (`0x1000B6F7`) is called for the main window, and `IExchExtCommands::DoCommand` (`0x10001AB3`) for the command ID stored at the command object's `+0x14`. The command builds the window (`0x1003776D`) and runs it with `DoModal` (`0x1000C5A3`); the harness lets the window start up and then clicks a button.

* Run in Outlook 97 with updates set to Manually (`test_the_options_dialog` in `tests/test_o97_real_upload.py`): Update Now uploaded at once; Automatically and OK uploaded nothing until the window opened again, when ServerRulesOutOfDate, set by the Options dialog's OK, made it upload.
* The window's start-up reads ServerRulesOutOfDate (`0x1003886E`) and updates the server when it is set and ServerUpdateMode is `2` (`0x10038886`).
* OK (`0x10039711`) calls `0x100383C2` only when the window's changed flag `+0x348` is set (by `0x1003B107`, which has 14 callers, among them Import at `0x1003A930`, Update Now at `0x10032A4A` and OK's check-box test at `0x100396F9`). No code compares a rule with the server's copy. Run (corpus cases `R4F_Dates_*`): an export imported with only HasAfter and HasBefore changed, with the dates moved too, or unchanged, was uploaded again at OK each time, also after an earlier upload. That copies each rule's check box into Enabled, updates the server when ServerUpdateMode is `2` (`0x10038426`), and saves. With `1` it saves only; ServerRulesOutOfDate is left as it was.
* When the command object's `+8` is set, the command takes another path (`0x1000C1E8`), which saves, then uploads with the helper (`0x1000C4DA`) when a rule qualifies (`0x1000C340`–`0x1000C37D`) and ServerUpdateMode is `2`.
  * A failed upload there shows `0xE748` and sets ServerRulesOutOfDate (`0x1000C4F6`–`0x1000C508`).
  * `InstallCommands` sets `+8` in context 7, for Create Rule (§3.6).
  * Run after Create Rule made a rule ("from" and "delete it"), with an Exchange mailbox: with ServerUpdateMode `2` the new rule was uploaded; with `1` or `0` nothing was.
  * Run in Outlook 97 on the CD's Exchange client (`test_create_rule_uploads_its_rule`): the rules file was written once, after the upload, and the rule had ServerRule `1`. With the server refusing it, Outlook showed `0xE748`, and the file had the rule on, ServerRule `0` and ServerRulesOutOfDate `1`.
    * With the mailbox's `ModifyTable` failing, message `0xE748` was shown and the saved file had ServerRulesOutOfDate `1`.
    * With no Exchange mailbox, nothing was uploaded, no message was shown, and ServerRulesOutOfDate stayed `0`.
* **People's server form** (`0x10044B9B`, for `0x00CB` and `0x00CC`). It takes `PR_ENTRYID`, `PR_DISPLAY_NAME`, `PR_SEARCH_KEY` and `PR_DISPLAY_TYPE` from the address.
  * With a search key, or an entry ID that isn't empty, it opens the entry ID (`IAddrBook::OpenEntry` with `MAPI_DEFERRED_ERRORS`, `0x10044CAF`). When that gives `MAPI_MAILUSER` or `MAPI_DISTLIST`, it asks the entry for `PR_SEARCH_KEY` and `PR_ENTRYID` (`0x10044CF0`) and builds the comment form with `RELOP_EQ` (`0x1004495E`).
  * It puts a `RES_OR` of `PR_SENDER_ENTRYID` `RELOP_MEMBER_OF_DL` (`100`) the entry ID and that test inside the comment when the entry ID is longer than 21 bytes with provider `MUIDEMSAB` (`dca740c8c042101ab4b908002b2fe182`), the test is of `PR_SENDER_SEARCH_KEY`, and the display type is `DT_DISTLIST` (`0x10044CF7`–`0x10044D2E`).
  * Anything else falls back to the display-name form (`0x10045065`).
  * Run in Outlook 97 on Windows Messaging's MAPI and the CD's Exchange client (`test_people_server_form_of_a_one_off_address`, `test_exchange_people_server_form`, `test_people_the_address_book_cannot_open_are_uploaded_by_name`, `test_an_exchange_entry_gone_from_the_directory_still_opens` in `tests/test_o97_real_upload.py`; first run on stand-ins as `test_people_server_form`, `test_people_picked_in_the_address_book_are_uploaded_and_read_back_whole`): the samples' one-off addresses, an address picked in the Address dialog, and an Exchange mail user and distribution list were uploaded in the comment form, with the `RES_OR` only for a list in "from", and the rules read back had the comment's entry ID, display name, search key and display type.
  * An address the address book couldn't open was uploaded in the display-name form, and read back with only the display name. In Outlook 97 that was an address whose entry ID's provider UID no address book in the profile had.
  * On Windows Messaging's own MAPI a one-off comes back from `OpenEntry` with the flags `0x1000` where the rules file has `0`, so the comment's entry ID differs from the file's in that byte.
  * An Exchange mail user deleted from the directory after it was picked still opened: `NspiDNToMId` gave its DN the Minimal Entry ID 0, and `EMSABP32.DLL` gave an entry whose `PR_DISPLAY_NAME` and `PR_SEARCH_KEY` were the DN, so the comment form tested that DN. **[Inferred]** The server's answer is the model's (MS-OXNSPI 3.1.4.1.13).
* `Install` itself, for every context from 1 to 14, uploads nothing. Nothing else reads ServerRulesOutOfDate but the serializer (`0x1003E187`).
* With no Exchange mailbox, the update's open fails (`0x1003AA64`) and ServerRulesOutOfDate is set to `1` (`0x1003AC57`–`0x1003AC5C`).

**The Office Assistant.** `0x10012EB0` (called at `0x1003E5D5`) asks Outlook's callback for `IOutlookExtCallback` (`{0006720D-0000-0000-C000-000000000046}`, at `0x10012ECB`). The interface's method `+0x10`, `GetOfficeCharacter` (after `GetObject`, as Microsoft's white paper on Outlook and Exchange client extensions, KB 286408, declares the interface), gives the Office Assistant. It is kept at `+0x10` of a helper object, which the application keeps at `+0xEC`.
* The same function reads the DWORD `AssistantLocalState` from `HKLM\Software\Microsoft\Office\8.0\Outlook\Rules Wizard` into the helper's `+0x38` (`0x10012F12`–`0x10012F3F`). `0x1001305C` sets it and writes it back (`RegSetValueExA`). It is called at `0x10012F71` and `0x10012F7E` (in `0x10012F51`, for its codes 1 and 2), `0x100131B6` and `0x100400CE`. The value is `1` when the Assistant helps in the Rules Wizard and `0` when it doesn't (below).
* The application's message function (`0x1003E6DD`, text and type, 24 callers) uses the Assistant when the helper exists and `0x100131D3` holds: the Assistant exists and the low two bits of its method `+0x30` are `1`. It then calls `0x100131EF`. The string-ID form (`0x1003E68D`) needs only the helper, and calls `0x1001349A`, which loads the string and calls `0x100131EF`. Otherwise each calls `AfxMessageBox` (`0x10064ED4`, `0x10064EF3`) and then puts the foreground window back.
* `0x100131EF` (text, type) shows a message box instead when the helper has no Assistant, when the `DWORD` at offset 8 of what the Assistant's method `+0xA8` fills in is `0`, or when `0x100131D3` fails (`0x1001321E`, `0x10013272`).
  * Otherwise it loads string `0xE000`, "Rules Wizard", as the heading, and changes each line feed in the text to a space (`0x100132DD`–`0x100132F2`).
  * It passes the buttons as `0` for `MB_OK`, `1` for `MB_OKCANCEL`, `4` for `MB_YESNO` and `0` for any other set. It passes the icon as `0` for `MB_ICONHAND` and `MB_ICONASTERISK` and `3` for the rest (`0x100132F4`–`0x10013333`).
  * It calls the Assistant's method `+0x70` with them and returns its result (`0x100133AB`). Then it activates the window that was in front and brings it to the front (`SetActiveWindow`, `SetForegroundWindow`).
* The 24 callers pass only the types `0`, `4`, `0x10`, `0x30` and `0x34`: `MB_OK` or `MB_YESNO`, with no icon, `MB_ICONHAND` or `MB_ICONEXCLAMATION`. Some take the type from a register, which holds `0` (`MB_OK`) at each call.
* `0xE748` is shown from two places. `0x1000C4FA` goes through `0x1003E68D`. `0x100454A8` calls `CWnd::MessageBox` (`0x10064F72`) with the caption `0xE000`, so it never reaches the Assistant.
* Run in Outlook 97 with the Assistant shown, as a default install shows it (corpus cases, with a watch on `0x100131EF`, its branches and the balloon):
  * these went through `0x100131EF` to the balloon (`0x10013283`):
    * 'Delete rule "*name*"?', "Changing the event type will remove all conditions, actions and exceptions. …" and "Any changes made to this rule are not yet saved; …" (type `4`);
    * "This rule does not specify an action to be taken. Continue anyway?", "This rule will be applied to every message you receive. Is this correct?" and "There are no rules in your current selection. Do you wish to proceed?" (`0x34`);
    * the client-only message, "Please enter a whole number between 0 and 365." and `0xE748` after Create Rule (`0x30`);
    * "A value in the Rule Description box has not been set. …", whose text has a line feed (`0x10`);
    * "There are no rules defined for export.", "Please enter a valid date.", "The file you are trying to import has an improper format. …" and "Inbox Assistant rule #2 failed to import; its type is not supported." (`0`);
  * each balloon was headed "Rules Wizard", with "&Yes" and "&No" for types `4` and `0x34` and "OK" for the rest, and the line feed was shown as a space;
  * the function returned `1` for OK, `6` for Yes and `7` for No, as `MessageBox` does, and No in the discard-changes question kept the wizard open;
  * the load error at Outlook's start, "There was an error reading your rules: …", went to the message box at `0x1003E712`;
  * `0xE748` after converting Inbox Assistant rules went to `CWnd::MessageBox` at `0x100454D2`.

**The Office Assistant's help.** `MSO97.DLL`'s Assistant object has its vtable at `0x306D4D70` (image base `0x306C0000`). The Rules Wizard uses these methods: `+0x14` sets the Assistant's state (`0x307390E6`; bits 0–1 are `1` for shown and `2` for hidden), `+0x30` reads it (`0x306C3EDB`), `+0x38`, `+0x3C` and `+0x40` start, end and activate a wizard's help (`0x307681A7`, `0x307A1EAD`, `0x30767ABE`), `+0x60` shows a tip balloon (`0x3078FF76`) and `+0x68` closes it (`0x307E387E`), `+0x70` is the alert (`0x307A1141`), `+0x94` is a WordMail call (`0x307D645E`), and `+0xA8` fills in the Assistant's options (`0x307DB359`). Offsets 0, 4 and 8 of the options are "Respond to F1 key", "Help with wizards" and "Display alerts"; `MSO97.DLL` reads them from its `Assistant` registry key (`0x306D09B5`–`0x306D0A0A`).
* The Rules Wizard's callback `0x10012F51` gets three codes from `MSO97.DLL`. Code 1 sets the helper's `+0x38` to `1` (`0x10012F6D`). Code 2 sets `+0x38` and the helper's help flag `+0x24` to `0` and closes the tip. Code 3 sets `+0x24` to `1`, calls `0x1001316B` with `1` (the Assistant's `+0x14`), and shows the page's tip.
* The question on the first page of a new rule is `MSO97.DLL`'s, with labels from `mso7enu.dll`. Its Yes sends code 3 (`0x30869FEE`) and its No code 2 (`0x3086A033`).
* On a page change, `0x1001352D` shows the new page's tip when `+0x24` is `1`. The tip routine closes a tip still open at the helper's `+0x18` first (`0x10013701`).
* The wizard's Office Assistant button (control `0x4001`, `0x10040098`): when `+0x24` is `1` it closes the tip, sets `+0x38` to `0` and hides the Assistant (state `6`, then `ShowWindow(SW_HIDE)`), after which `MSO97.DLL` sends code 2. Otherwise it jumps (`0x100400BF`) to `0x1001319B`, which activates the wizard's help (`+0x40`, with `-1` and `1`), calls `0x1001316B` with `1`, and sets `+0x38` to `1`.
* `0x100131EF` sends a message to the balloon only when "Display alerts" is on (`0x1001321E`). The Assistant's alert itself falls back to a message box (`0x3080F1B8`) when `MSO97.DLL`'s copy of "Display alerts" (`+0x674` of its globals) is off, the Assistant isn't shown, or the balloon can't be shown (`0x3081077D`–`0x30810935`).
* The Office Assistant dialog's OK changed only the options in memory in these runs: its registry writer (`0x307CE734`, called from `0x307CE3A3`) didn't run.
* Run in Outlook 97 (corpus cases `Assistant_Teaser_Yes`, `Assistant_Button_Twice`, `Assistant_Alerts_On` and `Assistant_Alerts_Off`): the balloons and the Assistant's state were checked after each step, and "A value in the Rule Description box has not been set. …" was shown in the balloon with "Display alerts" on, and in a message box with its line feed with it off.
* `0x1003D9FB`, after the client-only message (`0x1003D9E0`, type `0x30`), jumps only when the answer isn't `1`. A message box with only OK returns `IDOK`. The alert maps the balloon's result through the table at `0x308109C8` (`0x30810945`), and OK maps to `1`. In the run, Esc gave `1` (the OK button carries Esc, `0x30896F82`). `MSO97.DLL`'s subclass of the balloon's buttons (`0x307E780C`) drops Alt+F4 with `MessageBeep(-1)` (`0x308987D5`, `0x30898865`). A right-click on the Assistant sends `WM_CLOSE` to the balloon, whose window procedure (`0x3081A250`) presses the default button (`0x3081A49F`). So the jump isn't taken by anything the user does.
* `0x1003E65C`, on Create Rule (from `0x1000C1FD` and `0x1000C477`), calls `0x1003E8F9`, which asks the item's Inspector for `IsWordMail` (`0x10084E74`, `0x10084E5C`) and calls the Assistant's `+0x94` only when it is true. That needs Word 97 as the e-mail editor, which wasn't run.

**The profile's GUID.** `0x10016B9D` opens the profile section `{F86ED290-3A4A-11CF-B57E-524153480001}` (`0x10084E38`), the one the rules are kept in, and reads "show rules for all profiles" (`0x6001000B`) and the profile GUID (`0x60020048`). When they are missing it makes a GUID (`CoCreateGuid`, `0x10016C09`) and writes both.

Its caller, `0x10016DC5`, formats the GUID as 32 hex digits (`%02X`, `0x10016CA8`) into its object's `+0x10`. The object (constructor `0x10016D91`, which also keeps local time now minus 1,440 hours at `+0x34`, `0x10016D15`) is kept in `0x10087428` and created on the first update (`0x10042E5B`, `0x1003E7A5`).

It handles deferred action messages: `0x100179C1` compares the message class with `IPC.Microsoft Exchange 4.0.Deferred Action` and `…Deferred Error` (`0x10070B80`, `0x10070BB0`). A watch on the 32 hex digits saw no read while running a rule, updating the server or saving.

**Samples made by Outlook 97.** The repository had no Outlook 97 sample of `0x00DF`, `0x0138` or any exception. Three were made by Outlook 97's own Export Rules in the harness (`make_samples.py` in the tools, not in the repository): `Conditions/WithSelectedPropertiesOfDocumentsOrForms/Outlook97_WithSelectedPropertiesOfDocumentsOrForms.rwz`, from Outlook 98's sample converted by the library; `Actions/MarkAsSensitivityAction/Outlook97_MarkAsSensitivity.rwz`, from "mark it as importance" with its ID patched; and `Exceptions/Outlook97_Exceptions.rwz`, one rule for each of the 22 exceptions Outlook 97 defines, each from its condition's sample with the ID raised by 300.

Outlook 97 loaded each with no message and exported it again byte for byte.

Uploaded, `0x00DF` and `0x0138` are handed back as client-only; the hidden action `0x0140` (patched from "clear the Message flag") becomes `OP_DEFER_ACTION` `"0"` with provider data version 1; and every exception is `RES_NOT` around its condition's restriction, except `0x020C`, whose range is `> Minimum` and `< Maximum` where its condition's is `≥` and `≤`.

**Deferred action messages** ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). The harness gives the mailbox a Deferred Action Folder, puts Exchange-style deferred action messages in it (the folder's row, and a message whose `PR_CLIENT_ACTIONS` opens as `IExchangeRuleAction`, `{74BBA840-C93A-11CE-9581-00AA005742F7}`), and opens Outlook's main window (`IExchExt::Install` with `EECONTEXT_VIEWER`).

* `Install` finds the mailbox (`0x10041812`, `0x1000FAD3`), makes the handler (`0x10016D91`, kept in `0x10087428`), gets the profile's GUID (`0x10016DC5`) and calls its set-up, `0x10017E08` (`0x1000FB3C`). The first server update does the same when there is no handler yet (`0x1003E7A5`).
* The set-up opens the folder, gets its contents table with the columns `PR_MESSAGE_CLASS`, `PR_DAM_ORIGINAL_ENTRYID`, `PR_ENTRYID`, `PR_RULE_FOLDER_ENTRYID`, `PR_RULE_ID`, `PR_RULE_ERROR`, `PR_RULE_PROVIDER`, `PR_DAM_BACK_PATCHED`, `PR_CREATION_TIME` and `PR_RULE_IDS`, and handles the rows already there (`0x10017D4C`) with bit `0x1` of the context's `+0x18` set (`0x10017ED3`), clearing it afterwards (`0x10017F1B`).
  * Then it watches the table: `HrAllocAdviseSink` and `HrThisThreadAdviseSink` (MAPI32 ordinals 36 and 42) wrap the callback `0x10017C3C`, which is advised for `fnevTableModified` (`0x100`).
* Each row goes to `0x10017942`. It compares the provider with `0x10016EC2`: the first 13 characters must be `RuleOrganizer` (`0x100843B0`, `strncmp`), and the rest must be empty or equal the GUID's hex digits, compared with case.
  * Any other rest returns 0, and running showed `RuleOrganizerXYZ` and another GUID staying in the folder at start-up.
  * It then opens the message (`IMAPIFolder::OpenEntry`), its `PR_CLIENT_ACTIONS` (`IMessage::OpenProperty`) and the original (`IMAPISession::OpenEntry`, flags `0x18`, `0x1001632E`), and passes each action to `0x1001775E`.
  * For `OP_DEFER_ACTION` that runs the rules on the original only when bit `0x1` of `+0x18` is set (`0x100177F1`, `0x100175E1`). Either way the message is then deleted (`IMAPIFolder::DeleteMessages`).
  * A `…Deferred Error` message (`0x10070BB0`, compared at `0x10017AEB`) is deleted only. Run with the CD's Exchange client (`test_outlook_97_deletes_a_deferred_error_for_its_own_rule_and_shows_nothing`): an uploaded rule moving mail to a folder that doesn't exist gave an error message, which was deleted with nothing shown and the rules file unchanged.
  * Only the mailbox's own folder is watched. Run (`test_the_rules_wizard_leaves_another_user_s_deferred_action_messages_alone`): with Lee's Inbox open and the uploaded rules on it, mail to Lee left a deferred action message in Lee's Deferred Action Folder, which stayed, and the mail got no category.
  * Run with the CD's Exchange client, with the profile GUID 0123456789ABCDEF0011223344556677 in the rules' profile section (`test_which_deferred_action_messages_outlook_97_handles`): deferred action messages left by the server at start-up with `RuleOrganizer` and `RuleOrganizer0123456789ABCDEF0011223344556677` were handled; the same GUID in lower case, another GUID, `ruleorganizer` and `MSFT:TDX Rules` stayed, and their mail got no category.
* With bit `0x1` set, all the rules ran on the original, conditions included, whatever the row's `PR_RULE_ID` and `PR_RULE_IDS` and the action's data (`"0"` or `"1"`); the rules uploaded with server actions ran as well (a forward was submitted again). The harness's store there wasn't an Exchange mailbox, and the rules' ServerRule was `0`. Messages from notifications, with the bit clear, were deleted without any rule running.
  * Run with the CD's Exchange client: a deferred action message for the category rule, waiting at start-up, ran the rules file's two category rules, "category" and "category2" (`test_a_deferred_action_message_waiting_at_start_runs_every_rule`). With "word in the subject" in the local rule and not on the server, of two messages only "a word" got the category (`test_a_deferred_action_message_s_rules_test_their_conditions_again`).
* **Rules the server ran.** The job makes the rule runner (`0x10011D57`, constructor `0x1001209B`). When the run's first argument is `0` and the job's `+4` is set (`0x10011D6F`–`0x10011D79`), it sets the runner's `+0x10` when the message's store is an Exchange mailbox: `0x10018EC4` compares the store's `PR_MDB_PROVIDER` with `pbExchangeProviderPrimaryUserGuid` (`0x10084264`). The answer is kept for the last store (`0x1008741C`, `0x10087420`). For another store it is set when the message's `PR_RECEIVED_BY_ADDRTYPE` (index `0x15` of the message wrapper's properties) is `EX` (`0x10084260`, compared with case at `0x10011DB2`).
  * The rule loop (`0x10012172`) then skips a rule when its ServerRule is set (`0x10034928`), its method `+0x30` says the server can run it by itself (`0x10034361`), its method `+0x1C` returns `0` (a flag at `+0x54`, clear when it is made, `0x100331F0`), and the runner's `+0x10` is set (`0x100121AA`–`0x100121CA`).
  * Run with the CD's Exchange client (`test_an_uploaded_forward_rule_isn_t_run_again_for_a_deferred_action_message`, `test_a_forward_rule_not_marked_as_uploaded_forwards_the_message_again`). Outlook 97 uploaded `Outlook97_Forward.rwz`'s and `Outlook97_AssignToCategory.rwz`'s rules when the Rules Wizard's OK followed moving a rule down and up. That gave `OP_FORWARD`, with the recipient's properties, and `OP_DEFER_ACTION`. The recipient had eleven, in this order: `PR_ENTRYID` (flags `0x1000`), `PR_DISPLAY_NAME`, `PR_OBJECT_TYPE` `6`, `PR_DISPLAY_TYPE` `0`, `PR_TRANSMITABLE_DISPLAY_NAME` (the name in quotes), `PR_EMAIL_ADDRESS`, `PR_ADDRTYPE`, `PR_SEND_RICH_INFO` true, `PR_SEND_INTERNET_ENCODING` `0`, `PR_RECIPIENT_TYPE` `MAPI_TO` and `PR_SEARCH_KEY`, with flavor and flags `0` (`test_forward_sends_the_parameter_s_recipients_as_the_address_book_gives_them`). Both rules' ServerRule became `1` in the rules file.
  * Outlook was then started with a deferred action message waiting for mail the server had forwarded. With that rules file, only the category action ran (`0x133`); the forward rule was skipped with the runner's `+0x10` set.
  * With the samples' own file, the forward ran too. Its message was created in the Outbox (`RopCreateMessage`) and filled from the original with `RopCopyTo` (WantSubObjects `1`, 19 tags left out). Its `PR_RTF_COMPRESSED` was written through `RopOpenStream` (Create) and `RopWriteStream`. Its recipients were set with `RopRemoveAllRecipients` and `RopModifyRecipients`, and it was sent with `RopSubmitMessage` (SubmitFlags `0`). It carried `PidTagSentMailSvrEID` (`0x674000FB`) naming Sent Items, and no `PR_DELETE_AFTER_SUBMIT`.
  * Uploading the forward rule made `EMSABP32.DLL` resolve its recipient with `NspiResolveNames`, for the string `=SMTP:` and the address.
* **Rescans.** The callback `0x10017C3C` dispatches on the notification's table event (jump tables `0x1006D714` and `0x1006D700`).
  * A new row goes to `0x10017CC2` and a modified row to `0x10017CBE`.
  * `TABLE_CHANGED` (1) and `TABLE_RELOAD` (9) call `0x10017B7B`, which seeks to the start, reads the rows 50 at a time and sets the handler's `+0x3C` (`0x10017BA9`) while it handles them.
  * In `0x10017942`, when `0x10016EC2` returns 0, the provider starts with `RuleOrganizer` and `+0x3C` is set, `0x100179E7` calls `0x10016FA4`. That compares the row's `PR_CREATION_TIME` with `+0x34` (`CompareFileTime`, `0x10016FCC`) and deletes the message when it is no later (`IMAPIFolder::DeleteMessages`).
  * Running with each provider, class and time:
    * on events 1 and 9 the handler's own messages were deleted without a rule run;
    * `RuleOrganizerXYZ` and another GUID were deleted at times up to and including `+0x34` and kept a tick later;
    * `MSFT:TDX Rules` and `ruleorganizer` in lower case were kept.
  * Events 2, 4, 5, 6, 7 and 8 deleted nothing.
  * Run with the CD's Exchange client (`test_a_rescan_deletes_its_own_messages_and_other_profiles_old_ones_without_running_rules`): seven messages put in the folder unannounced, then the server's basic TableChanged. Outlook deleted, without running a rule, its own message, another GUID's and `RuleOrganizerXYZ`'s from 61 days before; another GUID's from 59 days before, `ruleorganizer`'s and `Test`'s stayed. `MSFT:TDX Rules`' went too, deleted by the Inbox Assistant. A `TableRowModified` for each row, in a profile whose default store is the mailbox, did nothing (`test_a_changed_row_does_nothing_in_a_profile_that_doesn_t_download`).
  * The server's model sends table notifications as MS-OXCNOTIF 3.1.4.3 has them: the changed rows, with `TABLE_CHANGED` only when a table has no columns or the notification doesn't fit the client's buffer. For this table neither happens: Outlook sets its columns (`0x10016B38`) and uses `TBL_BATCH`, so `TABLE_CHANGED` doesn't reach `0x10017B7B`.
  * `TABLE_RELOAD` isn't a notification on the wire (MS-OXCNOTIF 2.2.1.4.1.2 has no `0x0009`). `EMSMDB32.DLL` raises it itself (`push 9` at `0x6C0E74B5`, in `0x6C0E7411`), from its reconnect path (`0x6C0D7546`, `0x6C0D7563`, `0x6C0D7647`, `0x6C0D769C`, jump table `0x6C115B6C`), after the server has dropped the session context (MS-OXCRPC 3.1.1.1) and the client connects again (3.2.4.5).
  * Run in Outlook 97 (corpus cases `R5B_DAM_OtherProvider_StoreRestart` and `R5B_DAM_OtherProvider_NoRestart`): with two deferred action messages of provider `RuleOrganizer2` from 61 and 59 days before, the server restarting after start-up made `EMSMDB32.DLL` connect again and raise `TABLE_RELOAD`. `0x10017C3C` ran twice and `0x10017B7B` once, `0x100179E0` led to `0x10016FA4`, and the 61-day-old message was deleted. No message was shown. Without the restart, neither ran and both messages stayed.
* **Back-patched only.** `PR_DAM_BACK_PATCHED` is tested only when the callback's flag is set (`0x10017A2A`–`0x10017A3E`): a row whose `PR_DAM_BACK_PATCHED` isn't true is then skipped and stays in the folder.
  * The callback sets the flag when the context's bit `0x4` is clear and bit `0x1` (`TRANSPORT_DOWNLOAD`) of `PR_PROFILE_TRANSPORT_FLAGS` (`0x66050003`) in MAPI's global profile section (`{13DBB0C8-AA05-101A-9BB0-00AA002FC45A}`, read by `0x100169BB`) is set; the answer is kept in `0x10084344` and `0x10084348`.
  * Bit `0x4` is the mailbox's `PR_DEFAULT_STORE`, which `0x10041812` reads (kept in `0x100880A4`) and `Install` passes to `0x10017E08`, so the profile section is opened only when the mailbox isn't the default store.
  * Run (`test_deferred_actions_back_patched_only`, with and without `TRANSPORT_DOWNLOAD`, with the mailbox the default store or not, at start-up, from `TABLE_ROW_ADDED` and from `TABLE_ROW_MODIFIED`, back-patched or not): with `TRANSPORT_DOWNLOAD` set and the mailbox not the default store, a message that wasn't back-patched stayed in the folder in every case;
    * a back-patched one ran all the rules at start-up and was deleted, and one from either notification was deleted without a rule run.
  * `TABLE_ROW_MODIFIED` did nothing in the other three set-ups, and there `PR_DAM_BACK_PATCHED` made no difference.
  * Run with the CD's Exchange client and Personal Folders as the default store (`test_a_profile_that_downloads_handles_a_deferred_action_message_only_once_back_patched`): mail delivered before the start left a deferred action message that wasn't back-patched. Outlook left it at start-up, and the server's copy got no category. Once EMSMDB32's transport had downloaded the message and back-patched it, the rule ran on the copy in Personal Folders and the deferred action message was deleted.
* **Deferred action messages another client changed** (corpus cases `R6c_DAM_*`). `0x10017942` calls `0x10015E9D` with the row and the folder. Every failure there returns `1`, and the caller deletes the message (`IMAPIFolder::DeleteMessages`, `0x10017A95`) without running anything or showing anything.
  * `0x10015ECF` fails when the row's `PR_RULE_IDS` (`0x66750102`, column 9) isn't binary. Run (`R6c_DAM_NoRuleIds`): another client deleted it from a deferred action message waiting at start-up for a client-only category rule; the message was deleted and the mail got no category.
  * `0x10015EDC` and `0x10015EE9` test `PR_DAM_ORIGINAL_ENTRYID` (`0x66460102`) and `PR_RULE_FOLDER_ENTRYID` (`0x66510102`). EMSMDB32 reads `0x674100FB` and `0x67420014` in their place and renames them (above), so a client deleting the documented properties doesn't reach these sides (read in the code).
  * `0x10015F59` fails when `IMessage::OpenProperty` of `PR_CLIENT_ACTIONS` (`0x66450102`) as `IExchangeRuleAction` fails. Run with the property deleted (`R6c_DAM_NoClientActions`), and with the whole message deleted by another client before Outlook handled its notification (`R6c_DAM_DeletedFirst`). The folder's `OpenEntry` (flags `0x18`) still worked on the deleted message, because EMSMDB32 doesn't ask the server for it; the failure came at `OpenProperty` (so `0x10015F2C` isn't taken). In `R6c_DAM_DeletedFirst` the mail got its category, from the run on new mail; the case didn't trace that path.
  * EMSMDB32's `IExchangeRuleAction` load (`0x6C0F240D`) refuses a `PR_RULE_IDS` that is empty or not 8 bytes for each action (`0x6C0F257A`–`0x6C0F2589`, read in the code), so `GetAction(0)` (`0x6C0F260D`) always has an action and `0x10015F7E` and `0x10015F83` aren't taken. Its action parser (`0x6C0CA32B`) takes ActionType 1 to 11, all of MS-OXORULE 2.2.5.1's types.
  * `R6c_DAM_OriginalMoved`: another client moved the mail from the Inbox to Deleted Items before Outlook started, with a waiting deferred action message for "move it to Archive" (Personal Folders). Rules in Error listed "Server-Requested Client Action" and "  MoveCopy, Unable to create dest msg.", the mail stayed in Deleted Items, Archive stayed empty, and the deferred action message was deleted. The move used `PR_DAM_ORIGINAL_ENTRYID`, which still named the Inbox copy.

**When the server can't be reached** ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached), [Outlook bugs §28 and §29](OutlookBugs.md#28-outlook-97-and-98-turn-rules-off-when-the-server-goes-down-during-an-upload)). Run in Outlook 97 with the CD's Exchange client (the corpus's `R6B_*` cases), with the server model stopped at a set point and started again. While it was down, every RPC bind gave `RPC_S_SERVER_UNAVAILABLE`.

* **At start-up** (`R6B_Start_WorkOffline`, `R6B_Start_WorkOffline_ServerBack`, `R6B_Start_Retry`). EMSMDB32 tried `ncacn_ip_tcp` twice and `ncacn_np` twice, then showed its dialog "Microsoft Exchange Server" with Retry, Work Offline and Help. Retry while down showed it again; Retry after the server was back connected, and the Rules Wizard set up its deferred action handling as usual.
  * Work Offline: Outlook opened on Personal Folders. `0x10041812` opened each store from the stores table, found no Exchange mailbox, and cached that answer (`0x100880A0` = `1`, `0x100880A8` = `0`). `Install` made its handler and skipped the deferred action set-up (`0x1000BA20`, `0x1004190A`). No message was shown, and ServerRulesOutOfDate stayed `0`.
  * After the server came back, a new rule and OK saved the file and the update failed with no message: the cached answer is read at `0x1004191E` and `0x1004198A` (read in the code), and the failure path is `0x10041ABD`. ServerRulesOutOfDate was set to `1` (`0x1003AC57`) and the rule's ServerRule stayed `0`. Opening the window again tried again and failed again, and the server kept its old rule.
  * The cache is `0x100880A0` (the "looked up" flag), `0x100880A4` (the mailbox's `PR_DEFAULT_STORE`) and `0x100880A8` (its `IMsgStore`, AddRef'd). `0x10041812` returns the cached answer when the flag is set. Only `0x10001950` clears it, from the extension object's `Release` (`0x10001911`) when the count of extension objects (`0x10084E58`) reaches `0`. Run (`R7F_Restart_AfterWorkOffline_Client`, `R7F_Restart_AfterWorkOffline_Server`): `0x10001950` ran once, at File, Exit; a second explorer didn't clear the cache or look the mailbox up again. Started again with the server up, the lookup ran in full (`0x10041863`, `0x10041935`), and so did the deferred set-up `0x10017E08`; nothing was uploaded, because ServerRulesOutOfDate is read only by the window's start-up (`0x1003886E`).
* **Down at OK** (`R6B_Ok_ServerDown`). The mailbox open (`0x1004199B`) failed with no message; ServerRulesOutOfDate `1`, ServerRule `0`. With the server back, opening the window uploaded the rules (`0x1003886E`). OK saves only when `+0x348` is set (`0x10039711`), so the file kept ServerRulesOutOfDate `1` and ServerRule `0`, and the next opening uploaded again.
* **Down during the upload** (`R6B_Upload_ServerGoesDown`, stopped at `0x10042E2F`). Each `ModifyTable` failed, and Outlook showed `0xE890`. The rule the server could run ("sent directly to me, delete it") was saved with Enabled `0` and ServerRule `0`; the client-only rule ("with Alert in the subject, notify me") with Enabled `1` and ServerRule `0`. ServerRulesOutOfDate was saved as `0` (`0x1003AB7B`), and the server had no `RuleOrganizer` rule. With the server back, opening the window uploaded nothing.
* **Down at the named property** (`R6B_Upload_DownAtNamedProperty`). For "flagged for Follow up, delete it", `GetIDsFromNames` (`0x1002A258`) returned `MAPI_E_NETWORK_ERROR` (`0x80040115`) with no tag array, and `0x1002A1A7` took its failure path (`0x1002A25D` to `0x1002A294`). The upload went on, the rule's `ModifyTable` failed, `0xE890` followed, and the rule was saved turned off. The flag "Any" doesn't call `0x1002A1A7`: only a named flag builds the `PidLidFlagRequest` test (`0x10042875`, `0x10042907`).
* After logon EMSMDB32 showed no message for any failure. When the server came back it connected again by itself, and the table callback `0x10017C3C` and the rescan `0x10017B7B` ran.
* **Deferred action messages.**
  * `R6B_DAM_LostInOutage`: a client-only alert rule was uploaded, matching mail was delivered, and the server was stopped before Outlook fetched the notification. When it came back, the table reported a reload, the rescan (`0x10017B7B`) deleted the deferred action message without running a rule, the mail stayed in the Inbox, and New Messages of Interest wasn't shown.
  * `R6B_DAM_DownAtRow`: at start-up with a deferred action message waiting, the server was stopped at `0x10017942`. The `PR_CLIENT_ACTIONS` open failed, no rule ran, and the message stayed on the server. The window, opened with the server still down, emptied the "move it to Projects" rule's folder and turned it off with RunError (the folder check above). OK showed "A value in the Rule Description box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard." and the window stayed open; the rules file still had the rule on, with Projects and ServerRule `1`.
  * `R6B_Start_DownAtDeferredSetUp`: the server stopped at the start of `0x10017E08`. `GetProps(PR_IPM_DAF_ENTRYID)`, `OpenEntry`, `GetContentsTable` and `SetColumns` all returned `0`, because EMSMDB32 defers its errors, so the set-up succeeded and the outage showed later, as a `QueryRows` failure in `0x10017D4C`. With the server back, the window opened as usual.
* **Rules running** (`R6B_Move_DownAtAction`, `R6B_Alert_OpenWhileDown`). With the server stopped as a "move it to Projects" rule's actions started (`0x100127F2`), Rules in Error listed "To Projects" and "Cannot move to the 'Projects' folder.", and the mail stayed in the Inbox; the rule was off in memory and on in the rules file. Open in New Messages of Interest with the server down showed `0xE74D` (`0x100319BA`), and the row stayed.
* **The recipient read.** With the server stopped at `0x1002C76A`, `GetRecipientTable`, `SetColumns` and `QueryRows` all returned `0`, answered from EMSMDB32's copy. A "sent to Bob, assign it to Business" rule then left the mail without the category and added no Rules in Error row (`R7F_Run_Category_DownAtRecipients`). The rule matched and its category action (`0x10030399`) ran. The run's one save of the message (`0x1002BFB7`) got `0` from `SetProps` and `MAPI_E_NETWORK_ERROR` (`0x80040115`) from `SaveChanges`; the save returned it (`0x10012218`) to `0x10011DFD`, which discards `eax` ([Outlook bugs §32](OutlookBugs.md#32-outlook-97-loses-a-category-when-the-server-goes-down-as-a-rule-runs)). `R7F_Run_Category_DownAtSave` stops the server at `0x1002BFB7` with a subject rule, with the same result. Recipients are read from that copy, so `0x1002C891` isn't taken.
* **"From" by name** (`R6B_Run_FromName_NoMatch`, `R6B_Run_FromName_NoSenderName`). For an address with a display name and no search key, `0x1002C847` tests `PR_SENDER_NAME` for the display name with `FL_SUBSTRING | FL_IGNORECASE | FL_LOOSE`. Mail from another sender took `0x1002C86D`, and mail with no `PR_SENDER_NAME` took `0x1002C859`; neither matched.
* Sides left untaken, and why:
  * the Deferred Action Folder's open (four sides): answered from the logon, or deferred;
  * the profile section reads (three): kept in the local registry;
  * `0x10017793` and `0x1001779D`: need action types other than `OP_DEFER_ACTION` in a deferred action message, which no document describes a server writing;
  * the stores table (17 sides): kept locally or in memory, or need profile set-ups that weren't run; the table doesn't give null rows. The seventh round took those the profile set-ups reach (below).
  * `0x10017780`, `0x1001A45E` and `0x1002C7C4`: can't be reached.

**Making a rule** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)). The harness opens the Rules Wizard window and sends the New button (`1004`).

MFC's `CPropertySheet::DoModal` (`0x10065FC8`) calls COMCTL32's `PropertySheetA` (`0x100662FB`) with `PSH_MODELESS`, then runs its own message loop until the sheet has no current page. The harness's sheet creates each page from its template, gives it `PSN_SETACTIVE`, and presses the buttons as `WM_COMMAND` to the frame, which MFC has subclassed.

MFC gives the pages the font of COMCTL32's dialogs 1006 and 1020, so the harness's COMCTL32 has those two templates, with 8-point MS Sans Serif.

* **The lists.** The conditions page fills its list in `0x100147EB` (the actions and exceptions pages do the same).
  * For each definition it asks the rule whether it already has the element (`0x10033C8E`) and whether it may have it (rule vtable `+0x5C`, `0x1003408E`).
  * The second test is `0x10049154`: both 16-bit masks at the definition's `+0x18` must overlap the rule's at `+0x6C`.
  * An element passing neither is left out, and one that only the first passes is listed but marked.
  * `0x1003762E` then adds the entries to the check list.
* **The order.** Adding an element to a rule (`0x10033989`) inserts it before the first element whose definition's `+0x10` (`0x1003B7C8`) is larger, or at the end.
  * Loading uses the same routine, so a rule whose `0x012D` and `0x0132` were swapped in the file was saved with `0x0132` first again.
  * The keys are `0x300`–`0x31D` for the conditions, `0x400`–`0x414` for the actions and `0x500`–`0x51D` for the exceptions, which gives the order in [Rules §5.4](Rules.md#54-element-order).
  * Ticking `0x00C9` before `0x00C8`, `0x012D` before `0x0132` and `0x01F5` before `0x01F4` saved them in the keys' order.
* **The event.** `0x1002AF22` handles the event buttons. It asks first (string `0xE738`) only when the wizard's `+0x9E4` or `+0x9EC` is `1`, and puts the old event back on No (`7`).
  * `+0x9EC` is cleared after the first page applies its starting template (`0x1002A8D8`), and set when the template combo box changes to another template (`0x1002AE5C`; the handler, `0x1002AD4B`, does nothing when the choice is the one already made) and when an element is ticked on the conditions, actions or exceptions page (`0x100106DA`, `0x10014D3B`, `0x1001A911`, `0x1001B4CE`, `0x1001B511`).
  * `+0x9E4` is cleared by the wizard's constructor (`0x1003F17F`); nothing seen sets it.
  * Ticking "sent only to me" and going back made the event change ask; visiting the conditions page without ticking didn't.
* **Values.** The rule description is an owner-drawn list box whose class (message map `0x100730F0`) handles `WM_LBUTTONDOWN` (`0x1003C688`) and `WM_LBUTTONUP` (`0x1003C744`).
  * Each line keeps the rectangle of its underlined value at `+0x2C`, set when the line is drawn (`0x1003BDB1`), and a click is tested against it (`PtInRect`) after adding the top line times the item height (`+0x7C`).
  * The harness draws the list (`WM_MEASUREITEM`, `WM_DRAWITEM`) before clicking.
  * Each Rules Wizard dialog runs through `DoModal`, where the harness fills its controls and clicks OK. The values that use dialogs of Outlook, MAPI or Windows are in the next item.
* **Outside dialogs.** The harness stands in for each, answering with a choice the test gives, and records what it was asked:
  * People: `IExchExtCallback::GetSession` (`0x10010D75`) gives the address book, whose `IAddrBook::Address` (`0x10010E91`) is called with the caption "Rule Address", flags `1` and one well, "&From" for `0x00CB` and `0x01F7` and "T&o" for `0x00CC` and `0x012E`.
    * The well holds the current recipients.
    * A recipient given with an extra property, `PR_SMTP_ADDRESS`, kept all nine of its properties, and one given with only `PR_DISPLAY_NAME` (and the type the harness adds) kept its two.
  * Folders: `0x1001BA89` fills an `EXCHEXTCHOOSEFOLDER` of `0x44` bytes (caption "Rules Wizard", label "&Choose a folder:", flags `5`, the current folder at `+0x30`) and calls `IExchExtCallback::ChooseFolder` with it (vtable `+0x44`, `0x1001BB8B`).
    * It reads back the store at `+0x2C`, the folder at `+0x30` and the folder's name at `+0x34`.
    * Cancel (`MAPI_E_USER_CANCEL` or `E_ABORT`) changes nothing.
    * Otherwise it needs bit `0x1` of the folder's `PR_ACCESS` (`0x1001BBF7`), or shows string `0xE773`, then takes both `PR_ENTRYID`s and the name (`0x1001B685`).
  * Files: MFC's file dialog (`GetOpenFileNameA`, `0x1005C9EE`), with flags `0x8102C`.
    * For `0x012F` the filter is "Outlook templates (\*.oft)", the default extension `oft` and the starting directory TemplateDirectory, or `..\templates\outlook` when it is empty; a second dialog started in `C:\TEMPLATES` with `Reply.oft` after `C:\TEMPLATES\Reply.oft` had been chosen.
    * For `0x0136` the filter is "Wave Files (\*.wav)" and "All Files (\*.\*)", with no starting directory.
  * Forms: MAPI32 ordinal 30 is `MAPIOpenFormMgr` (`0x10048F4B`, `0x1001DCCE`).
    * For `0x00E4`, `IMAPIFormMgr::SelectForm` (vtable `+0x24`, `0x10048F87`) is given the window and the title "Rules Wizard", and the result's `PR_DISPLAY_NAME` and `PR_MESSAGE_CLASS` are kept (`0x10048FC5`).
    * Outlook 97 doesn't check that `MAPIOpenFormMgr` succeeded, so without a form manager it reads through a null pointer; Outlook always has one.
    * For `0x00DF`, the dialog asks the Inbox for the 52 names (`IMAPIFolder::GetIDsFromNames`, `0x1002188E`) and builds its Field menu (`CreatePopupMenu`, `0x100232E8`; `TrackPopupMenu`, `0x1005ED34`).
    * "Forms..." calls `IMAPIFormMgr::SelectMultipleForms` (`0x10024280`), then each form's `CalcFormPropSet` (`0x10022A6D`), and asks for the IDs of the fields' names (`0x10022AE9`).
* **Other values.** Deferred Delivery (`0x906`) failed MFC's check below 1 and above 120 ("Please enter an integer between 1 and 120."; "Please enter a positive integer." for text).
  * The custom action dialog (`0x905`, set up in `0x10015031`) opens `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Exchange\Client\Custom Actions` (`0x100150C2`), counts its values (`RegQueryInfoKeyA`) and adds each value's name to the combo box (`RegEnumValueA`, `0x10015158`), keeping its data.
  * The harness's registry is empty unless a test fills it.
  * With two values, choosing the second saved its name as Name and its data as Location, with Options and Value empty.
  * Every exception with a value opened its condition's dialog.
* **Rename** ([Rules Wizard §6](RulesWizard.md#6-renaming-a-rule-in-outlook-97)). The window's Rename button (`1007`) runs dialog `0x914` through `DoModal`; its edit box is `3401`. Names of 255 and 256 characters were accepted and 257 refused by MFC's check. An empty name was refused with its own message, and a tab in the name was kept.
* **The server's rules when the window opens** ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). The window's start-up (`0x10037D14`) notes whether any local rule could go to the server (`0x10034928`, at `0x10037F1D`), and gets the newest timestamp of the server's RuleOrganizer rules (`0x100447E9` → `0x1003618B`, which reads the date at offset 8 of each row's `PR_RULE_PROVIDER_DATA`) and the footer's (`0x1003E77D`).
  * With both sides present and the date and status equal, it keeps the server's timestamp and goes on.
  * With neither, it goes on.
  * Otherwise it runs dialog `0xEA` (`0x10034A53`, through `DoModal`):
    * `1` (Client) asks string `0xE88F` when no local rule could go to the server, then keeps the footer's timestamp and updates the server (`0x1003A9AF`);
    * `3` (Server) asks the same when the server has none, then deletes the local rules that could go to it;
    * any other answer makes the start-up return `0`, so the window isn't created.
  * Run with the saved file and the mailbox it was uploaded to, no dialog came.
    * With an empty mailbox, Cancel left the window unopened, Client uploaded the rule, and Server asked and then dropped it.
    * The same in Outlook 97 with the CD's Exchange client (`test_an_uploaded_rule_and_an_empty_server_ask_which_to_keep`). After Client, OK with nothing changed wrote no file. After Server, OK wrote a file with no rules and the footer Timestamp's Status `1`. Opening the window again in the same Outlook asked nothing either way.
* **The server's rules read back** ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The local side of the comparison is the rule's ServerRule (`0x10034928` reads the rule's `+0x60`).
  * On Server (`3`), the start-up deletes the local rules with it set (`0x10038007`–`0x100380EB`) and reads the server's rules with `0x10044240` (`0x10038104`), the converter of §3.6's Inbox Assistant item, whose action converter `0x1002984E` ran for each action.
  * Eighteen rules uploaded by the window were read back into a file with an older timestamp: seventeen came back, all with an empty template; the `0x00DC` rule didn't.
  * Run in Outlook 97 on Windows Messaging's MAPI with the CD's Exchange client (`test_rules_outlook_97_uploaded_are_read_back_when_server_is_picked`): twenty-seven rules made from the samples, each condition with "delete it", were uploaded by the window. With three more rows, copies of the `0x00CA` rule testing `PR_MESSAGE_TO_ME` `RELOP_EQ` `1` and `RELOP_NE` `1` and `PR_MESSAGE_CLASS` `RELOP_EQ` `IPM.Note.Other`, they were read back with Server into a file with one other rule. The three rules with version 2 provider data came back whole; every other came back with an empty template, "delete it" as a move to Deleted Items, After `44232.99998842592` for `44232.0`, and `0x00E4` with `Contact` and `IPM.Contact`. Both `PR_MESSAGE_TO_ME` rows gave `0x00C8`. The `0x00DC` rule and the `PR_MESSAGE_CLASS` row didn't come back, with no message, and the other local rule stayed.
  * "From" and "sent to" with a one-off address came back with six properties, in this order: `PR_DISPLAY_NAME`, `PR_RECIPIENT_TYPE` (`MAPI_TO`), `PR_SEARCH_KEY`, `PR_ADDRTYPE` holding the display name, `PR_ENTRYID` (the comment's) and `PR_DISPLAY_TYPE`. The address no address book opened came back with `PR_DISPLAY_NAME`, `PR_RECIPIENT_TYPE`, `PR_ADDRTYPE` holding the display name, and an empty `PR_ENTRYID`.
  * "From" a mail user and a distribution list, and "sent to" a mail user, picked in MAPI's Address dialog from Exchange's directory (`test_exchange_people_picked_in_the_address_book_are_uploaded_and_read_back`), were uploaded in the comment form, with the `RES_OR` only for the list in "from", and came back with the same six properties.
* **The conflict with the CD's Exchange client** (`test_picking_server_reads_the_server_s_rules_back_through_the_exchange_client`, `test_picking_client_uploads_the_local_rules_but_asks_again_until_the_file_is_saved`, `test_rules_uploaded_with_the_file_s_timestamp_don_t_conflict`). The server had `Outlook97_Forward.rwz`'s and `Outlook97_AssignToCategory.rwz`'s rules as Outlook uploaded them.
  * With the file and mailbox as the upload left them, no dialog came.
  * With the same two rules in a file with ServerRule `0`, dialog `0xEA` came.
  * Server kept both local rules and read the server's back: the forward rule, whose provider data has version `1`, with an empty template; the category rule, version `2`, with its template. The window's OK uploaded all four. Opening the window again asked nothing.
  * Client asked string `0xE88F` (Yes) and uploaded the two local rules from the start-up (`0x100382B3` → `0x1003AC66` → `0x1003AAA4`). OK with nothing changed wrote no file, and opening the window again showed dialog `0xEA` again. After Client, a change and OK, it didn't.
  * A rule with a client-only part came back whole from its version 2 provider data.
  * Rows with the same uploaded row but other restrictions gave `0x00CA` for `PR_MESSAGE_TO_ME` `RELOP_EQ` `0`, and `0x00C8` for `RELOP_EQ` `1` and for `RELOP_NE` `1`.
* **Modify** ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). The window's Modify button (`1006`) opens the same wizard on the selected rule.
  * Its start page had template 5 ("Delete a conversation") and "received", the pages ticked `0x00CD` and `0x00D2`, then `0x012D` and `0x0133`, and the name page had the rule's name.
  * Changing the words from "Budget" to "Forecast" saved only that change. Changing the event asked at once.
  * Run on `Outlook97_AssignToCategory.rwz` with other `0x0190` flags, Modify showed "received" and Finish saved `1` for `5`, `9`, `0xD` and `0xFFFFFFFF`, and showed "sent" and saved `4` for `4` and `0xC`.
  * For `0`, `2` and `8` the result depends on leftover memory.
    * The start page keeps its choice in a field of the wizard object, which lives on the stack, and nothing initialises it.
    * Its dialog setup (`0x1002A76B`) sets it to `0` ("received") when the flags have `0x1`, otherwise to `1` ("sent") when they have `0x4`, and otherwise leaves it.
    * The radio exchange (`0x1002A734`, MFC's `DDX_Radio` at `0x10064A18` on control `0x44F`) ticks the button whose index matches, so a value other than `0` or `1` ticks neither.
    * On Next and Finish (`PSN_KILLACTIVE`, `PSN_WIZNEXT`, `PSN_WIZFINISH`), `0x1002A6BF` reads the buttons back and sets the event to `1`, `4`, or `0` for neither, when that differs from the rule's (vtable `+0x44` reads it, `+0x50` sets it).
    * Run in Outlook 97 on `Outlook97_AssignToCategory.rwz` with flags `0` and with flags `8`, the field held what earlier code had left on the stack, and neither button was ticked. On Windows, the system's own code runs on that stack too, so this says nothing about what Windows leaves there.
      * The conditions page offered nothing.
      * Next and Finish asked "Changing the event type will remove all conditions, actions and exceptions…". After Yes, the description showed "after arrival", and Finish showed string `0xE001` (a value isn't set).
      * With `0`, `1` and `7` written into the field just before `DDX_Radio` read it, "received", "sent" and neither were ticked. With "received" or "sent", Finish asked whether the rule applies to every message, showed the client-only message, and saved `1` or `4`.
    * In another the leftover value was `0`: "received" was ticked, 22 conditions were offered, and Finish saved `1`.
    * That check is `0x100341EA` (rule vtable `+0x3C`, called from `0x1003D94D`): it returns `1` when an element with a parameter has an empty value text.
  * Run on `Outlook97_SubjectContains.rwz` with ItemTypes `0`, `2`, `3`, `4`, `0xFFFFFFFE` and `0xFFFFFFFF`, Modify saved `1`.
* **Event and item type texts** ([`0x0190`](Elements/0x0190.md#in-the-rules-wizard), [`0x0064`](Elements/0x0064.md#in-the-rules-wizard)). The event's value text (`0x1001A1DF`) tests bits `0x1`, `0x4` and `0x8` of the flags and adds strings 10100, 10102 and 10103, with string `0xE715` (" or ") between them.
  * The window's description of `Outlook97_AssignToCategory.rwz`, drawn with `WM_DRAWITEM`, showed each combination of `1`, `4`, `5`, `8`, `0xD` and `0xFFFFFFFF`, and the placeholder (string 4400) for `0` and `2`.
  * The item type's value text (`0x1002B444`) adds string 10000 ("message") only for bit `0x1` (`0x1002B495`).
  * With every `LoadStringA` logged through loading, the window, a new rule drawn on each page, and Modify with ItemTypes `0`, `1`, `2`, `4` and `0xFFFFFFFF`, strings 3100, 4100 and 5100 (`0x0064`'s text, placeholder and prompt) were never loaded; string 10000 was loaded only by Finish's check (`0x10034231`, through `0x10012AC4`).
  * The descriptions were the same for every ItemTypes.
* **The window's other buttons** ([Rules Wizard §8](RulesWizard.md#8-the-rest-of-the-window-in-outlook-97)). Copy (`1005`), Delete (`1008`, asking with `MessageBoxA` and deleting on `IDYES`), Move Up (`1009`) and Move Down (`1010`) were run on three rules made in the window, and the file saved by OK was read.
  * Options (`1011`) ran dialog `0x912` with its radio buttons and check box set; after it, OK in the window saved nothing, and the application's save wrote ServerUpdateMode, PromptToConvertInboxAssistantRules and ServerRulesOutOfDate `1`.
* **Rules in Error** ([Running §5](Running.md#5-errors)). `IExchExt::Install` for the main window creates it hidden (`0x10005EB7`: dialog `0x916` as a child of the desktop, then `ShowWindow` with `SW_HIDE`).
  * Running `Outlook97_MoveToFolder.rwz` with no such folder in the store showed it (`ShowWindow` from `0x100187FB`), added an item with the rule's name and "Cannot move to the 'Personal Folders' folder." (`LVM_INSERTITEMA`, `LVM_SETITEMTEXTA`), and left the rule with Enabled `0` and RunError `1`.
  * Every failure goes through `0x1003E516` with the rule's name and the text. Its callers: `0x100127B0` (a client rule's action as mail arrives), `0x100170ED` (a deferred error message; the text is string `error + 0x84CF`), `0x100174A1` (a deferred action that failed on the client, "Server-Requested Client Action") and `0x10011D07`. It takes the window from the global `0x10084E4C`, calls its method `+0xD8` (`0x100186A5`, vtable `0x10070DA8`), then `ShowWindow`, `BringWindowToTop`, `SetActiveWindow` and `SetFocus` on control 3801.
  * `0x100186A5` sends `LVM_INSERTITEMA` with `iItem` `0` (`0x100186F2`, `0x10018700`), then `LVM_SETITEMA` on item 0, sub-item 1, with the text. The list (dialog 2326, control 3801, style `0x50810405`: `LVS_REPORT`, `LVS_SINGLESEL`, `LVS_OWNERDRAWFIXED`) doesn't sort, so each row goes in at the top. New Messages of Interest's row adder (`0x10032041`) also inserts at `0`.
  * Run (corpus cases `R4F_Errors_ClientThenServer`, `R4F_Errors_DamThenClient`): three client rules listed Zulu, Alpha, Mike failed on one message and gave rows Mike, Alpha, Zulu; a failing server move then added its row above them. A failed deferred action's row at start-up stayed below three later client failures.
* **Create Rule** ([Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)). In context 7 (`EECONTEXT_READNOTEMESSAGE`), `IExchExtCommands::InstallCommands` (`0x10001AFD`) asks `IExchExtCallback::GetMenuPos` for command `0x86`, appends string `0xE739` ("Create &Rule...") to that menu and sets the command object's `+8`.
  * With `+8` set, `DoCommand` (`0x1000C1C6`) gets the item with `IExchExtCallback::GetObject` and opens the wizard (`0x1003F066`) on a rule built from it: `0x10049A8E` runs once per definition and switches on its ID.
    * "From" asks the item for `PR_SENDER_ADDRTYPE`, `PR_SENDER_NAME`, `PR_SENDER_EMAIL_ADDRESS`, `PR_SENDER_ENTRYID` and `PR_SENDER_SEARCH_KEY` (`0x1004A133`, list at `0x100743A0`) and passes them to `IAddrBook::PrepareRecips`;
    * "sent to" takes `IExchExtCallback::GetRecipients`;
    * the word conditions take `PR_SUBJECT`;
    * categories take the `Keywords` named property, joined with `"; "`.
  * In the harness the test supplies the item and an address-book entry for the sender.
* **The client extension** ([Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard)). `ExchEntryPoint2` (`0x10004241`) jumps to `ExchEntryPoint` (`0x1000B4E3`).
  * `IExchExt::Install` (`0x1000B6F7`) calls `IExchExtCallback::GetVersion` with flag `1` and declines (returns `S_FALSE`) unless the high word is `0x000D` (`0x1000B746`).
  * It then switches on the context (tables `0x1000BAA0` and `0x1000BA90`): `1` goes to `0x1000B8B3`, `2` to `0x1000B9F0`, `6`–`11` to `0x1000BA1E` (`S_OK`), and `3`–`5` and `12` and up to `0x1000FAA0` (`S_FALSE`).
  * Running each context gave the same.
  * Session: `IMAPISession::GetMsgStoresTable`, `FindRow` with `PR_DEFAULT_STORE` true, `SetColumns` with `PR_ENTRYID`, `QueryRows` 1, `OpenMsgStore` with `MDB_WRITE`, then `IMsgStore::Advise` for the whole store with `fnevNewMail` (`0x1000B9E7`), the sink (vtable `0x10073638`) wrapped by `HrThisThreadAdviseSink`.
    * The sink's `OnNotify` (`0x1001A44F`) tests bit `0x1` of the application's `+0xF4` (`0x10001C98`), then, for each notification of type `fnevNewMail`, opens the entry ID with flags `0x18` and calls `0x10011FF6` with mode `0` (`0x1001A4C9`).
    * Running it with a new-mail notification whose parent was another folder ran the rules all the same; with only rules for sent messages nothing ran.
    * Run with the CD's Exchange client (`test_new_mail_runs_the_rules_wherever_it_is`): mail a server rule moved to a folder under the Inbox came with EMSMDB32's new-mail notification for that folder, and the category rule ran on it. With only a rule for sent messages, Outlook didn't open the new message. A rule for received messages left a message sent from Outlook's form alone (`test_a_rule_for_received_mail_leaves_a_sent_message_alone`). The client-only warning came in a profile with only Personal Folders and Internet Mail too (`test_the_client_only_warning_without_an_exchange_mailbox`).
  * Interfaces: `IExchExtCommands` (vtable `0x10073600`, object `+0x30`), `IExchExtSessionEvents` (`0x100735C0`, `+0x70`) and `IExchExtMessageEvents` (`0x100735D0`, `+0x60`). `QueryInterface` gave no `IExchExtUserEvents`, `IExchExtPropertySheets` or `IExchExtAdvancedCriteria` in any context.
  * `InstallCommands` (`0x10001AFD`) keeps the base command ID at `+0x14` and the next at `+0x18`, and adds 2 to the base.
    * Context 2 appends string `0xE71D` at `0x1000C644`, context 7 string `0xE739` at `0x10001BA4`, both to the menu `GetMenuPos` gives for command `0x86`.
    * `InitMenu` (`0x10014513`) and `ResetToolbar` (`0x10001BC7`) do nothing.
    * `QueryHelpText` (`0x1001455D`) gives string `0xE71E` for `EECQHT_STATUS` and `0xE71F` for `EECQHT_TOOLTIP`.
    * `Help` (`0x10014516`) shows string `0xE721` through `0x1003E68D`.
    * `QueryButtonInfo` (`0x1001463A`) compares the button index with `+0x1C`, which `InstallCommands` never sets: for index `0` it fills bitmap `+0x20` (`0x90`), the command, `TBSTATE_ENABLED` and string `0xE720`, whatever the toolbar.
  * `OnDelivery` (`0x1001A3CC`), `OnRead`, `OnReadComplete`, `OnWrite`, `OnCheckNames` and `OnCheckNamesComplete` return `S_FALSE` at once.
    * `OnSubmit` (`0x10001BEF`) frees any job at `+4`, then, when bit `0x4` of `+0xF4` is set, builds one with mode `2` from `GetObject`'s store and message (`0x1000C6E8`).
    * `OnWriteComplete` (`0x10001BD4`) runs the job (`0x1000C671`) and frees it.
    * `OnSubmitComplete` (`0x10001CAF`) does nothing.
    * Running the events in their order in contexts 2, 6 and 7 ran the rules for sent messages at `OnWriteComplete`.
* **Custom actions** ([0x013F](Elements/0x013F.md#the-custom-action-interface)). Both paths load the action through `0x10015A06`: Location must start with `4.0;` (`0x10084340`), then comes the path, then after a `;` the export's number (`atoi`, `1` without it).
  * The `;` is found with `strchr` and overwritten with a NUL in place (`0x10015AA2`), which is bug 9.
  * Then `LoadLibraryA`, `GetProcAddress` by that number, a call to it, `QueryInterface` for `{00020E11-0000-0000-C000-000000000046}` (`0x100709D0`), and the object's method `+0x0C` with Outlook's object (vtable `0x100709E0`, `QueryInterface` for `IUnknown` and `{00020E10-0000-0000-C000-000000000046}`, `0x100709C0`) and mode `1` or `2` (`0x10015B65`–`0x10015B7B`).
  * Change is the parameter's method `+0x38` (`0x10015CBA`): it fills two 256-byte buffers from Options (`+0x10`) and Value (`+0x14`), calls method `+0x14`, and copies them back.
  * Running is method `0x10015C32`: it gets the message's entry ID (message wrapper `+0xD0`) and calls method `+0x1C` with Outlook's object, Options and the entry ID.
  * `0x10015BF6` ends both: method `+0x10`, `Release` on both objects, `FreeLibrary`.
  * Microsoft's AdContac sample (`AdContac.exe` from `download.microsoft.com/download/exch55/sample/5.5/W9X2K/EN-US/`, 164,856 bytes, SHA-256 `c8b1f03c25e0b8878d5eb0e8cba6f8349430fce34d2e6498e767c9c010108683`, Authenticode-signed by Microsoft; a WinZip archive, whose `AdContac.dll` has SHA-256 `d35abd770813e6671f8fd7fde0a43f5f3df8d1c61490e233f1305da2aca49dd0` and was run in Outlook 97 below) gives the names:
    * its `AdContac.h` declares `CExchRuleExt : public IExchangeRuleExt` with `Install(LPEXCHANGERULEEXTCALLBACK, ULONG context)` ("ERCONTEXT_INFO or ERCONTEXT_EXEC"), `QueryRelease()`, `GetCommand(percb, pszCommand, cchCommand, pszDisplayName, cchDisplayName)`, `QueryCommandDisplayName(percb, pszCommand, pszDisplayName, cchDisplayName)` and `Command(percb, pszCommand, cb, peid)`, includes `exchcli.h` ("available in the EDK"), and calls `percb->GetSession` and `percb->GetWindow`;
    * `AdContac.def` exports `ExchEntryPoint @1`.
  * In its compiled `AdContac.dll` the two IIDs sit together (`{00020E10…}` at `0x10025550`, `{00020E11…}` at `0x10025560`); `QueryInterface` (`0x10001550`) compares against `{00020E11…}` only (`0x1000157A`), and the vtable at `0x10025758` holds `Install` (`0x100015F0`, returns `S_OK`), `QueryRelease` (`0x10001600`), `GetCommand` (`0x10001680`, which uses "Unable to obtain session!"), `QueryCommandDisplayName` (`0x10001850`, "Add Sender to %s") and `Command` (`0x100018F0`, "Invalid Parameter passed to Command") at `+0x0C`–`+0x1C`, the slots and arguments Outlook 97 uses.
  * The sample doesn't give the values of `ERCONTEXT_INFO` and `ERCONTEXT_EXEC`.
  * Outlook's object's `GetVersion` (`0x10015492`) answers flags `1` with `0x000D0000` and flags `2` and `4` from `GetVersionExA`; `GetWindow` (`0x1001552A`) gives its `+0xC`; `GetSession` (`0x1001553C`) its `+0x8`, with `AddRef`.
  * Run with a stand-in DLL registered as `4.0;C:\EXCHANGE\RULEACT.DLL;3`:
    * Change saved Options and Value from the action and Location with the NUL;
    * running that rule asked for export `1`;
    * running the rule with `;3` restored called Run with Options `/copies=2` and the 12-byte entry ID `MESSAGE-0001`.
  * A failing Run, and a missing export, left the rule on with RunError `0` and no message.
  * Run in Outlook 97 with AdContac, on `Outlook97_PerformCustomAction.rwz` with its action replaced by AdContac's:
    * with Location `4.0;`*path*`;2`, arriving mail made Outlook call `GetProcAddress` on AdContac for ordinal `2`, which it doesn't export, and nothing was shown;
    * with Location `4.0;`*path*, NUL, `2`, it asked for ordinal `1`, and AdContac's `Command` ran.
* **The converter's flag.** The restriction converter (`0x100278BC`) has a last argument that is `1` when converting the Inbox Assistant's rules and `0` when reading back RuleOrganizer rules.
  * For `PR_MESSAGE_TO_ME`, `1` makes `0x00C8` at once (`0x10027AAD`), and `0` goes to a branch that reads the value (`0x100281A8`).
  * A flag test may be on `PR_FLAG_STATUS` or on the named flag status `0x8531` as a `PT_LONG` (`0x10027DB2`–`0x10027DCF`); any other property sets the converter's result to `3`.
  * Read back, message-class tests on their own were dropped with their rules whether `RES_PROPERTY` or `RES_CONTENT`;
    * `0x00E4`'s server form, `RES_OR` of the class and `__FormName=`*name*, came back as `0x00E4`;
    * `0x00E1`'s server form, `RES_PROPERTY` `RELOP_GT` on `PR_MESSAGE_DELIVERY_TIME` at the end of the chosen day, came back with After `35504.99998842592`.
* **Category conditions.** `Outlook97_AssignedToCategory.rwz` with its category replaced was run on messages with various `Keywords`: `Work;Home` matched `Work` and `Home` together but neither alone, `A;B;C` matched `D`, `C`, `b`, `A`, and ` Home`, `Home `, `A;;B` and `A; B ;C` behaved as their trimmed names.
* **Flag conditions** ([0x00D0](Elements/0x00D0.md#running)). `Outlook97_Flagged.rwz`, whose flag is `Do not Forward`, was run on messages with `PR_FLAG_STATUS` and the named property `PidLidFlagRequest` set: status `2` with `Do not Forward` or `DO NOT FORWARD` matched; status `2` with `Forward`, `Do not Forward please` or no text, and status `1`, `3` or none with `Do not Forward`, didn't.
* **Dialogs no code opens.** No instruction in `RULESWIZ.DLL` has `0x917`, the "Run Rules Now" template, as an operand; the only other place it appears is the resource directory. "Rules in Error" (`0x916`) is pushed at `0x10005DD9` and `0x10005EC9`.
* **From Outlook itself** ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
  * Outlook 97's own start-up (`OUTLOOK.EXE`, `OUTLLIB.DLL` and `MSO97.DLL`) was run with `RULESWIZ.DLL` in its Addins folder and the profile `Outlook`, and worked only with keystrokes: Escape for the Office Assistant's welcome, Tools then Rules Wizard, New, the type "Build as I go", Next twice, "delete it" ticked with Space, Next twice, Finish (Enter) and OK (Enter).
    * Outlook asked "This rule will be applied to every message you receive. Is this correct?", then deleted `C:\WINDOWS\Outlook.RWZ` and created it again (`CREATE_NEW`) with one 158-byte write: one rule named `delete it`, template `Build as I go`, with `0x0190` (flags `1`), `0x0064` (ItemTypes `1`) and `0x012D`. `RULESWIZ.DLL` loaded the file with no message and saved the same bytes. The Inbox was active again afterwards.
    * A message then delivered to the Inbox of the Personal Folders store, with the store's `fnevObjectCreated` and `fnevNewMail` heard when Outlook next pumped its messages, was moved to Deleted Items by the rule: `RULESWIZ.DLL` called `IMAPIFolder::CopyMessages` (`MESSAGE_MOVE`) on the Inbox, then `IMAPIFolder::DeleteMessages` on the Inbox with the same entry ID, which no longer named a message there.
  * A second run made "move it to the specified folder" the same way, after a folder `Projects` had been added to the store: ticked with Space, then Tab and Enter on the rule description opened Outlook's own folder dialog, titled "Rules Wizard".
    * Its folder tree, focused, listed Personal Folders and its ten folders with the Inbox selected; typing "P" selected Projects and Enter chose it. The saved rule was named `Projects`.
    * A message delivered to the Inbox was then copied to Projects, with the sender filled in from the session's identity, and deleted from the Inbox.
  * A third run pressed New... (Alt+N) in the chooser instead: Outlook's Create New Folder dialog opened, the name `Budget` was typed and Enter made a mail folder (`IPF.Note`) under the Inbox. Outlook asked "Add shortcut to Outlook Bar?" (Enter was No), the chooser came back with Budget selected, and Enter chose it.
    * Outlook selects the new folder on a timer: after the question, `0x6E17AC42` keeps the folder's entry ID and sets a 250 ms timer (`SetTimer`, ID `0x185`, `0x6E0F11F1`).
  * A fourth run chose "When I send a message" (Alt+S) after the type, and Outlook asked "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". "Move a copy to the specified folder" (`0x0139`), the first action offered, was ticked and Projects chosen, and Outlook asked "This rule will be applied to every message you send. Is this correct?".
    * Ctrl+N then opened Outlook's message form, "Untitled - Message". "Kim" was typed in To, `Hello` as the subject and `Hi there` as the body, and Alt+S sent it. Outlook resolved the name with `IAddrBook::ResolveName` (`MAPI_DIALOG`) to the address book's Kim Ellis. It set the recipients (`ModifyRecipients`) and the message's properties, with the body as `PR_RTF_COMPRESSED`.
    * `RULESWIZ.DLL` then saved the message (`SaveChanges(KEEP_OPEN_READWRITE)`) and made the copy in Projects: `CreateMessage`, `CopyTo`, its seven properties with the sender from the session's identity, and `SaveChanges`. Outlook called `SubmitMessage` last. The copy had the message's subject, recipient and body.
  * A fifth run delivered a message from an SMTP sender, with one-off entry IDs for the sender and the recipient, opened it from the Inbox with Home and Enter, and chose Tools, then Create Rule (Alt, T, C).
    * The read note showed the sender as `Kim Ellis [kim@example.com]`, the To line from `PR_DISPLAY_TO`, and the body. For the body, Outlook asked for `PR_RTF_COMPRESSED` and `PR_RTF_IN_SYNC`, not `PR_BODY`, in the note's one `GetProps` (`0x6E0F6F25`). It copied the compressed RTF into a stream on an HGlobal of its own (`0x6E104D58`) and read it through `WrapCompressedRTFStream` (`0x6E0F8AE1`) into the body control with `EM_STREAMIN` (`SF_RTF`).
    * Outlook called `IExchExtCommands::InstallCommands` for the read note only when Tools was opened (return address `0x6E114C1C`), not when it installed the extension. The extension appended "Create &Rule..." (`AppendMenuA`, command `21999`) to the window's menu, but the Tools menu shown is Office's command bar, whose item is the ECF's "&Create Rule...". Choosing it called `DoCommand` with `21999` (return address `0x6E1E0190`).
    * The conditions page listed "from", "sent to", "with specific words in the subject" and "in the subject or body" first, then the usual list, which has each of them again. With `PR_IMPORTANCE` `2` and `PR_SENSITIVITY` `2` on the message, "marked as importance" and "marked as sensitivity" were also listed first; without them, they were not.
    * Ticking "from" (Home, Space) and "delete it" (Alt+N, Down twice, Space), then Alt+N twice and Enter, saved a rule named `Kim Ellis` with an empty template name, `0x00CB` holding the sender's one-off entry ID, and `0x012D`. Outlook asked nothing. `RULESWIZ.DLL` loaded the file with no message, saved the same bytes, and described the rule as "from Kim Ellis", "delete it".
  * A sixth run (`test_create_rule_on_a_flagged_message_with_categories`) delivered a message with `PR_FLAG_STATUS` `2`, `PidLidFlagRequest` "Follow up" and the categories (`Keywords`) "Work" and "Home", and no recipients.
    * The conditions page listed "from", the two subject conditions, "flagged for action" and "assigned to category" first.
    * Ticking the last two and "delete it" saved a rule named `Follow up` with an empty template name, the flag text "Follow up" and the categories `Work; Home`, after the client-only warning.
    * Run again with the CD's Exchange client, the message delivered by the server (`test_create_rule_on_a_flagged_message_with_categories_delivered_by_exchange`): the same first conditions and the same saved rule.
  * A seventh run (`test_create_rule_in_outlook_on_a_message_in_the_personal_folders_file`) used Windows Messaging's own MAPI from the Outlook 97 CD: `MAPI32.DLL`, the Personal Folders store `MSPST32.DLL` and the spooler `MAPISP32.EXE`. The profile was made with `IProfAdmin` and `IMsgServiceAdmin`.
    * Outlook logged on with `MAPI_LOGON_UI | MAPI_ALLOW_OTHERS | MAPI_EXTENDED | MAPI_USE_DEFAULT | MAPI_FORCE_DOWNLOAD` and no profile name, and MAPI started the spooler.
    * A message written to the Inbox by another client, as in the fifth run, gave the same read note, the same first conditions and the same saved rule.
  * An eighth run (`test_a_rule_moves_internet_mail_to_a_folder_made_in_the_chooser`) added Internet Mail (`MINET32.DLL` from the same CD, service `IMAIL`) to that profile, with a POP3 and SMTP server on the machine's network.
    * The spooler collected mail when Outlook logged on and then every 15 minutes, with `USER`, `PASS`, `STAT`, `LIST`, `RETR`, `NOOP`, `DELE` and `QUIT`.
    * A message arrived in the Inbox with the class `IPM.Note.RFC822`, and the rules ran on it. "delete it" moved it to Deleted Items. "move it to the specified folder" with Projects, made with New... in the chooser as in the third run, moved it to Projects under the Inbox.
  * A ninth run (`test_a_sent_mail_rule_copies_a_message_sent_by_internet_mail`) made the fourth run's rule and sent a message to `kim@example.com`.
    * Outlook asked the same two questions, then gave the client-only warning. The spooler sent the message by SMTP (`HELO`, `MAIL FROM`, `RCPT TO`, `DATA`, `QUIT`) with the profile's name and address in `From`. The copy was in Projects and the message in Sent Items.
  * Further runs on the same profile (`test_realmapi.py`) loaded each action's Outlook 97 sample and ran it on mail collected by Internet Mail.
    * "reply using" (`0x012F`) went through Outlook's own object model. `CoCreateInstance` of `Outlook.Application` started a second `OUTLOOK.EXE` with `-Embedding`. That found the running Outlook, handed it its command line with `WM_COPYDATA` and exited. The running Outlook then registered its 14 class objects, and `RULESWIZ.DLL` got its object model. The template was one Outlook saved itself (`SaveAs` with `olTemplate`).
    * "play" (`0x0136`) checked the file with `OpenFile(OF_EXIST)` and played it with `PlaySoundA` and `SND_FILENAME` (`0x20000`), beside Outlook's own new-mail sound. A missing file played nothing.
  * The conditions (`test_a_condition_tests_mail_collected_by_internet_mail`): each condition's Outlook 97 sample, with "delete it" (`0x012D`) added, ran on several messages collected together by Internet Mail. The messages that matched went to Deleted Items.
    * The subject and body words, the attachment, the size and the sender and recipient address words matched as each page says. "Pat Doe" is the profile's Internet Mail identity.
    * Internet Mail set none of `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME` and `PR_MESSAGE_RECIP_ME`, so the recipient rows decided `0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`. A message with the user in both To and Cc matched `0x00E2`.
    * Every message had `PR_IMPORTANCE` `1` and `PR_SENSITIVITY` `0`, and none had `Keywords`, whatever its `Importance`, `X-Priority`, `Sensitivity` or `Keywords` header said. `MINET32.DLL` has none of those header names in it. So `0x00D2`, `0x00D3` and `0x00D7` matched nothing it collected.
    * Importance, sensitivity and categories were run on sent mail instead (`test_a_send_rule_tests_what_outlook_s_form_marks`). Each sample was made a rule for sent mail, with "notify me when it is read" (`0x013A`). The message was marked on the form's Options tab: Importance High, Sensitivity Personal, or the category "category". A marked message matched and went with `Return-Receipt-To`; an unmarked one didn't. Internet Mail wrote no header for any of them.
  * Run on mail delivered by the CD's Exchange client (`test_a_condition_tests_mail_delivered_by_exchange`): "flagged for action", "which is an Out of Office message", "assigned to category", "marked as importance", "marked as sensitivity", "from" and "sent to", with "delete it" added, matched as each element's page says.
  * The exceptions (`test_an_exception_tests_mail_collected_by_internet_mail`): the same samples and mail, with each condition made its exception (its ID plus `0x12C`, the same parameter). "delete it" then deleted exactly the messages the condition had kept.
  * The date span (`test_a_date_span_tests_when_internet_mail_collected_the_message`): `0x00E1` with "delete it", on mail collected on 1 January 1996 soon after midnight. After 31 December, before 2 January, or both, matched. After 1 January, or before 1 January, didn't.
    * With the machine's time zone five hours behind UTC (`Bias` `300`), the message came on 31 December, local time. After 30 December and before 1 January matched; after 31 December didn't.
  * Several rules (`test_several_rules_run_in_order_and_delete_ends_the_run`): five rules on one arriving message: assign "category", a rule with Enabled `0` that deletes, assign "other", delete, then flag. The rule with Enabled `0` was skipped. The message went to Deleted Items with both categories, and had no `PR_FLAG_STATUS`: the rule after the delete didn't run.
  * The rules for sent mail (`test_a_send_rule_acts_on_a_message_sent_by_internet_mail`). The samples of `0x0131`, `0x013A`, `0x013B`, `0x013C` and `0x013E` are rules for sent mail (`0x0190`'s flags are `4`), so a message was sent from Outlook's form:
    * `0x0131` ("Forward", 20 days) flagged the copy in Sent Items, due 20 days on. The flag went no further: the SMTP message had nothing of it.
    * `0x013C` added `'Display' <display@gmail.com>` as a Cc recipient. That address asks for rich text (`PR_SEND_RICH_INFO`), so Internet Mail sent it a message of its own, `multipart/mixed` with an `application/ms-tnef` part. Both messages had the `Cc` line.
    * `0x013A` and `0x013B` each set their property. Internet Mail wrote either one as `Return-Receipt-To` with the sender's address.
    * `0x013E` (1 minute) set `PR_DEFERRED_DELIVERY_TIME` a minute on, but Internet Mail sent the message at once.
  * The same, sent through the CD's Exchange client (`test_a_send_rule_acts_on_a_message_sent_through_exchange` in `tests/test_exchange.py`). Each rule ran before Outlook submitted the message (one `RopSubmitMessage`, with `PidTagSentMailSvrEID` naming Sent Items), so the submitted message had what it set:
    * `0x0131`: `PR_FLAG_STATUS` `2`, the flag text and `PR_REPLY_TIME` 20 days on.
    * `0x013C`: `'Display'` <display@gmail.com> as a recipient with `PR_RECIPIENT_TYPE` `MAPI_CC`, and `PR_DISPLAY_CC`.
    * `0x013A` and `0x013B`: `PR_READ_RECEIPT_REQUESTED` and `PR_ORIGINATOR_DELIVERY_REPORT_REQUESTED`.
    * `0x013E`: `PR_DEFERRED_DELIVERY_TIME` a minute on, and no `PidTagDeferredSendTime`, `PidTagDeferredSendNumber` or `PidTagDeferredSendUnits`.
  * A failing action (`test_a_failing_action_puts_the_rule_in_rules_in_error_and_turns_it_off`): the `0x012C` sample, whose folder is the top of another Personal Folders file, on mail collected by Internet Mail.
    * The message stayed in the Inbox. The Rules in Error window, hidden until then, was shown with one row: the rule's name, "Personal Folders", and "Cannot move to the 'Personal Folders' folder.".
    * Close emptied its list and hid it. A second message didn't run the rule: no row, and the window stayed hidden.
    * The Rules Wizard window then emptied the folder, and its OK gave "A value in the Rule Description box has not been set.".
    * After Escape and File, Exit, `OUTLOOK.RWZ` still had Enabled `1` and RunError `0` for the rule.
  * The rules' profile section (`f86ed290-3a4a-11cf-b57e-524153480001`):
    * the loader (`0x10001D13`) opens it without `MAPI_MODIFY` (`0x10001DB6`);
    * on `MAPI_E_NOT_FOUND` it goes to `0x10008A5E`, marks the rules loaded and reads no file;
    * saving makes the section with `MAPI_MODIFY`, in the handler at `0x1000CC9F`, reached from the save (`0x1003E07C`) and the first upload (`0x10016BBF`);
    * run on a profile with no section, a "delete it" rule in the file didn't run and the file was never opened; with the section, it ran.
  * The address book (`test_from_people_picked_in_mapi_s_address_book_runs_on_arriving_mail`), with the Outlook Address Book (`CONTAB32.DLL`, service `CONTAB`) added to the profile:
    * `IAddrBook::Address` loaded `WMSUI32.DLL` (`ScInitMapidlg@4`) and `RICHED32.DLL`. The dialog's name box and its well are rich edit controls; the list of names is `WMSUI32.DLL`'s own `WMSUIVLB` class, and the "Show Names from the:" combo box is owner-drawn without strings. It listed two address lists.
    * The value was reached by clicking it. With no line selected, the description's `WM_SETFOCUS` sends `WM_NEXTDLGCTL` on, so Tab doesn't stop there.
    * The Outlook Address Book opened a contact's entry only when the contact had `PidLidAddressBookProviderEmailList` and `PidLidAddressBookProviderArrayType` set, as Outlook sets them; without them, opening it failed.
    * "Bob" typed, From -> and OK put the recipient in the well as an OLE object (`IRichEditOle::InsertObject`). The saved `0x00CB` held one recipient with eight properties (block size `0xFE`), with the Outlook Address Book's entry ID (63 bytes, provider UID `fe42aa0a18c71a10e8850b651c240000`). "delete it" then deleted mail from that address and left mail from another.
  * The form chooser (`test_uses_the_form_picked_in_mapi_s_form_chooser_needs_the_same_class`):
    * `IMAPIFormMgr::SelectForm` (`0x10048F87`) makes MAPI load the forms registry provider named in `Exchange\Forms Registry\Provider`, `emsuix32.dll`. Setup always writes that value and installs `EMSUIX32.DLL`, the NT copy on NT (`OUTLOOK.STF` lines 3104, 3107 and 3111).
    * Setup's Typical install registers Outlook's forms with its `RegisterForm` action (`off97_bb.dll`, lines 3014–3016 and 3019): `MAPIInitialize`, `MAPIOpenLocalFormContainer`, then `IMAPIFormContainer::InstallForm` with `MAPIFORM_INSTALL_OVERWRITEONCONFLICT` (`0x10`) for each `.cfg` in Outlook's Forms folder. The harness did the same, and the provider wrote `C:\WINDOWS\FORMS\FRMCACHE.DAT`.
    * The chooser is the provider's dialog 604 ("New Form"), retitled "Rules Wizard". With only the local registry, it hid its library combo box and showed "Application Forms" in its place. Its list (`WMSUIVLB`) held eight forms. Down three times and Enter picked Message, and the rule was saved as `07 "Message"`, `08 "IPM.Note"`.
  * The chooser for several forms (`test_form_fields_come_from_mapi_s_select_forms_dialog`):
    * a Vacation Request form was installed from its `.cfg` as Setup installs forms. Its field is `Property1=Days` under `[Properties]`, with `[Property.Days]` giving `Type`, `NmidPropset`, `NmidString`, `DisplayName` and `SpecialType`;
    * `IMAPIFormMgr::SelectMultipleForms` (`0x10024280`) showed the provider's dialog "Select Forms": the library combo box (6091) on Inbox, the forms list (`WMSUIVLB`, 6084), "&Add ->" (6080), "<- &Remove" (6093), "Selected &Forms:" (6095), "&Show categories" (6096), the description (6081) and contact (6082), Close (1) and Help (1001);
    * Down twice chose Application Forms, which listed hidden forms such as Accept Meeting Response and Task Request. Add and Close returned Vacation Request;
    * the Field menu then held "Document fields", a separator, "Vacation Request" (Days) and "Forms...". "Days is at least 5" was saved as a named `PT_LONG` with NumberMatch `3` and NumberValue2 `5`, beside `"Vacation Request"` and `"IPM.Note.Vacation"`.
  * Microsoft's AdContac custom action (`test_microsoft_s_add_sender_to_contacts_custom_action_ends_outlook_97`), with the Outlook Address Book in the profile and the sample's `.reg` imported with its path changed to the system directory:
    * the sample's `AdContac.cpp` lists the Outlook Address Book's hierarchy, keeping each folder's entry ID from column `PROP_TAG(PT_BINARY, 0x6610)` and its store's `PR_STORE_ENTRYID`;
    * its `CreateContact1` calls `CreateDispatch("Outlook.Application")`, `GetNamespace("MAPI")`, `CreateItem(2)`, sets FullName, Email1Address and Email1AddressType, calls Save, then `GetFolderFromID` with both entry IDs in hex and `Move`, with no `try`;
    * its wrappers are generated from Outlook 98's type library (`msoutl85.h`). The DISPIDs it uses are Outlook 97's too (`MSOUTL8.OLB`): CreateItem `0x10A`, GetNamespace `0x110`, GetFolderFromID `0x2108`, Move `0xF034`, Close `0xF023`, Save `0xF048`, FullName `0x3001`, Email1Address `0x8083`, Email1AddressType `0x8082`;
    * run, the contact was saved in Contacts and `GetFolderFromID` got the Contacts folder's own PST entry ID. Move then threw MFC's `COleDispatchException` with `0x80020009`, "Can't move the items." and "OutlLib.dll";
    * in `OUTLLIB.DLL`, Move (`0x6E224723`) calls `0x6E224505` with `1`. That calls the item's method `+0x140` (`0x6E22663F`) with the folder's entry ID and `3` (`0x6E224636`). It reads the message's `PR_ENTRYID` (`0x6E226793`) and asks method `+0x10` of another object about it and the destination (`0x6E2267CA`). A non-zero answer, with bit `2` clear in method `+0x28`'s flags, goes to the end with no new item (`0x6E2267F7`);
    * with no new item, `0x6E224505` raises `DISP_E_EXCEPTION` with string `0x180026` (`0x6E224682`–`0x6E224694`);
    * with that answer forced to zero, Outlook took the moving path (`0x6E2268A5`) and then failed with "The item has been moved or deleted.", so it is the check that stops the move;
    * the exception went up through Outlook unhandled: the C++ run-time's "abnormal program termination" and `ExitProcess(3)`.
  * The New Item Alert's Open (`test_the_alert_s_open_shows_the_message_in_outlook_s_own_window`): the list view had the columns From (130) and Subject (216) and one selected row. Open called `WMSUI32.DLL`'s ordinal 15, which looked the message's class up in the forms registry and asked for the class object `{0006F020-0000-0000-C000-000000000046}`. COM started `OUTLOOK.EXE -Embedding`, which handed over to the running Outlook as above. Outlook registered that class too, and showed the message in its own window, "Hello - Message", with "Kim Ellis [kim@example.com]", "Pat Doe", "Hello" and the body.
* **Next** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)). The conditions, actions and exceptions pages share a notify handler (`0x10037278`).
  * For `PSN_WIZNEXT` and `PSN_WIZFINISH` it walks the rule's elements.
  * For each element with a parameter (`0x1004A52F`) whose value text is empty, it ranks the element's letter (`0x1004A52B`) with `0x10037591`: `C` is `1`, `A` is `2`, `X` is `3`, and others are `0`.
  * If that rank isn't greater than the rank of the page's own letter (`+0x1A4`), it shows string `0xE001` and answers `-1`.
  * For `PSN_WIZFINISH` it then runs the whole-rule check (`0x100341EA`).
  * Run: a ticked "with *specific words* in the subject" with no words, or an empty Search Text or Categories, kept Next on the conditions page with string `0xE001`.
  * With template 0 ("Move new messages from someone") and only the person set, Next left the conditions page and was refused on the actions page, whose folder wasn't set.
* **The rule description's keys** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)). The description list box's message map (`0x10073108`–`0x100731C8`) answers `WM_GETDLGCODE` with `0x84` (`DLGC_WANTALLKEYS` and `DLGC_WANTCHARS`, `0x1003C95A`), so the dialog manager leaves every key to it.
  * Its `WM_KEYDOWN` handler (`0x1003C960`) sends `WM_COMMAND` `IDCANCEL` to the dialog for Escape (`0x1003CDEA`), and `WM_NEXTDLGCTL` for Tab, previous when Shift is down (`GetKeyState(VK_SHIFT)`, `0x1003C9D8`).
  * Enter opens the selected value (`0x1003C83B`) when the box's selected link (`+0x80`) is set and not empty.
  * Up and Left (`0x1003CD95`) take the previous line whose link isn't empty (`0x1003D46D`), and Down and Right (`0x1003CD38`) the next (`0x1003D4D9`); either selects it (`LB_SETCURSEL`) and keeps its link.
  * With no line selected, they do nothing.
  * Run in Outlook 97 itself: after "move it to the specified folder" was ticked, Tab and Enter opened Outlook's folder chooser.
* **Results.** Search Text kept `alpha; beta, "gamma delta"` as one string.
  * Categories turned `  Alpha ;; Beta, Gamma;  ` into `Alpha;Beta, Gamma`, and both refused an empty value as unset.
  * Message Size with 100 and 10 failed MFC's check ("Please enter an integer between 100 and 999999.") and stayed open.
  * Date Received with After ticked on 3/15/97 (parsed by `VarDateFromStr`) wrote After `35504.0` and HasBefore `0` with its starting date.
  * The name on the last page came from the first element after `0x0190` and `0x0064`: its value ("Quarterly report") or its text ("sent directly to me", "delete it"), and the event's text with no element.
  * Setting the value after the last page had been shown left the name unchanged.
  * The client-only message was shown with an Exchange mailbox, with a store that isn't Exchange, and with no store, and it shortened "Alexandra Montgomery-Smith" to "Alexandra Montgomery-...".
  * In the Document or Form Properties dialog, "Author" is exactly "Smith" was saved as two records with MatchIfMissing `1` and `0`, otherwise identical, while the dialog's list held one entry.
  * `RULESWIZ.DLL` builds the dialog's 52 names as it fills the Field menu (`0x1001F226`). Each name gets one 52-byte entry, in the menu's order: the 26 internal names, then the 26 display names. One `GetIDsFromNames` for the 52 names, with `MAPI_CREATE` (`0x1002188B`), gives the IDs. Each entry's tag is its ID with the entry's own type (`0x10021894`–`0x100218D0`). OK saves the dialog's list at `0x1001E9D3`. Each item keeps the place of its property's internal name. The first record is made from the item. For the copy (`0x1001EABA`–`0x1001EAD3`), the routine adds its loop counter, which is the item's place in the list, to that place. It then takes that entry's tag. Nothing checks the sum against the 52 entries. The entry picked doesn't depend on the IDs the store gives.
  * Inside Outlook 97 on Windows Messaging's MAPI (`tests/test_o97_real_values.py`), Personal Folders numbered the 52 names in the order asked. A display name equal to its internal name kept that ID. A list of Bytes, Author, Words and Creation Time was saved as four pairs. The copies took the entries 0, 1, 2 and 3 places after each property's internal name: ByteCount, ByteCount (`PT_LONG`), the display name Bytes (`PT_LONG`) and HiddenCount (`PT_LONG`). Author, Bytes and Creation Time gave Author, Category (`PT_STRING8`) and EditTime (`PT_STRING8`).
  * On the CD's Exchange client (`test_the_copy_of_a_second_document_property_tests_another_property_on_mail_delivered_by_exchange`), Author "is (exactly)" Smith then Words "is at least" 7, with "delete it", saved Words' copy with Author's tag (`PT_STRING8`), NumberMatch `3` and NumberValue2 `7`. Of five messages delivered while Outlook ran, it deleted the one by Smith with no word count and the one by Smith with 7 words. It kept the one with neither property, the one with 7 words and no Author, and the one by Smith with 3 words.
  * `RULESWIZ.DLL` asks about a rule for every message in the conditions page's handler for `PSN_WIZNEXT` (`0x10014B1E`, the case at `0x10014BCE`). It first reads `DontResolve` in section `RulesWizard` of `.\rulewiz.ini` with `GetPrivateProfileIntA`. A value other than `0` skips the question. It also skips it when the rule has an item of kind `0x43` or `0x58` (`0x10033D34`). Otherwise it shows string `0xE73F` with `MB_YESNO | MB_ICONEXCLAMATION`, through `0x1003E6DD`, called at `0x10014C51`. No makes Next return `-1`, which keeps the page. Inside Outlook 97 on Windows Messaging's MAPI (`test_next_on_an_empty_conditions_page_asks_about_a_rule_for_every_message` and the tests beside it), the question came at Next from the conditions page with none ticked, for received and for sent rules, and not at Finish. Answered No, Next asked again. With `rulewiz.ini` in Outlook's current directory (`test_rulewiz_ini_s_dontresolve_skips_the_every_message_question`), `DontResolve=1` skipped the question and `DontResolve=0` didn't.
  * A form field of type `PT_I2` ("is at least" 5) gave one record with NumberValue1 `5` and MatchIfMissing `0`. Inside Outlook 97 on real MAPI (the Outlook 97 corpus's `Outlook97_Values_Property_FormShort`), the Vacation Request form's Days (`0x803A0002`) gave the same record.
  * Two forms were saved as `Vacation Request; Expense Report`, with both message classes. The corpus's `Outlook97_Values_Property_TwoForms`, made inside Outlook 97 on real MAPI, has the same, with the classes `IPM.Note.Vacation` and `IPM.Note.Expense`.
  * Of fields of 15 types, the menu offered the eight listed in [FormParameter](Parameters/FormParameter.md#forms-fields).
  * A `PT_MV_LONG` field offered no condition and was saved with StringMatch `-1`, and a `PT_UNICODE` field with the text "uni" was saved with an empty StringValue.
    * Picking a field switches on its type at `0x100237E9`, with cases `0xB`, `2`, `3`, `0x1E`/`0x1F`, `0x40` and `0x101E`; `0x1003` falls to the default (`0x1002380F`), which offers no condition. Add to List switches again at `0x10023F4B`: only `0x1E` and `0x101E` copy the value's text (`0x100240A0`–`0x100240F1`), and `0x1F` falls to the default (`0x10023F71`), as does `PT_MV_LONG`'s StringMatch `-1`.
  * A number box is checked and saved in its data exchange routine (`0x1001E7C9`). The check reads the text with the C run-time's `atof` (`0x10052865`, linked into `RULESWIZ.DLL`), and refuses a value below -2147483648, equal to 0 or above 2147483647 (`0x1001E837`–`0x1001E87D`). The save reads it with `atol` (`0x1005259B`, at `0x1001E883`). An empty box leaves the value as it was (`0x1001E831`). The decimal point is the run-time's own ".".
  * OK in Document or Form Properties (`0x100246CA`) asks about a partially-specified criterion only when Add to List is enabled. On Yes it calls the field-pick routine (`0x1002374D`), which sets the condition to the field's first and the value box to the field's default text, empty, then enables Add to List. Pages "is at least" 10 added, then Author "doesn't contain" "Kim" typed, OK and Yes gave Author, "contains" and an empty value; Add to List then saved Author with an empty StringValue.
* **Modify on a rule with no event** ([Outlook bugs §22](OutlookBugs.md#22-outlook-97-and-98-crash-modifying-a-rule-with-no-event)). A rule of only `0x00C8` and `0x012D`, made by hand and imported, then Modify (`test_modify_on_a_rule_with_no_event_and_no_parameter_ends_outlook_97` in `tests/test_o97files.py`).
  * At `0x1003F5A3`–`0x1003F6D7` the wizard checks each element's parameter (`0x1004A52F`). When none sets the flag, it starts on the last page (MFC's `CPropertySheet::SetActivePage`, `0x100664C4`, called at `0x1003F6D7`, start page `4`). Among the rules Outlook writes, `0x0190`'s parameter sets it, so Modify starts on page `0`.
  * The sheet's `WM_INITDIALOG` handler (`0x1003FF3B`) calls `CPropertySheet::OnInitDialog` (`0x100665FE`), whose `Default()` lets COMCTL32 create the start page and send it `PSN_SETACTIVE`. Only then does it create its Finish button `0x4000` (`0x1003F768`, `0x1003FAC0`).
  * The last page's `PSN_SETACTIVE` handler (`0x1001B2C2`) checks the Back, Next and Finish buttons for `NULL`, but not `0x4000`: it reads `GetDlgItem(GetParent(page), 0x4000)`'s `NULL` window object and faults at `0x1001B3BA`, and the access violation reaches Outlook's unhandled exception filter.
  * Run again in Outlook 97 on real MAPI (corpus case `R5C_Import_NoParameters_Modify_Ends`): "sent directly to me" and "delete it" alone, with no `0x0190` or `0x0064`, imported with Import Rules, then Modify in the window. Outlook ended at `0x1001B3BA` the same way.
  * Microsoft's documentation says `PSN_SETACTIVE` is sent before the page is visible, and the sheet is shown when `WM_INITDIALOG` returns; that COMCTL32 sends it inside `WM_INITDIALOG` is as Wine's COMCTL32 does it.

**The Outlook 97 corpus.** Outlook 97 was also run with Windows Messaging's own MAPI (`MAPI32.DLL`, `MSPST32.DLL`, `EMSMDB32.DLL` and the rest), against a model of an Exchange server, to make the corpus of rules files in this library's tests (`Tests/OutlookRulesReaderTests/Resources/Outlook97Corpus`). Each of its 871 cases drives the Rules Wizard as a user would, then exports the rules and saves Outlook 97's own copy. The cases were chosen from branch coverage of `RULESWIZ.DLL`'s code: each branch a user can reach was taken both ways, apart from a few that no input reaches, among them two of the Office Assistant's ("The Office Assistant's help", above). The failures that a full disk, a read-only or locked file, an Exchange server that can't be reached, and server data written by other clients cause were taken too (§3.6 and the paragraphs on them below). Of the 1,487 branch sides no case takes, most are in the MFC, C run-time and OLE library code linked into the DLL; the rest are failures no working machine causes, such as running out of memory or a GDI call failing, and code no caller reaches. The messages Outlook 97 showed, and its description of each rule in the window, are kept with each case. [Rules Wizard §4, §5, §6, §8 and §11](RulesWizard.md#4-import-export-and-folders-in-outlook-97) give what was seen. The corpus holds the cases of the first six rounds. The seventh round's cases (`o97corpus_r7e.py`, `o97corpus_r7f.py`, `o97corpus_r7g.py` and `o97corpus_r7w.py` in the harness) aren't in it yet, and the 871 cases and 1,487 untaken sides above are the first six rounds' counts.

**The corpus's third round.** These cases, from the branches a user could still reach, gave the findings below.

* **Short reads** ([Storage §3](Storage.md#3-outlook-97s-rules-file)). `R3a_Startup_Cut6` starts Outlook with its own copy cut after 6 bytes. `RULESWIZ.DLL`'s statically linked `CArchive::FillBuffer` (`0x10063B77`) compares the bytes in its buffer with the bytes still needed (4 − *r*), not with 4, so it doesn't throw. Each later 4-byte read takes the same 4 bytes again. OK then wrote the eight header values after the stamp as `0x000E0000`.
* **A 970101 stream** ([FormParameter](Parameters/FormParameter.md)). `R3a_Startup_DocumentProperty970101` starts Outlook with `Property_Author`'s own copy stamped 970101 and without MatchIfMissing (`0x1001C465`, `0x1001C5D9`). OK saved 285 bytes, stamped 970101, without the field. The export was 229 bytes, where the same rule loaded at 970102 exports as 237. Imported in the same run, the export added its rule; imported in a new profile, it was refused with "The file you are trying to import has an improper format. No rules were added." (`test_outlook_97_s_export_of_rules_it_loaded_at_970101_imports_only_where_it_was_made` in `tests/test_o97files.py`). [Outlook bugs §23](OutlookBugs.md#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses).
* **Stamps outside the range** ([Storage §3](Storage.md#3-outlook-97s-rules-file)). `R3a_Startup_Version960705` and `R3a_Startup_Version980413` gave "There was an error reading your rules:  your rules contains an incorrect schema." (`0x10001D6A`, `0x1000C824`, `0x1000C85C`).
* **Event flags `0xD`** ([Rules Wizard §11](RulesWizard.md#11-how-outlook-97-describes-a-rule)). `R3a_Startup_EventAllBits` (`0x1001A25C`, `0x1001A287`); bit `0x8` uses string 10103.
* **Modify on an event that doesn't fit** ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). `R3a_Startup_SentRuleReceivedElements` (`0x1001046F`, `0x100149BF`, `0x1001A6DC`), `Import_NoEvent_Modify` (`0x1003416C`), `Import_EventNoParameter_Modify` (`0x100343B9`), and `Import_EventZero_Modify` and `Import_EventZero_Modify_No` (`0x100340EC`).
* **The every-message question** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)).
  * `Import_NoItemType_Finish`: string `0xE73F` is "%1", the item's word, which is empty without `0x0064` (`0x10037469`, `0x1003665B`, `0x10037556`).
  * `Modify_NoCondition_Finish` and `Modify_NoCondition_Finish_No`: Finish on the conditions page (`0x10037469`). `Finish_Page1_NoCondition`: Finish on the first page after Yes (`0x1002AAF1`). `Finish_Conditions_NoAction_No` and `Finish_Page1_NoAction_No`: No to "Continue anyway?" (`0x10037440`, `0x1002AAC8`).
  * `R3a_Finish_EveryMessage_DontResolve`: the last page's Finish handler (`0x1001AFEF`) asks when `DontResolve` (`GetPrivateProfileIntA`, `0x10014BDF`) skipped Next's question (`0x1001B181`).
* **Values that count as not set** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [`0x00E0`](Elements/0x00E0.md), [`0x00E1`](Elements/0x00E1.md)). `ExceptSize_Zero_Import` (`0x10042DD7`) and `ExceptDates_None_Import` (`0x10042E24`): with "sent directly to me", each rule uploaded as only `PR_MESSAGE_TO_ME` (`0x0057000B`) equal to true. The rules files kept the values as imported.
* **Import and Export** ([Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97)). `Import_UnknownElement` (`0x1003B4E5`) and `Import_UnknownElements` (`0x1004A6BD`, `0x1004A8BF`, `0x1004A8C6`); `Import_EmptyFile` (`0x1003A607`); `Import_StringForms` (`0x10063687`, `0x10063696`), whose names were "Unicode résumé" and a short name; `Export_ValueUnset`, with the category ";;" (`0x10039C30`).
* **The template folder** ([Rules §6](Rules.md#6-rulesfooter)). `Startup_TemplateFolder_CRLF` and `Startup_TemplateFolder_LF` (`0x10063D66`, `0x10063D6A`): the read is MFC's `CArchive::ReadString`, with the length capped at 259, and it stops at a line break.
* **Number boxes.** `Property_Number_Syntax_1eMinus005` and `Property_Number_Syntax_1e05` (`0x10059A15`, `0x10059A22`).
* **The description's mouse** ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)). `Description_ReleaseOnValue` (`0x1003C826`). The list box's `WM_MOUSEMOVE` handler selects the line under the mouse, and its `WM_LBUTTONUP` handler moves the selection back there before it opens the value.
* **Create Rule's folder** ([Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)). `CreateRule_InProjects` (`0x1003DE0F`, `0x1003DFC8`, `0x1003DFEA`). The folder is cleared only when its name equals string `0xE766`, "Inbox".
* **Deferred actions** ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). `R3a_DAM_OriginalGone` (`0x100171FF`): `IMAPISession::OpenEntry` with flags `0x18` (`MAPI_BEST_ACCESS | MAPI_DEFERRED_ERRORS`), so the deleted original opened and the copy failed later. `DAM_DeferredError_RuleReplaced` (`0x10036377`): the name comes from the rules table, restricted to the `PR_RULE_ID`, with `PR_RULE_NAME` as the column and `QueryRows(1)`; with no row the name stays "".
* **Running** ([`0x0131`](Elements/0x0131.md#running), [`0x0130`](Elements/0x0130.md#running)). `Run_FlagTwice` (`0x1002BEC0`) and `Run_AlertTwice` (`0x1002C5F3`).
* **Read back** ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). `Upload_ReadBackSet` uploads 17 rules, and `ServerReadBack_Set` picks Server in the conflict dialog and reads them back.
* **The forward's RTF** ([`0x012E`](Elements/0x012E.md#running)). `Forward_Word97Rtf`, `Forward_AttachmentFirst`, `Forward_AttachmentNoPlaceholder`, `Forward_AttachmentNoPosition`, `Forward_AttachmentNegativePosition`, `Forward_RtfUnclosed`, `Forward_RtfRefills` and `Forward_RtfMalformed`.
  * The tokenizer's refill (`0x1004D627`) returns CR when a refill finds only the end-of-data reference. The next refill returns `0x8004011B`, and does so at once when the stream's `Read` gives 0 bytes, as for RTF without its end reference.
  * The code means to use an Arial already in the font table for the header (`0x1004BC9A`, `0x1004BCBE`), but its compare starts at the NUL it has just written, so it never matches (`Forward_ArialFontTable`).
* **Code no input reaches.** `0x1004439D`, `0x1004BA08`, `0x1004BF76`, `0x1004C8EE`, `0x1004C8FE` and `0x1004C90E` test values that are always zero there. The flag action's path through the Outlook object model (`0x10030579`) needs the wrapper's `+0x1A4`, which is only ever set to `0`. The wizard's layout without a Help button (`0x1003F8CB`, `0x1003F953`) never happens, because COMCTL32's sheet always has `IDHELP`.

**The corpus's seventh round.** These cases ran Outlook 97 after a restart, with two programs editing rules, with profiles of other shapes, on Japanese Windows NT 4.0 and on Windows 95. The Exchange assistants' cases are in [§16.9](#169-the-assistants-windows-in-outlook-97).

* **Starting again after Work Offline** ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)). `R7F_Restart_AfterWorkOffline_Client` and `_Server`. In the first run the lookup proper (`0x10041863`) found no Exchange store and cached that (`0x1004191E`); the window and OK used the cache, and the update's open failure (`0x1003AC57`) set ServerRulesOutOfDate. No rule was uploaded (`0x10042E2F` didn't run). Started again, dialog 234 came because the offline save had written a new footer Timestamp.
  * Client: the window's start-up uploaded both rules (`0x100382B3` → `0x1003A9AF`, two calls of `0x10042E2F`) and cleared ServerRulesOutOfDate in memory (`0x1003AB7B`), so the start-up's out-of-date upload (`0x10038886`) didn't run. OK with nothing changed wrote no file.
  * Server: the start-up's out-of-date upload (`0x10038886`) uploaded the rules read back, and OK uploaded again (`0x1003842B`, in `0x100383C2`) and saved ServerRulesOutOfDate `0`. The server ended with three `RuleOrganizer` rows.
* **Two Rules Wizard windows** ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). `R7F_TwoWindows_RulesWizard`: while the window was open, both explorers were disabled (`EnableWindow` from `OUTLLIB.DLL`, among others at `0x6E0CEBBA`). The command's path in `RULESWIZ.DLL` (`0x1000C54C`) has no check of its own (read in the code). `R7F_TwoComputers_RulesWizard`: another computer's Outlook 97 on the same mailbox uploaded "Beta" while this one's window was open, and this one's OK then removed it with the other `RuleOrganizer` rows. No conflict question came at OK.
* **A category lost** ([Outlook bugs §32](OutlookBugs.md#32-outlook-97-loses-a-category-when-the-server-goes-down-as-a-rule-runs)). `R7F_Run_Category_DownAtRecipients` and `R7F_Run_Category_DownAtSave` ("When the server can't be reached", above).
* **Profiles** ([Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard)). `0x10018F3A` finds the default store and `0x1001910E` walks the stores table; both read MAPI32's own table, which is local.
  * `R7g_Profile_MailboxRemoved`: the Exchange service removed (`IMsgServiceAdmin::DeleteMsgService`). No store has `PR_DEFAULT_STORE` (`0x10019090`). The Document or Form Properties dialog's `OpenMsgStore` at `0x1001DC77` returned `MAPI_E_NOT_FOUND`, and `0x1001DC97` read address `0`; the access violation ended Outlook ([Outlook bugs §33](OutlookBugs.md#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store)). "Uses the form" (`0x00E4`) doesn't call `0x10018F3A`.
  * `R7g_Profile_StoresRemovedWhileRunning`: another MAPI program on Outlook's session removed the only Personal Folders service. MAPI32's `QueryRows` on the empty stores table returned `MAPI_E_INVALID_PARAMETER`, not zero rows (`0x10019029`, `0x100191D5`, `0x100191D9`), and the same dialog ended Outlook.
  * `R7g_Profile_DefaultRemoved_Upload`: the mailbox and Personal Folders, neither the default store. OK's upload of "delete it" needs the default store's `PR_IPM_WASTEBASKET_ENTRYID` (`0x10042497`, called at `0x100436C3`), which failed, and Outlook showed the not-enough-space message.
  * `R7g_Profile_SecondPSTDefault`: the Document or Form Properties dialog opened the stores table's second row.
  * No store at all: `IExchExt::Install` ran only for the session context (`0x1000B8B3`), and `InstallCommands` (`0x10001AFD`) didn't run.
  * The `GetMsgStoresTable`, `GetRowCount`, `SetColumns`, `Restrict` and allocation failures of both routines weren't taken: MAPI32 builds the table in memory, so they fail only when memory runs out.
* **A read-only profile** ([Storage §3](Storage.md#3-outlook-97s-rules-file), [Outlook bugs §34](OutlookBugs.md#34-outlook-97-and-98-dont-save-their-rules-file-when-they-cant-write-their-profile-section)). MAPI32 opened the profile's key and each section's key with `KEY_ALL_ACCESS` (`0xF003F`), whatever the MAPI flags. With the profile's own key read-only, logon failed and Outlook ended (`ExitProcess(0)`). In `R7g_Profile_SectionReadOnly_Client` and `_Server`, every `OpenProfileSection` of the Rules Wizard's section failed with `MAPI_E_NO_ACCESS` (`0x80070005`): the read as the window opens (`0x10001DB6`), Client's (`0x1000CCA8`), the profile GUID's (`0x10016BD7`, with no default store) and OK's (`0x1003E082`). `0x1003E031` opens the section for writing before it writes the file and skips the file when that fails; the file was byte for byte the one before. `0x10016BFA` and `0x10016C47` (`GetProps` and `SetProps` failing on an open section) can't be reached through the registry's permissions, because a key MAPI32 can open is one it can write.
* **New Messages of Interest's Open** ([`0x0130`](Elements/0x0130.md#running)). `0x100327C4` compares the class with the list at `0x10084C68` using `_mbsnbicmp` (`0x10032880`), and accepts an exact match or one followed by `.` (`0x10032891`). Run: `R7g_Alert_OpenNote`, `R7g_Alert_OpenReadReceipt`, `R7g_Alert_OpenMeetingRequest` and `R7g_Alert_OpenTaskRequest` (`0x100325D7`), `R7g_Alert_OpenDeleted` (`0x100325FA`, the session's `OpenEntry` failing at `0x10032530`), `R7g_Alert_OpenStoreRemoved` (MAPI kept the store open, so `0x100324D1` wasn't taken) and `R7g_Alert_OpenInternetMail`. On code page 932, `_mbsnbicmp` took its double-byte path (`0x10053016`, `R7g_CP932_Alert_OpenNote`).
* **Converting a `PtypGuid` test** ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). `R7g_Convert_GuidValue`: `0x10019201`, which sizes a property value array, met `PT_CLSID` (`0x100192D9`).
* **Forwarding from a deferred action message** ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). `R7g_Forward_MailboxNotDefault`. The forward is made in the source message's own store, so its `CopyTo` (`0x1002EFA4`) never crossed providers, and returned `S_OK` with no problem array in every run; `0x1002EFAA` wasn't taken. MSPST32 refused `IMAPIFolder::DeleteFolder` with `DEL_MESSAGES` (`MAPI_E_UNKNOWN_FLAGS`).
* **Code page 932** ([Rules §2.2](Rules.md#22-string), [Storage §3](Storage.md#3-outlook-97s-rules-file), [Server rules §2](ServerRules.md#2-uploading-rules)). `R7g_CP1252_Latin` and `R7g_CP932_Latin` gave identical files (424 and 480 bytes, export and own copy). `R7g_CP932_Japanese` differs from `R7g_CP932_Latin` only in the strings and the numbers that follow from their lengths: the address block's length at `0x7C` (`0x00FE` against `0x0100`) and its property offsets at `0xAD`, `0xB9`, `0xCD` and `0xD9`, each 2 less. Typed through the input method (`WM_IME_CHAR`, two `WM_CHAR`s), the words and names behaved as on 1252.
  * The file name. `0x1003EC60` reads `PR_PROFILE_NAME` and the Windows folder and calls `0x1003EFB0`. Its double-byte step (`0x1003F00B`, `0x1003F030`) tests `_mbctype` indexed by the low byte of the pointer (`mov al, dl`, `mov bl, al`), not by the character. `R7g_CP932_Profile`: for 漾烟 the name passed to `CreateFile` was `C:\WINDOWS\` `E0 40 E0 20` `.RWZ`, with the `7C` replaced at `0x1003F061` ([Outlook bugs §35](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name)).
  * Profile names. `IProfAdmin::CreateProfile` and `RenameProfile` refused the bytes listed in [Storage §3](Storage.md#3-outlook-97s-rules-file) with `MAPI_E_INVALID_PARAMETER`, the same on 932 and 1252; the message is MAPI32's string `0x82`.
  * With the Exchange server (`R7g_CP932_Exchange_Local`, `_Upload`, `_ReadBack`, `_Delivered`, `R7g_CP932_Undefined1252`): `EcDoConnect` had `ulCpid` 932, and `RopCreateMessage` had `CodePageId` `0x0FFF`. The read-back file was 299 bytes against 130, from the move to Deleted Items in place of delete.
  * Code run only on 932: the C run-time's multibyte set-up (`_setmbcp`, its table at `0x100864E0`, `0x1000D1A1`–`0x1000D257`, and the lookups at `0x10003399` and `0x10053471`), the double-byte paths of the `_mbs` functions (`0x10052404`–`0x1005257C`, `0x10052D37`–`0x10052DA0`, `_mbsrchr` at `0x1000DA75`, `_mbsnbicmp` at `0x10053032`–`0x100531FF`, and `_mbschr`'s lead-byte step at `0x10052430` and `0x10052438`), and `0x1003F017` and `0x1003F061`. Outlook showed no message on 932 that it doesn't show on 1252.
* **Windows 95** ([Storage §3](Storage.md#3-outlook-97s-rules-file), [Outlook bugs §25 and §27](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk)). The corpus's sample of 60 cases, the 82 assistant cases and the realmapi tests were run in Windows 95 mode. Sides only Windows 95 takes: `0x1000114E` → `0x1000BBBD` (`GetVersion` bit 31 at `0x10001143`), `0x10003BBC` → `0x1000D9C0` (MFC's `bWin95`), `0x1000210E` → `0x1000CEFE` and `0x10002129` → `0x1000CF67` (`GetEnvironmentStringsW` fails, so the C run-time takes the ANSI path), and `0x1006114A` (`W95_Export_DiskFull`, `W95_Export_DiskFull_CutShort`). The Win32s sides (`0x1000BBC4`, `0x1000D9C2`) and the `GetVersion` compares of the major version only (`0x10002BF0`, `0x1000B29B`, `0x10040E4D`) take the same side on both systems. `GetVersionExA` at `0x100154AB` (the callback's `GetVersion`, `0x01020400` for platform 1) is called only by a custom action, and AdContac doesn't call it.
  * Rules files: of 120, 110 were the same as on Windows NT. The custom action's Location was `4.0;C:\WINDOWS\SYSTEM\AdContac.DLL` (length byte `0x24`) against `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL` (`0x26`), in `Rules_EveryAction`, `Sent_Everything` and `Import_Everything` and their own copies, and in `PR_RULE_PROVIDER_DATA`. In `Forward_RichBody`, `Forward_Codepage1251` and `Forward_Codepage932`, at `0x116`, the recipient's `PT_ERROR` properties (`0x3A40`, `0x39FF`, `0x3A22`, value `0x8004010F`) and `PT_LONG` `0x3A71` had `dwAlignPad` `0x6C119648`, an address in `EMSMDB32.DLL`, against `0` on NT; the unused upper half of each value held a heap address that differed between runs. `R6D_Oof_Move_Personal_Own`'s provider data had the save's `FILETIME` at `0x98`.
  * Server rules: the GUID after `MSFT:TDX Rules` or `MSFT:TDX OOF Rules` differed in its first byte, a counter the store assigns, and a Personal Folders entry ID's MAPIUID byte was `0x13` against `0x11`.
  * Full disk: `W95_Save_DiskFull_First` left 0 bytes. `W95_Save_DiskFull_Grows` (not kept in the corpus) left the first 4096 of 4506 bytes, with no message. `W95_Startup_CutFile` showed "There was an error reading your rules:  An attempt was made to access  past its end.", and the next OK wrote 164 bytes. `W95_Export_DiskFull` left 0 bytes of 108 and `W95_Export_DiskFull_CutShort` 4096 bytes; MFC threw its disk-full exception from the count check after `WriteFile` (`0x1006114A`), and Outlook showed "Export:file open failed due to: Disk full while accessing C:\FULL.RWZ.".
  * Other modules: `OUTLLIB.DLL`'s `PeekMessage` wrapper (`0x6E117677`) tries `PeekMessageW`, which fails on Windows 95, and falls back to `PeekMessageA`; the NT-only blocks are `0x6E1176B0`–`0x6E117719`. `MAPI32.DLL` and `MSPST32.DLL` create their heaps with `HEAP_SHARED` (`0x04000000`).

**The descriptions' strings.** The wording of [Rules Wizard §11](RulesWizard.md#11-how-outlook-97-describes-a-rule) is in `RULESWIZ.DLL`'s string table. Every rule description in the corpus matched it.

* Element texts: 3100 "For each %s", 3200–3227 the conditions, 3300–3319 the actions, 3400 "Apply this rule %s" and 3500–3527 the exceptions. Each placeholder is its text's ID + 1000, for example 4205 "specific words" and 4400 "after arrival".
* The IDs follow the order of the definitions, not the element IDs: `0x00D7` uses 3214 and `0x00E1` uses 3222.
* Values: 10100–10103 the events, 10200–10202 importance, 10300–10303 sensitivity, 10401 "%1 within %2 days%0", 10500–10503 "at least %d", " and ", "at most %d" and " kilobytes", and 10600–10602 "after %s", " and ", "before %s".
* Joining: 59157 " or ", 59158 " and " and 59163 "and ".

### 3.7 Outlook 97's side of the extension

From `OUTLLIB.DLL` 8.01 (image base `0x6DFF0000`), read, and run in Outlook 97 itself where a bullet says so.

* **The callback.** Outlook's `IExchExtCallback` vtable is at `0x6E0F18C0`, with 18 entries in the order of `exchext.h`.
  * `GetVersion` (`0x6E0FBBA3`) gives `0x000D0000` for flag `1` (the build version), `0x01010400` for flags `2` and `4`, and `E_INVALIDARG` for other flags or no pointer (`0x6E1640B2`–`0x6E1640C9`).
  * Run in Outlook 97 itself on Windows NT 4.0, on the callback the Rules Wizard's `Install` was given (`test_outlook_s_own_callback_version`): flag `1` gave `0x000D0000`, flags `2` and `4` gave `0x01010400`, and flags `3` and `8` gave `E_INVALIDARG`.
  * The Rules Wizard's own callback for custom actions gives `0x01030400` there instead ([`0x013F`](Elements/0x013F.md#the-custom-action-interface)).
* **Menus.** `GetMenu` (`0x6E0E4A3E`) gives a menu that `0x6E11411F` loads once with `LoadMenuA` (`0x6E114173`): resource 8509 when the window's `+0x9C` is `2`, resource 8019 otherwise, kept at `+0x5C`.
  * Both are Exchange-style menus whose item IDs are the `EECMDID` values of `exchext.h` plus `0x4E20` (File `10` is `0x4E2A`, Open `11` is `0x4E2B`, and so on).
  * `0x6E114078` deletes each popup's first item, which names the popup (`0x4E98` "Tools"), and records the popup under that ID at `+0xB8`.
  * `GetMenuPos` (`0x6E0E496B`, through `0x6E0E489E` and `0x6E0E48EB`) looks for the item whose ID less `0x4E20` is the command.
  * Command `0x86` is item `0x4EA6`, "&Customize Toolbar..." in the Tools popup of both menus.
  * `0x6E0DDF3C` walks a menu and adds each item to an Office command bar through `MSO97.DLL` (ordinals 294 and 886); which of its callers handles an extension's menu isn't traced.
* **ChooseFolder** (`0x6E1DFBBB`). Outlook shows its own folder dialog (`0x6E17A3FA`, template `0x436`) when bit `0x1` of the window's `+0xFD` is set, the structure's `+0x1C` and `+0x20` are `0`, and flag `0x4` is set.
  * Otherwise (`0x6E1DFF27`) it loads `wmsui32.dll` and calls its ordinal 112 with the structure.
  * Cancel gives `MAPI_E_USER_CANCEL` (`0x6E1DFD37`).
  * It writes the store at `+0x2C`, the folder at `+0x30` and, with flag `0x1`, the folder's name at `+0x34`.
  * Run in Outlook 97 on Windows Messaging's own MAPI (`test_the_folder_chooser_follows_the_ecf_flag`), a folder link in the Rules Wizard showed Outlook's dialog ("&Choose a folder:", OK, Cancel, "&New..." and the tree, with the Inbox selected) while `RULESWIZ.ECF` had `OutlookChooseFolder`.
  * With the flag taken out, Outlook loaded `wmsui32.dll` and showed its dialog: "&Choose a folder:", the tree, OK, Cancel, "&Help" and "&New Folder...", with "Microsoft Exchange" at the top of the tree and Personal Folders under it.
  * The Inbox chosen in either dialog was saved as the rule's folder.
* **Extension configuration files.** The Rules Wizard's setup program (`rwcopy.exe` in `RulesWiz.exe`) writes `RULESWIZ.ECF` from its resource 101 and `RULESWZ2.ECF` from resource 104; resource 102 is never loaded.
  * Outlook's ECF reader keeps its names in tables at `0x6E316AE0`–`0x6E317100` (events, misc flags, contexts, commands and placements) and reads Misc Flags at `0x6E1DC973`.
  * `RULESWIZ.ECF`'s context map `01000111111000` and interface map `1011000` agree with the contexts `IExchExt::Install` accepts and the interfaces `QueryInterface` gives ([§3.6](#36-checked-by-running-it)).
  * A table at `0x6E333CB0`–`0x6E333D20` pairs `ruleswiz.dll` with `RULESWIZ.ECF`; its use isn't traced.

## 4. Outlook 98

`OUTLLIB.DLL` comes from `EN/OL98/CORE*.CAB` on the Outlook 98 CD. Its Rules Wizard extension is registered in `rwiz1.ecf` (`Path="OUTLLIB.DLL"`, `Entry Point=ExchEntryPoint`). The file is LZX-compressed across four cabinets and was extracted with `cabextract`.

**Serialization.** Outlook 98 doesn't use MFC's `CArchive`. It reimplements the same byte format on top of its own stream class, with one routine for both loading and storing:

* `CRule::Serialize` (`0x6E454A21`) handles the name (split on a tab into rule and template names), Enabled, RunError, ServerRule, then the Flags (only from 970812), then the element list.
* The element list (`0x6E454B20`) reads the count and, for each element, the object tag (`0xFFFF` plus class descriptor, or a class reference), then calls the element's serializer.
* Each element (`0x6E454C69`) reads its ID, looks up the definition, reads the has-parameter flag, and creates and serializes at most one parameter.

**Versions.** The current version is kept at app `+0x134`. Outside the loader, three fields depend on it: the folder SecondaryStore (≥ 970718), the rule Flags (≥ 970812) and DocumentProperty MatchIfMissing (≥ 970102). The loader (`0x6E4547C2`) accepts 960706–970812 and applies the same footer gates as Outlook 97. Importing an unsigned (G0) file treats it as version 970102 (`0x6E77767B`). The full list is in [Rules §3.4](Rules.md#34-version-dependent-fields).

**Header.** The header fields map to app fields U1 `+0x38`, U2 `+0x60`, U3 `+0x64`, U4 `+0x3C`, U5 `+0x18`, U6 `+0x1C`, U7 `+0x20` and U8 `+0x24`. A new profile starts with U1–U4 = 0.

**Element definitions.** Outlook 98 builds its definitions from five static tables of 40-byte records, built by `0x6E45444B`:

| Table | Address | Records |
|---|---|---|
| item type (`0x0064`) | `0x6E4553A0` | 1 |
| conditions | `0x6E4553C8` | 27 |
| actions | `0x6E455800` | 21 |
| exceptions | `0x6E455B48` | 23 |
| event (`0x0190`) | `0x6E455EE0` | 1 |

Each record is ID, group, kind, order, string ID, item-type mask (u16), event mask (u16), `+0x20` flag, client-only, `+0x24` flag, and UI text ID: the same fields as Outlook 97's definitions (§3.1). The tables list elements in the order the wizard shows them.

Compared with Outlook 97, Outlook 98 adds:

* conditions `0x00E7` (hidden), `0x00E8` (message header), `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") and `0x00EC` (junk mail, parameter kinds `0x18`, `0x1A` and `0x1B`, all client-only);
* actions `0x0141` (hidden), `0x0142` (stop processing more rules) and `0x0143` (do not search for commercial or adult content);
* exception `0x0213` (message header).

Relevance (`0x00ED`, `0x0145`) isn't in Outlook 98, so it arrived with Outlook 2000.

**Importing Exchange server rules** (`0x6E77751B`). `PR_RULE_STATE`'s `ST_ENABLED` (`0x1`) and `ST_EXIT_LEVEL` (`0x10`) become Enabled and a "stop processing more rules" action. The rule Flags are restored from offset `0x18` of the rule's provider data.

**Saving rules to the Exchange server** (`0x6E776D15`, `0x6E77FB3A`). Each rule becomes a server rule. Its properties, and the layout of `PR_RULE_PROVIDER_DATA`, are in [Server rules §2](ServerRules.md#2-uploading-rules).

### 4.1 Server forms of elements

The builder (`0x6E776D15`) first counts the rule's parts (`0x6E776C01`): restrictions, server actions, and whether any part needs the client.

* **Conditions** (switch `0x6E777180`) **and exceptions** (`0x6E77727D`). The elements with no server form are the same as in Outlook 2002 ([§6.3](#63-exchange-server-rules)): `0x00D1`, `0x00D7` ("assigned to *category* category"), `0x00DA` ("sent to *people or public group* as Cc"), `0x00DB` ("sent to *people or public group*"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and everything from `0x00E9` ("from senders on my *Exception List*") on, and their exceptions.
  * `0x00D6` and `0x00D8` share the handler of "from" (`0x00CB`), and `0x00D9` that of "words in the body" (`0x00CE`), as they still do in Outlook 2003 ([§7.3](#73-exchange-server-rules)).
  * The address conditions (`0x00CB`, `0x00CC`, `0x00D6`, `0x00D8`, `0x00DB`) and the forward actions set a flag of their own.
* **Client-only parts.** Conditions `0x00D7` ("assigned to *category* category"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and `0x00E9`–`0x00EC` (exceptions `0x0203`, `0x020B`, `0x0211`), and actions `0x012F` ("reply using *a specific template*"), `0x0130` ("display *a specific message* in the New Item Alert window"), `0x0132` ("clear the Message flag"), `0x0133` ("assign it to the *category* category"), `0x0136` ("play *a sound*"), `0x013A` ("notify me when it is read"), `0x013B` ("notify me when it is delivered"), `0x013F` ("perform *a custom action*"), `0x0141` (Net Folders) and `0x0143` ("do not search message for commercial or adult content"), mark the rule as needing the client.
  * Such a rule gets one more action, the deferred action that hands it back to Outlook, as in Outlook 2002. A rule with no server action is marked the same way.
* **Actions** (from `0x6E7771CB`):
  * move to folder (`0x012C`, and the undefined `0x0134`) becomes a move;
  * "delete it" (`0x012D`) a move to Deleted Items that also stops processing;
  * forward (`0x012E`, and the undefined `0x0135`) a forward;
  * copy (`0x0139`) a copy;
  * "stop processing more rules" (`0x0142`) sets `ST_EXIT_LEVEL`.
  * No other action gets a server action.
  * While building, Outlook asks each element whether it can run on the server (element method `+0x18`, from the definition's client-only flag). It skips a client-only element and marks the rule as needing the client (`0x6E776EF5`).
  * After the loop, a rule that needs the client gets its whole action list replaced by a single deferred action (`0x6E776F16`): its server actions are dropped and Outlook runs the rule itself when the deferred action arrives.
  * Outlook 2002 does the same, except for its Download Options rule ([§6.3](#63-exchange-server-rules)).
  * A rule with no condition gets a restriction that matches every message: `PR_MESSAGE_CLASS` exists.

### 4.2 Exchange server rules

* **Options dialog** (2322). Outlook 97's "Update server" section (Manually, Automatically, Update Now), Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules" ([Rules §4](Rules.md#4-rulesheader)).
* **Inbox Assistant conversion** (dialog 2323). "Rules Wizard has detected active Inbox Assistant rules located on the Microsoft Exchange Server. Would you like to convert these to Rules Wizard rules?" with Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead". Converted rules are deleted from the server, and rules that can't be converted are reported one by one: too complex, type not supported, form conditions, reply templates, or a limitation of the import (strings 59530–59534).
  * The reason codes (`0x6E7782B5`) are `2` too complex, `3` type not supported, `4` form conditions, `5` reply template (set when a server reply's template can't be imported, `0x6E78242A`) and anything else a limitation of the import.
    * The condition converter (`0x6E781DD0`, recursive over the restriction) produces the others:
      * code `2` for a recipient subrestriction on a property other than `PR_SENDER_NAME` or `PR_DISPLAY_NAME` (`0x6E781DC9`). The `RES_OR` handler (`0x6E7819D9`) jumps there too: for a `RES_OR` of `RES_CONTENT` tests, a loop (`0x6E781C4F`) marks `PR_SUBJECT` or `PR_NORMALIZED_SUBJECT` and `PR_BODY`, and a second test of either goes to `0x6E781DB4`, which gives `2`;
      * code `3` for a restriction with more than one negated (`RES_NOT`) part (`0x6E781E45`). The property converter (`0x6E780FD8`) also gives `3` (`0x6E781480`) for a `RES_CONTENT` or `RES_PROPERTY` tag that isn't one it knows, after checking the named properties it looks up with `0x8530` and `0x8531` and `PR_FLAG_STATUS`. A form property's test is on a named property it doesn't know. The Advanced dialog's comment (`0x6E781F82`) is converted by converting what it holds unless its first value is `1`, a person, and `RES_AND` stops at the first part that gives a code;
      * a `RES_OR` of tests of a property the handler doesn't recognise gives no element and code `0`: its `RES_CONTENT` loop recognises only the subject, the body, `PR_SENDER_NAME` and `PR_MESSAGE_CLASS`, and its `RES_PROPERTY` loop (`0x6E781AEB`) only `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME` and `PR_MESSAGE_CLASS`. That is how a form property's several values are left out;
      * code `4` for a test of `PR_MESSAGE_CLASS`, which is how forms are expressed (`0x6E781D2D`).
    * `RES_COMPAREPROPS`, `RES_SIZE` and `RES_EXIST` are skipped.
  * Actions are converted by MAPI action type (`0x6E78210A`, switch `0x6E7821C8`): `OP_MOVE` and `OP_COPY` to move or copy, `OP_REPLY` to a reply, `OP_DEFER_ACTION` to an alert or sound, `OP_FORWARD` to forward, `OP_TAG` to a tag action, `OP_DELETE` to "delete it" (`0x012D`). `OP_OOF_REPLY`, `OP_BOUNCE` and any unknown type become `0x013D`, an action no definition table has, so Outlook 98 can't run them ([§4.4](#44-running-client-rules)). `OP_DELEGATE` adds no element.
* **Server space.** When the server has no room, Outlook deactivates the rules that failed to upload (string 59536).

### 4.3 Client and server rules conflict

When Outlook 98 reads the server's rules (`0x6E77A1A7`) it notes whether any local rule could go to the server, and finds the newest timestamp in the server rules' provider data (`0x6E777A7A`).

* If neither side has rules, nothing happens. If both do and the stored footer Timestamp ([Rules §6](Rules.md#6-rulesfooter)) equals the server's newest, nothing happens either.
* Otherwise it shows dialog 234: "Rules created in this profile conflict with rules on the Microsoft Exchange Server. Only one set of rules can be saved.  Which rules do you want to save?" (two spaces before "Which", as the dialog's text holds it) with Client (ID 1), Server (ID 3) and Cancel (ID 2). Outlook 2002 has the same buttons with new wording.
* **Client** keeps the local rules to be uploaded. **Server** takes the server's timestamp and deletes the local rules that would go to the server (`0x6E77A309`). If the chosen side has no rules, Outlook first asks "There are no rules in your current selection. Do you wish to proceed?" and shows the dialog again on No.

The message "Your client rules have been modified more recently than your Exchange Server rules" (string 59286) is still in the resources and still unused, as in Outlook 97.

### 4.4 Running client rules

* **Conditions** (`0x6E408E86`). Each condition calls a method of the message being processed, as in Outlook 2002 and 2003 ([§7.8](#78-evaluating-conditions-on-the-client)); the switch for `0x00C9`–`0x00EC` is at `0x6E408EF3`.
  * `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` have no test, `0x00E9` ("from senders on my *Exception List*") matches every message (its case, `0x6E408F07`, only returns 1), and `0x00EA`–`0x00EC` use the junk-mail test ([SendersListParameter](Parameters/SendersListParameter.md)).
  * Document properties are matched with MatchIfMissing pairs ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).
* **Actions** (`0x6E408F3B`, switch `0x6E408FE2` for `0x012C`–`0x0142`). Each action is a method of the message being processed; copy (`0x0139`) uses the same method as move, "play a sound" (`0x0136`) has its own handler, and "stop processing more rules" (`0x0142`) is handled by the loop. `0x0134`, `0x0135`, `0x013D` and `0x0140` (hidden, no text) have no handler, as in Outlook 2003 ([§7.4](#74-running-client-rules)). After each action Outlook stores its result in RunError and sets Enabled ([Rules §5.1](Rules.md#51-ruleheader)). A failed move stored `1` when run ([§4.6](#46-running-rules-and-the-exchange-server)).
* **Reading foreign server rules back.** The restriction reader (around `0x6E781000`) recognises the same properties as Outlook 2003's ([§7.3](#73-exchange-server-rules)), except `PR_NEWSGROUP_NAME`.
### 4.5 Checked by running it

`OUTLLIB.DLL` 8.5 was run in the same x86 emulator as Outlook 97 (§3.6), as part of Outlook 98, on the MAPI that Outlook 98's setup installs: `MAPI32.DLL`, Personal Folders, the Outlook Address Book and the Exchange 5.5 client (`EMSMDB32.DLL`, `EMSABP32.DLL`, `EMSUI32.DLL`), against a model of an Exchange server built from the Exchange protocol documents. The custom action was Microsoft's `AdContac.dll`. The machine's clock started at 1 January 1996, 00:00.

**The corpus.** Its first round has 102 cases, each with Export Rules' file and Outlook 98's own copy, 204 files in all (`Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus`, [list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)). Every element the wizard offers was put in a rule alone, for received messages and, where offered, for sent messages: 61 cases for received messages and 35 for sent ones. The other six cases are a rule with no condition for each kind of message, "stop processing more rules" after a move (`Rules_StopProcessing`), and the three Options cases below. The messages Outlook 98 showed and its description of each rule are kept with each case. This library reads, and writes back byte for byte, all 204 files (`Outlook98CorpusTests`). The corpus's second round, which ran the rules on mail and on the Exchange server, is in §4.6.

**The rules file** ([Storage §4](Storage.md#4-outlook-98s-rules-file)). `0x6E4546C7` builds the path from the folder `SHGetSpecialFolderLocation` gives for `CSIDL_APPDATA`, the profile's `PR_PROFILE_NAME` (`0x3D12001E`, at `0x6E4546DB`) and `.RWZ` (`0x6E455F08`). Its caller is `0x6E41AEA7`. No registry value or profile property names the file. In the runs the file was `Microsoft\Outlook\<profile name>.RWZ` under that folder. Outlook 98 makes it when the Rules Wizard window opens, not when it starts ([§4.7](#47-making-rules-files-conversion-and-failures)).

**The `#NET FOLDERS#` rule.** The name is at `0x6E406AD0`, used at `0x6E409418`, `0x6E454FA6`, `0x6E76D38A`, `0x6E77719B`, `0x6E7775B1` and `0x6E78006E`.

* `0x6E454E86` asks `0x6E454F76` whether the first rule is named `#NET FOLDERS#`. If it isn't, `0x6E76D30E` builds the rule (`0x0190` event `0x1`, `0x0064` item type `1`, `0x00E7`, `0x0141`, turned off) and inserts it at index 0. `0x6E77BF82` also calls the builder.
* Every own copy of the first round starts with the rule, and no export has it. The second round's own copies saved with "Update Exchange server" set to Manually don't have it (§4.6). `Options_Own_Read_At_Start` started Outlook 98 with the own copy of `Options_Export_Import`, which already had the rule, and the copy it wrote has it once.
* With the rule taken out, each own copy is its case's export, except ServerRule and the footer's Timestamp in exports made before the window's OK. `Outlook98CorpusTests.testOwnCopyIsTheExportAfterTheNetFoldersRule` checks this for every case.
* Its ServerRule is `1` in every own copy that has it. The upload puts the turned-off rule on the server (§4.6).

**Header, rules and footer.** In all 204 files of the first round: Unknown1–3 `0`, ClearCategoriesRuleCreated `0`, ServerRulesOutOfDate `0`, ServerUpdateMode `2`, both Inbox Assistant fields `1`, and every rule's Flags and RunError `0`. The template directory is `C:\TEMPLATES` in the reply template case (`Actions_0x012F`) and empty everywhere else.

* Exports made before the window's OK have ServerRule `0` and a Timestamp with Status `0` and Date `-109205.0`.
* Own copies have ServerRule `1` on rules for received messages and on `#NET FOLDERS#`, `0` on rules for sent messages, and Timestamp `35065.0`, the machine's clock at the upload.
* The export of `Options_Own_Read_At_Start`, made after start-up with rules already uploaded, has ServerRule `1` and the own copy's Timestamp.
* The samples written by Outlook 98 have ServerRulesOutOfDate `1` ([Rules §4.7](Rules.md#47-values-written-by-each-version)). No case of the first round wrote `1`. The second round's cases saved with "Update Exchange server" set to Manually wrote ServerRulesOutOfDate `1` and ServerUpdateMode `1` (§4.6).

**What the wizard offers** ([Rules Wizard §12.1](RulesWizard.md#121-making-a-rule)). The elements on each page were read from the check list's rows, matched with the definitions' texts in table order. Received rules offered exactly the definitions whose event mask has `0x1`, apart from `0x00E9`; sent rules offered exactly those whose event mask has `0x4`. `0x00E9`'s definition (conditions table `0x6E4553C8`) has event mask `0x1`, item-type mask `0x1` and client-only `1`, like `0x00EB` and `0x00EC`, which were offered. The loops that fill the conditions and exceptions pages leave it out by its parameter kind. Each skips an element of kind `0x18` (`cmp dword ptr [edi+0xC], 0x18` at `0x6E78B981` and `0x6E78BA49`), and `0x00E9` is the only definition of that kind. The second loop also skips kinds `0x19`–`0x1B` when a flag in its frame (`[ebp-0x14]`) is set; `0x00EB` (kind `0x1A`) and `0x00EC` (kind `0x1B`) were offered, so the flag was clear in the runs. What sets the flag wasn't traced, and no definition has kind `0x19`. `0x00E7`, `0x0140`, `0x0141` and `0x0143` have masks `0`.

**The client-only warning** ([Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule), [Outlook bugs §36](OutlookBugs.md#36-outlook-98s-client-only-warning-has-mismatched-quotes)). The text is in `OUTLLIB.DLL` with the mismatched quotes, next to the description's "at least", "at most", "after" and "before". For rules for received messages it appeared exactly when an element's definition has client-only `1`: `0x00D7`, `0x00DF`, `0x00E5`, `0x00EB`, `0x00EC`, `0x012F`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0137`, `0x013F`, `0x0203`, `0x020B` and `0x0211`. It appeared for all 35 cases of rules for sent messages, and for `Rules_NoConditions_Sent`.

**Dates** ([TimeParameter](Parameters/TimeParameter.md)). `Conditions_0x00E1` and `Exceptions_0x020D` ticked After at 15 March 1997. Both store After as `35504.9993` (35504 + 1439/1440, 23:59) and Before, not ticked, as `35504.0`.

**Options and files** ([Rules Wizard §12.3](RulesWizard.md#123-export-import-and-options)).

* The Options button opened dialog 2329. Dialogs 2322 and 2329 are both in `OUTLLIB.DLL`, titled "Options", with the same ten controls: 3200 "Update Exchange server", 3201–3203 Manually, Automatically and Update Now, 3204 "Import and Export", 3205 "Export Rules...", 3206 "Import Rules...", 3207 "Prompt to convert Inbox Assistant rules", OK and Cancel. The dialog's constructor (`0x6E78523E`) passes `0x912` (2322) plus 7, which is 2329, when `0x6E454FE5` returns non-zero, and 2322 when it returns `0`. That function opens an object from a 38-byte entry ID whose provider UID is `{10BBA138-E505-1A10-A1BB-08002B2A56C2}`, and reads from it an undocumented boolean, `0x6632000B` (read at `0x6E45ACD6`). FALSE, or no such property, makes `0x6E454FE5` return non-zero, and Outlook shows 2329. In the runs the property read gave `0`, and every Options button opened 2329. Which object the entry ID names, what sets the property, and what difference between the two dialogs it stands for weren't found; their controls are the same.
* Export Rules, Import Rules, the reply template and the sound use Office's file dialog (`MSO97.DLL`). `OUTLLIB.DLL` holds its titles "Save Exported Rules as", "Import Rules from", "Select a Reply Template" and "Select a Sound to Play", and the filter "Rules Wizard rules (\*.rwz)". Choose Form is Outlook 98's own dialog.
* `Options_Export_Import`: two rules exported, both deleted, and the file imported; the second export was byte for byte the first.
* `Options_Import_Outlook97`: Outlook 97's corpus file `Options/Outlook97_Options_Import_Everything.rwz`, a G0 file of five rules with every element, imported with no message, then exported. The export is 970812, and its rules, elements and values are those of Outlook 97's manifest, including ten DocumentProperty records with their MatchIfMissing. The rule names lost their template names.

**Coverage.** Over the first round, `OUTLLIB.DLL`'s code ran 17,665 blocks, and 9,909 of the 12,586 branch sides on branches it reached were taken. Two ranges were counted around the code found, not by function: the Rules Wizard's windows, `0x6E76C000`–`0x6E790000`, 2,234 of 2,768 sides, and the rule objects and their storage, `0x6E404000`–`0x6E456000`, 2,764 of 3,546.

### 4.6 Running rules and the Exchange server

The corpus's second round ran the rules Outlook 98 made: on mail that arrived, on mail it sent, and on the Exchange server. It ran in the same emulator, on the same MAPI and against the same model of an Exchange server as §4.5. It has 160 cases, each with Export Rules' file, made after the window's OK, and Outlook 98's own copy, 320 files in all ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)). Its cases in Conditions, Actions and Exceptions have names starting with `Run_`; Running, SentRules, RulesInError and Server hold only second-round cases. Case names below leave out `Outlook98_`. This library reads, and writes back byte for byte, all 320 files, and `Outlook98CorpusTests` checks each case's rules against what was typed, and its header values against the case's set-up.

**Two kinds of profile.**

* In the plain `Run_` cases and the Personal Folders cases of RulesInError, Personal Folders was the profile's default store, so the Exchange client downloaded new mail to it and Outlook 98 ran the rules there. "Update Exchange server" was set to Manually before the window's OK, so OK uploaded nothing. A message the rule matched was moved to Archive, a folder in Personal Folders.
* In the `_Server` cases the mailbox was the default store, updates were Automatically, and OK uploaded the rules. A message the rule matched was moved to Projects, a folder in the mailbox.
* A condition or exception case had two messages, one the element matches and one it doesn't. An action case had "Budget review", which the rule's "with Budget in the subject" matches, and "Lunch plans".

**Conditions and exceptions run by Outlook 98** ([Running §3](Running.md#3-condition-tests)). In every Personal Folders case, the 25 conditions (`0x00C8`–`0x00D3`, `0x00D7`, `0x00DC`, `0x00DE`–`0x00E6`, `0x00E8`, `0x00EB`, `0x00EC`) and their 23 exceptions, the message the condition matches went to Archive and the other stayed in the Inbox. For an exception it was the other way round. The messages each case sent are in its `covers`. In `Conditions_Run_0x00E4` and `Exceptions_Run_0x0210` a message "Hello" arrived first, and in Personal Folders no rule ran on it, because it arrived before Outlook had asked for new-mail notifications (next paragraph).

**When Outlook 98 starts to run rules on new mail** ([Running §1](Running.md#1-when-rules-run)). `0x6E476F73` registers the idle task `0x6E45AE5C` at start-up, with an interval of 500 ms (`0x1F4`). The idle scheduler's thread waits ten times the shortest interval among its tasks (`0x6E41A5DB`) before it posts one. The task creates the object (constructor `0x6E45B142`) that asks the default store for `fnevNewMail`, and whose `OnNotify` is `0x6E407C72`. In `Conditions_Run_0x00E4` and `Conditions_Run_0x00D2` the task ran about 6 seconds after Outlook started, by the machine's clock. In the first, "Hello" had been downloaded by then, `OnNotify` was never called for it, and no rule ran on it. In the second, the first message was downloaded after the task, and its rule ran.

**The client-only warning with Personal Folders as the default store** ([Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule)). Every Personal Folders case whose rule moves or copies to Archive got the warning, whatever its condition, as did the rules with a client-only element. The rules with "delete it", "forward it to" or "stop processing more rules" alone, and no client-only element, got none. In the `_Server` cases, whose folder is in the mailbox, only the rules with a client-only element got it, as in §4.5.

**Server forms** ([Server rules §3](ServerRules.md#3-server-forms-of-elements)). Each `_Server` case's rule reached the server's rules table with `PR_RULE_PROVIDER` `RuleOrganizer`. Restriction types below are MS-OXCDATA's, and fuzzy levels are `FL_SUBSTRING` (`0x1`), `FL_PREFIX` (`0x2`) and `FL_IGNORECASE` (`0x10000`).

* `0x00C8`: `PR_MESSAGE_TO_ME` = TRUE. `0x00CA`: `PR_MESSAGE_TO_ME` = FALSE.
* `0x00C9`: `RES_AND` of `PR_MESSAGE_TO_ME` = TRUE, `RES_NOT` of `PR_DISPLAY_TO` containing `;` (`FL_SUBSTRING`), and `PR_DISPLAY_CC` = `""`.
* `0x00CB`: `RES_COMMENT` with the kind `0x60000003` `1`, the entry ID (`0x00010102`), the display name (`0x0001001E`, "Bob Jones") and `PR_DISPLAY_TYPE` `0`, around `PR_SENDER_SEARCH_KEY` equal to the address's search key. `0x00CC`: `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS` around the same comment, testing `PR_SEARCH_KEY`.
* `0x00CD`, `0x00CE`: `RES_CONTENT` on `PR_SUBJECT` or `PR_BODY`, `FL_SUBSTRING | FL_IGNORECASE`. `0x00CF`: `RES_OR` of the two.
* `0x00D0` with "Any": `PR_FLAG_STATUS` = `2`, with no test of the flag's text.
* `0x00D2`: `PR_IMPORTANCE` = `2`. `0x00D3`: `PR_SENSITIVITY` = `3`.
* `0x00DC`: `RES_CONTENT` on `PR_MESSAGE_CLASS`, `FL_IGNORECASE` (whole string), `IPM.Note.Rules.OofTemplate.Microsoft`.
* `0x00DE`: `RES_BITMASK` `BMR_NEZ` on `PR_MESSAGE_FLAGS` with `0x10` (`MSGFLAG_HASATTACH`).
* `0x00E0` with 10 and 100 KB: `RES_AND` of `PR_MESSAGE_SIZE` `RELOP_GT` 10240 and `RELOP_LT` 102400. Its exception `0x020C` is `RES_NOT` of the same `RES_AND`.
* `0x00E1` with After ticked at 15 March 1997: `PR_MESSAGE_DELIVERY_TIME` `RELOP_GT` the `FILETIME` 125029439400000000, which is 15 March 1997 23:59, the After that Outlook 98 stores ([TimeParameter](Parameters/TimeParameter.md)).
* `0x00E2`: `RES_AND` of `PR_MESSAGE_CC_ME` = TRUE, `PR_MESSAGE_RECIP_ME` = TRUE and `PR_MESSAGE_TO_ME` = FALSE. `0x00E3`: `PR_MESSAGE_RECIP_ME` = TRUE. MS-OXOMSG (2.2.1.19) makes that property true only when the mailbox's owner is a To or Cc recipient, and with it set that way the server moved "To me" and left "Bcc me" in the Inbox. The older MAPI reference says it is true for a Bcc recipient too.
* `0x00E4`: `RES_OR` of `PR_MESSAGE_CLASS` = `IPM.Note.Vacation` and `PR_MESSAGE_CLASS` = `__FormName=Vacation Request`.
* `0x00E6` with "example": `RES_AND` of `PR_SENDER_ADDRTYPE` = `SMTP` and `RES_CONTENT` on `PR_SENDER_SEARCH_KEY` with `EXAMPLE`, `FL_SUBSTRING`.
* `0x00E8`: `RES_CONTENT` on `PR_TRANSPORT_MESSAGE_HEADERS`, `FL_SUBSTRING`, without `FL_IGNORECASE`.
* Each exception is `RES_AND` of the rule's `PR_SUBJECT` test and `RES_NOT` of its condition's restriction.
* The client-only conditions `0x00D7`, `0x00DF`, `0x00E5`, `0x00EB` and `0x00EC` add nothing: the rule's restriction is `RES_EXIST` on `PR_MESSAGE_CLASS`. The client-only exceptions `0x0203`, `0x020B` and `0x0211` leave only the `PR_SUBJECT` test.
* Every rule whose elements all have a server form had `PR_RULE_STATE` `ST_ENABLED` (`1`), the server action, and provider data version `1` with no rule after it ([Server rules §2.1](ServerRules.md#21-provider-data)). Every rule with a client-only element had one `OP_DEFER_ACTION` action with the one byte `"1"`, and provider data version `970812` with the rule after it.

**Actions** ([Running §4](Running.md#4-actions)). In Personal Folders, Outlook 98 ran each action. On the server, the server ran move, copy, delete and forward, and Outlook 98 ran the others from the deferred action message.

* "Move it to" (`0x012C`): Personal Folders, moved to Archive; server, `OP_MOVE`, moved to Projects.
* "Delete it" (`0x012D`): Personal Folders, moved to Deleted Items; server, `OP_MOVE` to Deleted Items with `PR_RULE_STATE` `17` (`ST_ENABLED | ST_EXIT_LEVEL`).
* "Forward it to" (`0x012E`) Alice Example (E-mail): Personal Folders, Outlook sent "FW: Budget review" by SMTP and kept a copy in Sent Items; server, `OP_FORWARD` with flavor `0`, and the server sent the message on as "Budget review".
* "Reply using" (`0x012F`) `C:\TEMPLATES\REPLY.OFT`, for mail from lee@example.com: "RE: Budget review" was sent by SMTP to lee@example.com from both stores, and from the mailbox a copy was in Sent Items. The rules files' template directory is `C:\TEMPLATES`. For mail from Postmaster@example.com the reply was sent from both stores too. For mail from Bob Jones's mailbox, an Exchange address, Outlook looked up the sender's whole distinguished name (`/o=Example/ou=Site/cn=Recipients/cn=bob`) with `NspiResolveNames` before sending the reply, and sent it to his mailbox from both stores.
* "Notify me using" (`0x0130`) "New mail from the boss": the New Messages of Interest window opened, in both.
* "Flag message for" (`0x0131`) Follow up in 3 days: `PR_FLAG_STATUS` `2` and `PR_REPLY_TIME` at 00:00 three days after the message arrived, in both. In Personal Folders the message also got named properties: one with "Follow up", two with the same date and one boolean TRUE. Which named properties they are wasn't read from the store's name map.
* "Clear the Message flag" (`0x0132`), on Budget mail that arrived with `PR_FLAG_STATUS` `2` and `PidLidFlagRequest` "Follow up": the message had no `PR_FLAG_STATUS` afterwards, in both.
* "Assign it to the category" (`0x0133`) Business: the message got Keywords `Business`, in both.
* "Play" (`0x0136`) `C:\WINDOWS\MEDIA\DING.WAV`: Outlook played that file, in both.
* "Mark it as" (`0x0137`) High: `PR_IMPORTANCE` `2`, in both.
* "Move a copy to" (`0x0139`): Personal Folders, copied to Archive; server, `OP_COPY`, copied to Projects.
* "Stop processing more rules" (`0x0142`) alone: nothing changed in Personal Folders. On the server the rule had `PR_RULE_STATE` `17` and a deferred action, since it had no server action.
* `Actions_Run_Stop_TwoRules` and its `_Server` case: "First", "assign it to the Business category" and "stop processing more rules", above "Second", "mark it as High importance". Budget review got Business and kept `PR_IMPORTANCE` `1`, so "Second" didn't run. On the server "First" had `PR_RULE_STATE` `17` and "Second" `1`, both with a deferred action.
* "Perform a custom action" (`0x013F`) with Microsoft's AdContac ended Outlook 98 (below).

**Rules for sent messages** (SentRules). Each case ran in Outlook's second session, after `Running_Run_Category`, whose rule is also in its files. Messages were written in Outlook's own form to lee@example.com and sent through the mailbox.

* `0x0131`, `0x0133`, `0x0137` and `0x0138` set `PR_FLAG_STATUS` `2` with `PR_REPLY_TIME`, Keywords `Business`, `PR_IMPORTANCE` `2` and `PR_SENSITIVITY` `3` on "Budget numbers", in the message sent and in its Sent Items copy. "Lunch plans" kept none of them.
* `0x0139` put a copy of "Budget numbers" in Projects. `0x013A` and `0x013B` set `PR_READ_RECEIPT_REQUESTED` and `PR_ORIGINATOR_DELIVERY_REPORT_REQUESTED`. `0x013E` set `PR_DEFERRED_DELIVERY_TIME` 30 minutes after the message was submitted. `0x0142` alone changed nothing.
* `0x013C` Bob Jones added him as a `MAPI_CC` recipient, and the message reached him as well as lee@example.com.
* The conditions `0x00CC`, `0x00CD`, `0x00CF` and `0x00E5` and the exceptions `0x01F8`, `0x01F9`, `0x01FB` and `0x0211`, with "mark it as High importance", set `PR_IMPORTANCE` `2` on the message they match, or don't match for an exception, and not on the other.
* `0x013F` with AdContac ended Outlook 98 (below).
* No rule for sent messages reached the server's rules table.

**Rules in Error** ([Running §5](Running.md#5-errors)).

* `RulesInError_Error_MissingFolder` (Personal Folders): "move it to Archive", OK, Archive deleted, then Budget mail. The Rules in Error window opened with the row "Budget", `Cannot move to the "Archive" folder.`, with double quotes where Outlook 97's text has single ones. The message stayed in the Inbox.
* `RulesInError_Error_MissingFolder_Server`: the same with Projects, uploaded. The server's row for the rule had `PR_RULE_STATE` `3` (`ST_ENABLED | ST_ERROR`) afterwards, and the Rules in Error window opened with "Budget", "Folder to move/copy to doesn't exist", the server's text for the deferred error.
* In both, Export Rules afterwards wrote the rule with Enabled `0`, RunError `1` and the folder unset (empty entry IDs and name). Opening the rule's description then showed "A value in the 'Rule description' box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard." The own copy wasn't written again: it still has Enabled `1` and RunError `0` (`Outlook98CorpusTests.testFailedMove`). So the stored RunError was `1`, not an HRESULT ([§2.5](#25-ruleheader)).
* `RulesInError_Error_MissingTemplate` and its `_Server` case: "reply using" a template that had been deleted. No reply was sent, nothing was shown, and the export had Enabled `1` and RunError `0`.

**"Update Exchange server"** ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)), with the mailbox as the default store and the rule "with Budget in the subject, move it to Projects".

* `Server_Update_Manually`: Options, Manually, OK, then the window's OK. Nothing but `#NET FOLDERS#` (below) reached the server, and both files have ServerRulesOutOfDate `1`, ServerUpdateMode `1`, no `#NET FOLDERS#` rule, and ServerRule `0`.
* `Server_Update_Now`: Options, Manually, Update Now, OK, then the window's OK. The rule reached the server. The own copy has ServerRulesOutOfDate `0`, ServerUpdateMode `2` and `#NET FOLDERS#`; the export made afterwards has `1`, `1`. Both have ServerRule `1`. Which save wrote the own copy wasn't found.
* `Server_Update_BackToAutomatically`: Options, Manually, OK; Options, Automatically, OK; the window's OK. The rule reached the server, and both files have `0`, `2`.
* Every own copy and export of the Personal Folders cases, saved with Manually, has `1`, `1`.

**`#NET FOLDERS#` on the server and in the own copy** ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

* In every case the server's rules table had a row named `#NET FOLDERS#`: `PR_RULE_STATE` `16` (`ST_EXIT_LEVEL`, not enabled), `RES_CONTENT` with `FL_PREFIX` on `PR_SUBJECT` for `#NET FOLDERS#`, one `OP_DEFER_ACTION` with the byte `"1"`, and provider data version `970812` holding the rule (`0x0190`, `0x0064`, `0x00E7`, `0x0141`, turned off). That includes `Server_Update_Manually` and the Personal Folders cases, where nothing else was uploaded. Which step wrote that row wasn't found.
* 67 of the 160 own copies have no `#NET FOLDERS#` rule: the 64 Personal Folders cases of Conditions, Actions and Exceptions, the two Personal Folders cases of RulesInError, and `Server_Update_Manually`. They are exactly the copies saved by the window's OK with "Update Exchange server" set to Manually. Every rule in them has ServerRule `0`.
* The other 93 own copies, every one written when the rules were uploaded, start with the rule, with ServerRule `1` on it and on every rule for received messages. `Server_Update_Manually` has the mailbox as its default store, so the default store doesn't decide it.
* With `#NET FOLDERS#` taken out, each own copy is its case's export, except in the cases `Outlook98CorpusTests.testSecondRoundExceptions` and `testFailedMove` check.

**The footer Timestamp** ([Rules §6](Rules.md#6-rulesfooter)). Every file of the second round has a valid Timestamp: `35065.0`, the machine's clock in the first session, or `35066.0` in the second. That includes the own copies saved with Manually, which uploaded nothing. In `Server_Start_Conflict_Client` and `Server_Start_Conflict_Server` the own copy written in the second session has `35066.0`, and the export made afterwards `35065.0`, the Timestamp of the own copy Outlook read at start-up. In every other case the export has the own copy's Timestamp.

**Starting again** ([Server rules §5](ServerRules.md#5-reading-server-rules-back), [§6](ServerRules.md#6-client-and-server-rules-conflict)). These cases started Outlook 98 again with an earlier case's own copy as its rules file.

* `Server_Start_ReadBack`: started after `Actions_Run_0x012C_Server`, with its rule still on the server. The Rules Wizard window opened with no conflict dialog, nothing was uploaded again (the server's rows kept the first session's provider-data timestamp), and the server moved the new Budget mail to Projects.
* `Server_Start_Conflict_Client`: the same own copy, and a server with no rules. Opening the Rules Wizard window showed dialog 234; Client kept the local rule and uploaded it, with the second session's timestamp in its provider data.
* `Server_Start_Conflict_Server`: the same own copy, and the server of `Actions_Run_0x0139_Server`, holding "move a copy to Projects". Dialog 234; Server replaced the local rule with the server's, "Element 0x0139", which the export has with ServerRule `0` and the own copy with ServerRule `1`. Outlook uploaded it again, with the second session's timestamp in its provider data.
* `Server_Deferred_WhileClosed`: started after `Actions_Run_0x0133_Server` (client-only), with Budget mail delivered while Outlook wasn't running. After the start, the message in the Inbox had the category Business, and the Deferred Action Folder was empty, so Outlook 98 ran the waiting deferred action message and deleted it.
* `Server_Deferred_MoveWhileClosed`: the same after `Actions_Run_0x0139_Server`. The server copied the mail to Projects by itself, and there was no deferred action message.

**Removing the old server rules** ([Server rules §2](ServerRules.md#2-uploading-rules)). `0x6E77F907` is Outlook 98's form of Outlook 97's `0x10035951` ([§3.6](#36-checked-by-running-it)). It gets the table's row count (`QueryPosition`, vtable `+0x24`), fails when the position it was given isn't below the count, seeks to that row from the beginning (`SeekRow`, `+0x28`), sets the columns (`SetColumns`, `+0x1C`) and reads one row (`QueryRows`, `+0x4C`). Its caller removes the row and passes the next position. The table in these runs dropped a removed row at once, as MS-OXCTABL describes, so uploads that found more than one old row left some of them: after `Server_Start_Conflict_Client`, `Server_Start_Conflict_Server`, `Actions_Run_0x012F_FromPostmaster_Server` and the SentRules cases, which all uploaded in a second session, the server had two rows for the same rule, with the new `#NET FOLDERS#` row between them.

**Recipients after a forward or Cc** ([AddressParameter](Parameters/AddressParameter.md)). `Actions_Run_0x012E` forwarded Budget review in Personal Folders. Its own copy, written by OK before the mail came, keeps Alice's eight properties in the address book's order; the export made afterwards has the same eight with `PR_SEARCH_KEY` moved to the front. `SentRules_0x013C_Sent` added Bob Jones as a Cc. Its own copy has his seven properties from the address book with `PR_RECIPIENT_TYPE` `MAPI_TO`; the export has fourteen, in another order, with `PR_RECIPIENT_TYPE` `MAPI_CC`, `PR_TRANSMITABLE_DISPLAY_NAME`, `PR_SMTP_ADDRESS`, `PR_SEND_INTERNET_ENCODING`, and `PR_SEND_RICH_INFO`, `PR_7BIT_DISPLAY_NAME` and `PR_USER_CERTIFICATE` as `PT_ERROR` `MAPI_E_NOT_FOUND`. So running the action changed the recipient list the rule holds in memory, and the next save wrote it. The rest of each file is the same (`Outlook98CorpusTests.testSecondRoundExceptions`).

**AdContac** ([`0x013F`](Elements/0x013F.md#microsofts-adcontac-sample), [Outlook bugs §37](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-98-and-2000)). In `Actions_Run_0x013F`, its `_Server` case and `SentRules_0x013F_Sent`, the sample made the contact and saved it, and its move to the folder picked, the default Contacts folder, failed with "Can't move the items.", source "Microsoft Outlook". MFC's `COleDispatchException` wasn't caught, and Outlook 98 ended in all three.

* What follows depends on the process's top-level exception filter. The sample's C run-time sets one when the DLL loads (`SetUnhandledExceptionFilter` at `ADCONTAC.DLL+0xE4AC`); it calls `abort`, which shows "Runtime Error! … abnormal program termination" and ends the process with exit code 3. That was seen in a trial run.
* `MSO97.DLL` sets its own filter around one of its routines and then sets none (the calls at `MSO97.DLL+0x1250EC` and `+0x125171`). Once that routine has run after the sample loaded, there is no filter: `RaiseException` (`0xE06D7363`, Visual C++'s exception code) reaches `UnhandledExceptionFilter`, Windows shows its application error box, and the process ends with exit code `0xE06D7363`. All three corpus runs ended that way.

* **The contact's name in a rule for sent messages.** The sample reads `PR_SENT_REPRESENTING_NAME`, `PR_SENT_REPRESENTING_ENTRYID`, `PR_SENT_REPRESENTING_ADDRTYPE` and `PR_SENT_REPRESENTING_EMAIL_ADDRESS` (`ADCONTAC.DLL` `0x100018F0`), and copies each value only when the property is there. The variables it copies them to are never given a first value. A rule for sent messages runs before the message is submitted, and the server sets these properties at submission (MS-OXOMSG 3.3.5.1.3.1), so in `SentRules_0x013F_Sent` the contact's name was whatever was in memory. In the two cases for received messages it was "Bob Jones".

**Dialogs.** Outlook 98's Options button opened dialog 2329 in both kinds of profile; §4.5 says why. The conflict dialog was 234.

**Coverage.** Measured as in §4.5. Over the second round, `OUTLLIB.DLL`'s code ran 43,237 blocks, 508,993 bytes or 11.2% of its `.text`, of which 25,806 blocks hadn't run in the first round; 25,984 of the 33,088 branch sides on branches it reached were taken (78.5%). In the Rules Wizard's windows, `0x6E76C000`–`0x6E790000`, it took 3,054 of 3,762 sides and ran 58.6% of the range's bytes; in the rule objects and their storage, `0x6E404000`–`0x6E456000`, 5,670 of 7,046 sides and 29.6% of the bytes. Over both rounds together: 43,471 blocks and 11.2% of `.text`; 26,095 of 33,196 sides; the wizard's windows 3,147 of 3,862 sides and 60.4% of the bytes; the rule objects 5,682 of 7,046 sides and 29.6%. The first round alone ran 4.5% of `.text`, 47.4% of the wizard's range and 14.9% of the rule objects' range.

### 4.7 Making rules, files, conversion and failures

The corpus's third round made and changed rules in every way the Rules Wizard offers, damaged the rules files, stopped the Exchange server, converted Inbox Assistant rules and made actions fail. It ran in the same emulator, on the same MAPI and against the same model of an Exchange server as §4.5 and §4.6. It has 326 cases ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)). Case names below leave out `Outlook98_`.

| Section | Cases | What they do |
|---|---|---|
| Rules | 81 | The first page's types, unset values, names, Back and Cancel, the questions at Finish, Create Rule |
| Window | 41 | Copy, Delete, Rename, Modify, the order, the check boxes, Cancel |
| Files | 78 | Export Rules and Import Rules, damaged files, the file's name, failed saves |
| Unavailable | 8 | The Exchange server stopped at different times |
| OtherClients | 10 | Server rules another client wrote, left alone or read back |
| Conversion | 44 | Inbox Assistant rules converted |
| Running | 23 | Date spans at their edges, and actions that fail |
| Loaded | 9 | Files with elements the wizard doesn't offer |
| OldBugs | 32 | Outlook 97's bugs tried in Outlook 98 |

**The files.** 321 of the cases have both Export Rules' file and Outlook 98's own copy. Five have only the own copy, because no rule was left to export: `Conversion_BareKeys`, `Conversion_Yes_Cancel_Yes`, `OldBugs_Convert_NoProviderData`, `Window_Cancel_New` and `Window_DeleteAll`. That makes 647 files, and this library reads them and writes them back byte for byte. `Outlook98CorpusTests` compares each own copy with its export, and `testThirdRoundOwnCopies` holds the cases where they differ and why. `Damaged` holds 34 more files: 32 that Outlook 98 was given in the damaged-file cases, and two that it left cut short itself, on a full disk (`Files_Save_DiskFull_Grows`) and after an address MAPI refuses (`OldBugs_Import_RefusedType_Save`). This library refuses 30 of them and reads four, which are VersionStamp 970813 and the 11 extra bytes, each as the imported file and as Outlook's own (`testDamagedFiles`). The library and Import Rules differ on two kinds of file. Outlook 98 refuses 970813, and it imports files with a missing or cut footer or a wrong count, which the library refuses.

**Making a rule** ([Rules Wizard §12.5–12.10](RulesWizard.md#125-the-types-of-rule-on-the-first-page)).

* The question about changing the type is string 59195, passed at `0x6E78C44D`–`0x6E78C46B`. "Any changes made to this rule are not yet saved…" is string 59285, at `0x6E78C3B2`.
* The question at OK about "stop processing more rules" is string 57346, shown at `0x6E77B600`. The test for it is `0x6E76CF90`.
* The messages about an empty name are strings 59279, in Rename, and 59280, in the wizard.
* No case showed string 59188 ("Changing the item type of this rule will make other selected conditions and/or actions invalid. Do you wish to Continue anyway?") or string 59171 ("Do you want to save changes to the rules?").
* String 59281, "(client-only)", is what the window adds to a client-only rule in its list.

**The rules file** ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

* `0x6E453D80` changes the characters a file name can't hold. The device names are in a table at `0x6E453FD0`. Its test for a double-byte character, `0x6E3F9CDB`, passes its argument to the system's test, and the caller gives it the string's address instead of the character ([Outlook bugs §35](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name)).
* `0x6E4546C7`, which builds the path (§4.5), also copies Outlook 97's file from the Windows folder when there is no file at that path.
* The file written when the window first opens has 162 bytes and holds only `#NET FOLDERS#`.
* "There was an error reading your rules: bad schema" is string 59232. An element Outlook 98 doesn't define gives it too, when the file is Outlook's own (`Loaded_Startup_UnknownID`).

**Enabled `3` after a failed save** ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-gives-each-rule-the-onoff-state-of-the-rule-below-it)). `0x6E452EBE` returns a row's on/off state. It reads the row's item data from the list box (`LB_GETITEMDATA`, `0x199`) and combines it with a mask that `0x6E452EEC` makes from the same data. For a row that isn't there Windows returns `LB_ERR` (`-1`), and the result is `3`. `testSavesThatFailed` and `testEnabledAfterAFailedSave` check the files.

**The Exchange server** ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached), [§5](ServerRules.md#5-reading-server-rules-back)).

* `Unavailable_Upload` stopped the server during an upload, and the rule being uploaded was saved turned off. With the server back, opening the window again didn't upload it. `Unavailable_OK` and `Unavailable_Open_Window` stopped it before, and the rules were uploaded when the window next opened with the server up (`testRulesThatWerentUploaded`).
* `OtherClients_ReadBack_Unread_Ends` and `ReadBack_MarkAsRead_Ends` chose Server in the conflict dialog for a rule with a test of `MSGFLAG_READ`, or with `OP_MARK_AS_READ`. Outlook 98 ended with exit code `0xC0000005`, on a read of address `0x10` at `0x6E40685A`. `Conversion_UnreadOnly_Ends` and `Conversion_MarkAsRead_Ends` ended at the same place.

**The Inbox Assistant conversion** ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). The question is dialog 2323, with controls 3300 to 3304.

* `Conversion_Ten` had 10 rules on the server and converted 5. `Conversion_Fifty` had 51 and converted 26. The model's rules table drops a deleted row at once, as MS-OXCTABL 3.1.1 describes, and Outlook 98 then goes on to the next position (§4.6). Most of the other cases have an extra rule after each one, for Outlook to pass over.
* "I want to use the Inbox Assistant instead" sets bit `0x4000` of the `DWORD` at offset 12 of the `Settings` value of `HKLM\Software\Microsoft\Office\8.0\Outlook`.
* The reasons a rule wasn't converted are strings 59530 to 59534, of which 59533 ("Inbox Assistant rule #%1 failed to import; it has a reply template that is not yet supported.") never appeared. "Some Inbox Assistant rules could not be converted." is string 59275. The question after Cancel is string 59537.
* The messages about a full server are strings 59208 ("There is not enough space on the Microsoft Exchange Server to store your rules. …") and 59536 ("There is not enough space on the Microsoft Exchange Server to store all of your rules. …").

**Running rules** ([Running §5](Running.md#5-errors), [`0x00E1`](Elements/0x00E1.md#running)).

* The six `Running_Dates_` cases had messages received one second to either side of each edge, in Personal Folders and in the mailbox. With After 15 March 1997 and Before 20 March 1997, Outlook 98's client matched the messages received from 23:58:30 on 15 March to 00:00:29 on 20 March, and not those of 23:58:29 and 00:00:30. The server matched from 23:59:01 on 15 March to 23:59:59 on 19 March, and not 23:59:00 or 00:00:00.
* The client's size test, `0x6E770141`, divides `PR_MESSAGE_SIZE` by 1024, drops the remainder, and refuses only a result above Maximum or below Minimum. It includes both bounds, and the server form leaves them out. No mail of a size at a bound was run.
* In `Running_Fails_Copy_ThenDelete` the copy failed and the "delete it" after it ran. The rule also ran on the next message. In `Running_Fails_Copy_Twice` a copy was the only action, and the rule didn't run on the next message. Both exports have Enabled `0`, RunError `1` and the folder unset (`testFailedCopiesAndMoves`).

**Elements the wizard doesn't offer.** The Loaded cases changed an element's ID in an exported file and imported it.

* `Loaded_Import_Hidden` imported `0x00E7`, `0x00E9`, `0x0140`, `0x0141` and `0x0143`, each in a rule of its own. The rule with `0x0140` wasn't uploaded. On the server, `0x00E7`'s rule had `RES_CONTENT` with `FL_PREFIX` on `PR_SUBJECT` and `OP_MOVE`. `0x00E9`'s had `RES_EXIST` on `PR_MESSAGE_CLASS`, one `OP_DEFER_ACTION` and `PR_RULE_STATE` `17`. The rules with `0x0141` and `0x0143` had one `OP_DEFER_ACTION` and `PR_RULE_STATE` `1`.
* `Loaded_Import_UnknownIDs` tried `0x00D4`, `0x00D5`, `0x00DA`, `0x00DB`, `0x00DD`, `0x0200`, `0x0201`, `0x0206`, `0x0207`, `0x0209` and `0x013D`, one file for each. Import Rules refused every one.
* `Loaded_Import_0x00EA` has `0x00EA` with "Junk Senders" and with no parameter. Both were exported as `0x00EB` with "Junk Senders" (`testCopiesOutlookReadAndExported`).

**Outlook 97's bugs** ([Outlook bugs](OutlookBugs.md)). What each OldBugs case showed is in the bug's own section. The addresses are these:

* §9, a custom action's Location: `0x6E409155`.
* §17, a property type MAPI refuses: describing the rule ends Outlook 98 on a read of address 0 at `0x6E778AAA`. When the rule isn't described, the save leaves a file of 395 bytes.
* §22, Modify on a rule with no event: a read of address 4 at `0x6E78AEF9`.
* §24, uploading a person test with no people: a read of address 0 at `0x6E7780C1`.

**Coverage.** Measured as in §4.5.

| | Round 3 | Rounds 1 to 3 | Rounds 1 and 2 |
|---|---|---|---|
| `.text`: blocks run, share of its bytes | 40,577, 10.5% | 48,036, 12.3% | 43,471, 11.2% |
| `.text`: branch sides taken, of those on branches reached | 24,970 of 31,200 | 29,154 of 36,398 | 26,095 of 33,196 |
| Rules Wizard's windows, `0x6E76C000`–`0x6E790000`: share of bytes | 65.9% | 73.8% | 60.4% |
| Rules Wizard's windows: branch sides | 3,973 of 4,568 | 4,345 of 4,998 | 3,147 of 3,862 |
| Rule objects and storage, `0x6E404000`–`0x6E456000`: share of bytes | 30.7% | 31.4% | 29.6% |
| Rule objects and storage: branch sides | 5,924 of 7,274 | 6,066 of 7,424 | 5,682 of 7,046 |

The third round ran 4,565 blocks, 51,684 bytes, that the first two didn't.

**What isn't known.** Export Rules to a file that another program has open says "Unable to write to ; it is read-only or someone else has it open.", with no name before the semicolon. Whether Outlook 98 leaves the name out on every computer isn't known. Exchange 5.5's own rules table is in §4.8.

### 4.8 The junk filter, the assistants and size bounds

The corpus's fourth round ran what the first three had left: the junk filter, server rules with an out-of-office reply or a bounce, the Exchange assistants opened from Outlook 98's Tools menu, mail exactly at the bounds of a size range, and an Exchange server whose rules table keeps its rows. It ran in the same emulator, on the same MAPI and against the same model of an Exchange server as §4.5 to §4.7. It has 128 cases ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)). Case names below leave out `Outlook98_`.

| Section | Cases | What they do |
|---|---|---|
| JunkFilter | 64 | The rules the filter makes, what it marks, its lists, and the conditions `0x00EB` and `0x00EC` |
| ServerActions | 8 | `OP_OOF_REPLY` and `OP_BOUNCE`, converted and read back |
| Assistants | 41 | The Inbox Assistant, the Out of Office Assistant and the Add-In Manager |
| SizeBounds | 6 | Messages just under, at and just over the bounds of a size range |
| KeptRows | 9 | A rules table that keeps its rows, beside the one that drops them at once |

**The files.** 102 cases have both Export Rules' file and Outlook 98's own copy. The other 26 have only the own copy, which holds `#NET FOLDERS#` alone, because Outlook had no rules of its own to export. That makes 230 files, and this library reads them and writes them back byte for byte. `Outlook98CorpusTests.testFourthRoundOwnCopies` compares each own copy with its export, `testJunkFilterRules` checks the rules the filter makes, and `testHeaderValues` their Flags.

**The junk filter** ([Storage §2.3](Storage.md#23-outlook-98s-junk-filter)).

* The Organize pane shows `ORG.HTM` with Internet Explorer 4, which the emulator doesn't have. The cases call Outlook's own handler for the page's links, with the commands the page's script sends.
* `On_Color` and `Adult_On_Color` made only Exception List. `On_Move`, `Adult_On_Move` and `Both_On_Move` made the others above it. `Off`, `On_Again`, `One_Off`, `Change_ToColor`, `Change_ToMove`, `Change_Folder` and `Delete` changed the feature afterwards. `Folder_Cancel` cancelled Create New Folder.
* In `Folder_Named` the new folder was named "Spam". The own copy has the folder's entry ID with the name "Junk E-mail", and the export has "Spam" (`testFolderNamedByTheUser`).
* `Words` sent messages with no word of the lists, with one of each list, with both and in capitals, and `Words_AdultOnly` did so with only Adult Content messages turned on. `Subject_Pairs` and `Digits` tested the pairs of words in the subject and the addresses that start with digits. `Set_Before` sent messages with `0x10830003` already set. Each case read the property back from the message.
* `List_` cases wrote the three text files, and `Dialog_` and `Menu_` cases had Outlook write them.
* `No_Rules` deleted Exception List, and the filter no longer ran. `No_Exception_Rule` then added a client-only rule without a junk-mail condition, and it ran again. `List_Exception_Off` turned Exception List off, and it still ran.
* `Condition_Junk_NotOn` and `Condition_Adult_NotOn` had the feature never turned on, and the filter ran for the rule's condition. In the two `_RuleOff` cases the rule was turned off, and it didn't run. Nor did it in `Other_Rule`, whose client-only rule has neither condition.
* `Words_Disabled`, `Offered_Disabled`, `Menu_Disabled` and the `Condition_*_Disabled` cases set `Disable` under `HKCU\Software\Microsoft\Office\8.0\Outlook\JunkEmail`.
* `Mailbox_Color`, `Mailbox_Both` and `Mailbox_Moved` had the mailbox as the default store. The three rules were `RuleOrganizer` rows with `PR_RULE_USER_FLAGS` `0`, `RES_EXIST` on `PR_MESSAGE_CLASS` and `OP_DEFER_ACTION` with the byte `"1"`. The provider data holds the rule, with its Flags.
* That Modify and Copy are disabled was seen in a session that isn't one of the cases.

**`OP_OOF_REPLY` and `OP_BOUNCE`** ([Server rules §5](ServerRules.md#5-reading-server-rules-back), [§7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). The `Convert_` cases answered Yes to converting them, and the `ReadBack_` cases Server in the conflict dialog. In all eight, Outlook 98 ended with exit code `0xC0000005` at `0x6E40685A`, where it ended for `OP_MARK_AS_READ` (§4.7). The rules file was as the last OK had left it.

**The assistants** ([Exchange assistants](ExchangeAssistants.md), [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

* `EMSUIX32.DLL` is version 8.1.2174.0.
* The 15 `Inbox_` cases made, edited, moved, turned off and deleted rules, with each of the dialog's conditions and actions. The 19 `Oof_` cases repeat Outlook 97 cases and were checked against the bytes Outlook 97 gave.
* `Instead` and `Own_Rules` read `Settings` after each choice. Bit `0x4000` of the DWORD at offset 12 was clear after "I want to use the Inbox Assistant instead" and after "Rules Wizard" was cleared in the Add-In Manager, and set after it was ticked.
* `Wizard_Yes` converted nothing, because the model server gives an error for the missing `PR_RULE_PROVIDER_DATA` ([Outlook bugs §13](OutlookBugs.md#13-outlook-97-and-98-cant-convert-the-inbox-assistants-own-rules)). `Instead_Edit` had a rule with provider data, edited in the Inbox Assistant, and converted it.

**Size bounds** ([`0x00E0`](Elements/0x00E0.md#running)). Each case had 11 messages of 10239, 10240, 10241, 11263, 11264, 12287, 12288, 12289, 13311, 13312 and 13313 bytes, by the `PR_MESSAGE_SIZE` the store gives, and rules for 10 to 12 KB. `Size` moved those from 10240 to 13311, and `Size_Except` the other three. In `Size_Server` and `Size_Except_Server`, whose action is a category, the server's restriction was `RELOP_GT` 10240 and `RELOP_LT` 12288, or `RES_NOT` of that, and Outlook tested what the server handed back. 10240, 12288, 12289 and 13311 got no category in either.

**A rules table that keeps its rows** ([Server rules §2](ServerRules.md#2-uploading-rules), [§7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). The model server was run with a rules table that gives the rows it had when it was opened until it is closed.

| Case | Table keeps its rows | Table drops a row at once |
|---|---|---|
| Ten Inbox Assistant rules converted | All ten, and none left on the server | 5 of 10 (`Conversion_Ten`, §4.7) |
| Two rules uploaded, one renamed, and uploaded again | Each rule once | The old "Second" stays |
| Read back with Server, a rule added, and uploaded | "Third", "First" and "Beta" once each | "First" twice |
| The junk filter turned on and off, then the Rules Wizard opened | No conflict dialog | The conflict dialog, because of a row that stayed |

**Coverage.** Measured as in §4.5.

| | Round 4 | Rounds 1 to 4 | Rounds 1 to 3 |
|---|---|---|---|
| `.text`: blocks run, share of its bytes | 41,439, 10.8% | 56,181, 14.5% | 48,036, 12.3% |
| `.text`: branch sides taken, of those on branches reached | 25,736 of 32,476 | 34,131 of 42,462 | 29,154 of 36,398 |
| Rules Wizard's windows, `0x6E76C000`–`0x6E790000`: share of bytes | 39.2% | 76.2% | 73.8% |
| Rules Wizard's windows: branch sides | 2,392 of 2,886 | 4,583 of 5,242 | 4,345 of 4,998 |
| Rule objects and storage, `0x6E404000`–`0x6E456000`: share of bytes | 34.8% | 36.1% | 31.4% |
| Rule objects and storage: branch sides | 6,475 of 8,068 | 6,833 of 8,354 | 6,066 of 7,424 |

The fourth round ran 8,145 blocks, 98,136 bytes, that the first three didn't.

**What isn't known.**

* The Organize pane's page and the colors it gives messages weren't seen.
* Exchange 5.5's own rules table wasn't checked, so it isn't known whether it drops a deleted row at once, or what it gives for a missing `PR_RULE_PROVIDER_DATA`. [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) has what Microsoft's documents say.
* `Inbox_Move_Personal` showed "The operation failed." after the Inbox Assistant's OK, though the rule was saved. The error came from Outlook's own work on its "Reminders" folder: when Personal Folders opens, it deletes that folder on the server and then tries to open it. Whether that happens with a real server isn't known.

## 5. Outlook 2000

The CD image (an Alcohol 120% `.mdf`, a Turkish Outlook 2000) stores raw 2448-byte sectors with 2048 data bytes at offset 16. `PFILES/MSOFFICE/OFFICE/OUTLLIB.DLL` holds the code. From Outlook 2000 on, the UI strings and dialogs are in a separate resource DLL (`1055/OUTLLIBR.DLL` for Turkish), with the same string IDs as before.

* **Serialization.** Serializers now take the stream's version as an argument. The only version checks on fields are the same as Outlook 98's ([Rules §3.4](Rules.md#34-version-dependent-fields)), so the Outlook 2000 format adds no fields. Every structure in this document was checked against Outlook 2000's code: header (`0x3A528E9B`), rule (`0x3A52830D`), element list (`0x3A528426`), element (`0x3A528652`), and every parameter kind. Apart from the differences noted in each section (marked **[O2000]**), they match.
* **Save version** (`[rules + 0x130]`). 970812 for a new profile, the loaded stamp (at least 970102) after a load, and 980413 once the user accepts a rule that needs it ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)). The check that a rule can be saved at a version is `0x3A526103`, which asks each element's definition (`0x3A526149`).
* **Version check** (`0x3A529056`). A stamp of 1000000 or more is refused, and a stamp newer than 980413 gets a warning.
* **Element reader** (`0x3A5286D9`). It reads the ID, rewrites `0x00EA` (older form of junk senders) as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), looks up the definition (`0x3A52663B`: conditions `0x00C8`–`0x00EE`, actions `0x012C`–`0x014A`; anything else fails the load), then reads NumberOfParameters as a **count** and that many parameters. The writer writes the count of the element's parameter list, or at most 1 at version 970812.
* **Built-in rules** (`0x3A8723C6`, table at `0x3A4FE7E0`). The junk-mail rules and their flags ([Rules §5.2](Rules.md#52-rule-flags)). The `#NET FOLDERS#` rule is created by `0x3A528163`: elements `0x00E7` and `0x0141`, added to the rules, and found again by name.
* **Running client rules** (`0x3A873D94`). The action switch is at `0x3A873EF9`. A failing action sets RuleHeader RunError to `1` and disables the rule ([Rules §5.1](Rules.md#51-ruleheader)).
* **Download Options** (dialog 1129, `0x3A86F375`). Builds the large-message rule with Flags `0x40`.
* **Definition tables** (40-byte records, the same layout as Outlook 98's): item type `0x3A5271A8`, conditions `0x3A5271D0` (29), actions `0x3A527658` (28), exceptions `0x3A527AB8` (24), event `0x3A527E78`.
* **New elements:** `0x00ED` (relevance range, client-only), `0x00EE` ("through the *specified* account") and `0x0214` (account, client-only), `0x0144` (redirect), `0x0145` (add to relevance, client-only), `0x0146` (server reply), `0x0147` (forward as attachment), `0x0148` (print, client-only), `0x0149` (start application, client-only) and `0x014A` (permanently delete, client-only). "Play a sound" (`0x0136`) moved to a new parameter class with the same layout.
* **Parameter factory** (jump table `0x3A5269F4`, kinds 1–`0x20`). New kinds: `0x1C` add to relevance (Reserved, u32), `0x1D` server reply (Reserved, entry ID, String), `0x1E` account (Reserved, String, String), and `0x1F`/`0x20` sound and application paths (Reserved, String). Every other kind's layout is unchanged from Outlook 98.
* **Server forms** (condition switch `0x3A525315`). The conditions with no server form are the same as in Outlook 98 and 2002: `0x00D1`, `0x00D7` ("assigned to *category* category"), `0x00DA` ("sent to *people or public group* as Cc"), `0x00DB` ("sent to *people or public group*"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and everything from `0x00E9` ("from senders on my *Exception List*") on ([§4.1](#41-server-forms-of-elements)).
  * `0x00D6` and `0x00D8` share the handler of "from" (`0x00CB`); `0x00D9` now has its own.
  * The actions with a server form are those of Outlook 2002's table ([§6.3](#63-exchange-server-rules)): move (`0x012C`, and `0x0134`), copy, delete, forward (`0x012E`, and `0x0135`), redirect (`0x0144`), forward as attachment (`0x0147`), have server reply (`0x0146`) and stop processing (`0x0142`).
* **Client conditions** (`0x3A873784`). The same design as Outlook 98's ([§4.4](#44-running-client-rules)), and the same tests except for `0x00E6` ([§5.3](#53-running-rules-and-the-exchange-server)), including `0x00E9` ("from senders on my *Exception List*"), which matches every message (`0x3A8739AF`), plus relevance (`0x00ED`).
* **Client and server rules conflict** (`0x3A884321`). The same check as Outlook 98's ([§4.3](#43-client-and-server-rules-conflict)): the newest server timestamp (`0x3A87EF19`) against the footer Timestamp, then dialog 234 (`0x3A88F2D7`).

### 5.1 The English build

An English Outlook 2000 CD (part number X04-85647) has a different build, `OUTLLIB.DLL` 9.0.0.2711 of 12 March 1999 (base `0x3A420000`, SHA-256 `5a17c187c1101615add704531931870f6e2de615eae8d88a9d31d162f13cda3e`), with `OUTLOOK.EXE` 9.0.0.2416. The addresses above are the Turkish CD's, and those below and in §5.2 and §5.3 are this build's.

* **Definition tables.** Conditions `0x3A497648` (29, starting with `0x00EE`), actions `0x3A497AD0` (28), exceptions `0x3A497F30` (24). They define the same elements as the Turkish build's.
* **Account elements.** `0x3A874E62` and `0x3A441CE0`: `0x00EE` and `0x0214` are offered only when the mail support isn't Corporate or Workgroup.
* **Redirect and server reply.** `0x3A4969E2`: `0x0144` and `0x0146` are offered only when the store has Exchange server rules.
* **Importing.** `0x3A885DB5` keeps the file's stamp in the window when it is higher than the save version, and `0x3A885560`, on OK, makes it the save version ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* **An account's value** (`0x3A883D65`). Outlook looks AccountStamp up as an account ID in the Internet Account Manager and takes that account's current name. When it finds none, it clears both strings.
* **Filling the pages.** The loops at `0x3A895713` and `0x3A8957EF` leave out parameter kind `0x18` (`0x00E9`), as Outlook 98's do, and kinds `0x19`–`0x1B` when a flag is set.
* **Parameter factory.** Jump table `0x3A496FC4`. Kinds `0x1A` and `0x1B` (the lists of `0x00EB` and `0x00EC`) are made by `0x3A8745CE` and `0x3A87463F`.

### 5.2 Checked by running it

The English build was run in the same x86 emulator as Outlook 97 and 98 (§3.6, §4.5), inside Outlook 2000 as its Windows Installer package installs it for Corporate or Workgroup mail support on Windows NT 4.0. It used the MAPI and Exchange client from the CD (`MSMAPI32.DLL`, `MSPST32.DLL`, `CONTAB32.DLL`, `EMSMDB32.DLL`, `EMSABP32.DLL`, `EMSUI32.DLL`), against the same model of an Exchange server. The custom action was Microsoft's `AdContac.dll`. The machine's clock started at 1 January 1996, 00:00.

No product key was used. Outlook 2000 asks for one on its first start and ends when it isn't given (`TerminateProcess(1)` in `MSO9.DLL`, which returns to `0x30CD0EDA`), so the runs didn't use an unregistered copy. The Windows Installer model reported a made-up registration instead: a user name and the product ID `50609-000-0000000-00000`, whose digits after the first group are all `0`. Every Outlook 2000 result in this section and in [§5.3](#53-running-rules-and-the-exchange-server) depends on it. Office's licence verification still said "Required registry information is missing and this application cannot run." at every start, and `MSO9.DLL` ended Outlook some time later. That ended this round's one case with "have server reply using *a specific message*" (`0x0146`) before its export. The second round's case has a file ([§5.3](#53-running-rules-and-the-exchange-server)).

**The corpus.** The first round has 138 cases with 274 files (`Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus`, [list](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)): each element the wizard offers alone in a rule, the types of rule on the first page, rules with no conditions, export and import, and the version stamps. 134 cases have Export Rules' file, all have Outlook 2000's own copy, and two also have a file exported as "Outlook 98 Compatible Rules Wizard rules". The four without an export ended with no rules in the window. This library reads every file and writes it back byte for byte.

**Compared with Outlook 98.** 111 cases are also in Outlook 98's corpus, with 222 files. All have the same length, and 194 are the same byte for byte except for the footer's Timestamp. The other 28 differ in entry IDs, in the ID the mailbox gave a named property (`0x8043` where Outlook 98's had `0x800E`), or in the letters' case of the template's path.

**Header, rules and footer.** In every file: Unknown1–3 `0`, ClearCategoriesRuleCreated `0`, ServerRulesOutOfDate `0`, ServerUpdateMode `2`, and both Inbox Assistant fields `1`. Exports have a Timestamp of `-109205.0` and own copies `35065.0`, the machine's clock at the upload. One export has `35065.0` too: `Options_Own_Read_At_Start`, made from rules that had already been uploaded.

**Version stamps** ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).

| Cases | Export | Own copy |
|---|---|---|
| Rules that Outlook 98 can hold | 970812 | 970812 |
| `Actions_0x0144`, `0x0147`, `0x0148`, `0x0149`, `0x014A`; the six `Versions_Words_…` cases with two words; `Versions_Repeated_…` | 980413 | 980413 |
| `Versions_Kept_After_Delete`: the "print it" rule deleted | 980413 | 980413 |
| `Versions_Import_98_After_2000`: a 970812 file imported beside a "print it" rule | 980413 | 980413 |
| `Versions_Import_2000_Yes`, `Versions_Import_Stamp980413`: a 980413 file imported, exported before OK | 970812 | 980413 |
| `Versions_Import_Stamp980412`, `Versions_Import_Stamp980414` | 970812 | The file's stamp |
| `Versions_Import_2000_No`, `Versions_Import_Stamp1000000`: nothing imported | None | 970812 |

`Versions_Import_2000_Yes`'s export has no rules, and its own copy has the "print it" rule. `Versions_Export_For98` exported three rules as "Outlook 98 Compatible": the file, `…_File98.rwz`, has two, without the "print it" one, and one of the two words.

**The account elements.** `Versions_Import_0x00EE` and `Versions_Import_0x0214` imported a file with both strings filled in. The rule came in with no account, and OK refused it, because the Internet Account Manager isn't installed for this kind of mail support and the lookup at `0x3A883D65` found nothing. A lookup that finds an account wasn't run.

**The junk list's name** ([Outlook bugs §39](OutlookBugs.md#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition)). `0x3A88E3EF`, called from `0x3A88DA8C`, `0x3A896CBD` and `0x3A896D81`, adds an element's row to a list box (`LB_ADDSTRING`, `0x180`). For `0x00EB` and `0x00EC` only (`0x3A88E400`–`0x3A88E413`), it first makes a new parameter with `0x3A496EED` (at `0x3A88E41B`) and adds it to the element, without checking whether the element has one. How often the lists are filled, and so the number of copies, was only counted in the runs.

### 5.3 Running rules and the Exchange server

The corpus's second round ran the rules Outlook 2000 made: on mail that arrived, on mail it sent, and on the Exchange server. It ran the same build in the same emulator, against the same model of an Exchange server as §5.2, with Internet Explorer 5's `MLANG.DLL` (5.00.2314.1000) from the same CD added. It has 204 cases, each with Export Rules' file and Outlook 2000's own copy, 408 files in all ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)). Its cases in Conditions, Actions, Exceptions and SentRules have names with `Run_`; RulesInError, Server and OldBugs hold only second-round cases. Case names below leave out `Outlook2000_`. This library reads, and writes back byte for byte, all 408 files, and `Outlook2000CorpusTests` checks each case's rules against what was typed.

**The licence verification.** As in §5.2, no product key was used, Outlook was given the same made-up registration, and the check itself was left as it is. It ended Outlook in 335 sessions: an idle task (`0x30946E2D` in `MSO9.DLL`, through `0x30AD7BA7` and `0x30CD0E95`) calls `TerminateProcess`, which returns to `0x30CD0EDA`. This shaped the cases and limits what they show:

* The rules were made and saved in one session, and the mail arrived in later ones, each started with the rules file, profile, server and Personal Folders file the one before left.
* With Personal Folders as the default store, each of these sessions had one message and no export afterwards. The files are from the session that made the rules, so no file shows what a failed action does to a rule. RunError and Enabled after an action were read from Outlook's memory.
* Mail was sent through Outlook's object model (`CreateItem` and `Send`), not from its message form.

**Two kinds of profile.** They are Outlook 98's ([§4.6](#46-running-rules-and-the-exchange-server)): Personal Folders as the default store with updates Manually and the folder Archive in the plain `Run_` cases, and the mailbox with updates Automatically and the folder Projects in the `_Server` cases. The messages are also the same.

**Conditions and exceptions** ([Running §3](Running.md#3-condition-tests)). The 25 conditions the wizard offers for received messages (`0x00C8`–`0x00D3`, `0x00D7`, `0x00DC`, `0x00DE`–`0x00E6`, `0x00E8`, `0x00EB`, `0x00EC`) and their 23 exceptions gave the right result for both messages in both stores.

* The size conditions (`0x00E0`, `0x020C`) are the exception: only their uploaded rows were checked in the mailbox, because the model server doesn't keep `PR_MESSAGE_SIZE`.
* `0x00E6` and `0x0212` (`0x3A878300`): the routine puts the words in capitals and looks for them in the sender's search key, without testing `PR_SENDER_ADDRTYPE`. With "example", `Conditions_Run_0x00E6` moved a message from Bob Jones, whose search key is `EX:/O=EXAMPLE/…`, and in `Conditions_Run_0x00E6_Server` the server left it in the Inbox ([Outlook bugs §40](OutlookBugs.md#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address)).
* `0x00E9` (`0x3A8739AF`), in a rule from a file, matched an ordinary message, one from someone else with the user in Cc, and one with the junk-mail property (`0x1083`) `3`.
* `0x00CD`, `0x00CF` and `0x01F9` with the words "alpha" and "beta" (the `Run_Words_…` cases) treated a message with either word as a match, and not one with neither.

**Server forms** ([Server rules §3](ServerRules.md#3-server-forms-of-elements)). 59 of the uploaded cases that Outlook 98's second round also has gave the same condition, actions, state, level and user flags as there. These differ or are new:

* `0x00E4` and `0x0210`: an `RES_OR` with one test, `RES_CONTENT` on `PR_MESSAGE_CLASS` with `FL_PREFIX | FL_IGNORECASE | FL_LOOSE`. A message with a longer class wasn't run.
* `0x012E`: the same but for the bytes of the contact's entry ID.
* Several words: `RES_OR` of a `RES_CONTENT` test for each word, inside `RES_NOT` for the exception.
* `0x0144`: `OP_FORWARD` with flavor `3` (`FWD_PRESERVE_SENDER | FWD_DO_NOT_MUNGE_MSG`). `0x0147`: `OP_FORWARD` with flavor `4` (`FWD_AS_ATTACHMENT`).
* `0x0146`: `OP_REPLY` with flavor `0`, the folder and message IDs of the reply, and a template GUID of zeros.
* `0x0148`, `0x0149` and `0x014A`: one `OP_DEFER_ACTION` with the byte `"1"`, as for the other client-only actions.

**Actions on received mail** ([Running §4](Running.md#4-actions)). One action runs at `0x3A873D3D`, through the jump table at `0x3A8740CA` (`0x012C`–`0x014A`). `0x0134`, `0x0135`, `0x013D`, `0x0140` and `0x0143` do nothing there, `0x0144` goes to `0x3A873F11`, which gives an error message, and `0x0146` shares the handler of `0x012F`.

* `0x012C`, `0x012D`, `0x0130`–`0x0133`, `0x0136`, `0x0137`, `0x0139` and `0x0142` did what they do in Outlook 98 (§4.6), in both stores. The sound handler (`0x3A873F8D`) looks for the file first, and doesn't play the same sound again within 10 seconds.
* `0x012E`: in Personal Folders Outlook sent "FW: Budget review" and kept a copy in Sent Items. `0x012F`: the reply from `C:\TEMPLATES\REPLY.OFT` went to lee@example.com, from both stores.
* `0x0144`: in Personal Folders the rule came from a file. The mail wasn't redirected, and Rules in Error said "The redirect action is not currently supported with Run Rules Now." From the mailbox, the server redirected "Budget review" to Bob Jones.
* `0x0146`, in the mailbox only: the server sent the reply "Away" to lee@example.com. The reply is an associated message in the Inbox, of class `IPM.Note.Rules.ReplyTemplate.Microsoft`.
* `0x0147`: in Personal Folders "FW: Budget review" went to Bob Jones with an attachment, and a copy was in Sent Items. From the mailbox, the model server sent a new `IPM.Note` with the message in it and no subject. MS-OXORULE (2.2.5.1.1) doesn't say what subject a server gives it.
* `0x0148`: Rules in Error said "There are no printers set up for your computer. Double-click the Printers icon in Windows Control Panel to install a printer.", in both stores.
* `0x0149` `C:\WINDOWS\NOTEPAD.EXE`: `ShellExecute("open", "C:\WINDOWS\NOTEPAD.EXE", "", "", 1)`, in both stores. The emulator recorded the call and started nothing.
* `0x014A`: the message was in neither the Inbox nor Deleted Items, in both stores.
* `Actions_Run_Stop_TwoRules` and its `_Server` case: "stop processing more rules" in the first rule kept the second from being tested.

**Rules for sent messages** (SentRules). The 12 conditions, 12 exceptions and 11 actions offered for sent messages were run on "Budget numbers" and "Lunch plans". `0x0131`, `0x0133` and `0x0137`–`0x013E`, except `0x013D`, which isn't offered, changed only the first. `0x013E` set `PR_DEFERRED_DELIVERY_TIME` 30 minutes after the message was sent, and `0x0142` changed nothing. The size cases ran with Personal Folders as the default store. No rule for sent messages was uploaded. The export of `SentRules_Run_0x013C_Sent`, made after the rule ran, has the recipient as `MAPI_CC`, and its own copy, written before, has `MAPI_TO`.

**Actions that fail** ([Running §5](Running.md#5-errors)). The loop over a rule's actions (`0x3A873C7C`) sets the rule's RunError (`+0x68`) and Enabled (`+0x64`) after each action, by the calls at `0x3A873CFD` and `0x3A873D0C`: `1` and `0` when it failed, `0` and `1` when it worked.

* With the folder deleted, the message stayed in the Inbox and Rules in Error had the row `Cannot move to the "Archive" folder.` or `Cannot copy to the "Archive" folder.` When the server ran the rule, the row said "Folder to move/copy to doesn't exist", and the server's row for the rule had `PR_RULE_STATE` `3`.
* `RulesInError_Error_Several`: "print it" and "move a copy to" failed and "notify me using" worked. The rule was on at the end, with RunError `0`, and Rules in Error had two rows.
* "Move it to" and "assign it to the Business category" with the folder deleted: the category was set first, the move failed, and the rule was left off, in both stores.
* "Reply using" a missing template sent and showed nothing, and the rule stayed on.

**"Update Exchange server"** ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)). `Server_Update_Automatically` uploaded the rule on OK. `Server_Update_Manually` uploaded only `#NET FOLDERS#`, and new mail stayed in the Inbox. `Server_Update_Now` and `Server_Update_BackToAutomatically` uploaded the rule. The exports of those two, made before the window's OK, have ServerRulesOutOfDate `1`, with ServerUpdateMode `1` and `2`; their own copies have `0` and `2`. The 82 own copies saved with Manually have ServerRulesOutOfDate `1`, ServerUpdateMode `1`, no `#NET FOLDERS#` rule and ServerRule `0` on every rule.

**Starting again** ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

* `Server_Start_ReadBack`: with the rules it had uploaded still on the server, Outlook asked nothing and changed no timestamp.
* `Server_Start_Conflict_Client`: with none of its rules on the server, dialog 234 opened with the Rules Wizard window. Client uploaded the local rule. The provider data and the own copy's footer have the Timestamp `-109205.0`.
* `Server_Start_Conflict_Server`: with another rule on the server, the same dialog. Server replaced the local rule, and the server's table then had "Copy to Projects" twice. The export has ServerRule `1`, and the own copy's Timestamp is the second session's.
* `Server_Start_After_Client` and `Server_Start_After_Server`: the next start asked nothing.
* A message that arrived while Outlook was closed, for an uploaded rule with "assign it to the category", got its category at the next start.
* `Versions_Own_Stamp980412` and `Versions_Own_Stamp980414`: Outlook's own file with these stamps was read with no question, and the export and the own copy keep the stamp ([Storage §5](Storage.md#5-outlook-2000s-rules-file)).

**Bugs.**

* **A forward to a contact that isn't there** ([Outlook bugs §41](OutlookBugs.md#41-outlook-2000-ends-when-it-forwards-to-a-contact-that-isnt-there)). `OldBugs_Run_Forward_NoContact` ended with `0xC0000005` in `CONTAB32.DLL` (`0x3A02FA5B`–`0x3A02FA68`). That code takes the length of `PR_ADDRTYPE` and `PR_EMAIL_ADDRESS` and checks only for `PT_ERROR`; both values were `PT_NULL`. The contact was missing because Outlook had been ended before `MSPST32.DLL` wrote it to the file.
* **AdContac** ([Outlook bugs §37](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-98-and-2000)). In the mailbox, Outlook ended with "Runtime Error! … abnormal program termination" and exit code 3, after the contact Bob Jones had been made. On sent mail the sample ended with an access violation at `ADCONTAC.DLL+0x1C29`, where it compares a string through a pointer it never set, because the message has no sender yet. In Personal Folders its call to `Save` (`+0x2780`) didn't return in 30 seconds, and no contact was seen. The cause wasn't found, and it may be the emulator.
* **Outlook 97's bugs.** [§7](OutlookBugs.md#7-outlook-97-forwards-a-message-twice) wasn't seen, with ServerRule `1` on the rule. [§10](OutlookBugs.md#10-outlook-97-crashes-on-a-recipient-with-no-address-type) didn't happen. [§15](OutlookBugs.md#15-outlook-97-asks-about-the-conflict-again-after-client) wasn't seen at the next start. For [§9](OutlookBugs.md#9-outlook-97-98-2003-2007-and-2010-lose-a-custom-actions-export-number), the files have `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL` with no export number.

## 6. Outlook 2002

The CD image (`OFFICE10.mdf`, an English Outlook 2002 from April 2001) stores raw 2448-byte sectors with 2048 data bytes at offset 16. `OFFICE1.CAB` holds `OUTLLIB.DLL` (version of 7 March 2001), which contains the code, and `OUTLLIBR.DLL`, which holds the resources. Addresses below are in `OUTLLIB.DLL` (10.0.2627.1, base `0x345F0000`).

Outlook 2002 itself hasn't been run. On its first start, Office asks for the product key, and without one `MSO.DLL` ends Outlook with `TerminateProcess(1)` before it logs on to MAPI. The call returns to `0x30D962F5`. That check was left as it is, so everything here was read from the code, except for [§6.7](#67-running-its-load-and-save-functions), where the functions that load and save rules were called on their own.

### 6.1 Format

* **Header** (load `0x34AB9841`, save `0x34AB9CC9`). Same field order as before, plus WriterVersion and the ExtraData block ([Rules §4](Rules.md#4-rulesheader)). Unknown1, ServerRulesOutOfDate and ServerUpdateMode are read and discarded and written as `0`. Unknown2, Unknown3, ClearCategoriesRuleCreated, the two Inbox Assistant settings, ExtraData and the footer's Unknown are only loaded, saved and copied (`0x34AB9F95`). New profiles get Unknown2, Unknown3 and ClearCategoriesRuleCreated = `0`, both Inbox Assistant settings = `1` and stamp 1000000 (constructor `0x3463EA33`). The version word of a new store's rules is `0x000F4240`, stamp 1000000 with index 0 (`0x3463DFC4`). Loading a saved rules message raises the index to 3 (`0x34AB98F2`–`0x34AB990F`).
* **Version words** (table at `0x347B6890`: 970102, 970812, 980413, 1000000, 1100000, 1200000, 1300000). Both WriterVersion and each rule's VersionStamp hold a stamp in bits 0–23 and a table index in bits 24–31.
  * `0x34AB9648` reads the stamp at a word's index, `0x34AB960D` and `0x34AB871F` set the index from a stamp, and `0x34ABA443` upgrades the rules and copies the result into every rule.
  * "Export Rules" (`0x34ABE0D0`) offers three file types:
    * "Rules Wizard rules (\*.rwz)" writes the stamp at WriterVersion's index;
    * "Outlook 2000 Compatible Rules Wizard rules" writes 980413;
    * "Outlook 98 Compatible Rules Wizard rules" writes 970812.
* **Rule** (`0x34AB8768`). VersionStamp, Name, Enabled, RunError, ServerRule, Flags (from 970812), ServerRuleId and DataSize (from 1000000), then the elements. The rule's contents use the older of the stream's version and the rule's own ([Rules §5.1](Rules.md#51-ruleheader)). Rules newer than 1000000 are kept as unparsed bytes. Load and save of Outlook's own copy pass mode 0; in that mode the rule's VersionStamp and ServerRuleId are read and written whatever the version. Import (mode 2) clears ServerRuleId, and export (mode 4) leaves out rules that the target version can't hold.
  * **The version check on export** (`0x34AB9656`). For a rule whose stamp is above the target's, Outlook puts the bare target stamp in the rule's version word (`0x34AB96A5`, `0x34AB9716`), asks each element whether it fits (`0x34AB9585`, element method `+0x1C`, definition's `0x34ACC0C0`) and puts the word back. The definition gets the rule's version from the table entry at the word's index (`0x34AB875A`), and a bare stamp has index 0, which is 970102. So any element that needs 980413 or more is refused, whatever the target ([Outlook bugs §43](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)). A rule whose stamp isn't above the target's isn't checked.
  * **The stamp of an older rule.** The rule's contents are written at the older of the two versions (`0x34AB87A5`–`0x34AB87BB`), also on export. Import Rules copies the stamp of an imported rule (`0x34AB8BA3`), so a rule from an Outlook 97 file keeps 970102 and is written without its Flags, which start at 970812 (`0x34AB88BC`) ([Outlook bugs §42](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)).
* **Element list** (`0x34ABA4B6`) and **element** (`0x34ABF690`). Unchanged from Outlook 2000, including writing at most one parameter at version 970812 and reading `0x00EA` (older form of junk senders) as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"). An unknown identifier fails the load.
* **Strings** (`0x34AC3468`). UTF-16 from 1000000, ANSI below. Every String in this document uses it, including the address book and script names.

### 6.2 Definitions and parameters

* **Definition tables** (44-byte records): item type `0x34665280`, conditions `0x346652B0` (31), actions `0x34665808` (32, with `0x0130` and `0x0133` listed twice), exceptions `0x34665D88` (25), event `0x346661D8`.
  * The records gain a field at `+0x20`, set only for `0x0144` (redirect) and `0x0146` (server reply), the two actions only the server can carry out. Its getter (`0x34ACD593`, vtable slot 2) is called by the definition's availability method (`0x34ACC1AD`), which refuses such an element when its argument isn't `0`. The wizard's lists and the code that runs an action both call that method ([§6.4](#64-running-client-rules), [§6.5](#65-rules-wizard-ui)).
  * The two older flags (record `+0x18` and `+0x24`) still have no reader.
  * New elements: `0x00EF` ("on this computer only"), `0x00F0` ("sender is in *specified* Address Book"), `0x014B` ("run *a script*"), `0x014C` ("mark it as read") and `0x0215` ("except if sender is in *specified* Address Book").
* **Parameter factory** (jump table `0x34ACC6C8`, kinds 1–`0x23`). New kinds: `0x21` "on this computer only" (Reserved, GUID), `0x22` address book (Reserved, entry ID, String) and `0x23` script (Reserved, String, String). Every other kind keeps its layout.
* **Built-in rules** (junk-mail table entries at `0x346F005C` and `0x346F0088`). Unchanged from Outlook 2000: Flags `0x08` (Junk Senders, `0x00EB`), `0x10` (Adult Content Senders, `0x00EC`), `0x20` (Exception List, `0x00E9` and `0x0143`) and `0x40` (Download Options). No code sets Flags bits `0x1` or `0x2`.

### 6.3 Exchange server rules

* **Server rules** (upload `0x34AC6B1C`, provider data built at `0x34ABAFD0`, server rules read at `0x34ABAF64`). The provider data's layout is unchanged, but offset 0 now holds the embedded rule's own version stamp and offset 4 the rule's ServerRuleId ([§4](#4-outlook-98)). `PR_RULE_ID` is sent when known. While reading the server's rules, Outlook sets its ServerRuleId counter to the highest ID it finds.
* **Footer Timestamp** (date helper `0x34ACD3D2`, check `0x3464018C`, server rules read at `0x346402E9`). See [Rules §6](Rules.md#6-rulesfooter). The conflict dialog is resource `0xEA` ("Rules Wizard", buttons Client / Server).

Server rules are built at `0x34AC6B1C`. Each condition becomes a MAPI restriction and each server action a MAPI action.

* **Restriction.** Exceptions use the restriction of their matching condition (the condition's identifier + 300, or the pairs in [Rules §7.5](Rules.md#75-exceptions)), wrapped in `RES_NOT`. The rule's restriction is `RES_AND` of every condition and negated exception; a rule with just one becomes that restriction alone.
* **Client part.** An element whose definition is client-only is left out of the server rule. All the rule's actions are then replaced by one: the number of actions is set to 1 and `OP_DEFER_ACTION` is written over the first (`0x34AC71B6`). Only a rule with Flags `0x40` (Download Options) keeps its other actions. For a rule of stamp 1000000 or more, the whole rule is in the deferred action's data, and the provider data holds only the version, the ServerRuleId and the date (`0x10` bytes, or `0x1C` with the Flags at `0x18`) (`0x34AC71CD`–`0x34AC71ED`). For a rule below 1000000, the data is the one byte `"1"` and the whole rule is in its provider data ([§4](#4-outlook-98)). When the rule fires, Exchange delivers a deferred action message (class `IPC.Microsoft Exchange 4.0.Deferred Action`). Outlook matches it to the rule by `PR_RULE_PROVIDER` and runs the client-only parts from the embedded copy. Failures arrive as `IPC.Microsoft Exchange 4.0.Deferred Error` messages and are listed in "Rules in Error".
* **Handling a deferred action message** (`0x34AA4525`). Outlook carries out an `OP_MOVE` or `OP_COPY` in it (`0x34AA428D`). An `OP_DEFER_ACTION` of more than one byte that holds a rule of stamp 1000000 to 1099999 runs that rule alone (`0x34AA1257`). If the rule has a client-only condition or exception other than `0x00EF`, all its conditions are tested again, where Outlook 2003 tests only the client-only ones. Otherwise its actions run directly. If the rule ends turned off, the local rule with the same ServerRuleId is turned off and saved (`0x34ABA3CA`). An `OP_DEFER_ACTION` of one byte runs all the rules once (`0x34A9F983`, `0x34A9FBFF`).
* **What isn't uploaded.** "Can the server run it" is `0x34AB9265`. The upload loop is `0x34AC8224`–`0x34AC830F`.
* **Provider name.** `PR_RULE_PROVIDER` is `RuleOrganizer`, followed by `2` when the rule's version is 1000000 or later. For "on this machine only" (`0x00EF`), the machine's GUID follows as 32 uppercase hex digits. When reading the server's rules, Outlook treats any provider that starts with `RuleOrganizer` as its own and compares the machine ID. The Inbox Assistant's rules use the provider `MSFT:TDX Rules`.
* **Timestamp.** Each upload sets the provider-data timestamp to the current local time and then stores that same value as the footer Timestamp ([Rules §6](Rules.md#6-rulesfooter)).
* **Reading server rules back** (`0x34AC7EBF`). A rule created by Outlook comes back from the copy embedded in its provider data. Any other server rule, such as an Inbox Assistant rule, is rebuilt from its restriction and actions (`0x34AAFAF1`, `0x34AAFEC9`):
  * `OP_MOVE` and `OP_COPY` become move or copy to folder, or "delete it" when the target is Deleted Items;
  * `OP_REPLY` becomes "have server reply using";
  * `OP_FORWARD` becomes forward, redirect or forward as attachment, depending on its flags;
  * `OP_TAG` on `PR_IMPORTANCE` or `PR_SENSITIVITY` becomes "mark it as"; a flag tag becomes "flag message";
  * `OP_DELETE` becomes "delete it";
  * the Inbox Assistant's `OP_DEFER_ACTION`, whose data starts with `n`, becomes an alert or sound action;
  * `ST_ENABLED` becomes Enabled, and `ST_EXIT_LEVEL` adds "stop processing more rules";
  * `OP_OOF_REPLY`, `OP_BOUNCE` and `OP_DELEGATE` have no element.

The server form of each element is in [Server rules §3](ServerRules.md#3-server-forms-of-elements).

### 6.4 Running client rules

* **Client rules.** Before running client rules on a message, Outlook 2002 fetches the message body only if a rule needs it: word conditions on the body (`0x00CE`, `0x00CF` and their exceptions) or the junk-mail conditions (`0x00E9`–`0x00EC`).
  * The matching code (`0x34AA0050`) dispatches each condition to a method of the message being processed, exactly as Outlook 2003 does ([§7.8](#78-evaluating-conditions-on-the-client)); Outlook 2003's methods are the same ones one vtable slot further on.
  * A test returns `0` for a match.
  * The differences: Outlook 2002 tests `0x00EA`–`0x00EC` with a junk-mail method (vtable `+0xD8`), which Outlook 2003 replaced with "never matches". In Outlook 2002, `0x00E9` ("from senders on my *Exception List*") matches every message: its case (`0x34AA01BF`) sets the result to a match without testing anything. In Outlook 2003 it goes to the default branch. In both, `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` go to the default branch (Outlook 2002: `0x34AA05AC`), which counts as no match.
* **Remote mail.** The "Filter Messages" dialog (1910), "Download only header for items larger than…", doesn't create a Rules Wizard rule; only "Download Options" (1129) does, with Flags `0x40`.
* **The message's properties.** The message object has the vtable `0x347B5FBC` and the constructor `0x34AB17AF`. It reads 57 properties in one call (tag array `0x34BA2988`) and `PR_BODY` only when a rule needs it (`0x34AA0F0F`). A missing `PR_IMPORTANCE` counts as 1. Missing sensitivity, flag status, numbers and times count as 0, and missing strings as empty (`0x34AB1916`–`0x34AB1ABF`). Actions that set properties change them in memory. `0x34AB1ECA` writes them once at the end of the run, with one `SetProps`, one `DeleteProps` and `SaveChanges`. If `SaveChanges` returns `MAPI_E_OBJECT_CHANGED`, it saves again with `FORCE_SAVE`.
* **The user as a recipient.** `0x34AB5910` works out the answers for `0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3` from the recipient table alone. A row is the user when its `PR_SEARCH_KEY` (`0x300B0102`) is byte for byte one of the user's identities (`0x34AB2B58` → `0x34AB1745`). Type 1 sets the To flag and type 2 the Cc flag, and a table with exactly one row, of type To or Cc, sets the "only me" flag. When the table can't be read, none of the five conditions matches. `PR_MESSAGE_TO_ME` (`0x0057000B`), `PR_MESSAGE_CC_ME` (`0x0058000B`) and `PR_MESSAGE_RECIP_ME` (`0x0059000B`) are in the tag array, but none of the condition tests reads their slots.
* **The run.** `0x34A9FDCA` runs the rules in order on a message. For each it tests the conditions and exceptions (`0x34AA0001`) and, if all of them match, runs the actions (`0x34AA0701`). A test method returns 1 for a match, and the dispatcher `0x34AA0050` turns that into 0 (`0x34AA05AC`), which is what lets the rule go on. An element with no case leaves the method's result at 0, which counts as no match. All actions of a rule run even if one fails. The run's flag at `+4` stops later rules, and the flag at `+0x18` marks the message as gone. After each action the rule's RunError is set. A failure turns the rule off and adds it to Rules in Error (`0x34AC2A66`).
  * An action that fails turns the rule off and lists it in Rules in Error. This includes a missing sound or template file, for which Outlook 2000 did nothing. Two actions don't report a failure: "delete it" when the move to Deleted Items fails, and a custom action whose DLL can't be loaded.
* **Server-only actions.** Before running an action, `0x34AA08F6` calls the element's method `+0x18` with argument 1. That method calls the definition's `0x34ACC1AD`, which refuses a server-only definition (field `+0x20`, read by `0x34ACD593`) when the argument is not 0. The action then fails with `0x1701D4`, "This action is not available in the current mode.". Only `0x0144` and `0x0146` have the field set.
* **Where the client and the server differ.** The server forms are built by `0x34AC6B1C`, after a counting pass at `0x34AC6993`; the condition jump tables are `0x34AC731A` and `0x34AC739E`.
  * `0x00E0` (size): the bounds are inclusive on the client. On the server they are strict, `RELOP_GT` against the lower bound times 1,024 and `RELOP_LT` against the upper one.
  * `0x00E1` (date span): the client compares the time in UTC with dates in local time ([Outlook bugs §5](OutlookBugs.md#5-outlook-2002-to-2010-and-2016-compare-the-date-span-in-utc)).
  * `0x00E8` (message header): the client compares with case and the server without.
* **The computer's ID** (`0x346405E2` → `0x34640607`) is read once into the global `0x34B85EF8`, from a property of the user's profile. When the property isn't there, `0x34AA3DB7` opens another profile section, reads property `0x60020048` there, makes the ID with `CoCreateGuid` when that is missing too (`0x34AA3E02`), and saves it (`0x34AA3E38`). It then stores a copy as binary (`0x34AA3E54`–`0x34AA3E71`).

### 6.5 Rules Wizard UI

Resources in `OUTLLIBR.DLL`.

* Main dialog 2300: "Apply changes to this folder", the ordered rule list with Move Up / Move Down, the rule description with underlined values to edit, and New, Copy, Modify, Rename, Delete, Run Now and Options. Copy (dialog 2999, "Copy rule to...") copies a rule to another folder's rules.
* Wizard pages 2301 (template or blank rule), 2303 (conditions), 2304 (actions), 2305 (exceptions) and 2306 (name, "Run this rule on messages already in the current folder", "Turn on this rule", "Create this rule on all accounts").
* One dialog per parameter, each matching the parameter's fields in [Rules §8](Rules.md#8-parameters):
  * "Search Text" 2331 (a list of words, one parameter per entry);
  * "Flagged Message" 2307;
  * "Flag Message" 2316 (flag and "by" days);
  * "Importance" 2312;
  * "Sensitivity" 2314;
  * "Message Size" 2315 (at least / at most, KB);
  * "Date Received" 2318 (after / before);
  * "Document or Form Properties" 2311 (field, condition, value);
  * "Notification Message" 2313;
  * "Deferred Delivery" 2310 (minutes);
  * "Select Custom Action" 2309 (action and "Action value");
  * "Relevance" 2332;
  * "Account" 2333;
  * "Edit Exception List" 23001 for the junk-mail lists.
* "Rules in Error" 2326: a list of the client rules that failed while running ([Rules §5.1](Rules.md#51-ruleheader)). "Run Rules Now" 2330 runs chosen rules on a folder, optionally with subfolders.
* Options dialog 2322 (`0x34AB6DDC`): "Import and export" with Export Rules and Import Rules buttons, and "Rules upgrade" with Upgrade Now ([Rules §3.3](Rules.md#33-version-stamps)).
* Download Options dialog 1129 builds the Flags `0x40` rule. Dialog 2215, "Offline rules turned on", offers "Turn off big item rule" and "Move big items back to Inbox".
* Each element's text comes from its definition record: text, placeholder (text + `0x3E8`) and prompt (text + `0x7D0`), as in Outlook 97. Outlook 2002's English wording matches [Rules §7](Rules.md#7-elements), with "people or distribution list" for *people or public group*.
* The resources still contain Outlook 97's "Rules Wizard rule set (\*.rst)" file type and its "Your client rules have been modified more recently than your Exchange Server rules" message, but no code that loads them was found.
* **The lists of elements.** The lists are filled by `0x34AA244D` (conditions), `0x34A9E0BF` (actions) and `0x34AA865A` (exceptions). The definition tables are `0x346652B0`, `0x34665808` and `0x34665D88`. An element is listed when its definition's availability method allows it and its masks overlap the rule's, or when the rule already has it. Event bit `0x1` in the mask means received messages, and `0x4` sent messages. The availability argument is "the store has no Exchange rules" (the rules object's `+0x50` equals `0x10`). The texts are the string resources named in the record, the placeholder is the text's ID + `0x3E8` and the prompt is the ID + `0x7D0`. The client-only warning `0x180098` is shown at Finish by `0x34AC1EBC`–`0x34AC1F63`, when "can the server run it" (`0x34AB9265`) is false and `0x3463D60B` finds the service `MSEMS` in the profile. "Can the server run it" is false for any client-only element, for a rule with no action, and for event bit `0x4`, so every rule for sent messages gets the warning.
  * `0x00EB` and `0x00EC` aren't listed when the registry value `Disable` under `HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Outlook\JunkEmail` isn't `0`. `0x00E9` is never listed, because of its parameter kind.
* **Stores without Exchange rules.** When the Rules Wizard window opens such a store, it turns off each rule with an element that isn't available there and sets its RunError (`0x34ABD05E`). Editing such an element's value says that it "is not available in the current mode" (`0x1701D3`–`0x1701D5`). A server-only action together with a client-only element is refused at Next and Finish with `0x17021A`.
* **Versions needed by element** (`0x34ACC0C0`): 980413 for `0x00ED` and `0x0144`–`0x014A`; 1000000 for `0x00EE`, `0x00EF`, `0x00F0`, `0x014B`, `0x014C` and `0x0214`. `0x0215` isn't in the list, so it neither asks nor raises the rule's version.
* **A new rule's version.** The wizard gives a new rule the window's version word (`0x34ABD2F0`, stored at `0x34AC3866`). A store that has no rules message yet has index 0 in that word ([§6.1](#61-format)), so until a rules message has been loaded, a new rule counts as 970102. In that first session:
  * ticking an element that needs 980413 or 1000000 asks about earlier versions (`0x34AC2696`). Yes sets the rule's stamp to the version needed (`0x34AC26FB`–`0x34AC2721`), so "print it", for example, gives 980413;
  * `0x00EF` isn't added for `0x0136` and `0x0149` (`0x34ABC5DB`, `0x34AC26B2`). It is added for `0x014B`, because Yes to that element's own question has already raised the rule to 1000000;
  * "Rules Wizard rules (\*.rwz)" exports in the format of 970102 (`0x34ABE242`–`0x34ABE24D`).
  * In later sessions the index is 3 and none of this happens. After a new rule, the store's word is raised to the rule's (`0x34ABD39D`–`0x34ABD3E8`).
* **Questions about versions.** Reading the server's rules has its own texts (`0x34AC25E1`, called only from `0x34AC7E33`): `0x1701D6` "Could not import rules. The rules were created with a later version.", `0x1701D7`, `0x1701D8` and `0x1701D9`. Import Rules doesn't use them. The others:

| Text | When |
|---|---|
| `0x1701E2` "You are creating a rule that will be incompatible with versions of Outlook earlier than Outlook 2000. …" | An element needs 980413 and the rule is older (`0x34AC2696`). |
| `0x1A02A5` "The rule you are creating will not be seen in the list of rules when you use a previous version of Outlook. However, because it is rule run on the server it will run correctly. …" | An element needs 1000000 and the server can run the rule. |
| `0x1A02A6` "… Because this is a client side rule, this rule will not run on previous versions of Outlook. …" | The same, for a rule the server can't run. |
| `0x1A02A2` and `0x1A02A3` "The rule you are creating contains text characters that previous versions of Outlook cannot read. …" | The rule is below 1000000 and has characters outside the ANSI code page (`0x34AB92C1`, asked at `0x34AC1E39`–`0x34AC1EB7`). |
| `0x1701E1` | More than one word in one element, below 980413 (`0x34AC2582`). |
| `0x1A02A4` "Outlook has detected rules created with a previous version of Outlook. It is recommended that you upgrade your rules …" | The Rules Wizard window opens on rules whose WriterVersion is below 1000000 (`0x34AC24BE`). Yes upgrades everything to 1000000 (`0x34ABA443`), No keeps the rules as they are, and Cancel stops. A store with no rules is upgraded without asking. |

* **Upgrade Now** is disabled when WriterVersion is 1000000 or more (`0x34AB6E73`–`0x34AB6E96`). A click only marks the upgrade, which is made when the dialog closes (`0x34AB6EA1`).
* **Import Rules** clears each ServerRuleId and gives every `0x00EF` the importing computer's ID (`0x34AB75F2`–`0x34AB7600`).

### 6.6 Outlook Express rule import

How Outlook 2002 imports Outlook Express rules, and how each code maps to an element, is in [Import](Import.md). In Outlook 2002, `OUTLLIB.DLL`'s `HrImportRules` export builds the table of callbacks it passes to `IMPMAIL.DLL`'s `ImportRules` at `0x34AA2E96`. For Outlook Express 5, Outlook 2003's `IMPMAIL.DLL` creates Outlook Express's rules manager (CLSID `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`) at `0x356BD08E`.

### 6.7 Running its load and save functions

Outlook 2002's own functions that load and save rules were called without starting Outlook, in the same x86 emulator as the other versions. `OUTLLIB.DLL` was loaded with the libraries it uses from the same CD, and its collection of rules was created (`0x3463EA33`), loaded (`0x34AB9841`) and saved (`0x34AB9CC9`) on streams in memory. Nothing else of Outlook ran, so this shows what the two functions do with a file, and not what Outlook asks or shows around them.

The files were 4,190 of this library's samples. Files from Outlook 2002 and later were loaded as Outlook's own copy (mode 0) and older ones as an import (mode 2). Each was saved at its own version and exported (mode 4) at 1000000, 980413 and 970812. All 13,387 saves reported success.

**Loading.** Every undamaged file loaded, apart from these:

* An Outlook 97 profile copy stamped 970101 (`0x800300FD`).
* An unsigned (G0) file whose first rule's name is long, for some lengths, or empty. The first u32 is then below `0x10000000`, so Outlook takes it for a stamp ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2010-cant-load-some-outlook-97-files)). Names of 256, 269, 4096, 4097 and 4352 characters failed: Outlook read the file with the 1000000 layout and asked for a very large block of memory. Names of 100, 254, 255, 4095 and 4351 characters loaded. With an empty name, loading returned `0x800300FD`.

**Unknown elements.** In a file of version 1000000 with one condition, that condition's identifier was changed. `0x00D1`, `0x00D4`, `0x00D5`, `0x00D6`, `0x00D8`, `0x00D9`, `0x00DA`, `0x00DB`, `0x00DD` and `0x7777` made loading fail right after the identifier. `0x00E7`, `0x00E9` and `0x0140` loaded.

**Saving at the same version.** Of 60 files at each of 1000000, 980413 and 970812, 54 came back byte for byte. Across all the files, these are the differences:

* ServerRulesOutOfDate and ServerUpdateMode are written as `0`.
* WriterVersion's index is raised to 3 on loading.
* Dates are kept in whole minutes. The footer's Timestamp, and the dates of `0x00E1`, can change in the last place of the double, or by the rounding to a minute.
* The named property IDs of `0x00DF` are mapped again through the store that is open, so `0x81A2` became `0x8000`.
* The unused values in an address property that hold what was left of a pointer are written as `0`.

**Exporting to older formats.**

* For the Outlook 2002 format samples that Outlook 2007 wrote, Outlook 2002's export at 970812 was byte for byte Outlook 2007's own export of the same rules for Outlook 98 in 54 of 57 files, and its export at 980413 Outlook 2007's for Outlook 2000 in 49 of 57. In 3 files of each, only dates and property IDs differ.
* The other 5 at 980413 are rules with `0x00ED`, `0x0145`, `0x0147`, `0x0148` or `0x014A`, which Outlook 2002 left out and Outlook 2007 keeps ([Outlook bugs §43](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)). The cause is the version check described in [§6.1](#61-format).
* 216 of the Outlook 97 files with rules were exported at 970812 and at 980413 with rules that lack the Flags field. Outlook 2002's own load function read none of them back as they were: 155 returned `0x800300FD`, 33 stopped early and reported success, and 28 failed in another way. All of them, exported at 1000000, were read back ([Outlook bugs §42](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)).

### 6.8 Where the rules are kept

[Storage §1](Storage.md#1-the-rules-message) describes the rules message.

* Each store has its own rules object, found by comparing store entry IDs (`0x3463DE28` → `0x3463DE5D`).
* **Loading.** Outlook lists the associated messages of the Inbox with class `IPM.RuleOrganizer` and takes the first (`0x3463EA84`, `0x3463EB84`). It asks for no sort order. It uses `PR_LONGTERM_ENTRYID_FROM_TABLE` (`0x66700102`) when there is one, else `PR_ENTRYID`, and reads `PR_RW_RULES_STREAM` (`0x68020102`).
* **Creating.** The message is created only when rules are first saved (`0x34ABA212`).
* **Saving** (`0x34AB9B51`) uploads to the server first (`0x3463F220`), drops rules marked as deleted, writes the stream (`0x34AB9CC9`, mode 0) and calls `SaveChanges`. It doesn't delete junk-mail rules.
* **An older version's rules** (`0x3463ECF3`): `<profile name>.RWZ` in Outlook's application data folder (`0x3463EF98`, Office's `MsoHrGetAppDataFolder`), or, if the profile's name can't be read, `PR_RW_RULES_STREAM` in the profile section. The stream is loaded as an import (mode 2). The stream version becomes at least 1000000 (`0x34ABA38B`), and WriterVersion keeps the file's stamp. A setting then records that this was done (`0x34ABA3AE`), kept for the profile (`0x3463ED3A`).

### 6.9 Evidence for each element

Where the code for each page's Outlook 2002 rows is. The dispatcher for conditions and exceptions is `0x34AA0050` and the one for actions `0x34AA0701`; the message methods are in the vtable at `0x347B5FBC`.

* **[`0x0064`](Elements/0x0064.md).**
  * Running: The dispatcher `0x34AA0050` calls the message method `+0x30` for `0x0064` (`0x34AA02B1`), which is `0x345FFFFC` and always returns 1 (match). `0x34AA0001` calls the dispatcher for every condition and exception.
  * Server: The counting pass `0x34AC6993` and the builder leave `0x0064` out (`0x34AC6D7B`–`0x34AC6D83` → `0x34AC70DB`). No condition left: `0x34AC7203`.
* **[`0x00C8`](Elements/0x00C8.md).**
  * Running: The recipient flags ([§6.4](#64-running-client-rules)). Dispatcher case in `0x34AA0050`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC80` and `0xDAC`.
* **[`0x00C9`](Elements/0x00C9.md).**
  * Running: The recipient flags ([§6.4](#64-running-client-rules)). Dispatcher case in `0x34AA0050`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC81` and `0xDAD`.
* **[`0x00CA`](Elements/0x00CA.md).**
  * Running: The recipient flags ([§6.4](#64-running-client-rules)). Dispatcher case in `0x34AA0050`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC82` and `0xDAE`.
* **[`0x00CB`](Elements/0x00CB.md).**
  * Running: `0x34AB288A`: search keys, then type and address, then name.
* **[`0x00CC`](Elements/0x00CC.md).**
  * Running: Dispatcher case for `0x00CC` and `0x00DB` in `0x34AA0050` (message methods in the vtable at `0x347B5FBC`), with recipient types 1 and 2.
* **[`0x00D0`](Elements/0x00D0.md).**
  * Running: `0x34AB3240`. "Any" is string `0x28A0`.
* **[`0x00D2`](Elements/0x00D2.md).**
  * Running: `0x34AB2F31` (compares at `0x34AB2F4B`); default 1 from the reader at `0x34AB1916`–`0x34AB1ABF`.
* **[`0x00D3`](Elements/0x00D3.md).**
  * Running: `0x34AB2F57` (compares at `0x34AB2F71`); default 0 from the reader at `0x34AB1916`–`0x34AB1ABF`.
* **[`0x00D4`](Elements/0x00D4.md).**
  * Running: Test: `0x34AA019F` (user in To, method `+0x44`; meeting class, method `+0x34`, `0x34AB202A`). Not in the condition table `0x346652B0` or any other. `0x34ABF690` looks the element up with `0x34ACD250`; for 0 it calls `0x34B5CBD9` with `0x80004005`, which returns the failure (`0x34ABF77D`–`0x34ABF790`). Import: `0x34ABE506` throws, handler `0x34ABE52C`–`0x34ABE56E` shows `0x1701D1`.
* **[`0x00D5`](Elements/0x00D5.md).**
  * Running: Test: `0x34AA01C7` (user not in To, method `+0x44`; meeting class, method `+0x34`, `0x34AB202A`). Not in the condition table `0x346652B0` or any other. `0x34ABF690` looks the element up with `0x34ACD250`; for 0 it calls `0x34B5CBD9` with `0x80004005`, which returns the failure (`0x34ABF77D`–`0x34ABF790`). Import: `0x34ABE506` throws, handler `0x34ABE52C`–`0x34ABE56E` shows `0x1701D1`.
* **[`0x00D7`](Elements/0x00D7.md).**
  * Running: `0x34AB3323` (`_wcsicmp`). It leaves with no match after the first name that isn't found (`0x34AB3447`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC8E` and `0xDBA`, placeholder "category".
* **[`0x00DA`](Elements/0x00DA.md).**
  * Running: Test: dispatcher `0x34AA0050`, case `0x00DA`. Not in the condition table `0x346652B0` or any other. `0x34ABF690` looks the element up with `0x34ACD250`; for 0 it calls `0x34B5CBD9` with `0x80004005`, which returns the failure (`0x34ABF77D`–`0x34ABF790`). Import: `0x34ABE506` throws, handler `0x34ABE52C`–`0x34ABE56E` shows `0x1701D1`.
* **[`0x00DB`](Elements/0x00DB.md).**
  * Running: Test: dispatcher `0x34AA0050`, same case as `0x00CC`. Not in the condition table `0x346652B0` or any other. `0x34ABF690` looks the element up with `0x34ACD250`; for 0 it calls `0x34B5CBD9` with `0x80004005`, which returns the failure (`0x34ABF77D`–`0x34ABF790`). Import: `0x34ABE506` throws, handler `0x34ABE52C`–`0x34ABE56E` shows `0x1701D1`.
* **[`0x00DC`](Elements/0x00DC.md).**
  * Running: Dispatcher case in `0x34AA0050`; whole-string comparison ignoring case.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC91` and `0xDBD`.
* **[`0x00DE`](Elements/0x00DE.md).**
  * Running: `0x34AB2F7D`. The named property has the ID `0x8F07` in Outlook's own numbering.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC93` and `0xDBF`.
* **[`0x00E0`](Elements/0x00E0.md).**
  * Running: `0x34AB392A`; property read at `0x34AB393D`. Header-only size: ID `0x8F05` in Outlook's own numbering. Server form: strict `RELOP_GT` and `RELOP_LT` against the bound times 1,024 (the server forms ([§6.4](#64-running-client-rules))).
* **[`0x00E1`](Elements/0x00E1.md).**
  * Running: `0x34AB39AE`; conversion `0x34626A52`, which has no local-time conversion. The server builder converts the bounds with `LocalFileTimeToFileTime` (`0x34AC5F42`), which shows that the parameter is in local time.
* **[`0x00E2`](Elements/0x00E2.md).**
  * Running: The recipient flags ([§6.4](#64-running-client-rules)). Dispatcher case in `0x34AA0050`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC97` and `0xDC3`.
* **[`0x00E3`](Elements/0x00E3.md).**
  * Running: The recipient flags ([§6.4](#64-running-client-rules)). Dispatcher case in `0x34AA0050`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC98` and `0xDC4`.
* **[`0x00E4`](Elements/0x00E4.md).**
  * Running: `0x34AB3A43`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xC99` and `0xDC5`, placeholder "form name". Dialog: see FormTypeParameter.
* **[`0x00E5`](Elements/0x00E5.md).**
  * Running: `0x34AB3AD6`.
* **[`0x00E6`](Elements/0x00E6.md).**
  * Running: Client `0x34AB3BCC`. Server `0x34AC70A2` → `0x34AC5BB0` → `0x34AC5B2E`.
* **[`0x00E7`](Elements/0x00E7.md).**
  * Running: `0x34AB568D`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)): masks 0 in the record at `0x34665780`. `0x34ABA730` tests a rule's name for `#NET FOLDERS#`. The window takes such a rule out of its list (`0x34ABF007`), and so do the copy and import routine (`0x34AB9404`) and the count in `0x34AC24BE`. The string at `0x347C17D8` has five references in OUTLLIB.DLL, and all five compare with it (`0x34AB569F`, `0x34ABA743`, `0x34ABB360`, `0x34AC6D91`, `0x34AC7D4A`).
* **[`0x00E8`](Elements/0x00E8.md).**
  * Running: Client `0x34AB57A9` (`wcsstr`, property read at `0x34AB57D3`). Server `0x34AC70B7` (`RES_CONTENT`, substring, ignoring case).
* **[`0x00EF`](Elements/0x00EF.md).**
  * Running: Comparison `0x34AA034D`–`0x34AA036E` with the 16 bytes at `0x34B85EF8`, filled by `0x346405E2` → `0x34640607`. Reading and creating the ID: `0x34AA3DB7`–`0x34AA3E76` ([§6.4](#64-running-client-rules)).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEACD`. Tick handler `0x34ABC502`, `0x34ABC5A9`; the three identifiers are the table at `0x347B6B50`. Version check: `0x34ABC5DB` passes ask = 0, and `0x34AC26B2` then refuses a rule below 1000000. The other references to `0xEF` are the tests at `0x34AA0303` and `0x34AA12ED` and the default parameter at `0x34AC0F3E`.
* **[`0x00F0`](Elements/0x00F0.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Texts `0xEACE` and `0xEACF`, placeholder "specified". It isn't in the table at `0x347B6B50`. Ticking the exception asks nothing, because `0x0215` isn't in the version list (`0x34ACC0C0`).
* **[`0x012C`](Elements/0x012C.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCE4`, placeholder "specified". Not in the table at `0x347B6B50`, so a move never adds `0x00EF`.
* **[`0x012D`](Elements/0x012D.md).**
  * Running: Action case for `0x012D` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`). See the run ([§6.4](#64-running-client-rules)) for the stop flag.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCE5`. Templates `0x34AC8AF4`.
* **[`0x012E`](Elements/0x012E.md).**
  * Running: `0x34AB4A35`: check `0x34AB31E8` → `0x34AB2FBF` (report classes `0x34AB311F`), Forward command `0xF813`, Send `0xF05E`. Already-forwarded list `0x34AC2D39`: last 20 characters of the subject and last 20 of the address, up to 1,000 entries. Before sending it also sets the forwarded item's internal property number 5 to true; what that does wasn't followed.
* **[`0x012F`](Elements/0x012F.md).**
  * Running: `0x34AB4CD5`; item from template `0x34AB4BD9`; recipient `0x34AB4C50`; failure text `0x1A01F4`. Name list (whole name, same case): Postmaster, Postman, Postoffice, Mailer, daemon, mmdf, root, uucp, services, owner, request, bounce. `RFNoTrack` is under `HKEY_CURRENT_USER\Software\Microsoft\Office\10.0\Outlook\Options\Mail` (option table entry `0x34657458`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCE7`, placeholder "a specific template". Dialog `0x34AC9292`.
* **[`0x0130`](Elements/0x0130.md).**
  * Running: Action case for `0x0130` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`), queue `0x34AC292E`, which creates the window (`0x34AB63CD`) from dialog 2321, titled "New Messages of Interest".
* **[`0x0131`](Elements/0x0131.md).**
  * Running: `0x34AB5274`. The two named properties have the IDs `0x8560` and `0x8502`. Current time cut to the minute at `0x34AB52F0` (`0x346269BC`).
* **[`0x0132`](Elements/0x0132.md).**
  * Running: `0x34AB5237`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCEA`.
* **[`0x0133`](Elements/0x0133.md).**
  * Running: Action case for `0x0133` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCEB`, placeholder "category". It is in the table twice, for received and for sent messages, but the wizard's list shows it by mask.
* **[`0x0136`](Elements/0x0136.md).**
  * Running: Action case for `0x0136` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`); missing file text `0x1E0233`; `PlaySound` flags `0x20001` (`SND_FILENAME` and `SND_ASYNC`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCEE`, placeholder "a sound". Table `0x347B6B50`; version condition as for `0x00EF`.
* **[`0x0137`](Elements/0x0137.md).**
  * Running: Action case for `0x0137` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`). Saved at the end of the run by `0x34AB1ECA`.
* **[`0x0138`](Elements/0x0138.md).**
  * Running: Action case for `0x0138` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF0`, placeholder "sensitivity". Masks `0x40007`.
* **[`0x0139`](Elements/0x0139.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF1`, placeholder "specified". Not in the table at `0x347B6B50`.
* **[`0x013A`](Elements/0x013A.md).**
  * Running: Action case for `0x013A` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF2`. Masks `0x40007`.
* **[`0x013B`](Elements/0x013B.md).**
  * Running: Action case for `0x013B` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF3`. Masks `0x40007`.
* **[`0x013C`](Elements/0x013C.md).**
  * Running: Action case for `0x013C` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
* **[`0x013E`](Elements/0x013E.md).**
  * Running: Action case for `0x013E` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`).
* **[`0x013F`](Elements/0x013F.md).**
  * Running: `0x34AB544C` → parameter method `0x34AA3AD4`; DLL loaded by `0x34AA38D5` (the action string must start with "4.0;", then the DLL name and an optional export number, default 1); release `0x34AA3A99`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF7`, placeholder "a custom action". Dialog filled at `0x34AA30CC`: opens the key with option id `0x40CA` (`0x34AA319C`), lists its values with `RegEnumValueW` (`0x34AA3228`). Option `0x40CA` is the entry at `0x34657878`, whose key chain is Software, Microsoft, Exchange, Client, Custom Actions, under the same root as Installed Components.
* **[`0x0140`](Elements/0x0140.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)): masks 0 in the record at `0x34665D04`; it has no text (`0xCF8`).
* **[`0x0141`](Elements/0x0141.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)): masks 0 in the record at `0x34665D30`. `0x34ABA730` tests a rule's name for `#NET FOLDERS#`. The window takes such a rule out of its list (`0x34ABF007`), and so do the copy and import routine (`0x34AB9404`) and the count in `0x34AC24BE`. The string at `0x347C17D8` has five references in OUTLLIB.DLL, and all five compare with it (`0x34AB569F`, `0x34ABA743`, `0x34ABB360`, `0x34AC6D91`, `0x34AC7D4A`).
* **[`0x0142`](Elements/0x0142.md).**
  * Running: the run ([§6.4](#64-running-client-rules)).
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xCF9`. Table `0x347B6B5C`.
* **[`0x0143`](Elements/0x0143.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)): masks 0 in the record at `0x34665D5C`; text `0xCFA`.
* **[`0x0144`](Elements/0x0144.md).**
  * Running: server-only actions ([§6.4](#64-running-client-rules)). The case after the check has a handler, but it can't be reached.
* **[`0x0145`](Elements/0x0145.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEAC7`, placeholder "number". Availability `0x34ACC1AD`, registry key tested at `0x34ACC08A`. Question as for `0x0148`.
* **[`0x0147`](Elements/0x0147.md).**
  * Running: `0x34AB4786`; subject prefix string `0xE73E`; same check `0x34AB31E8`.
* **[`0x0148`](Elements/0x0148.md).**
  * Running: Action case for `0x0148` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`), with a setjmp guard.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEAC8`. Question `0x1701E2` from `0x34AC2696`; the condition is [§6.1](#61-format).
* **[`0x0149`](Elements/0x0149.md).**
  * Running: `0x34A8AC5E`: mask `0x440`; retries with the verb `openas` when there is no association.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEAC9`, placeholder "application". Table `0x347B6B50`; question as for `0x0148`.
* **[`0x014A`](Elements/0x014A.md).**
  * Running: Action case for `0x014A` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`). `IMAPIFolder` vtable `+0x54`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEACA`. Question `0x1701E4` from definition method `0x34ACC167`; `0x0142` from the table at `0x347B6B5C`.
* **[`0x014B`](Elements/0x014B.md).**
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEAD0`, placeholder "a script". Dialog 3001, `0x34AB13DC`. Yes to the question raises the rule to 1000000 (`0x34AC26FB`–`0x34AC2721`) before `0x00EF` is tried, so `0x00EF` is always added. No test of whether VBA is installed was found in the availability method `0x34ACC1AD`; without VBA the edit ends with an error (`0x34AB160A`).
* **[`0x014C`](Elements/0x014C.md).**
  * Running: Action case for `0x014C` (loop `0x34AA0701`, one action `0x34AA08F6`, jump table `0x34AA0E49`): `SetReadFlag` with `0x9` and then with `0x60`.
  * Wizard: The lists of elements ([§6.5](#65-rules-wizard-ui)). Text `0xEAD1`. Question `0x1A02A5` or `0x1A02A6` from `0x34AC2696`; the condition is [§6.1](#61-format).
* **[`0x0190`](Elements/0x0190.md).**
  * Server: "Can the server run it": `0x34AB9265`, which refuses event bit `0x4` at `0x34AB9294`. Upload loop `0x34AC8224`–`0x34AC830F`: refused, bit `0x1` clear and stamp no higher than 1000000 → not uploaded (`0x34AC827F`–`0x34AC8293` → `0x34AC8307`) and ServerRule cleared (`0x34AB9555`).
  * Wizard: Dialog 2301. Types `0x34AC91B2`; choice to event `0x34AB0E3B` and `0x34AB08C2`; templates `0x34AC8AF4`; question `0x1701C5`.
* **[AddressBookParameter](Parameters/AddressBookParameter.md).**
  * Wizard: `0x34A9F4DC`, dialog 2998. Level from `PR_DEPTH` (`0x30050003`).
* **[AddressParameter](Parameters/AddressParameter.md).**
  * Wizard: `0x34A9E9B8`: `IAddrBook::Address` (`0x34A9EB7B`), then `ResolveName` (`0x34A9EB94`, result ignored). Box texts `0xE75D` for `0x00CB`, `0x00D6`, `0x00D8` and `0x01F7` (`0x34A9EB02`–`0x34A9EB1A`), else `0xE75C`. Lists: `0x34A9EE10` tests `PR_ADDRTYPE` for `MAPIPDL` (`0x34A9EF46`), asks `0x1A02A1` in dialog 2320, "Add Personal Distribution List" (`0x34A9F00D`) unless already asked (`0x34A9F005`), and calls itself for lists inside lists (`0x34A9F383`). Description `0x34A9E876`.
* **[ApplicationParameter](Parameters/ApplicationParameter.md).**
  * Wizard: `0x34AA8AA0`; title `0x1800A5`; filter "All Files (*.*)|Executable Files (*.exe)|".
* **[CategoryParameter](Parameters/CategoryParameter.md).**
  * Wizard: `0x34AA1CCE`: splits the value at ", " (`0x34AA1D83`–`0x34AA1DF4`), keeps the entries the dialog marks (`0x34AA1E4B`) and joins them with "; " (`0x34AA1E59`). Description `0x34AA1B0C`.
* **[EventParameter](Parameters/EventParameter.md).**
  * Wizard: Dialog 2301, types `0x34AC91B2`, choice to event `0x34AB0E3B`, event to choice `0x34AB09C9`–`0x34AB09DA`.
* **[FolderParameter](Parameters/FolderParameter.md).**
  * Wizard: `0x34AA98DB` → `0x34AA9953`, stored by `0x34AA95B7`. `PR_ACCESS` (`0x0FF40003`) bit `0x10` at `0x34AA9AD9` and `0x34AA9C22`, text `0x1701C0`. Unicode warning `0x1A02FE`, `0x34AA9B5F`–`0x34AA9BBA`.
* **[FormTypeParameter](Parameters/FormTypeParameter.md).**
  * Wizard: Element edit `0x34ABF9C5` at `0x34ABFB74`: `MAPIOpenFormMgr`, `ResolveMultipleMessageClasses`, `SelectMultipleForms` with title `0xEA60`. More than one form in a rule below 980413 asks `0x1701E2`. The parameter's own edit method (`0x34ACA2DE`, one form) isn't reached for `0x00E4` and `0x0210`.
* **[ProfileStampParameter](Parameters/ProfileStampParameter.md).**
  * Wizard: Constructor `0x34AB756E`. Import: `0x34AB75C7`, mode 2 at `0x34AB75F2`–`0x34AB7600`. Description empty (`0x34AB7669`).
* **[RelevanceParameter](Parameters/RelevanceParameter.md).**
  * Wizard: `0x34AC56E4`, dialog 2332; default `0x34AC56AE`; limit `0x34AC531C`–`0x34AC5329`; arrows `0x34AC53DF` and `0x34AC53EF`.
* **[RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md).**
  * Wizard: `0x00ED`'s definition (`0x346656D0`) has parameter kind `0x14`, as `0x00E0`'s has. The edit method for it, `0x34AC55D4`, makes the dialog with `0x34AC4F63`, which names dialog 2315.
* **[ScriptParameter](Parameters/ScriptParameter.md).**
  * Wizard: `0x34AB13DC`, dialog 3001. List `0x34AB160A` → `0x348A4D1D`, entries of two strings. `0x34AB1343` copies the entry's second string to parameter `+0x14` and its first to `+0x08`; the serializer `0x34AB1381` writes `+0x14` first, so the second string is Name and the first is Function. Clearing `0x34AB132E`. The current choice is found by Name (`0x34AB15D2`).
* **[ServerReplyParameter](Parameters/ServerReplyParameter.md).**
  * Wizard: `0x34ACE44F` → `0x34ACE29B`; new message `0x34ACDFE1`; form `0x34ACE19D`; subject `0x34ACE385` (text `0x1A01F6`); a new message is deleted when the form returns `0x80004004` (`0x34ACE39D`–`0x34ACE407`); an existing one isn't (`0x34ACE3AF`–`0x34ACE3C3`).
* **[SoundParameter](Parameters/SoundParameter.md).**
  * Wizard: `0x34AA89E9`; title `0x1800A6`; filter "All Files (*.*)|Sound Files (*.wav)|".
* **[TemplateParameter](Parameters/TemplateParameter.md).**
  * Wizard: `0x34AC9292`; title `0x1800A7`; folder to the global at `0x34B85F18` (`0x34AC937B`–`0x34AC93AE`).

Not settled:

* The names of the two properties that items downloaded as headers only use for size and attachments (`0x8F05` and `0x8F07` in Outlook's numbering).
* What the item property number 5, set on a forwarded message before it is sent, does.
* Whether a caller above the rules code catches an exception from a custom action ([Outlook bugs §37](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-98-and-2000)).
* Whether `CONTAB32.DLL` gives `PT_NULL` for a missing contact ([Outlook bugs §41](OutlookBugs.md#41-outlook-2000-ends-when-it-forwards-to-a-contact-that-isnt-there)), and whether a converted Inbox Assistant rule can have a person condition without people ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-and-98-crash-uploading-a-converted-person-test-with-no-people)).
* Whether the actions list shows "assign it to the *category* category" and "notify me using *a specific message*" twice, because their records are in the table twice.
* What Exchange returns for a missing `PR_RULE_PROVIDER_DATA` ([Outlook bugs §13](OutlookBugs.md#13-outlook-97-and-98-cant-convert-the-inbox-assistants-own-rules)).
* Which procedures of the VBA project the script list takes. The routine `0x348A4D1D` in the VBA support code wasn't read to the end.

## 7. Outlook 2003

The DVD image (`en_microsoft_office_2003_dvd.iso`, Office 2003 Professional, August 2003) is a plain ISO 9660 image. `L2561403.CAB` holds `OUTLLIB.DLL` (9 August 2003), which contains the code, and `OUTLLIBR.DLL` (English resources). Both were extracted with `cabextract` and disassembled with `objdump`. Addresses below are in `OUTLLIB.DLL` (image base `0x30040000`).

Outlook 2003 itself wasn't run. Like Outlook 2002, it asks for a product key on its first start: `MSO.DLL` (image base `0x30C90000`) calls Windows Installer's `MsiCollectUserInfoW` (through `0x311634AD`), and when that fails, `0x30F9CE59` calls `TerminateProcess`. Its functions that load and save rules were run on their own ([§7.10](#710-running-its-load-and-save-functions)).

Every structure in this document was checked against this code. Outlook 2003 reads and writes exactly the layout Outlook 2002 does; the differences are in which versions and elements it accepts, and in what it does with some rules.

### 7.1 Format

* **Version table** (`0x3032CCF8`). 970102, 970812, 980413, 1000000, 1100000, 1200000, 1300000, then `0`, as in Outlook 2002. `0x30617DF0` sets WriterVersion's index from a stamp (the table's length, 7, for an unknown stamp) and `0x30617E26` reads the stamp at the index ([Rules §4](Rules.md#4-rulesheader)).
* **Header** (load `0x3061929B`, save `0x30619600`, copy `0x3061A0D1`). Same fields and handling as Outlook 2002. A first u32 with a top-four bit set is G0, read as 970102; a stamp above 1100000 is read as 1100000. New profiles (constructor `0x300C3BF4`) get stamp 1100000, WriterVersion `0x0010C8E0`, Unknown1–3 and ClearCategoriesRuleCreated = `0` and both Inbox Assistant settings = `1`. When Outlook imports the rules from a message's `PR_RW_RULES_STREAM` (`0x302AF45F`), it then raises the stamp to 1100000 if it is lower.
* **Upgrade Now** (`0x30619895`). Raises WriterVersion to 1100000 (index 4) and copies it into every rule's VersionStamp.
* **Export Rules** (`0x3061CB05`). Four file types: the stamp at WriterVersion's index, 1000000, 980413 and 970812 ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). With an unknown WriterVersion the first gives stamp 0, the G0s layout ([Rules §3.1](Rules.md#31-generations)).
* **Rule list** (`0x3061911B`). When saving at a lower version than a rule's own, a rule is left out unless all its elements fit that version (`0x306186F6`, element versions at `0x30632290`).
* **Rule** (`0x30618B6B`). VersionStamp (from 1000000, or always in Outlook's own copy), Name, Enabled, RunError, ServerRule, Flags (from 970812), ServerRuleId and DataSize (from 1000000), then the element list. The rule's contents use its own stamp. Rules above 1100000 are kept as raw bytes. DataSize `0` means no element list; the Flags `0x40` rule is written that way at 1100000. A failure reading the elements of a rule with Flags `0x1` or `0x2` is ignored ([Rules §5.1](Rules.md#51-ruleheader), [Rules §5.2](Rules.md#52-rule-flags)).
* **Rule versions.** Reading and writing use the rule's own stamp; exporting uses the target's ([Rules §5.1](Rules.md#51-ruleheader)). Outlook 2002 instead writes with the older of the stream's and the rule's.
* **Single rules.** Each server rule's provider data holds one rule, which Outlook reads through a stream of its own (`0x30622D34`, mode 1). This is where tolerating errors in rules with Flags `0x1`/`0x2` is safe.
* **Element list** (`0x30618810`) and **element** (`0x3061EDAC`). Unchanged from Outlook 2002: `0x00EA` (older form of junk senders) is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), an unknown identifier fails the load (error `0x0032007A`), and at version 970812 at most one parameter is written. New: an element whose definition's rule-set mask lacks bit `0x2` is discarded ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
* **Saving** (`0x30619C51`). Before every save, deletes the Outlook 98–2002 junk-mail rules: Flags `0x08`, `0x10` or `0x20`, or an element `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` (test at `0x30618729`).

### 7.2 Definitions and parameters

* **Definition tables** (48-byte records, built by `0x300C1A98` and `0x300C2DED`): item type `0x300C1B08` (1), conditions `0x300C1B38` (33), actions `0x300C2168` (34), exceptions `0x300C27C8` (26), event `0x300C2CA8` (1).
  * Each record is ID, group, kind, order, string ID, item-type and event masks, the `+0x20` flag, client-only, Outlook 2002's field, the `+0x24` flag, UI text ID, and a new rule-set mask.
  * The `+0x24` flag is no longer copied into the definition objects.
  * The `+0x20` flag is `0` only for `0x00F3` ("which is an *Alert E-mail*"), and Outlook reads it only when building that element's description.
  * Outlook 2002's field is still set only for `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"). Its getter (vtable slot 3 of the definition class, `0x30126BB0`) is called by the availability method in slot 4 (`0x30632356`), as in Outlook 2002 ([§6.2](#62-definitions-and-parameters)).
  * The rule-set mask is `3` for most elements, `2` for some (for example the client-only ones, the body word conditions `0x00CE` and `0x00CF`, and Cc `0x013C`), and `1` for `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification").
  * Every rule Outlook 2003 makes or loads has mask `2` (stored at rule `+0x7C`; set at `0x305F86EC`, `0x3062A8F8`, and passed as `2` by every caller of the rule serializer).
  * The only code that refers to `0x014D` or `0x014E` is their definition records.
* **New elements:** conditions `0x00F1` ("which is a meeting invitation or update") and `0x00F3` ("which is an Alert E-mail"), exception `0x0216`, and actions `0x014D` (a hidden "have server reply using"), `0x014E` ("notify me using a .NET notification", hidden), `0x014F` ("display a Desktop Alert") and `0x0150` ("flag message with a colored flag").
  * None of them is in Outlook 2002's definition tables, whose last IDs are `0x00F0` ("sender is in *specified* Address Book"), `0x014C` ("mark it as read") and `0x0215` ("except if sender is in *specified* Address Book"), so Outlook 2002 can't load them.
  * Because they all need version 1100000 (or, for `0x014D` and `0x014E`, are never written), Outlook 2002 meets them only inside rules stamped 1100000, which it keeps unparsed ([Rules §5.1](Rules.md#51-ruleheader)).
* **Parameter factory** (`0x30632768`, jump table `0x30632C7A`, kinds 1–`0x27`). New kinds: `0x24` (`0x014D`: the default class, Reserved and a String), `0x25` (`0x0150`: Reserved and a `u32`, [FlagColorParameter](Parameters/FlagColorParameter.md)), `0x26` (`0x00F3`: Reserved and a String, [AlertParameter](Parameters/AlertParameter.md)) and `0x27` (`0x0137`: the importance class, [ImportanceParameter](Parameters/ImportanceParameter.md)). Every other kind keeps its layout.
* **Rule-set mask** ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). The Rules Wizard lists only elements whose mask overlaps its own (`0x306053CE`). Outlook's own rules always use `2`; no code makes a rule set with bit `0x1`, and nothing creates `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification"). For rule sets without bit `0x1`, `0x3061AB45` marks the computer-specific elements (sound, application, script, account, address book), which are tied to "on this computer only" (`0x00EF`, `0x3061EC0B`).
* **Document properties on load** (`0x30607459`). Field is mapped to a named property in the current store and PropTag's ID replaced ([FormParameter](Parameters/FormParameter.md)).
* **Document Properties dialog.** Its menu lists the 26 Office document properties ([FormParameter](Parameters/FormParameter.md), table `0x306095B0`) as commands 4000 and up, and form fields as commands 5000 and up. A document property is created with MatchIfMissing `1`, and its copy under the property's other name with `0`.
* **Parameter Reserved field** and **DocumentProperty Unknown1**: set (to `0` and `1`), serialized and copied, never otherwise read.

### 7.3 Exchange server rules

Outlook 2003 builds server rules as Outlook 2002 does ([§6](#6-outlook-2002)): the condition switch is at `0x3062B4B2` and the action switch at `0x3062BB2E`. Compared with Outlook 2002's table, it adds two conditions and their exceptions:

| Element | Server form |
|---|---|
| `0x00F1`, `0x0216` meeting invitation or update | `RES_OR` of two content restrictions on `PR_MESSAGE_CLASS`, prefix and ignore case: `IPM.Schedule.Meeting.Request` and `IPM.Schedule.Meeting.Canceled` (`0x3062A543`) |
| `0x00F3` Alert E-mail | Content restriction on `PR_TRANSPORT_MESSAGE_HEADERS`, substring and ignore case, for the part of the alert's name after its last U+0001 (`0x3062A5E7`) |

The actions with a server form are unchanged (`0x012C`, `0x012D`, `0x012E`, `0x0139`, `0x0142`, `0x0144`, `0x0146`, `0x0147`). The switches also accept the IDs `0x00D6`, `0x00D8` (as "from"), `0x00D9` (as words in the body), `0x0202`, `0x0204`, `0x0205`, `0x0134` (as move) and `0x0135` (as forward), none of which is in the definition tables, so no rule can contain them.

`PR_RULE_PROVIDER` is still `RuleOrganizer` (`0x3012E210`), and a deferred action message is matched to its rule as in Outlook 2002 (`0x30601897`). Each server rule's provider data is read as a one-rule stream (`0x30622D34`).

**Reading foreign server rules back** (`0x3060BCCA` and the functions after it). Outlook 2003 rebuilds rules it didn't write, such as Inbox Assistant rules, from their restrictions. It dispatches on the property tag of each property or content restriction (`0x3060BD21`). A restriction inside `RES_NOT` becomes the matching exception (the condition's ID + `0x012C`).

The property each restriction tests, and the element it becomes, are in [Server rules §5](ServerRules.md#5-reading-server-rules-back).

### 7.4 Running client rules

**Run modes in other versions.**

* **[O97]** Outlook 97's event test (`0x1002C243`, slot `+0x5C` of the message vtable `0x10071CD8`, mode at message `+4`) matches "arrives" only in mode `0` and "sent" only in mode `2`.
  * Run on `Outlook97_AssignToCategory.rwz` and `Outlook97_NotifyRead.rwz` (`RunRules`, `0x10011FF6`) with flags `0`, `1`, `2`, `4`, `5`, `8` and `0xFFFFFFFF`, in modes `0`–`4` and `6`, a rule ran only in mode `0` with bit `0x1` and in mode `2` with bit `0x4`.
  * Uploading `Outlook97_Delete.rwz` with the same flags and `9` and `0xC` left out only `4` and `0xC`.
  * A job (constructor `0x100119A1`, mode at `+0x14`) runs the rules (`0x10011C56`): it first saves the message in mode `2` (`0x10011C87`, `SaveChanges(KEEP_OPEN_READWRITE)`), and the run (`0x10012172`) copies the mode into the message.
  * Three triggers make jobs.
    * The new-mail notification (`0x1001A44F`, `fnevNewMail` at `0x1001A492`) runs only when some enabled rule is for received messages (`0x1001A482`), with mode `0` (`0x1001A4C9`).
    * `OnSubmit` (`0x10001BEF`, slot `+0x24` of the `IExchExtMessageEvents` vtable `0x100735D0`) makes a mode-`2` job (`0x1000C6E8`) only when some enabled rule is for sent messages (`0x10001C51`), and `OnWriteComplete` (`0x10001BD4`, slot `+0x18`) runs it (`0x1000C671`).
    * A deferred action message (class test `0x10017A17`) is run in mode `0` on the message in the Inbox (`0x100175AB`: `GetReceiveFolder`, `OpenEntry`; job at `0x10017680`).
  * The event bits tested are the OR of every enabled rule's event flags (`0x1000EB35`).
* **[O98]** Outlook 98 is the same. Event test `0x6E408F0C` (mode at message `+0x100`); run `0x6E408847` (mode copied at `0x6E40886A`); job constructor `0x6E40801F` (mode at `+0x18`); the job (`0x6E40809F`) saves the message in mode `2` (`0x6E4AC94F`). New mail: `0x6E407E44` (test at `0x6E407ED2`), mode `0` through `0x6E407FCF`. Sent: mode `2` at `0x6E76ACBD`, run at `0x6E76ABE9`. Deferred actions: `0x6E774845`, mode `0` (`0x6E7748A2`), reached from `0x6E774903` after the class test (`0x6E774AAE`).
* **[O2000]** Outlook 2000's event test (`0x3A876940`, slot `+0x8C` of vtable `0x3A5A6B6C`, mode at message `+0x118`) is Outlook 2003's: "arrives" in modes `0` and `4`, "sent" in `2` and `4`.
  * The run (`0x3A873500`) copies the job's mode (`+0x18`, constructor `0x3A872FB7`) at `0x3A87356C`, and the job saves the message in mode `2` (`0x3A87328B`).
  * New mail: `0x3A532B21` (test at `0x3A532BAB`), mode `0` through `0x3A87341D` (`0x3A8707FE`).
  * Sent: mode `2` (`0x3A870792`).
  * Deferred actions: `0x3A87C5DD`, mode `0` (`0x3A87C63A`), reached through `0x3A87C69B` after the class test (`0x3A87C828`).
  * Folder run: `0x3A883473`, 500 rows at a time, mode `4` (`0x3A883710`), through the subfolders (`0x3A8837B4`, which calls itself at `0x3A8838D8`). It is entered from `0x3A88319D`, whose three callers include code next to the Run Rules Now dialog (`0x3A86EE52`; dialog 2330 at `0x3A86E3B5`) and next to the wizard's last page (`0x3A894C0C`; dialog 2306 at `0x3A8946D5`).
* **[O2002]** Outlook 2002 is the same as Outlook 2000.
  * Event test `0x34AB20E4` (mode at message `+0x124`); run `0x34A9FDCA` (mode copied at `0x34A9FDFC`); job constructor `0x34A9F983`; the job saves the message in mode `2` (`0x34A9FC44`).
  * Sent (`0x34AA83F3`) and new mail (`0x34AA848D`) are both in `0x34AA81E2`.
  * Deferred actions: `0x34AA4525`, mode `0` (`0x34AA47AD`; its direct run `0x34AA1257`, called at `0x34AA4743`, also copies mode `0`, `0x34AA1289`), reached from `0x34AA48CD` after the class test (`0x34AA4972`).
  * Folder run: `0x34AC4646` (500 rows, `0x34AC48B1`), mode `4` (`0x34AC492E`), through the subfolders (`0x34AC4A42`, which calls itself at `0x34AC4B48`). It is entered from `0x34AC4438`, whose three callers include code next to the wizard's last page (`0x34AA9063`; dialog 2306 at `0x34AA8B43`) and next to Run Rules Now (`0x34AB8371`; dialog 2330 at `0x34AB79AF`).

* **[O2003]** As described below.
* **[O2007–2010]** Outlook 2007 and 2010 have the same event test (Outlook 2007: `0x303E73E6`, mode at message `+0x16C`; Outlook 2010: `0x30162959`, mode at message `+0x168`) and the same mode test in the move/copy path (Outlook 2007: `0x302F223E`; Outlook 2010: `0x309FD69B`).
  * Outlook 2010's run (`0x30161E24`) copies the context's mode into the message before the rules loop, and its deferred-action path passes mode `0` or `4` ([§9.4](#94-running-client-rules));
  * Outlook 2007's run (`0x303E6DC9`) is called at `0x303421E9`, in a split-off block whose trace tags match the cold part of Outlook 2010's run entry (`0x303D1766`), and its deferred-action path (`0x304DCD0F`) is called at `0x302C66C5` with mode `0` or `4`, from bit `0x2` of the message object's flags at `+0x48` (`0x302C66B6`).
  * That block belongs to the run entry `0x30342202`, which has four callers, each of which first builds a context with its mode (`0x3065469F`, mode as the second argument):
    * `0` or `4` for deferred action messages (`0x302C67A3`, context at `0x302C6794`; its trace tags match Outlook 2010's `0x309E888F`);
    * `4` for the folder run (`0x303B265C`, `push 4` at `0x303B2644`; its trace tags match Outlook 2010's `0x30A1C24F`);
    * `2` (`0x30654673`, `push 2` at `0x30654664`), for sent messages;
    * `0` for new mail (`0x30568D0A`, mode set at `0x30568CFB`; also `0x303E6C1B`).
  * So Outlook 2007 has the same four triggers as Outlook 2010.
* **[O2010]** Outlook 2010's run is reached through `0x3016063F`.
  * Four triggers call it after building a context with their mode (`0x301605AC`):
    * mode `0` (`0x30159E4E`);
    * mode `2` for a sent message (`0x303D1DEB`);
    * mode `0` or `4` for deferred action messages (`0x309E888F`; `4` when bit `0x2` of the message object's flags at `+0x30` is set, `0x309E887C`);
    * mode `4` for messages already in a folder (`0x30A1C24F`, 500 rows at a time).
  * That folder run starts at `0x30A1C985`. It goes through the folder and its subfolders (`0x30A1C7AC`, which calls itself for each subfolder).
  * It has four callers, among them code next to the Run Rules Now dialog (`0x30A0264D`; dialog 2330 at `0x30A02005`) and code next to the Rules Wizard's last page (`0x309EC646`; dialog 2306 at `0x309EBEE7`). **[Inferred]** These are Run Rules Now and "Run this rule now on messages already in the current folder".
* **[O2013]** Outlook 2013's run (`0xEDDEFD`) is reached through `0xEDF6C1`, after the context is built (`0xEDF5AD`).
  * Its deferred-action path is `0xEDE1A9`, and its folder run `0xF25BFD` (500 rows at a time, `0xF25F91`).
  * Its event test is `0xEEA58A`, with the mode at message `+0x164` ([EventParameter](Parameters/EventParameter.md)).
  * Its four triggers pass the same modes as Outlook 2010's:
    * `0` (`0x8699C5`);
    * `2` for a sent message (`0x7FE3EB`);
    * `0` or `4` for deferred action messages (`0xEE1073`, `4` when bit `0x2` of the flags at `+0x30` is set, `0xEE1055`);
    * `4` for the folder run (`0xF2632E`).
* **[O2016]** Outlook 2016's run (`0x141000BE0`) is reached through `0x141000FD8`.
  * Its deferred-action path retests the client-only elements in `0x141000980` ([§11.4](#114-running-client-rules)), its folder run has the same trace tags as Outlook 2013's (`0x141063580`, `0x141063AC0`), and its event test is `0x14100E0C4`, with the mode at message `+0x190`.
  * Its four triggers build the run's context through `0x140FFEE8C`, the counterpart of `0xEDF5AD`, and pass the same modes as Outlook 2013's:
    * `0` for new mail (`0x140649C54`);
    * `2` for a sent message (`0x1405374C3`);
    * `0` or `4` for deferred action messages (`0x1410037B7`–`0x1410037BF`: bit `0x2` of the flags at `+0x4C`, doubled);
    * `4` for the folder run (`0x141063FBE`).

**How a run works.** **[O2003]** Every trigger first builds a run context (`0x305FC972`) and then calls the run (`0x305FD62E`), which goes through the rules in list order (`0x305FD3EA`).

* The context's mode (`+0x18`) depends on the trigger: Cached Exchange Mode passes `4` (`0x30625584`), one caller passes `2` (`0x30300BDE`), and the others `0` (`0x30300B17`, `0x306016D1`).
* The run copies the mode into the rule-evaluation object (`+0x13C`, at `0x305FD424` and in the deferred path `0x305FD2D1`).
* The mode says which kind of message is being processed. The event test (`0x30610131`) matches a rule whose `0x0190` ("apply this rule *after the message arrives*") flags have "arrives" (`0x1`) only in modes `0` and `4`, and "sent" (`0x4`) only in modes `2` and `4`. So `0` is a received message, `2` a sent one, and `4` (Cached Exchange Mode) runs both kinds of rule.
* In mode `2` the run first saves the message (`SaveChanges(KEEP_OPEN_READWRITE)`, `0x305FD677`).
* The move/copy helper (`0x30613960`) checks the message's store (`PR_MDB_PROVIDER`, `0x30237D10`) and may read an undocumented `PSETID_Common` named property (`0x8578`, `0x30611642`), but only in modes `0` and `4`.

**[O2003]** For each rule:

1. The run stops if it was aborted or a rule stopped processing.
2. Rules Outlook can't run are skipped: rules newer than 1100000, which are kept unparsed, and rules with internal state bit `0x20` or `0x40` set (rule method `+0x8`, `0x30617F09`; these bits are in memory, not in the file's Flags).
3. A rule that can run entirely on the server is normally left to it.
   * Rule method `+0x18` (`0x3061849F`) says whether it can: the rule has an action, doesn't run on sent mail (event bit `0x4`), and every element can run on the server, as in Outlook 97 ([§3.3](#33-server-rules)).
   * Such a rule is skipped when a global state bit (`0x2`, read by `0x3009596E`) is set; **[Inferred]** that bit means Outlook is connected to the server.
   * **[O2010–2016]** In Outlook 2010–2016 the bit comes from the MAPI offline state: the helper gets an object through `HrCreateOfflineObj`, calls its method `+0x14` (`IMAPIOffline::GetCurrentState`; `+0x28` in the 64-bit Outlook 2016) and keeps the low two bits (Outlook 2010: `0x300793D1`; Outlook 2013: `0x448C31`, thunk `0x436A16`; Outlook 2016: `0x1400596D0`, `& 3` at `0x140059723`, tested by `0x1400596AC`). Bit `0x2` there is `MAPIOFFLINE_STATE_ONLINE`, so in these versions it does mean that Outlook is online.
   * When the bit is clear, the rule runs on the client only if it moves or copies the message (`0x0139` or `0x012C`, checked at `0x306186BC`).
4. Disabled rules are skipped (rule method `+0x14`).
5. The conditions and exceptions are tested ([§7.8](#78-evaluating-conditions-on-the-client)). If they all pass, the actions run in order (`0x305FD1F2`), with RunError and Enabled updated after each ([Rules §5.1](Rules.md#51-ruleheader)).
6. After the rule, the run stops if one of its actions set the stop flag, and otherwise moves to the next rule. "Stop processing more rules" (`0x0142`) and the Net Folders action (`0x0141`) set it (`0x305FD012`). So do "delete it" and "permanently delete", which also mark the message as gone (`0x305FCBB4`, `0x305FCBCF`), so deleting a message always ends processing.

When the run finishes, Outlook saves the rules (`0x305FD5E2`, calling the save routine `0x30619C51`) if any action returned `1` (`0x305FD554`). An action returns `1` when it failed and has already reported the error itself, as the script and redirect handlers do, so the save records the changed RunError.

**Deferred actions.** For a rule that the server matched and handed back with a deferred action, Outlook runs a shorter routine (`0x305FD29E`). It skips the rule if it is disabled or can't be run (as above), and retests only the conditions and exceptions that are client-only, apart from "on this computer only" (element method `+0x28`, the definition's client-only flag). If there are none, it runs the actions without testing anything, because the server has already matched the rest.

**Action handlers** (message methods, vtable `0x301253E8`, from the switch at `0x305FCA9E`):

| Action | Method | Notes |
|---|---|---|
| `0x012C` move, `0x0139` ("move a copy to the *specified* folder") copy | `+0xA8` (`0x30614A87`) | One method for both. |
| `0x012D` delete | `+0xBC` | Also stops processing (see step 6). |
| `0x014A` permanently delete | `+0xB0` | Separate from "delete it"; also stops processing. |
| `0x012E` forward | `+0xB4` | |
| `0x0147` forward as attachment | `+0xB8` | |
| `0x0144` redirect | own code (`0x305FCC28`) | Only reports an error, with the message `0x320022`, through the shared reporter `0x305FD02E`. |
| `0x012F` reply using template, `0x0146` ("have server reply using *a specific message*") server reply, `0x014D` ("have server reply using *a specific message*") | `+0xC0` (`0x306144F7`) | One method for all three; it uses `MSO.DLL` ordinal 1455 and `wcsncmp`. |
| `0x0130` alert window | `+0xC4` | |
| `0x0131` flag | `+0xDC` | Computes the due date (`LocalFileTimeToFileTime`). |
| `0x0132` clear flag | `+0xD4` | |
| `0x0133` category | `+0xCC` | |
| `0x0136` play a sound | `MSO.DLL` ordinal 6314 | Called directly. |
| `0x0137` importance, `0x0138` ("mark it as *sensitivity*") sensitivity | `+0xF4`, `+0xF0` | |
| `0x013A` read receipt, `0x013B` ("notify me when it is delivered") delivery receipt | `+0xF8`, `+0xFC` | |
| `0x013C` Cc | `+0x100` | Adds recipients with `PR_RECIPIENT_TYPE`. |
| `0x013E` defer delivery | `+0x108` | Computes the time (`LocalFileTimeToFileTime`). |
| `0x013F` custom action | `+0x104` | |
| `0x0145` add to relevance | `+0xD0` | |
| `0x0148` print | `+0xAC` | |
| `0x0149` start application | own code (`0x3061EB3E`) | |
| `0x014B` run a script | own code (`0x305FCE68`) | Opens the message as an Outlook item (`0x305FC73A`: `OpenEntry`, then its store, then item type `5`), passes it as a single VARIANT argument, and calls the VBA procedure the parameter names (`0x303F1215`, `0x303F11A7`). On failure it reports an error naming the procedure (string `0x1E025C`). |
| `0x014C` mark as read | `+0xEC` | |
| `0x014F` Desktop Alert, `0x0150` ("flag message with *a colored flag*") coloured flag | `+0xC8`, `+0xD8` | See below. |
| `0x0141` Net Folders, `0x0142` ("stop processing more rules") stop processing | `0x305FD012` | Set the run's stop flag. |
| `0x0143` | none | Returns without doing anything. |
| `0x0134`, `0x0135`, `0x013D`, `0x0140` (hidden, no text), `0x014E` ("notify me using a .NET notification") | none (`0x305FD01B`) | No handler. Outlook asks the element whether it is available (element method `+0x18`, with argument 1; definition method `0x30632356`) and reports an error for the rule (message `0x32004F`) only if it isn't. That is so only for a definition marked server-only (field `+0x20`), which `0x0140` (record `0x300C26A8`) and `0x014E` (`0x300C2738`) aren't, so nothing is reported. The other three have no definition. |

* **[O98–2000]** Outlook 98 and 2000 don't have the move-or-copy check for server-capable rules (step 3) in this form.
* **[O2002–2007]** Outlook 2002 (`0x34AB9540`), 2003 (`0x306186BC`) and 2007 (`0x304E77C2`) have it.
* **[O2010]** Outlook 2010 has it too (`0x30A03E7A`, called from the run at `0x303D1583`).
* **[O2013]** So does Outlook 2013 (`0xEEF96F`). The run first asks whether the rule can run on the server (`0x30A041CF`) and reads the global state bit (`0x3008C948`; Outlook 2013: `0x477A05`), which is the online bit of the MAPI offline state (step 3).
* **[O2016]** So does Outlook 2016 (`0x141016800`, testing `0x012C` and `0x0139`). Its run makes the same three calls in the same order: whether the rule can run on the server (`0x14101A730`, called at `0x141000CFA`), the online bit (`0x14012D1A0`, which asks `0x1400596AC` for bit `0x2`, called at `0x141000D03`), and the move-or-copy check (called at `0x141000D15`).

The action switch for client rules is at `0x305FCA9E`. Each action calls a method of the object that runs the rule. Compared with Outlook 2002:

* `0x014F` (display a Desktop Alert) and `0x0150` (flag with a colour) have their own handlers. The actions are methods of the message being processed (vtable `0x301253E8`), which collects property changes in a fixed property list (`0x30712D0C`) and saves them together.
  * **Flag with a colour** (`0x306131C4`): sets `PR_FLAG_ICON` to the colour and `PR_FLAG_STATUS` to `2` (flagged). If the message has no flag text (named property, list index `0x24`), it sets the default flag text from Office's resources. Colour `0` instead marks the colour for removal, as "clear the Message flag" does. This confirms that [FlagColorParameter](Parameters/FlagColorParameter.md)'s Color is a `PR_FLAG_ICON` value.
  * **Display a Desktop Alert** (`0x3061198E`): shows Outlook's New Mail Desktop Alert for the message (`0x3026F08D`). When Outlook shows it for new mail, it first checks the "Display a New Mail Desktop Alert" option; the rule shows it whatever that option says.
* `0x014D` runs the same handler as "reply using a template" (`0x012F`) and "have server reply" (`0x0146`).
* `0x014E` has no handler: like `0x0134`, `0x0135`, `0x013D` and `0x0140` (hidden, no text), it goes to the default case, which does nothing for it.
* **Run errors** (`0x305FD1F2`). After each action Outlook sets the rule's RunError to whether the action failed (setter `0x30335DAB`). When one fails, it also turns the rule off and adds it to the "Rules in Error" list (`0x306237DC`) ([Rules §5.1](Rules.md#51-ruleheader)).

### 7.5 Import

`HrImportRules` (`0x305FF920`) maps the Outlook Express element codes exactly as Outlook 2002 does ([§6.6](#66-outlook-express-rule-import)): conditions 0–9 at `0x305FF29E`, actions 1, 2, 3, 7, 9, 10 and 100 at `0x305FF483`. `IMPMAIL.DLL` (23 July 2003) still reads `Software\Microsoft\Outlook Express\5.0`. The completion message now points to "Tools | Rules and Alerts".

### 7.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2002's:

* The Rules Wizard becomes **Rules and Alerts** on the Tools menu. Dialog 2300 is now "E-mail Rules", and a new page 2302, "Manage Alerts", lists Office alerts (2334 "New Alert", with an alert source or web site address; 2335 "Alert Properties", with Alert Source, Alert Description, Modify Alert and View Item). These alerts are what create condition `0x00F3` ("which is an *Alert E-mail*").
* New dialog 2336, "Select Flag Color" ("Flag message using this color"), for `0x0150` ([FlagColorParameter](Parameters/FlagColorParameter.md)).
* Renamed: 2313 "Notification Message" → "Alert Message", for `0x0130` ("display *a specific message* in the New Item Alert window"); 2321 "New Messages of Interest" → "New Item Alerts".
* Removed: 1910 "Filter Messages" and 2323.
* The wizard's template strings come in two groups, "Stay Organized" and "Stay Up to Date", plus blank rules "Check messages when they arrive" and "Check messages after sending". New among them are "Flag messages from someone with a colored flag" and "Send an alert to my mobile device when I get messages from someone"; the others include moving messages from someone, with specific words in the subject or sent to a distribution list, deleting a conversation, showing mail in the New Item Alert window, and playing a sound. The list is made at `0x3062F7F4`, which doesn't use the strings for assigning categories (`0x4E35`, `0x4E36`).
* The strings that Outlook 2002 doesn't have, and where they are used: the marks after a rule's name `0x2D0158` and `0x2D00E1`–`0x2D00E3` (`0x3061FF76`–`0x30620034`; computer's ID `0x306184FC`, missing value `0x3061EC21`–`0x3061EC31`, state bits `0x40` and `0x20`); the question about missing values `0x2D0159` (`0x3061E44F`–`0x3061E492`); the description of a newer rule `0x2D0157`; the label for the importance action `0x2D0153`. Run Rules Now leaves rules out at `0x30616F2A`, `0x30616F4A` and `0x30616F69`.
* **Server-only actions.** Only `0x0144` and `0x0146` have field `+0x20` of their definitions set. The test is element method `+0x18` (`0x3061E9E8`), which calls the definition's (`0x30632356`). The wizard's lists call it at `0x305FEDE4` and `0x305FEEDC` (conditions), `0x305F7238` and `0x305F7335` (actions) and `0x306053C3` (exceptions), with the wizard's field `+0xB20`, set when the store has no Exchange server rules (`0x30624653`). It is also called for the templates (`0x3060F8BB`–`0x3060F8D4`), Run Rules Now (`0x30616F51`–`0x30616F67`) and the editing of a value (`0x3061F563`).
* The old junk-mail lists remain as `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt` strings, next to the new Junk E-mail Filter's options.
* The Options dialog keeps Outlook 2002's "Rules upgrade" section and "Upgrade Now" button.

### 7.7 The rules message and Cached Exchange Mode

**Finding the rules message** (`0x300C3E70`). Outlook opens the folder's associated contents table, keeps the rows whose `PR_MESSAGE_CLASS` is `IPM.RuleOrganizer`, sorts them by `PR_LAST_MODIFICATION_TIME`, newest first, and uses the first. So if a store holds several rules messages, the most recently modified wins. It reads the rules from that message's `PR_RW_RULES_STREAM` in its own-copy mode, which reads and writes every rule's VersionStamp and ServerRuleId whatever the version ([Rules §5.1](Rules.md#51-ruleheader)).

**Creating it** (`0x302AF31F`). If there is no rules message and Outlook needs one, it creates an associated message with subject `Outlook Rules Organizer` and writes the stream to `PR_RW_RULES_STREAM`.

**Migrating older rules** (`0x300C4294`). When a store has no rules message, and a per-store "already migrated" setting is still clear, Outlook 2003 looks for older rules to import:

1. It reads the profile name (`PR_PROFILE_NAME`) from the profile section and opens `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`, the file Outlook 2000 and earlier keep ([Rules §1.2](Rules.md#12-where-rules-are-stored)).
2. If it can't get the profile name, it opens `PR_RW_RULES_STREAM` on the profile section itself instead.

It loads what it found in import mode, which clears every ServerRuleId, and raises the stream's stamp to at least 1100000 (`0x302AF4A3`). It then sets the "migrated" setting and marks the rules to be saved into the store's rules message.

* **[O2007]** Outlook 2007 still migrates. Its routine that loads a store's rules (`0x309EBC50`) looks for the rules message (`0x309BB031`). When that fails with `MAPI_E_NOT_FOUND` and field `+0x18` of the rules object is `0`, it calls the migration (`0x309BB332`). The migration opens the profile section (`IMAPISession::OpenProfileSection`, `0x309BB3C2`) and builds the file name from `PR_PROFILE_NAME` (`0x3D12001E`) and `.RWZ` (`0x309BB463`, string at `0x309BB55C`). It then opens the file with `OpenStreamOnFile` (`0x309BB40C`).
* **[O2010–2016]** Outlook 2010–2016 no longer migrate.
  * Their routines that load a store's rules (Outlook 2010: `0x3015BC2B`; Outlook 2013: `0x570F68`; Outlook 2016: `0x14019F0D8`) have the same shape as Outlook 2007's. They clear the same fields, get the same two entry IDs, and look for the rules message (Outlook 2010: `0x3015BDA7`; Outlook 2013: `0x5710C0`; Outlook 2016: `0x14019F348`). All three use the trace tag `0x6F756F61` when that search fails (Outlook 2016: `0x14019F314`).
  * But on `MAPI_E_NOT_FOUND`, when field `+0x1C` is `0` (the field one place after Outlook 2007's `+0x18`), they skip the header load and go straight on to the step that follows it (Outlook 2010: `0x3015BCEF` → `0x3015BD20`, calling `0x3015C4D8`; Outlook 2013: `0x57102C` → `0x571047`, calling `0x57154C`; Outlook 2016: `0x14019F21C` → `0x14019F24B`, calling `0x14019F7D0`). Nothing else is called on that path, so the store starts with an empty list. Outlook 2010 then compares it with the server's rules (`0x3015BD2E`), and takes the server's rules without asking when there are any (`0x303AB1C0` → `0x30A043A6`).
  * None of them has the migration's trace tag `0x6F757577`.
  * Outlook 2010 has `.RWZ` only in a list of file extensions, with `.FAV`, `.xml` and `.sharing.xml.obi` (`0x305D4314`–`0x305D4338`). That list is used by `0x305D3E5C`, which takes two names and copies files with `CopyFileA` (`0x305D423E`). It copies the files named after one profile to a second profile name, when Outlook 2010 makes its own copy of a profile ([§9.9](#99-evidence-for-each-element)). It doesn't load rules.
  * Outlook 2013 and 2016 have no `.RWZ` string at all.

**Cached Exchange Mode.** `HrTriggerCachedExchangeRules` (exported, `0x30623A77`) is new in Outlook 2003.

* It takes a structure whose first field must be `1`. It queues a job on Outlook's main thread and waits for it (`0x306239C0`). The job opens the default store's Inbox (`GetReceiveFolder`) and runs the client rules on newly arrived items (`0x306021E4`).
* The caller is the Exchange store provider, `EMSMDB32.DLL` (Office 2003, version 11.0.5604). It finds the loaded `outllib.dll`, looks up `HrTriggerCachedExchangeRules` and calls it (`0x35C020ED`).
* It also loads `HrGetRulesMachineID` to get this computer's 33-character ID, and uses it to restrict the server's rules table to three providers (`0x35C04E98`): Outlook's own rules (`RuleOrganizer`), the Out of Office Assistant's (`MSFT:TDX OOF Rules`) and the Inbox Assistant's (`MSFT:TDX Rules`).
* For each provider it matches the plain name as a prefix, or the name (`RuleOrganizer2` for Outlook's rules) followed by the computer ID exactly.
* The rules themselves are stored and read exactly as in online mode.

* **[O2007]** Outlook 2007 no longer exports it, but still exports `HrGetRulesMachineID`.
* **[O2010]** Outlook 2010 exports neither. Outlook 2007 already works as Outlook 2010 does below: it has `HrCleanupDAM` (`0x304DF1B7`, named by the same debug messages), which reads the message's stale flags (`0x0E2E0003`, `0x304DF104`) and sets bit `0x2` of the deferred action message's flags (`0x304DF161`), and that bit gives mode `4` when the deferred actions run (`0x302C66B6`). No separate Cached Exchange Mode trigger was found ([§7.4](#74-running-client-rules)).
* **[O2010]** Outlook 2010 has no separate trigger that runs rules with mode `4` for Cached Exchange Mode. Its mode-`4` runs are the folder run used by Run Rules Now ([§7.4](#74-running-client-rules)) and deferred action messages whose flag bit `0x2` is set.
  * That bit is set by `HrCleanupDAM` (`0x309E912B`, named by its own debug messages). It opens the message that a deferred action message refers to (`PR_DAM_ORIGINAL_ENTRYID`).
    * If the message can't be found, it deletes the deferred action message.
    * Otherwise it reads the message's stale flags (`0x0E2E0003`).
    * When bit `0x1` of those flags is clear, it sets bit `0x2` (`0x309E923B`), runs the deferred actions (`0x309E8AB2`) and clears the bit again.
    * When bit `0x1` is set, it skips the message, which its debug message calls a "stale hidden message".
* **[O2013]** Outlook 2013 exports neither function either, and has the same `HrCleanupDAM` (`0xEDF97C`) and folder run ([§10.4](#104-running-client-rules)).
* **[O2016]** So does Outlook 2016 (`HrCleanupDAM`: `0x141001D74`; [§11.4](#114-running-client-rules)).

**Saving.** Each store has its own rules object, and Outlook saves every rules object marked as changed (`0x30623B37`, which calls `0x30619C51` for each).

### 7.8 Evaluating conditions on the client

`0x305FC9F6` tests a rule's conditions and exceptions in order and stops at the first that fails, so they are combined with AND. `0x305FC012` tests one element by calling a method of the message being processed (vtable `0x301253E8`). Exceptions are tested as their condition with the result inverted.

The test for each element is in [Running §3](Running.md#3-condition-tests). `0x00C9` (sent only to me) has its own test, `0x306123D5`, and `0x00EF` (on this computer only) compares the parameter's GUID with this computer's ID at `0x30701BD0`.

The conditions on the user (`0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`) use the recipient table alone: `0x30611E58` compares each row's `PR_SEARCH_KEY` (`0x300B0102`) with the user's own addresses, and `0x00C9` also needs the table to have one row (`0x30611F85`). `0x00E5` looks in the recipients' search keys (`0x30612D76`), `0x00E6` in the sender's (`0x3061144D`), both after `CharUpperA`, and `0x00E8` in the headers (`0x30613375`). `0x00F1` (`0x306103E9`) and `0x00E4` compare message classes with `0x30071B39`, which accepts the name itself or the name followed by ".".

Every other condition has its own method; the switch is at `0x305FC057` (IDs `0x0064`–`0x00EF`), with the later IDs and the exceptions tested by comparisons after it.

### 7.9 Out of Office rules

Out of Office rules are server rules whose `PR_RULE_PROVIDER` is `MSFT:TDX OOF Rules`. They are created by Exchange's Out of Office Assistant, not by the code that reads and writes this format:

* **Outlook 2003.** `OUTLLIB.DLL` has no Out of Office Assistant: neither it nor `OUTLLIBR.DLL` has its dialogs. Outlook only recognises the provider name:
  * on deferred action messages (`0x30601BF8`), where a provider of `MSFT:TDX OOF Rules` or `MSFT:TDX Rules` marks the message as coming from an Exchange assistant's rule rather than one of Outlook's;
  * through `EMSMDB32.DLL`'s cached-mode query ([§7.7](#77-the-rules-message-and-cached-exchange-mode)).
* **Outlook 2007.** `OUTLOOK.EXE` has an "Out of Office Assistant" dialog, but it is Exchange 2007's: on or off, a time range, and the reply text. It has no rule editor. Its only use of the provider name is the same deferred-action test (`0x303AA6F7`).
* **Outlook 2010.** Its Out of Office dialog is "Automatic Replies" (3662), which has a "Rules..." button (control `0x1100`). `OUTLOOK.EXE` has no rule editor for it.
  * The Exchange assistants' dialogs are in `MAPIR.DLL`, the resources for Office 2010's MAPI: an older "Automatic Replies" dialog with a rule list (15110), "Inbox Assistant" (15109) and two "Edit Rule" dialogs (15105, 15106). Their conditions are From, Sent To, Sent directly to me, Copied (Cc) to me, Subject and Message body. Their actions include Alert, Delete, Move, Copy, Forward, Reply with template and Return to Sender.
  * The provider names `MSFT:TDX OOF Rules` and `MSFT:TDX Rules` are in `OLMAPI32.DLL` (14.0.4760, `0x4092714C`, `0x4092713C`). **[Inferred]** The "Rules..." button opens that editor, which keeps its rules on the server under those providers rather than in this format.
  * `OUTLOOK.EXE` still uses the provider names only in the deferred-action test (`0x309E74A5`).
* **Outlook 2013.** Its "Automatic Replies" dialog (3662) is unchanged, and `OUTLOOK.EXE` still has the provider names `MSFT:TDX OOF Rules` and `MSFT:TDX Rules`.
  * Its `MAPIR.DLL` still has the same four Exchange assistant dialogs: "Automatic Replies" (15110), "Inbox Assistant" (15109) and two "Edit Rule" dialogs (15105, 15106), with the same conditions and actions.
  * The provider names are in `OLMAPI32.DLL` too, and `OUTLOOK.EXE` uses them only in the deferred-action test (`0xEDFBD0`, names at `0xEDFC32` and `0xEDFC55`, next to `RuleOrganizer` at `0xEDFC0E`).
  * **[Inferred]** So, as in Outlook 2010, the "Rules..." button opens that editor, which keeps its rules on the server rather than in this format.
* **Rule elements.** No code in Outlook 2003 or 2007 creates an element with ID `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification"), or a rule with rule-set mask `1`. Outlook 2010 and 2013 no longer define those elements or the mask ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).

So the guess that mask bit `0x1` marks Out of Office or other server-only rules ([Rules Wizard §1](RulesWizard.md#1-element-definitions)) is not supported by anything in Outlook 2003 or 2007. If those elements were meant for Out of Office rules, the code that would use them was never shipped in these versions.

### 7.10 Running its load and save functions

Outlook 2003's own functions that load and save rules were called without starting Outlook, as Outlook 2002's were ([§6.7](#67-running-its-load-and-save-functions)). `OUTLLIB.DLL` was loaded with the libraries it uses, and its collection of rules was created (`0x300C3BF4`), loaded (`0x3061929B`) and saved (`0x30619600`) on streams in memory. The load has one argument more than Outlook 2002's, the element mask, which was `2`, as Outlook's own callers pass it. This shows what the two functions do with a file, and not what Outlook asks or shows around them.

The files were 4,192 of this library's samples. Files stamped 0, or 1000000 and above, were loaded as Outlook's own copy (mode 0) and the others as an import (mode 2). Each was saved at its own version and exported (mode 4) at 1100000, 1000000, 980413 and 970812. All 17,590 saves reported success.

**Loading.** Every undamaged file loaded, apart from these:

* An Outlook 97 profile copy stamped 970101 (`0x800300FD`), as in Outlook 2002.
* An unsigned (G0) file whose first rule's name is long, for some lengths, or empty ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2010-cant-load-some-outlook-97-files)). Names of 256, 269, 271, 512, 4096, 4097 and 4352 characters made Outlook ask for a very large block of memory. Names of 1, 100, 254, 255, 272, 511, 4095 and 4351 characters loaded. With an empty name, loading returned `0x800300FD`.
* `NoSignatureFromOutlook2003.rwz`, one of the two samples stamped 0 ([Rules §3.5](Rules.md#35-version-0-streams-g0s)), when it was loaded as Outlook's own copy. As an import it loaded.

**Damaged files.** Seven of the eight samples in `Bugs/`, all of files that Outlook 97 or 2002 wrote wrongly, failed with `0x800300FD` or `0x80070057`, as did two Outlook 97 files cut short by a full disk. Of 34 damaged Outlook 98 files, 4 loaded: two stamped 970813, and two with extra bytes after the end, which were left unread. The files that were cut short, had a wrong rule count, were empty or held other text returned `0x800300FD`. Those stamped 960705 or 970102 returned a failure code ending in `4005`. One of the two stamped 1000000 asked for a very large block of memory.

**Unknown elements.** In a file of version 1000000 with one condition, that condition's identifier was changed. `0x00D1`, `0x00D4`, `0x00D5`, `0x00D6`, `0x00D8`, `0x00D9`, `0x00DA`, `0x00DB`, `0x00DD`, `0x00F2` and `0x00F4` to `0x00F7` made loading fail right after the identifier. The others from `0x00C8` to `0x00F3` were accepted.

**Saving at the same version.** Of Outlook 2007's 57 samples at each of 1000000, 980413 and 970812, 54 came back byte for byte. Across all the files, the differences include these:

* ServerRulesOutOfDate and ServerUpdateMode are written as `0`.
* Dates can change in the last place of the double, or by the rounding to a minute.
* The named property IDs of `0x00DF` are mapped again through the store that is open.
* The part of a rule's name after a tab, where Outlook 97 keeps the name of the template it was made from, is dropped (`0x30618C0D`).
* WriterVersion's index is replaced only when the table's stamp at that index is lower than WriterVersion's own: `0x04140000` in `Outlook2003All.rwz` became `0x07140000`.

**Exporting to older formats.**

* Outlook 2003 read back every export at 970812, 980413, 1000000 and 1100000 to its last byte. This includes the rules from Outlook 97 files, which Outlook 2002 writes without their Flags field ([Outlook bugs §42](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)): when it exports, Outlook 2003 lays every rule out for the file's version (`0x30618BDA`).
* For the Outlook 2002 format samples that Outlook 2007 wrote, Outlook 2003's exports at 970812 and at 980413 were byte for byte Outlook 2007's own exports of the same rules in 54 of 57 files each. In the other 3 of each, only dates and property IDs differ. They include the rules with `0x00ED`, `0x0145`, `0x0147`, `0x0148` and `0x014A` that Outlook 2002 leaves out at 980413 ([Outlook bugs §43](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)).
* Exporting at version 0, which is what the default file type does when WriterVersion's index is 7, gave the G0s layout ([Rules §3.5](Rules.md#35-version-0-streams-g0s)). A rule with a folder was written without SecondaryStore, and one with document properties without MatchIfMissing. Outlook 2003 imported these files and left the last 20 bytes, the footer, unread. `NoSignatureFromOutlook2003.rwz`, imported and exported at version 0, came back the same except for the footer's Timestamp.

### 7.11 Evidence for each element

Where the code for the Outlook 2003 rows is, for the pages whose rows link here. Texts and other strings are given by their number in `OUTLLIBR.DLL`.

The definitions are three tables of 12-dword records: conditions `0x300C1B38`, actions `0x300C2168` and exceptions `0x300C27C8`. The masks are at `+0x14` of a record, with the item type in the low word and the event in the high word (`1` and `2` received, `4` sent). The client-only field is at `+0x1C`, the server-only field at `+0x20` and the text's string at `+0x28`. The placeholder's string is `0x3E8` after the text's. The wizard's lists are filled by `0x305FED65` (conditions) and by the code around `0x305F7238` (actions) and `0x306053C3` (exceptions). The client-only warning is string `0x320077`, asked at `0x3062295D` when `0x3061849F` says the server can't run the rule and the profile has the service "MSEMS". A question about versions is asked only when both the stamp from the rule's index and the bare stamp are below the version the element needs (`0x306234A3`). A new store's rules are at 1100000, so nothing is asked for them.

* **[`0x0064`](Elements/0x0064.md).**
  * Server: The element's match method is `0x3004B73E`, which always returns 1. In the server form, the condition switch `0x3062B4B2` handles ids from `0xC8`, so `0x64` goes to the default at `0x3062B697` and is not counted by `0x30629938`. The exist restriction is made at `0x3062BD7F`–`0x3062BD9F`.
* **[`0x00C8`](Elements/0x00C8.md).**
  * Wizard: Record `0x300C1C28`, masks `0x30001`, client-only 0, text 3200; exception record `0x300C2888`, text 3500.
* **[`0x00C9`](Elements/0x00C9.md).**
  * Wizard: Record `0x300C1BF8`, masks `0x30001`, client-only 0, text 3201; exception record `0x300C2858`, text 3501.
* **[`0x00CA`](Elements/0x00CA.md).**
  * Wizard: Record `0x300C1D48`, masks `0x30001`, client-only 0, text 3202; exception record `0x300C29A8`, text 3502.
* **[`0x00CB`](Elements/0x00CB.md).**
  * Wizard: Record `0x300C1B38`, masks `0x30001`, client-only 0, text 3203; exception record `0x300C27C8`, text 3503.
* **[`0x00CC`](Elements/0x00CC.md).**
  * Wizard: Record `0x300C1D78`, masks `0x70001`, client-only 0, text 3204; exception record `0x300C29D8`, text 3504.
* **[`0x00CD`](Elements/0x00CD.md).**
  * Wizard: Record `0x300C1B68`, masks `0x70001`, client-only 0, text 3205; exception record `0x300C27F8`, text 3505.
* **[`0x00CE`](Elements/0x00CE.md).**
  * Wizard: Record `0x300C1DA8`, masks `0x70001`, client-only 0, text 3206; exception record `0x300C2A08`, text 3506.
* **[`0x00CF`](Elements/0x00CF.md).**
  * Wizard: Record `0x300C1DD8`, masks `0x70001`, client-only 0, text 3207; exception record `0x300C2A38`, text 3507.
* **[`0x00D0`](Elements/0x00D0.md).**
  * Running: `0x30612655`; "Any" is string `0x28A0`; the comparison is `_wcsicmp`. A missing flag status counts as 0 (defaults at `0x3061371C`–`0x306138E3`).
  * Wizard: Record `0x300C1CB8`, masks `0x30001`, client-only 0, text 3208; exception record `0x300C2918`, text 3508.
* **[`0x00D2`](Elements/0x00D2.md).**
  * Running: `0x3061125B`; default 1 at `0x3061371C`–`0x306138E3`.
  * Wizard: Record `0x300C1C58`, masks `0x70001`, client-only 0, text 3209; exception record `0x300C28B8`, text 3509.
* **[`0x00D3`](Elements/0x00D3.md).**
  * Running: `0x30611281`; same defaults.
  * Wizard: Record `0x300C1C88`, masks `0x70001`, client-only 0, text 3210; exception record `0x300C28E8`, text 3510.
* **[`0x00D7`](Elements/0x00D7.md).**
  * Running: `0x3061273F`; split at `0x306127D0`, comparison `0x30612849`. It leaves with no match after the first name that isn't found (`0x3061285E`).
  * Wizard: Record `0x300C1E98`, masks `0x70001`, client-only 1, text 3214; exception record `0x300C2AF8`, text 3514.
* **[`0x00DC`](Elements/0x00DC.md).**
  * Wizard: Record `0x300C1EC8`, masks `0x30001`, client-only 0, text 3217; exception record `0x300C2B28`, text 3517.
* **[`0x00DE`](Elements/0x00DE.md).**
  * Running: `0x306112A7`; the header-only test is the interface `0x30168BEC` asked for at `0x301668C3`.
  * Wizard: Record `0x300C1EF8`, masks `0x70001`, client-only 0, text 3219; exception record `0x300C2B58`, text 3519.
* **[`0x00E0`](Elements/0x00E0.md).**
  * Running: `0x30611324` (range getter `0x30626FF3`).
  * Wizard: Record `0x300C1F28`, masks `0x70001`, client-only 0, text 3221; exception record `0x300C2B88`, text 3521.
* **[`0x00E1`](Elements/0x00E1.md).**
  * Running: `0x306113A8`; conversion `0x3004D584` and `0x3004D5A2`, neither of which calls a time-zone function. The dialog stores the date's minutes without a time-zone conversion (`0x306308F8`). The server form `0x30629570` does convert the same value, by `LocalFileTimeToFileTime` (`0x306293CD`), so the value is local time.
  * Wizard: Record `0x300C1F58`, masks `0x30001`, client-only 0, text 3222; exception record `0x300C2BB8`, text 3522.
* **[`0x00E2`](Elements/0x00E2.md).**
  * Wizard: Record `0x300C1CE8`, masks `0x30001`, client-only 0, text 3223; exception record `0x300C2948`, text 3523.
* **[`0x00E3`](Elements/0x00E3.md).**
  * Wizard: Record `0x300C1D18`, masks `0x30001`, client-only 0, text 3224; exception record `0x300C2978`, text 3524.
* **[`0x00E4`](Elements/0x00E4.md).**
  * Running: `0x30612CD8`; comparison `0x30071B39`.
  * Wizard: Record `0x300C1F88`, masks `0x70001`, client-only 0, text 3225; exception record `0x300C2BE8`, text 3525.
* **[`0x00E5`](Elements/0x00E5.md).**
  * Wizard: Record `0x300C1E38`, masks `0x70001`, client-only 1, text 3226; exception record `0x300C2A98`, text 3526.
* **[`0x00E6`](Elements/0x00E6.md).**
  * Wizard: Record `0x300C1E68`, masks `0x10001`, client-only 0, text 3227; exception record `0x300C2AC8`, text 3527.
* **[`0x00E7`](Elements/0x00E7.md).**
  * Running: `0x306105CF`.
  * Wizard: Record `0x300C20A8`, masks 0; string 31102.
* **[`0x00E8`](Elements/0x00E8.md).**
  * Wizard: Record `0x300C1E08`, masks `0x10001`, client-only 0, text 3228; exception record `0x300C2A68`, text 3528.
* **[`0x00E9`](Elements/0x00E9.md).**
  * Wizard: Record `0x300C2078`, masks 0; string 3229.
* **[`0x00EB`](Elements/0x00EB.md).**
  * Wizard: Record `0x300C2018`, masks 0; string 3231.
* **[`0x00EC`](Elements/0x00EC.md).**
  * Wizard: Record `0x300C2048`, masks 0; string 3232.
* **[`0x00ED`](Elements/0x00ED.md).**
  * Wizard: Record `0x300C1FE8`, masks `0x10001`, client-only 1, text 3233. Registry key: `0x30632229`, called from `0x30632380`. Version question: string `0x32005C`, comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x00F1`](Elements/0x00F1.md).**
  * Wizard: Record `0x300C2108`, masks `0x70001`, client-only 0, text 60114; exception record `0x300C2C78`, text 60115. Version question: string `0x330037` (the server can run the rule) and `0x330038` (it can't), comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x012C`](Elements/0x012C.md).**
  * Wizard: Record `0x300C2168`, masks `0x30001`, client-only 0, text 3300.
* **[`0x012D`](Elements/0x012D.md).**
  * Wizard: Record `0x300C21C8`, masks `0x30001`, client-only 0, text 3301. Template: `0x3062F7F4`.
* **[`0x012E`](Elements/0x012E.md).**
  * Wizard: Record `0x300C2258`, masks `0x30001`, client-only 0, text 3302.
* **[`0x012F`](Elements/0x012F.md).**
  * Wizard: Record `0x300C2318`, masks `0x30001`, client-only 1, text 3303.
* **[`0x0131`](Elements/0x0131.md).**
  * Wizard: Record `0x300C2348`, masks `0x70001`, client-only 1, text 3305.
* **[`0x0132`](Elements/0x0132.md).**
  * Wizard: Record `0x300C23A8`, masks `0x30001`, client-only 1, text 3306.
* **[`0x0133`](Elements/0x0133.md).**
  * Wizard: Record `0x300C2198`, masks `0x70001`, client-only 1, text 3307.
* **[`0x0137`](Elements/0x0137.md).**
  * Wizard: Record `0x300C23D8`, masks `0x70001`, client-only 1, text 3311.
* **[`0x0138`](Elements/0x0138.md).**
  * Wizard: Record `0x300C25B8`, masks `0x40001`, client-only 1, text 3312.
* **[`0x013A`](Elements/0x013A.md).**
  * Wizard: Record `0x300C25E8`, masks `0x40001`, client-only 1, text 3314.
* **[`0x013B`](Elements/0x013B.md).**
  * Wizard: Record `0x300C2618`, masks `0x40001`, client-only 1, text 3315.
* **[`0x013C`](Elements/0x013C.md).**
  * Wizard: Record `0x300C2648`, masks `0x40001`, client-only 0, text 3316. The server test `0x3061849F` refuses event bit `0x4`.
* **[`0x013E`](Elements/0x013E.md).**
  * Wizard: Record `0x300C2678`, masks `0x40001`, client-only 1, text 3318.
* **[`0x013F`](Elements/0x013F.md).**
  * Wizard: Record `0x300C2528`, masks `0x70001`, client-only 1, text 3319.
* **[`0x0140`](Elements/0x0140.md).**
  * Server: Definition record `0x300C26A8` (client-only field 0). Action switch `0x3062BB2E`, byte table `0x3062BEEC` entry 8, `0x3062BBEC`, default `0x3062B479`, which writes nothing. The counting pass counts it (`0x306299E4`, case 4 at `0x30629A17`).
  * Wizard: Record `0x300C26A8`, masks 0; its text id 3320 has no string.
* **[`0x0141`](Elements/0x0141.md).**
  * Wizard: Record `0x300C26D8`, masks 0; string 31102.
* **[`0x0142`](Elements/0x0142.md).**
  * Wizard: Record `0x300C24F8`, masks `0x70001`, client-only 0, text 3321. Question: string `0x320049`, asked at `0x3061E4F2`–`0x3061E546`; elements `0x306181FF` (`0xD7`, `0xDD`, `0xDF`, `0xE9`–`0xEE`, `0xF0`, `0x203`, `0x20B`, `0x214`, `0x215`; `0xE5` isn't among them). It is asked only when `0x300BF065` accepts the store, which also guards the reading of server rules at `0x30624462`; what it accepts wasn't followed to the end, hence "can ask".
* **[`0x0143`](Elements/0x0143.md).**
  * Wizard: Record `0x300C2708`, masks 0; string 3322.
* **[`0x0145`](Elements/0x0145.md).**
  * Wizard: Record `0x300C2588`, masks `0x70001`, client-only 1, text 60103. Registry key: `0x30632229`, called from `0x30632380`. Version question: string `0x32005C`, comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x0147`](Elements/0x0147.md).**
  * Wizard: Record `0x300C2288`, masks `0x30001`, client-only 0, text 60102. Version question: string `0x32005C`, comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x0148`](Elements/0x0148.md).**
  * Wizard: Record `0x300C2408`, masks `0x30001`, client-only 1, text 60104. Version question: string `0x32005C`, comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x014A`](Elements/0x014A.md).**
  * Wizard: Record `0x300C21F8`, masks `0x30001`, client-only 1, text 60106. Version question: string `0x32005C`, comparison `0x306234A3`, called from the wrapper `0x30632426`. Second question: string `0x32005E`; the added action comes from the table `0x3061B43C`.
* **[`0x014C`](Elements/0x014C.md).**
  * Wizard: Record `0x300C2498`, masks `0x10001`, client-only 1, text 60113. Version question: string `0x32005B`, comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x014F`](Elements/0x014F.md).**
  * Wizard: Record `0x300C2798`, masks `0x30001`, client-only 1, text 3325. Version question: string `0x330037` (the server can run the rule) and `0x330038` (it can't), comparison `0x306234A3`, called from the wrapper `0x30632426`.
* **[`0x0190`](Elements/0x0190.md).**
  * Wizard: Dialog 2301; blank types `0x3062FDAA` (strings `0x4E32` and `0x4E2F`); templates `0x3062F7F4`; choice to event `0x3060E630`; a template's choice `0x3060EE34`–`0x3060EE44`; question `0x320043` at `0x3060ED33`–`0x3060ED54`.
* **[AccountParameter](Parameters/AccountParameter.md).**
  * Wizard: Dialog 2333; edit `0x306165D5`; the account manager's list for CLSID_OlkMail (`0x3011E668`); accounts of CLSID_OlkHotmailAccount (`0x3011E688`) are left out at `0x306166EF`; properties `0x0002001F` and `0x00030003`. The class names are from Microsoft's "Constants (Account management API)" page.
* **[AddressBookParameter](Parameters/AddressBookParameter.md).**
  * Wizard: Dialog 2998; edit `0x305FBC35`; list from the hierarchy table `0x305FBB03`.
* **[AddressParameter](Parameters/AddressParameter.md).**
  * Wizard: Edit `0x305FBCEC`, "From" (string `0xE75D`) for `0xCB`, `0xD6`, `0xD8` and `0x1F7` at `0x305FBE01`–`0x305FBE33`; question `0x3100A8` at `0x305FB405`, asked once by the flag at `0x305FB610`; replacement and clearing `0x305FB8E3`, `0x305FA973`. Description `0x305FB253` (vtable `0x30124B94` slot +`0x10`): limit 10 at `0x305FB297`–`0x305FB2AA`, "[...]" at `0x305FB3CD`.
* **[ApplicationParameter](Parameters/ApplicationParameter.md).**
  * Wizard: Edit `0x3060570F`, common code `0x306055F3`, description `0x30605666`.
* **[CategoryParameter](Parameters/CategoryParameter.md).**
  * Wizard: Edit `0x305FE1E0`, description `0x305FE02E` (string `0xE716`).
* **[CustomActionParameter](Parameters/CustomActionParameter.md).**
  * Wizard: Dialog 2309 (constructor `0x30149F50`); edit `0x306006D9`; list read from an Office registry key by `0x305FFBB7`; clearing `0x305FFC7A`; Cancel `0x305FFD15`.
* **[DeferParameter](Parameters/DeferParameter.md).**
  * Wizard: Dialog 2310 (constructor `0x3014A078`); check `0x30602F88` (string `0x320079`); arrows `0x30602FCD`.
* **[FlagParameter](Parameters/FlagParameter.md).**
  * Wizard: Dialogs 2316 and 2307; edit `0x3062F5FF`; texts `0xE866`–`0xE86F`; days `0x3062F1EA` and `0x3062F371`; refusal string `0x320056`.
* **[FolderParameter](Parameters/FolderParameter.md).**
  * Wizard: Edit `0x30606D5A` and `0x3060688C`; `PR_ACCESS` (`0x0FF40003`) bit `0x10` and string `0x32003E`; Unicode question `0x330041`, asked only when `0x306FF5BC` is also true (what sets it wasn't followed, hence "can ask"); storing `0x30606295`.
* **[FormTypeParameter](Parameters/FormTypeParameter.md).**
  * Wizard: SelectMultipleForms of the MAPI form manager, near `0x3061F6C6` (title `0xEA60`); question `0x32005C`.
* **[ImportanceParameter](Parameters/ImportanceParameter.md).**
  * Wizard: Dialog 2312; edit `0x3060B3B3`; label `0x2D0153` chosen at `0x3060B513`–`0x3060B524`.
* **[RelevanceParameter](Parameters/RelevanceParameter.md).**
  * Wizard: Dialog 2332 (constructor `0x3014B140`); edit `0x30627290` (vtable `0x3014B374`); arrows `0x30626EE2` and `0x30626EF2`.
* **[RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md).**
  * Wizard: `0x00ED` has parameter kind `0x14`, as `0x00E0` has (records `0x300C1FE8` and `0x300C1F28`), so the factory `0x30632B46` makes the same class (`0x3014B310`, vtable `0x3014B334`) and only clears its field +`0x10` for `0x00ED` (`0x30632B6A`–`0x30632B77`). That field only adds " kilobytes" to the description (`0x30627243`). The edit `0x306272F7` opens dialog 2315 (constructor `0x3014B218`) and copies in only the two numbers. Range check `0x30626BB8`–`0x30626BC2` (At most, from the At least value to `0xF423F`) and `0x30625939` (string `0x320079`).
* **[SensitivityParameter](Parameters/SensitivityParameter.md).**
  * Wizard: Dialog 2314; edit `0x3062699C`.
* **[ServerReplyParameter](Parameters/ServerReplyParameter.md).**
  * Wizard: Edit `0x306347C4` and `0x3063461B`; creation `0x306341DF`; closing `0x30634714`–`0x3063477C`; string `0x1A01DF`.
* **[SizeParameter](Parameters/SizeParameter.md).**
  * Wizard: Dialog 2315 (constructor `0x3014B218`); edit `0x306272F7`; range check `0x30626BB8`–`0x30626BC2` (At most, from the At least value to `0xF423F`) and `0x30625939` (string `0x320079`).
* **[SoundParameter](Parameters/SoundParameter.md).**
  * Wizard: Edit `0x30605682`, common code `0x306055F3`.
* **[TemplateParameter](Parameters/TemplateParameter.md).**
  * Wizard: Edit `0x306302C2` (title `0x180083`); folder `0x30630401`–`0x3063041C`, global `0x30701C80`.
* **[TimeParameter](Parameters/TimeParameter.md).**
  * Wizard: Dialog 2318; edit `0x30630BE9`: field +`0x10` gets 23:59 (`0x30630C46`–`0x30630C60`) and +`0x14` gets 0:00 (`0x30630C5E`–`0x30630C76`); the description `0x30630A59` shows +`0x10` as "after" (`0x30630AAA`, string `0x180078`) and +`0x14` as "before" (`0x30630B55`, string `0x180079`).
* **[WordParameter](Parameters/WordParameter.md).**
  * Wizard: Dialog 2331; edit `0x3061F342`; question `0x32005A`.

Not settled:

* What the server does with the action of type `0` that is uploaded for `0x0140`.
* When the question about folders without Unicode is asked: it also depends on the value at `0x306FF5BC`, and what sets that wasn't followed.
* Which stores the question about `0x0142` is limited to (`0x300BF065`).
* What sets the state bits `0x20` and `0x40` of a rule.

## 8. Outlook 2007

The DVD image (`en_office_ultimate_2007_DVD_X12-22244.iso`) is a plain ISO 9660 image. Outlook 2007 moved the code that was in `OUTLLIB.DLL` into `OUTLOOK.EXE` (27 October 2006, in `Ultimater.WW/UltrWW.cab`); the English resources are `OUTLLIBR.DLL` in `Outlook.en-us/OutlkLR.cab`. Addresses below are in `OUTLOOK.EXE` (image base `0x30000000`).

Outlook 2007 reads and writes the same layout as Outlook 2003. [§8.1](#81-format)–[§8.7](#87-rules-and-alerts-dialogs) describe the differences, and [§8.8](#88-unchanged-from-outlook-2003) what was checked and found unchanged.

### 8.1 Format

* **Version table** (`0x309BB564`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, then `0`. Index 6 is Outlook 2010's stamp rather than Outlook 2002's 1300000.
* **Header** (load `0x3078B710`, save `0x309AD4E2`). Same fields and handling as before: Unknown1, ServerRulesOutOfDate and ServerUpdateMode are discarded and written as `0`; Unknown2, Unknown3, the Inbox Assistant settings, ExtraData and the footer's Unknown are kept. A stamp above 1200000 is read as 1200000. New profiles (constructor `0x309BAFBC`) get stamp 1200000 and Unknown1–3 and ClearCategoriesRuleCreated = `0`.
* **Rule** (`0x309ACE2A`). Same fields. The name is split at the first tab (`0x308B2E88`). Import mode clears ServerRuleId (`0x307E59B7`). New rules start at version 1000000 rather than 970812 (constructor `0x309AC7DD`). Rules above 1200000 are kept unparsed. The Download Options rule (Flags `0x40`) is stored without elements only at exactly 1100000. Errors in rules with Flags `0x1`/`0x2` are tolerated as in Outlook 2003.
* **Element list** (`0x307E5A75`). Tags are read as before (`0x307E5ADA`), and an empty slot is written as the null tag (`0x3070D3A8`).
  * An unknown identifier fails the load (`0x307E5C54`); `0x00EA` (older form of junk senders) is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*").
  * At 970812 at most one parameter is written (`0x309AC3D9`).
  * Elements whose rule-set mask lacks bit `0x2` are still dropped (`0x307E5BA0`); `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") still have mask `1`.
  * The rule-list serializer passes mask `2` (`0x309ACDCE`), as Outlook 2003's callers do; no use of bit `0x1` was found.
* **Version needed** (`0x3032BED9`). As in Outlook 2003, plus 1200000 for `0x00F4`–`0x00F7`, `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories") and `0x0218`–`0x021B` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

### 8.2 The "Clear categories on mail" rule

At `0x309AD2C2`, Outlook 2007 reads the registry value `AcceptCategories` and checks header ClearCategoriesRuleCreated bit `0x1` ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)):

* If `AcceptCategories` is `0` (the default) and the bit is clear, Outlook adds a rule named "Clear categories on mail (recommended)" (string `0x7539`). The rule has "assigned to any category" (`0x00F6`) and "clear message's categories" (`0x0152`) and VersionStamp 1200000. Outlook then sets the bit. It doesn't add the rule if WriterVersion is below 1000000, if a rule with exactly those elements already exists, or if the store's 8-byte server version property (`0x66570014`) has a top word of `8` or more, which **[Inferred]** marks a server of Exchange 2007 or later.
* If the bit is already set, Outlook only raises an existing rule of that shape to VersionStamp 1200000.
* If `AcceptCategories` is non-zero and the bit is set, Outlook marks the rule deleted and clears the bit.

So a user who deletes the rule doesn't get it back, because the bit stays set. Outlook finds the rule by its elements (`0x309AD253`: `0x0064`, `0x00F6` and `0x0152`), not by name or Flags.

### 8.3 Definitions and parameters

* **Definition tables** (48-byte records from `0x309AA560`): item type (1), conditions (37), actions (36), exceptions (30), event (1). New elements: conditions `0x00F4`–`0x00F7`, actions `0x0151` ("flag message for *follow up at this time*") and `0x0152` ("clear message's categories"), exceptions `0x0218`–`0x021B`. Changed: `0x0131` (flag for action in days) has event mask `0x4`, so it is offered only for sent mail; `0x0150` (coloured flag) has an empty event mask and is no longer offered.
* **Parameter factory** (`0x309AC233`, jump table `0x309AC16B`, kinds 1–`0x2B`). New kinds: `0x28` follow-up flag (`0x0151`: Reserved, `u32`, String, [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md)), `0x29` InfoPath form type (`0x00F4`: Reserved, String, String8, [FormTypeParameter](Parameters/FormTypeParameter.md)), `0x2A` RSS title words (`0x00F5`: the plain String class) and `0x2B` (`0x00F7`: Reserved only).

### 8.4 Exchange server rules

The condition switch is at `0x3099D6CF`. New server forms:

* `0x00F6` and `0x021A` (any category): `RES_EXIST` on the `Keywords` named property in `PS_PUBLIC_STRINGS` (`PT_MV_UNICODE`).
* `0x00F5`, `0x00F7`, `0x0219` and `0x021B` (RSS): a placeholder that never matches on the server, `PR_MESSAGE_CLASS` equal to the empty string. RSS items only arrive on the client.
* "Assigned to category" (`0x00D7`) still has no server form.
* `0x0152` (clear categories) has a server form: an `OP_TAG` action on the `Keywords` named property in `PS_PUBLIC_STRINGS` with an empty value (action switch `0x3099D097`, building at `0x3099CFCF`).
  * The server actions are then `0x012C` ("move it to the *specified* folder"), `0x012D` ("delete it"), `0x012E` ("forward it to *people or public group*"), `0x0134` (as move), `0x0135` (as forward), `0x0139` ("move a copy to the *specified* folder"), `0x0142` ("stop processing more rules"), `0x0144` ("redirect it to *people or public group*"), `0x0146` ("have server reply using *a specific message*"), `0x0147` ("forward it to *people or public group* as an attachment") and `0x0152` ("clear message's categories").

### 8.5 Running client rules

The client condition switch is at `0x302C459F` (IDs `0x0064`–`0x00F4`, later IDs by comparisons after it) and the action switch at `0x302F1676` (`0x012C`–`0x0152`). The tests and actions are methods of the message being processed (vtable `0x30197F1C`, with its property list at `0x30AB409C`). `0x0146` and `0x014D` (both "have server reply using *a specific message*") still run like "reply using a template" (`0x30282195`, [§2.9](#29-parameters)), and `0x014E` ("notify me using a .NET notification") still has no handler. The new elements:

* `0x00F4` InfoPath form type: the message class against each parameter's message class.
* `0x00F5` RSS feed name: the message class starts with `IPM.Post.Rss`, an RSS setting is on, and the feed's subscription name (`PidLidPostRssSubscription`, `0x8906` in `PSETID_PostRss`) equals one of the parameter's strings (`_wcsicmp`, so whole name, ignoring case). Despite the UI text, this is the feed's name, not the item's title.
* `0x00F6` any category: the message's `Keywords` has at least one value.
* `0x00F7` any RSS feed: the message class starts with `IPM.Post.Rss` and the RSS setting is on.
* `0x0151` flag for follow-up: [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md).
* `0x0152` clear categories: removes the message's `Keywords`.
* Word conditions (`0x304E4C8F`), the Alert E-mail condition (`0x304E4C38`) and document properties (`0x303AD79E`) are tested as in Outlook 2003 ([WordParameter](Parameters/WordParameter.md), [AlertParameter](Parameters/AlertParameter.md), [FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).
* Run errors (`0x30569244`) are handled as in Outlook 2003 ([Rules §5.1](Rules.md#51-ruleheader)).
* Rule-set mask bit `0x1`: no use was found in the rules code, but not every caller could be checked.
* Run modes and the event test match Outlook 2003's ([§7.4](#74-running-client-rules)).
* **Deferred actions** (`0x304DCD32`). As in Outlook 2003, Outlook retests only the client-only conditions and exceptions other than `0x00EF` ("on this computer only"), but it now also retests the RSS conditions `0x00F5` ("from RSS feeds with *specified text* in the title") and `0x00F7` ("from any RSS feed") and their exceptions `0x0219` ("except if from RSS feeds with *specified text* in the title") and `0x021B` ("except if from any RSS feed").
* **Scripts** (`0x303A9FA0`): run as in Outlook 2003 ([ScriptParameter](Parameters/ScriptParameter.md)).
* `0x0141` (Net Folders) and `0x0142` ("stop processing more rules") still set the stop flag (`0x30282105`).

### 8.6 Import

`HrImportRules` (`0x304DDDF6`) maps the import codes to the same elements as Outlook 2002 and 2003 ([§6.6](#66-outlook-express-rule-import)).

* The Import and Export Wizard now offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail".
* `IMPMAIL.DLL` (26 October 2006) no longer contains the Outlook Express 5 registry key, and creates the same Outlook Express rules-manager COM object as Outlook 2003's `IMPMAIL.DLL` (CLSID `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`, at `0x38630799` through the wrapper `0x386384BB`) and the identity manager (`{A9AE6C90-1D1B-11D2-B21A-00C04FA357FA}`).
* The naming string is "Outlook Express or Windows Mail rule #" (string `0xC52` of `OUTLLIBR.DLL`). No use of it was found in `OUTLOOK.EXE`, and `IMPMAIL.DLL` wasn't searched for one.
* **[Inferred]** Outlook Express 6 and Windows Mail provide that object, which is how their rules are read.
* `HrImportRules` opens the user's rules, loads `IMPMAIL.DLL` (`0x304DDE89`), looks up its export `ImportRules` (`0x304DDECE`, string `0x304DDF00`) and calls it (`0x304DDF2B`) with a table of 16 of Outlook's own functions (`0x304DDF31`–`0x304DDFA7`), which build the rules.
* Nothing in `OUTLOOK.EXE` calls `HrImportRules`. `IMPMAIL.DLL` names `outlook.exe` and `HrImportRules`; **[Inferred]** it makes the call.

### 8.7 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2003's:

* The main window (2300) adds a "Rule List" and an "Enable rules on all RSS Feeds" checkbox. That is the RSS setting the conditions `0x00F5` ("from RSS feeds with *specified text* in the title") and `0x00F7` ("from any RSS feed") check.
* A new "Flag Message" dialog (2337, "Flag to:" and "For:") edits the follow-up action `0x0151` ("flag message for *follow up at this time*").
* "Document or Form Properties" (2311) gains an "Add to List" button.
* The junk-mail list editors are gone ("Edit Junk Senders" 23000, "Edit Exception List" 23001, and the sender dialog 23002), matching the removal of the old junk-mail conditions.

### 8.8 Unchanged from Outlook 2003

These were checked and are the same as in Outlook 2003:

* **Document properties:** the serializer (`0x304E106F`) and the three constructors (`0x30655378`, `0x30655572`, `0x3065563F`) are the same. Unknown1 is always `1`, and the constructor used for Office document properties sets MatchIfMissing to `1` ([FormParameter](Parameters/FormParameter.md)).
* **Definition records:** the definition objects (`0x309ABA90`) still don't copy the record's `+0x24` flag.
* **Junk-mail rules:** they are still deleted on save (`0x309CD433`, called from the save loop at `0x309AD4D5`).
* **Old rules files:** the `.RWZ` migration path is kept (`0x309BB4E3`, in `0x309BB463`; called from `0x309EBC50` through `0x309BB332`, [§7.7](#77-the-rules-message-and-cached-exchange-mode)).
* **Rule Flags `0x1`/`0x2`:** no code sets them; the writes found at those offsets are on message objects, not rules.
### 8.9 Running its load and save functions

Outlook 2007's own functions that load and save rules were called without starting Outlook, as Outlook 2003's were ([§7.10](#710-running-its-load-and-save-functions)). `OUTLOOK.EXE` was loaded with the libraries it uses, and the run-time library's set-up and the program's static constructors were run (`0x3000220D`, `0x300023F8`). A collection of rules was then created (`0x309BAFBB`), loaded (`0x3078BA67`) and saved (`0x309AD4F1`) on streams in memory. The element mask was `2`, as Outlook's own callers pass it. This shows what the two functions do with a file, and not what Outlook asks or shows around them.

The files were the same 4,192 samples. Files stamped 0, or 1000000 and above, were loaded as Outlook's own copy (mode 0) and the others as an import (mode 2). Each was saved at its own version and exported (mode 4) at 1200000, 1000000, 980413 and 970812. All 17,586 saves reported success.

**Loading.** Every undamaged file loaded, apart from these, which Outlook 2003 can't load either:

* An Outlook 97 profile copy stamped 970101 (`0x800300FD`).
* An unsigned (G0) file whose first rule's name is long, for some lengths, or empty ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2010-cant-load-some-outlook-97-files)). The same lengths failed as in Outlook 2003.
* `NoSignatureFromOutlook2003.rwz`, one of the two samples stamped 0, when it was loaded as Outlook's own copy. As an import it loaded.

**Damaged files.** The results were the same as Outlook 2003's: 7 of the 8 samples in `Bugs/` failed, as did two Outlook 97 files cut short by a full disk and 30 of the 34 damaged Outlook 98 files.

**Unknown elements.** In a file of version 1000000 with one condition, that condition's identifier was changed. `0x00D1`, `0x00D4`, `0x00D5`, `0x00D6`, `0x00D8`, `0x00D9`, `0x00DA`, `0x00DB`, `0x00DD` and `0x00F2` made loading fail right after the identifier. The others from `0x00C8` to `0x00F7` were accepted.

**Saving at the same version.** Of Outlook 2007's own 228 samples (57 at each of 1200000, 1000000, 980413 and 970812), 224 came back byte for byte. The other four hold document properties, and differ only in the named property IDs, which are mapped again through the store that is open. Across the other files, the differences include these:

* ServerRulesOutOfDate and ServerUpdateMode are written as `0`.
* The part of a rule's name after a tab, where Outlook 97 keeps the name of the template it was made from, is dropped.
* The footer's Timestamp can change in the last places of the double.
* WriterVersion's index is replaced only when the table's stamp at that index is lower than WriterVersion's own: `0x03140000` in `New732.rwz` became `0x06140000`.

**Exporting to older formats.**

* Outlook 2007 read back every export at 970812, 980413, 1000000 and 1200000 to its last byte.
* Exporting its 57 samples of version 1200000 at 1000000, 980413 and 970812 gave, byte for byte, the files Outlook 2007 itself had exported from the same rules in 56 of 57 cases each. The 57th is the rule with document properties, where only the property IDs differ. So the functions run on their own do what the whole program did.
* Every twelfth sample was also exported by Outlook 2003 at 1000000, 980413 and 970812. The files were the same in both versions, except for the property IDs, the last place of the footer's Timestamp, WriterVersion for files that have none, and rules newer than Outlook 2003.

**Files stamped 0.** Both samples were imported, and came back the same at version 0 except for the footer's Timestamp. A rule with document properties that was exported at version 0 can't be imported again (`0x800300FD`). Saving leaves MatchIfMissing out, because the version passed down is `0`. On loading, `0x304EC89C` sets a rule's own version to at least 970102, and the document properties are then read at that version, with MatchIfMissing (`0x304E106F`). Outlook 2003 passes `0` in both directions and reads its own file back ([Outlook bugs §45](OutlookBugs.md#45-outlook-2007-and-2010-cant-import-a-version-0-file-with-document-properties)).

**Junk-mail list names.** The name in a [SendersListParameter](Parameters/SendersListParameter.md) is a String. Outlook 98's samples of `0x00E9`, `0x00EB` and `0x00EC`, exported at 1000000 and 1200000 (Outlook 2003: 1000000 and 1100000), had the name in UTF-16, and at 970812 in ANSI. Outlook 2002's functions kept the rule's own version of 970812 in a file stamped 1000000, with both strings in ANSI. They read the UTF-16 files too, and saved them again with the same bytes.

### 8.10 Evidence for each element

Where the code for the Outlook 2007 rows is, for the pages whose rows link here. Texts and other strings are given by their number in `OUTLLIBR.DLL`, and addresses are in `OUTLOOK.EXE` unless another file is named.

* **[`0x0064`](Elements/0x0064.md).**
  * Running: Condition function `0x302C4558`, case for `0x64`: message method +`0x28`, `0x30009462`, which is `xor eax, eax; inc eax; ret`.
  * Server: The condition switch handles ids from `0xC8` (`0x3099D6BC`), so `0x64` writes nothing; the exist restriction is made at `0x30666294`–`0x3066629C` by `0x30665206` with argument 1.
* **[`0x00C8`](Elements/0x00C8.md).**
  * Running: Method +`0x40`, `0x30284B9D`. Recipient method `0x303ADAE4`: table read `0x303ADB5C`, own addresses `0x3065963B`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30665F1D`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x30657EFC` (true `0x30658055`, false `0x306580BE`).
  * Wizard: Record `0x309AA680`, masks `0x30001`, client-only 0, text 3200; exception record `0x309AB400`, text 3500; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00C9`](Elements/0x00C9.md).**
  * Running: Method +`0x44`, `0x304E5A28`. Recipient method `0x303ADAE4`: table read `0x303ADB5C`, own addresses `0x3065963B`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30288D6E`, `0x304EFC00` (";" `0x301ACE30` at `0x304EFB24`, `RES_NOT` at `0x304EFB71`, empty string `0x301ACE44`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back `0x30329BF3`–`0x30329C19`, `0x30283D3A`.
  * Wizard: Record `0x309AA650`, masks `0x30001`, client-only 0, text 3201; exception record `0x309AB3D0`, text 3501; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CA`](Elements/0x00CA.md).**
  * Running: Method +`0x48`, `0x30284BB8`; an unread table gives no match here too. Recipient method `0x303ADAE4`: table read `0x303ADB5C`, own addresses `0x3065963B`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30288DD4`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x306580BE`.
  * Wizard: Record `0x309AA7A0`, masks `0x30001`, client-only 0, text 3202; exception record `0x309AB520`, text 3502; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CB`](Elements/0x00CB.md).**
  * Running: Method +`0x54`, `0x302846CC`, then `0x30329D73`: key `0x30329CB0`, type and address `0x30329CF1`, name `0x30329EDC`. An entry that has only an entry ID gets its key from the address book at `0x30391272`.
  * Server: Case `0x30665F71` → `0x30665F91` → `0x30665C78` (`RES_OR` at `0x30665C42`), each address `0x302C6861`: `OpenEntry` `0x302C69BD`, provider test `0x302C6A94`, relation 100 at `0x302C6AB1`, comment `0x304EF839`, name test `0x30665320` (flags `0x50001`). Exception `0x1F7` uses the same case, as do `0xD6` and `0xD8`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x306581CD` and `0x306583D2`.
  * Wizard: Record `0x309AA590`, masks `0x30001`, client-only 0, text 3203; exception record `0x309AB340`, text 3503; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CC`](Elements/0x00CC.md).**
  * Running: Method +`0x58`, `0x30659F24`, then `0x303AD0AC` and `0x303AD221`; names `0x30659CD5`.
  * Server: Case `0x30665E7C` → `0x30665E9F`, then as `0x00CB`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x302F1B58`; the content test `0x302F1F1A`–`0x302F1F78`.
  * Wizard: Record `0x309AA7D0`, masks `0x70001`, client-only 0, text 3204; exception record `0x309AB550`, text 3504; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CD`](Elements/0x00CD.md).**
  * Server: Case `0x30288DFC` → `0x304F014F`, flags `0x10001`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x302F1DE9`.
  * Wizard: Record `0x309AA5C0`, masks `0x70001`, client-only 0, text 3205; exception record `0x309AB370`, text 3505; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CE`](Elements/0x00CE.md).**
  * Running: Method +`0x60`, `0x304E4C8F`, with argument 1 (body); the search is `MSO.DLL` ordinal 1353 with argument 1 (ignore case).
  * Server: Case `0x30288E45` → `0x304F014F`, flags `0x10001`; `0xD9` uses the same case. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x3065843C`.
  * Wizard: Record `0x309AA800`, masks `0x70001`, client-only 0, text 3206; exception record `0x309AB580`, text 3506; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00CF`](Elements/0x00CF.md).**
  * Running: Method +`0x60`, `0x304E4C8F`, called twice: argument `0x19` (`PR_SUBJECT`), then 1 (body).
  * Server: Case `0x30288E6F` → `0x304EF989`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x303AC837`–`0x303ACA02`.
  * Wizard: Record `0x309AA830`, masks `0x70001`, client-only 0, text 3207; exception record `0x309AB5B0`, text 3507; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00D0`](Elements/0x00D0.md).**
  * Running: Method +`0xE4`, `0x3065A7A0`; "Any" is string `0x28A0`; comparison `0x304AB6B0`, which calls `_wcsicmp`. List index 33 is `0x8530` in PSETID_Common (`0x30568F87`).
  * Server: Case `0x30288F31` → `0x304F0262` ("Any" `0x28A0` at `0x304F0217`; the pair at `0x3066594A`–`0x306659C6`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x302F1CA5` and `0x304E35FB`–`0x304E3627`.
  * Wizard: Record `0x309AA710`, masks `0x30001`, client-only 0, text 3208; exception record `0x309AB490`, text 3508; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00D2`](Elements/0x00D2.md).**
  * Running: Method +`0x64`, `0x30284705`; default at `0x30342469`–`0x3034247F`.
  * Server: Case `0x30288E8F`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x30657E39`.
  * Wizard: Record `0x309AA6B0`, masks `0x70001`, client-only 0, text 3209; exception record `0x309AB430`, text 3509; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00D3`](Elements/0x00D3.md).**
  * Running: Method +`0x68`, `0x3028472B`; default at `0x30342469`–`0x3034247F`.
  * Server: Case `0x30288EC0`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x30657DD9`.
  * Wizard: Record `0x309AA6E0`, masks `0x70001`, client-only 0, text 3210; exception record `0x309AB460`, text 3510; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00D4`](Elements/0x00D4.md).**
  * Running: Byte table `0x302C4632` sends the id to entry 34 of the jump table `0x302C45A6`, the default (no match). Definition tables `0x309AA560`–`0x309AB8E0`; load failure `0x307E5C54`.
  * Server: Byte table `0x3099D76F` gives the default (25) for `0xD4` and `0xD5`. Load failure `0x307E5C54`.
* **[`0x00D5`](Elements/0x00D5.md).**
  * Running: Byte table `0x302C4632` sends the id to entry 34 of the jump table `0x302C45A6`, the default (no match). Definition tables `0x309AA560`–`0x309AB8E0`; load failure `0x307E5C54`.
  * Server: Byte table `0x3099D76F` gives the default (25) for `0xD4` and `0xD5`. Load failure `0x307E5C54`.
* **[`0x00D7`](Elements/0x00D7.md).**
  * Running: Method +`0xE8`, `0x30329FE8`, with argument 0; split at `0x3032A09C`, comparison `0x300DB566` (`_wcsicmp`). It leaves with no match after the first piece that isn't found (`0x3032A125`).
  * Wizard: Record `0x309AA8F0`, masks `0x70001`, client-only 1, text 3214; exception record `0x309AB670`, text 3514; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00DA`](Elements/0x00DA.md).**
  * Running: Case in the jump table `0x302C45A6`, method +`0x5C`, `0x30659F55`. Unknown ids fail the load at `0x307E5C54` (string `0x380069`).
  * Server: Byte table `0x3099D76F` gives the default (25) for `0xDA` and `0xDB`. Load failure `0x307E5C54`.
* **[`0x00DB`](Elements/0x00DB.md).**
  * Running: Case in the jump table `0x302C45A6`, method +`0x58`, `0x30659F24`. Unknown ids fail the load at `0x307E5C54` (string `0x380069`).
  * Server: Byte table `0x3099D76F` gives the default (25) for `0xDA` and `0xDB`. Load failure `0x307E5C54`.
* **[`0x00DC`](Elements/0x00DC.md).**
  * Wizard: Record `0x309AA950`, masks `0x30001`, client-only 0, text 3217; exception record `0x309AB6D0`, text 3517; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00DE`](Elements/0x00DE.md).**
  * Running: Method +`0x6C`, `0x30659829`; header-only test `0x300D7FF1`; the property is list index 48, resolved at `0x3056904F` (property set `0x3018C148`).
  * Server: Case `0x30666028` → `0x30666038` (`BMR_NEZ`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back `0x303AC73A` (`0xDE` at `0x303AC79D`, `0x20A` at `0x30657326`; any other flag asks for `0xDD`, `0x303AC80C`).
  * Wizard: Record `0x309AA980`, masks `0x70001`, client-only 0, text 3219; exception record `0x309AB700`, text 3519; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E0`](Elements/0x00E0.md).**
  * Running: Method +`0x74`, `0x304E4DC3`; list index 47, resolved at `0x3056903F`.
  * Server: Case `0x30288EF1` → `0x303B3347` (relations 2, `RELOP_GT`, and 0, `RELOP_LT`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x304E384D`.
  * Wizard: Record `0x309AA9B0`, masks `0x70001`, client-only 0, text 3221; exception record `0x309AB730`, text 3521; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E1`](Elements/0x00E1.md).**
  * Running: Method +`0x78`, `0x3065A23D`; conversion `0x3000AFAF` (adds 30 seconds, divides by a minute, calls no time-zone function). The server form does convert the same value from local time (`0x30665511`), so the parameter is local time.
  * Server: Case `0x30288F11` → `0x303B341A`; `0x30665511` converts with `LocalFileTimeToFileTime`; relations 2 and 0. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x304E399A`.
  * Wizard: Record `0x309AA9E0`, masks `0x30001`, client-only 0, text 3222; exception record `0x309AB760`, text 3522; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E2`](Elements/0x00E2.md).**
  * Running: Method +`0x4C`, `0x304E5A46`. Recipient method `0x303ADAE4`: table read `0x303ADB5C`, own addresses `0x3065963B`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30288D8D` → `0x304EF1A4`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x3065816D`; `0x30329C65` → `0x30329C8D`.
  * Wizard: Record `0x309AA740`, masks `0x30001`, client-only 0, text 3223; exception record `0x309AB4C0`, text 3523; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E3`](Elements/0x00E3.md).**
  * Running: Method +`0x50`, `0x304E5A64`. Recipient method `0x303ADAE4`: table read `0x303ADB5C`, own addresses `0x3065963B`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30288DAC`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x30658111`; the `RES_OR` `0x3065735E`–`0x304E3093`.
  * Wizard: Record `0x309AA770`, masks `0x30001`, client-only 0, text 3224; exception record `0x309AB4F0`, text 3524; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E4`](Elements/0x00E4.md).**
  * Running: Method +`0x7C`, `0x3065A32B`; comparison `0x300331C6`.
  * Server: Case `0x30665F42` → `0x30665DA2`, flags `0x50002`; the `RES_OR` is written for one form too. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x303ACAE1`; the empty string `0x303ACAF5`–`0x303ACB14` → `0x306570CE` (`0xF7` or `0x21B`, stamp `0x124F80` at `0x3065716C`).
  * Wizard: Record `0x309AAA10`, masks `0x70001`, client-only 0, text 3225; exception record `0x309AB790`, text 3525; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E5`](Elements/0x00E5.md).**
  * Running: Method +`0x80`, `0x3065A3CA` (`CharUpperA`).
  * Wizard: Record `0x309AA890`, masks `0x70001`, client-only 1, text 3226; exception record `0x309AB610`, text 3526; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E6`](Elements/0x00E6.md).**
  * Running: Method +`0x84`, `0x30659881`.
  * Server: Case `0x30288F54` → `0x304EF49F` (`CharUpperA`), flags 1 (`FL_SUBSTRING`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x306581CD`.
  * Wizard: Record `0x309AA8C0`, masks `0x10001`, client-only 0, text 3227; exception record `0x309AB640`, text 3527; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00E7`](Elements/0x00E7.md).**
  * Running: Method +`0x11C`, `0x30659603`.
  * Server: Case `0x30665FD7`, flags 2 (`FL_PREFIX`); the stop is the output set at `0x3066601D`, which adds `0x10` (`ST_EXIT_LEVEL`) at `0x30289114`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`).
  * Wizard: Record `0x309AAB30`, masks `0x0`, client-only 0, text 31102; the rule's mask test, rule method +`0x4C`, called on each page.
* **[`0x00E8`](Elements/0x00E8.md).**
  * Running: Method +`0x120`, `0x304E59E2` (`wcsstr`).
  * Server: Case `0x30288F7B` → `0x304F014F`, flags `0x10001`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). Read back at `0x302F1BC3`, `0x30657F9F`.
  * Wizard: Record `0x309AA860`, masks `0x10001`, client-only 0, text 3228; exception record `0x309AB5E0`, text 3528; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00ED`](Elements/0x00ED.md).**
  * Wizard: Record `0x309AAA70`, masks `0x10001`, client-only 1, text 3233; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; registry key `0x3028A162`, from the availability method `0x304F55E7`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00EF`](Elements/0x00EF.md).**
  * Server: Element method +`0x28` fails at `0x3099D29D`, so the element is skipped (`0x3028902F`) and the rule marked as needing the client. Deferred run `0x304DCDC6`–`0x304DCDD5`.
* **[`0x00F1`](Elements/0x00F1.md).**
  * Running: Method +`0x20`, `0x304E4B8C`; comparison `0x300331C6`.
  * Server: Case `0x30288E26` → `0x304EFCEB`, flags `0x10002`. Condition switch `0x3099D6CF` (byte table `0x3099D76F`). No reference to `0xF1` in the read-back routines.
  * Wizard: Record `0x309AAB90`, masks `0x70001`, client-only 0, text 60114; exception record `0x309AB820`, text 60115; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00F3`](Elements/0x00F3.md).**
  * Server: Case `0x30665B66` → `0x30665B86`, flags `0x10001`; the text comes from the parameter's method +`0x10`. (`0x304F5B28`, `wcsrchr`-like search for character 1 at `0x304F5B3F`). Condition switch `0x3099D6CF` (byte table `0x3099D76F`). No reference to `0xF3` in the read-back routines.
  * Wizard: Record `0x309AA620`, masks `0x30001`, client-only 0, text 60116; hidden test `0x304F5613` (record flag 0), used by the conditions page `0x303AA490`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00F4`](Elements/0x00F4.md).**
  * Wizard: Record `0x309AAC20`, masks `0x70001`, client-only 1, text 60117; exception record `0x309AB8B0`, text 60118; templates `0x304F3291`; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); hidden test `0x304F5613`, InfoPath test `0x3007F218`, used at `0x303AA490` and `0x304E0227`; the template is dropped at `0x304F3786`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x00F6`](Elements/0x00F6.md).**
  * Wizard: Record `0x309AA920`, masks `0x70001`, client-only 0, text 3215; exception record `0x309AB6A0`, text 3515; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x012C`](Elements/0x012C.md).**
  * Wizard: Record `0x309AAC80`, masks `0x30001`, client-only 0, text 3300; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x012D`](Elements/0x012D.md).**
  * Running: Switch `0x302F167D` entry 1, `0x30282111`: argument 1 only while the run's "moved" field (+`0x14`, set at `0x302820C2` after a successful move) is 0. Method +`0xB8`, `0x304E5D0A`, passes it to the move helper `0x304E5A92`, which gives it to `IMAPIFolder::CopyMessages` (`0x304E52D1`), where bit 1 is `MESSAGE_MOVE`. Stop and gone fields set at `0x3028211B` and `0x3028212D`. Outlook 2003's method (`0x3061419D`) always passes 1.
  * Wizard: Record `0x309AACE0`, masks `0x30001`, client-only 0, text 3301; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x012E`](Elements/0x012E.md).**
  * Running: Method +`0xAC`, `0x304E54E3`: meeting test (method +`0x20`) then method +`0xB0`; `Mobile` test `0x30329F48`–`0x30329F7E`; shared filter `0x30329F1D` and `0x30659F86` (report classes `0x302845D5`; the key is the last 20 characters of the subject and the last 20 of the address, `0x3065A035` and `0x3065A091`). A filtered message gives `0x80040113`, which is treated as success (`0x304E5496`). The `Mobile` list skips the filter altogether, so the report test is skipped with it.
  * Wizard: Record `0x309AAD70`, masks `0x30001`, client-only 0, text 3302; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x012F`](Elements/0x012F.md).**
  * Running: Method +`0xBC`, `0x304E5D9A`, shared by `0x12F`, `0x146` and `0x14D` (switch entries 3, 26 and 33). Names `0x304E5F34` (Postmaster, Postman, Postoffice, Mailer, daemon, mmdf, root, uucp, services, owner, request, bounce); once per address `0x30659F86` with argument 1 (last 40 characters of the address); marking `0x304E6148`–`0x304E619C`, list indices `0x32`, `0x33` and `0x34`; `RFNoTrack` `0x309F0E20`; string `0x1A01B6` at `0x304E5E10`.
  * Wizard: Record `0x309AAE30`, masks `0x30001`, client-only 1, text 3303; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0130`](Elements/0x0130.md).**
  * Running: Method +`0xC0`, `0x304E4E6A`, then `0x304DEDF5` and `0x304DEE5F`, which creates the window once and adds the message (`0x304DEF34`).
  * Wizard: Record `0x309AB0D0`, masks `0x30001`, client-only 1, text 3304; templates `0x304F3291`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0131`](Elements/0x0131.md).**
  * Running: Method +`0xDC`, `0x3032A201`: flag text list index `0x21`, `0x85C0` index `0x47`, meeting test at `0x3032A29A`, indices `0x26`, `0x25`, `0x1F`, `0x20` at `0x3032A2A1`–`0x3032A2C2`; days times 1440 at `0x3032A2D3`; `LocalFileTimeToFileTime`; indices `0x1E`, `0x23` (`0x8560`) and `0x24` (`0x8502`) at `0x3032A309`–`0x3032A325`. Names of the ids: [MS-OXPROPS].
* **[`0x0132`](Elements/0x0132.md).**
  * Running: Method +`0xD4`, `0x3028484E`: the state 2 ("remove") is stored for list indices `0x26`, `0x1F`, `0x20`, `0x23`, `0x24`, `0x21` and `0x47` only when the meeting test (method +`0x20`) fails, and for `0x35`, `0x3C`–`0x46` and `0x1E` always; `0x0E2B0003` is index `0x3A`. State array at message +8; ids from `0x30568F4B`–`0x305690BB`.
  * Wizard: Record `0x309AAEF0`, masks `0x30001`, client-only 1, text 3306; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0133`](Elements/0x0133.md).**
  * Running: Method +`0xC8`, `0x30284639`, calls method +`0xE8` (`0x30329FE8`) with argument 1: each piece that isn't found is appended at `0x3032A12E`.
  * Wizard: Record `0x309AACB0`, masks `0x70001`, client-only 1, text 3307; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0136`](Elements/0x0136.md).**
  * Running: `0x304DCA21`: `MSO.DLL` ordinal 6314 first, length check `0x304DCA44`, `_wfopen_s`, 10,000 ms at `0x304DCA8E`, play `0x3094F7C4` with flags `0x30001`; error string `0x1E0233` at `0x304DC9FA`.
* **[`0x0137`](Elements/0x0137.md).**
  * Running: Method +`0xFC`, `0x30284919` (list index 10).
  * Wizard: Record `0x309AAF50`, masks `0x70001`, client-only 1, text 3311; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0138`](Elements/0x0138.md).**
  * Running: Method +`0xF8`, `0x30284944` (list index `0x17`).
  * Wizard: Record `0x309AB130`, masks `0x40001`, client-only 1, text 3312; the server test `0x3099D01B` refuses event bit 4 (`0x3099D066`); warning `0x3032B1B0`.
* **[`0x013A`](Elements/0x013A.md).**
  * Running: Method +`0x100`, `0x3028464D` (list index `0x12`).
  * Wizard: Record `0x309AB160`, masks `0x40001`, client-only 1, text 3314; the server test `0x3099D01B` refuses event bit 4 (`0x3099D066`); warning `0x3032B1B0`.
* **[`0x013B`](Elements/0x013B.md).**
  * Running: Method +`0x104`, `0x30284659` (list index `0x11`).
  * Wizard: Record `0x309AB190`, masks `0x40001`, client-only 1, text 3315; the server test `0x3099D01B` refuses event bit 4 (`0x3099D066`); warning `0x3032B1B0`.
* **[`0x013C`](Elements/0x013C.md).**
  * Running: Method +`0x108`, `0x302847F4`: value 2 written into the parameter's own rows at `0x3028482A`, then `ModifyRecipients` through `0x30A1461D` with flag 2 (`MODRECIP_ADD`).
  * Wizard: Record `0x309AB1C0`, masks `0x40001`, client-only 0, text 3316; the server test `0x3099D01B` refuses event bit 4 (`0x3099D066`); warning `0x3032B1B0`.
* **[`0x013E`](Elements/0x013E.md).**
  * Running: Method +`0x110`, `0x30659A3A` (list indices 2, 3 and 4).
  * Wizard: Record `0x309AB1F0`, masks `0x40001`, client-only 1, text 3318; the server test `0x3099D01B` refuses event bit 4 (`0x3099D066`); warning `0x3032B1B0`.
* **[`0x013F`](Elements/0x013F.md).**
  * Running: Method +`0x10C`, `0x30284665`, calls the parameter's own method +`0x24`. That method is `0x303AA543` (vtable `0x301977EC`): load `0x302C345D`, whose failure returns 0 (`0x303AA574`), conversion `0x3000C9B7`, call through the extension's slot +`0x1C` at `0x303AA5EB`.
  * Wizard: Record `0x309AB0A0`, masks `0x70001`, client-only 1, text 3319; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0140`](Elements/0x0140.md).**
  * Running: Switch `0x302F167D` entry 20, `0x302F1719`: element method +`0x18` with argument 1 (`0x30286074`, definition method `0x304F55E7`); record `0x309AB220` has 0 in the server-only field.
  * Wizard: Record `0x309AB220`, masks `0x0`, client-only 0, text 3320; the rule's mask test, rule method +`0x4C`, called on each page.
* **[`0x0141`](Elements/0x0141.md).**
  * Wizard: Record `0x309AB250`, masks `0x0`, client-only 1, text 31102; the rule's mask test, rule method +`0x4C`, called on each page.
* **[`0x0142`](Elements/0x0142.md).**
  * Wizard: Record `0x309AB070`, masks `0x70001`, client-only 0, text 3321; question string `0x38003D` asked at `0x302D9AB9`–`0x302D9B1F` in the save `0x302D9B3C`; the test `0x304E7650` reads the definition's client-only field (`0x3099DF6D`). It also needs `0x30287E8C` to accept the store, which wasn't followed to the end, so the row says "can ask"; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0143`](Elements/0x0143.md).**
  * Wizard: Record `0x309AB280`, masks `0x0`, client-only 1, text 3322; the rule's mask test, rule method +`0x4C`, called on each page.
* **[`0x0144`](Elements/0x0144.md).**
  * Running: Switch entry 24, `0x30650F10`; string `0x38001A`. Failure handling `0x30569238`–`0x3056926B`.
  * Wizard: Record `0x309AADD0`, masks `0x30001`, client-only 0, server-only 1, text 60100; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; refusal string `0x380054` at `0x303A8FEA`, `0x304E00CA` and `0x303AE791`; availability method `0x304F55E7`.
* **[`0x0145`](Elements/0x0145.md).**
  * Wizard: Record `0x309AB100`, masks `0x70001`, client-only 1, text 60103; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; registry key `0x3028A162`, from the availability method `0x304F55E7`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0146`](Elements/0x0146.md).**
  * Wizard: Record `0x309AAE00`, masks `0x30001`, client-only 0, server-only 1, text 60101; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; refusal string `0x380054` at `0x303A8FEA`, `0x304E00CA` and `0x303AE791`; availability method `0x304F55E7`.
* **[`0x0147`](Elements/0x0147.md).**
  * Running: Method +`0xB0`, `0x3065A8F3`: filter `0x30329F1D`; prefix string `0xE73E`; attachment added at `0x3065AA96`.
  * Wizard: Record `0x309AADA0`, masks `0x30001`, client-only 0, text 60102; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0148`](Elements/0x0148.md).**
  * Running: Method +`0xA4`, `0x304E5329`, opens the item and prints it (`0x30449C3D`). It first asks the item for property `0xF083` and does nothing if the answer matches (`0x304E5409`–`0x304E541C`); which items those are wasn't followed.
  * Wizard: Record `0x309AAF80`, masks `0x30001`, client-only 1, text 60104; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0149`](Elements/0x0149.md).**
  * Running: `0x30650EC3` calls `0x3042453B` with the path and five zeros. `0x3042458F` fills a `SHELLEXECUTEINFO`, `0x30437842` passes it to `MSO.DLL` ordinal 927; error `0x483` (`ERROR_NO_ASSOCIATION`) repeats the call with the verb `openas` and the class "Unknown" (`0x304377CA`–`0x304377E0`).
* **[`0x014A`](Elements/0x014A.md).**
  * Running: Switch entry 30, `0x30650E77`: setting `0xF2` (record `0x30A9F220`, name "Receipt Response" `0x301B11F4`, default 2) read by `0x3000BE8D`, then method +`0xF4` (`0x302848EE`, as `0x014C`), then method +`0xA8`, `0x303AD7EF` (`DeleteMessages` at `0x303AD8A5`). A partial completion (`0x40680`) counts as access denied. Outlook 2003 has no such step.
  * Wizard: Record `0x309AAD10`, masks `0x30001`, client-only 1, text 60106; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x380050`; second question string `0x380052` at `0x304F55B7`; the added action comes from the table `0x304DA658` (`0x304DA5ED`, `0x3065D028`); warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x014C`](Elements/0x014C.md).**
  * Running: Method +`0xF4`, `0x302848EE`: flags `0x9` (`SUPPRESS_RECEIPT`, `MAPI_DEFERRED_ERRORS`), then `0x68` (`CLEAR_RN_PENDING`, `CLEAR_NRN_PENDING`, `MAPI_DEFERRED_ERRORS`). Flag names: Microsoft's `IMessage::SetReadFlag` page.
  * Wizard: Record `0x309AB010`, masks `0x10001`, client-only 1, text 60113; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x38004F`; warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x014F`](Elements/0x014F.md).**
  * Running: Method +`0xC4`, `0x304E4EB9`, then `0x309D8820`. The caller for new mail, `0x30A0AF80`, first reads setting `0x1AC` (`0x30A0B064`–`0x30A0B075`) and passes 1 at `0x30A0B088`; the rule passes 0 (`0x304E4F5B`).
  * Wizard: Record `0x309AB310`, masks `0x30001`, client-only 1, text 3325; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0150`](Elements/0x0150.md).**
  * Running: Method +`0xD8`, `0x303AD9BA`: colour 0 at `0x303AD8D8`, icon index `0x35`, status index `0x26`, text index `0x21` and `0x47` (`0x303AD933`–`0x303AD97B`).
* **[`0x0152`](Elements/0x0152.md).**
  * Wizard: Record `0x309AAF20`, masks `0x70001`, client-only 0, text 3308; version question `0x303B1B78`, version needed `0x3032BED9`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x3032B1B0`, shown when the server test `0x3099D01B` fails and `0x300B59A2` finds the service "MSEMS".
* **[`0x0190`](Elements/0x0190.md).**
  * Wizard: Blank rules `0x303ACEC0`; choice to event `0x30658E9A`–`0x30658ECF`; templates `0x304F3291`; question string `0x380038` at `0x30658EDC`.
* **[AccountParameter](Parameters/AccountParameter.md).**
  * Wizard: Class `0x3065B70C`, edit `0x3065B79B`, dialog 2333; accounts of `CLSID_OlkMail` (`0x30183310`), leaving out `CLSID_OlkHotmailAccount` (`0x309A6158`) at `0x3065B923`–`0x3065B932`; properties `0x0002001F` and `0x00030003`.
* **[AddressBookParameter](Parameters/AddressBookParameter.md).**
  * Wizard: Class `0x3019766C`, edit `0x303A9E94`, dialog 2998; list filled at `0x304DC920`, stored at `0x304DC849`.
* **[AddressParameter](Parameters/AddressParameter.md).**
  * Wizard: Class `0x30197630`, edit `0x30329187`; box `0x303292BD`–`0x3032931E` (strings `0xE75D`, `0xE75C`); question string `0x370081` in dialog 2320, answers `0x302D8CBC`–`0x302D8CC5` and `0x30281B47`, asked-once flag `0x302D8CCE`; description `0x30650B35`.
* **[AlertParameter](Parameters/AlertParameter.md).**
  * Wizard: Class `0x3019B964`; dialogs 2302, 2334 and 2335 in OUTLLIBR.DLL; `0x00F3` is hidden by `0x304F5613`.
* **[ApplicationParameter](Parameters/ApplicationParameter.md).**
  * Wizard: Class `0x3019791C`, edit `0x302833AC`, filter string `0x1A005E`, description `0x304DCE80`.
* **[CategoryParameter](Parameters/CategoryParameter.md).**
  * Wizard: Class `0x30197770`, edit `0x306518D0`, prompt string `0x3702C9`; joined by `0x304EA54A` with the separator `0x301ACE30`, only when the result is 1 (`0x30651983`); description `0x304DCFAD`, string `0xE716`.
* **[CustomActionParameter](Parameters/CustomActionParameter.md).**
  * Wizard: Class `0x301977EC`, edit `0x30652904`, dialog 2309; Change `0x30575750`, clearing `0x3057579D`, Cancel `0x3028289F`.
* **[DeferParameter](Parameters/DeferParameter.md).**
  * Wizard: Class `0x30653DC4`, edit `0x30653E34`, dialog 2310; limits `0x30653AE4` and `0x304ED793`, string `0x380068`.
  * Wizard: One function reads, writes and counts the size: `0x304DFDFA`, which calls `0x309ACD11` (Reserved) and `0x300161F4` (the number).
* **[FlagColorParameter](Parameters/FlagColorParameter.md).**
  * Wizard: `0x304DD506`, with `0x309ACD11` and `0x300161F4`, for reading and writing.
* **[FlagParameter](Parameters/FlagParameter.md).**
  * Wizard: Class `0x3019B6D8`, edit `0x304F30D4`, dialogs 2316 and 2307; days `0x304F2EE2` (string `0x38004B`); texts `0xE866`–`0xE86F` (`0x3028256E`, `0x306675EA`), start `0xE714`, empty text `0x30667675` (string `0x38004A`), "Any" `0x28A0`.
* **[FolderParameter](Parameters/FolderParameter.md).**
  * Wizard: Class `0x3095E5A0`, edit `0x304E09A7` → `0x304E0569`; `PR_ACCESS` (`0x0FF40003`) bit `0x10` at `0x303AB7C5`–`0x303AB819` (string `0x380033`); read-only `0x306550FF`–`0x30655108` (`0x39007F`); special `0x30655140`–`0x3065516E` (`0x1F0036`); Unicode `0x304E082B`–`0x304E089C` (`0x39003C`), which also needs OLMAPI32's `FMultilingualScenario`. The read-only and special refusals aren't in Outlook 2003.
* **[FormTypeParameter](Parameters/FormTypeParameter.md).**
  * Wizard: Editor `0x303AFA73`, title string 60000; question string `0x380050` at `0x303AF90D`, `0x304E3323`. InfoPath class `0x3019B83C`, edit `0x30668268`.
* **[ImportanceParameter](Parameters/ImportanceParameter.md).**
  * Wizard: Class `0x30656D98`, edit `0x30656E13`, dialog 2312, label `0x30283C92` (string `0x2E0147`).
* **[MessageParameter](Parameters/MessageParameter.md).**
  * Wizard: Class `0x30198088`, edit `0x304E62EE`, dialog 2313.
* **[RelevanceParameter](Parameters/RelevanceParameter.md).**
  * Wizard: Class `0x30664B70`, edit `0x30664BE0`, dialog 2332; start `0x30664B5E`, arrows `0x303B3094`, length `0x302884EF`; empty box string `0x7618` (`0x30653B26`, `0x302B06F4`).
* **[RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md).**
  * Wizard: Class `0x306649E8`, edit `0x30664A58`, dialog 2315; limits `0x304EE464` (string `0x380068`); empty box string `0x7618`; the kilobytes field is set by the constructor `0x306649C0` and cleared for `0x00ED` at `0x308B2E0F`, and read by the description `0x303B31C0`.
* **[ScriptParameter](Parameters/ScriptParameter.md).**
  * Wizard: Class `0x30197E2C`, edit `0x304E4B19`, dialog 3001; list `0x302F200E`, copy `0x304E4A63`, clearing `0x3065957A`.
* **[SendersListParameter](Parameters/SendersListParameter.md).**
  * Wizard: Parameter kinds `0x18`, `0x1A` and `0x1B` have classes of their own (`0x304DCE4C`, `0x30651620`, `0x3065174C`), whose reading and writing slot is the plain String class's `0x307E6031`. It passes the version on to `0x309ABE7C`, which compares it with 1000000 at `0x309ABE8E`: UTF-16 through `0x30050328` from there up, ANSI through `0x308B2FD2` below. Outlook 2003: classes `0x30149D34`, `0x30149D94` and `0x30149DF8`, all with `0x30616294`, then `0x306240F5`, which makes the same comparison at `0x30624106`.
* **[SensitivityParameter](Parameters/SensitivityParameter.md).**
  * Wizard: Class `0x3066437C`, edit `0x306643F5`, dialog 2314.
* **[ServerReplyParameter](Parameters/ServerReplyParameter.md).**
  * Wizard: Class `0x301984D4`, edit `0x303AE38B` → `0x304E7358`; class name `0x304E6F05`, new message `0x304E7060`, existing one `0x304E745F`; unsaved new `0x304E73E8`–`0x304E7426`, unsaved existing `0x304E73D1`–`0x304E73E6`; string `0x1A01B8`.
  * Wizard: `0x304E6E3F`: `0x309ACD11` (Reserved), `0x309EEE1C` (counted binary), `0x309ABE7C` (String), for reading and writing.
* **[SizeParameter](Parameters/SizeParameter.md).**
  * Wizard: Class `0x306649E8`, edit `0x30664A58`, dialog 2315; length `0x3028840C`, limits `0x304EE464` (string `0x380068`), empty box string `0x7618` (`0x302B06F4`).
* **[SoundParameter](Parameters/SoundParameter.md).**
  * Wizard: Class `0x30654918`, edit `0x306549A0`, filter string `0x1A005D`, description `0x304DCE80`.
* **[StringParameter](Parameters/StringParameter.md).**
  * Wizard: Record `0x309AB2E0`, mask 1; `0x00F5` editor `0x303AF596`, question string `0x160043` at `0x304DA68D`, called at `0x303AF603`–`0x303AF616`. The question can also be skipped by a policy or because it was dismissed for good.
* **[TemplateParameter](Parameters/TemplateParameter.md).**
  * Wizard: Class `0x30198484`, edit `0x304F3DA4`, title string `0x180081`; folder global `0x30AA96DC` (`0x304F3D83`, `0x30289D59`).
* **[TimeParameter](Parameters/TimeParameter.md).**
  * Wizard: Class `0x30667DF8`, edit `0x304F4266`, dialog 2318; times `0x304F42FF`–`0x304F432F`; refusal string `0x38004C` at `0x303B42D0`–`0x303B4317`; a date that isn't valid gives "Enter a valid date." (`0x380034`).
* **[WordParameter](Parameters/WordParameter.md).**
  * Wizard: Class `0x3019B918`, editor `0x303AF596`, dialog 2331; question string `0x38004E` at `0x303AF687`; comparison and raise `0x304E3339`.

**The Rules Wizard** ([Rules Wizard §1.3](RulesWizard.md#13-hidden-and-refused-elements), [§3](RulesWizard.md#3-dialogs-by-version)).

* Hidden elements: `0x304F5613`, used by the conditions page (`0x303AA490`) and the exceptions page (`0x304E0227`). `0x00F3` has flag 0 in its record (`0x309AA620`).
* Server-only actions: test method `+0x18`, `0x304F55E7`. The records with the field set are those of `0x0144` and `0x0146`; it is 0 for `0x0140` (`0x309AB220`) and `0x014E` (`0x309AB2B0`).
  * Actions page: `0x303A9114`–`0x303A9119` skips a refused action before looking at whether the rule has it. Outlook 2003 does the same at `0x305F7238`–`0x305F723D`.
  * Templates `0x304E4632`–`0x304E465C`, changing a value `0x303AFCFE`, turning a rule on `0x303AE71B`–`0x303AE726`, Run Rules Now `0x302F2993`–`0x302F2A03`.
  * A server-only action with a client-only element is refused at `0x303A8FEA`, `0x304E00CA` and `0x303AE791` (string `0x380054`).
* Templates: `0x304F3291`, called at `0x304E461D`; InfoPath test `0x304F3786`; strings `0x4E2D`–`0x4E40`, of which `0x4E2E`, `0x4E33`, `0x4E35` and `0x4E36` are unused.
* The RSS question: string `0x160043` at `0x304DA68D`, asked from `0x302F2FEB`–`0x302F2FFF`, `0x303AF603`–`0x303AF616` and `0x304DC4AF`.
* Refused folders: string `0x39007F` at `0x306550FF`, and `0x1F0036` at `0x30655140`–`0x3065516E`.
* Questions: older versions `0x303B1BF6`, "stop processing more rules" `0x304E7650`.
* Messages: `0x380041` at `0x306662D1`, `0x380032`, `0x38003C`, and `0x380045` and `0x380046` at `0x304ED048`.
* The object model's save: `0x303B1413`–`0x303B15CA`.

**Actions without a handler** ([Running §5](Running.md#5-errors)). The handler's default is `0x302F1719` (strings `0x380042`–`0x380044`).

**Converted Inbox Assistant rules** ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The result is kept at `0x304EFF7B` and `0x304EFFA1`, the name is changed at `0x304F0053`–`0x304F00BB` (strings `0x340005` and `0x340006`, chosen by `MAPI_E_TOO_COMPLEX`), and the loop is `0x304F04D4`–`0x304F04EB`. The message is string `0x380049` at `0x304E86D6`. `0x00E5` is read back at `0x302F1F1A`–`0x302F1F78` (Outlook 2003: `0x3060DA04`–`0x3060DA73`).

**A run can leave out rules at version 1000000 or later.** A field of the run's context does it (`0x303E6E1D`–`0x303E6E3B`). What sets the field wasn't found.

**Outlook bugs** ([Outlook bugs](OutlookBugs.md)). What Outlook 2007's code shows for each bug whose section mentions it, apart from those in [§8.9](#89-running-its-load-and-save-functions).

* **§4.** [§8.1](#81-format), `0x3070D3A8`.
* **§5.** The row of [`0x00E1`](Elements/0x00E1.md#running). The server form converts the times: `0x30288F11` → `0x303B341A`.
* **§6.** `0x306660C4`–`0x306660ED` writes restriction type 2 (`RES_NOT`) with the condition inside, for definition group `0x58` (`0x3099D2AE`).
* **§9.** `0x302C351A`–`0x302C353F`: `wcschr` for ";", `_wtoi`, then a zero word at the ";" of the string passed in, which is the parameter's (`0x303AA567`, field `+8`) or the dialog's copy (`0x304DE434`). With no ";" the number is 1 (`0x302829CD`). Outlook 2003: `0x306003C0`–`0x306003DE`.
* **§10.** `0x303AD32C`–`0x303AD338`, type test `0x3002B75A`.
* **§12.** The choice is page field `+0x21C`, set only for event `1` (`0x304E4603`) or `4` (`0x304E4579`). The page constructor `0x30659133` sets `+0x218`, `+0x220` and `+0x228` but not it. It is read at `0x304E3C5D` and `0x30658EA5`.
* **§13.** `0x304EFD96`–`0x304EFDAB` and `0x304EFDE1`–`0x304EFDE8`.
* **§16 and §17.** `0x307680E9`–`0x30768107`; `ScRelocProps` in `OLMAPI32.DLL` `0x38F35E1E`, which adds the new base to each pointer and tests only the property types (`0x38F35E86`–`0x38F35E91`).
* **§18.** `0x30016036`–`0x3001603D` and `0x306DA4C0` (`0x800300FD`).
* **§24.** `0x30665FA0` and `0x30665CB0`.
* **§25, §26, §34 and §35.** `0x309EBC50`, `0x309BB332`.
* **§27.** Export `0x3065DA20`–`0x3065DA3B` (string `0x380067`), `0x3065DA85` and `0x304E8940`; import `0x304E8E6F`–`0x304E8E9D` (string `0x380040`).
* **§28.** `0x3099D9E6` → `0x3032B760`; the rule is turned off at `0x3032B7E9`–`0x3032B7F2`, and the message is made at `0x306662B9`–`0x306662D6`.
* **§30.** The converted Inbox Assistant rules above. Other errors end the loop at `0x304F04F0`.
* **§36.** String `0x380066`.
* **§37.** The call is `0x303AA5EB` in `0x303AA543`, which has no exception handler.
* **§38.** Every use of the rule's name: `0x304F0448`, `0x304F03AE`, `0x30659616`, `0x308B32EE`, `0x308B32CA`, `0x3099DF5D` and `0x30665FD7`.
* **§39.** `0x303B09E8`–`0x303B0A1A`.
* **§40.** The rows of [`0x00E6`](Elements/0x00E6.md).
* **§41.** `CONTAB32.DLL` `0x3835BAA3`–`0x3835BAF2`.

**Outlook 2003.** These were read while comparing the two versions.

* The question about several words: `0x30623438`, called at `0x3061F425`.
* The number boxes: the arrows' default is set at `0x30626EBA`–`0x30626ECE`, and OK's checks are `0x306DBFBB`, `0x306DBEE1` and `0x306DBDBF`.
* A Before date that isn't after the After date: string `0x320058`.

**Not settled.**

* Which account stores `0x30287E8C` accepts. The question about "stop processing more rules" depends on it.
* What sets the states behind "(OOF)" and "(External)", and rule method `+0x2C`, which makes Run Rules Now leave a rule out.
* What happens to an address value that lies outside its block, after loading.
* What the server does with an action of type 0 (`0x0140`).
* Which program calls `HrImportRules`, and which registers the COM object that `IMPMAIL.DLL` creates.
* Whether Outlook 2007 has the bugs §8, §20, §21, §22, §24, §29, §32, §33, §37 and §41.

## 9. Outlook 2010

The ISO (`Microsoft Office 2010 Pro Plus SP2.ISO`) holds 32-bit and 64-bit Office.

* These findings come from the 32-bit build: `OUTLOOK.EXE` 14.0.4760.1000 (RTM, 23 March 2010) from `ProPlus.WW/ProPsWW2.cab`, `IMPMAIL.DLL` from `ProPlus.WW/ProPsWW.cab`, and the English resources `OUTLLIBR.DLL` from `Outlook.en-us/OutlkLR.cab`. As in Outlook 2007, the rules code is in `OUTLOOK.EXE` (image base `0x30000000`).
* The ISO's `Updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 14.0.7261.5000 (17 September 2020), and `IMPMAIL.DLL` 14.0.7248.5000.
* Compared with RTM, that `OUTLOOK.EXE` has the same version table (`0x30117C90`), the same 104 element definitions (`0x3011D440`) and the same code constants for stamp `0x140000` and action `0x0153` ("apply retention policy: *retention policy*").
* Its `IMPMAIL.DLL` still has no `ImportRules` export and no Outlook Express rules CLSID, so Outlook Express import is still unavailable ([§9.5](#95-import)).
* Its condition switch's index table is identical to RTM's (RTM `0x302553F6`, update `0x309B6488`), and its action switch (`0x309B6A7C`) sends the same actions to the same shared handlers as RTM's.
* Its parameter factory (`0x30A026F6`, table `0x30A02DCB`) maps every kind to the same class.
* Every parameter serializer has the same instructions as RTM's, apart from where its code is laid out, except the retention policy's (`0x309D67B0`). That one writes the same fields, but when loading it also looks the policy up by its GUID (`0x30962FFD`) and keeps a value from it at `+0x24` in memory.

The functions cited in this appendix were also compared, ignoring addresses and code layout. Most are unchanged, including the header saver, the rules loader, the definition-table builders, the save loop, the element list, the run, the event test, the move-or-copy check and the server-rules read pass. These differ:

* **Unsafe actions** (new). The update reads the registry value `EnableUnsafeClientMailRules` under Outlook's `Security` key, once, through `MSO.DLL` ordinal 4861 (descriptor `0x3015BB6C`, cached at `0x30DB7ED0`).
  * RTM has no such value.
  * The definition method `+0x18` (update `0x30A022F9`, RTM `0x30A2C1AB`) says whether an element may be used; with a non-zero argument it also refuses the elements whose Outlook 2002 definition field is set (slot `+0x14`; only `0x0144` and `0x0146`, [the open questions](#appendix-open-questions), question 9).
  * In both builds it refuses relevance (`0x00ED`, `0x0145`).
  * The update also refuses "perform a custom action" (`0x013F`), "start application" (`0x0149`) and "run a script" (`0x014B`) unless that value is non-zero.
* **Rule serializer** (RTM `0x3015E5D4`, update `0x309DA5B0`). The update asks rule method `+0x20` (`0x309D954B`, unchanged from RTM's `0x30A03DE2`) whether every element passes definition method `+0x18` with argument `0`.
  * When saving, a rule that fails is written with RunError `1` (`0x309DA741`).
  * When loading, a rule that fails gets its RunError state bit set through rule method `+0x54` (`0x309DAAD9`; RTM's `+0x50`, [Rules §5.1](Rules.md#51-ruleheader)).
  * The fields written are unchanged.
  * RTM's `0x303D274B` is part of the same serializer and shows the same change.
  * The update's rule vtable (`0x30117CD8`) has one more slot than RTM's (`0x309D9579`, at `+0x24`), so every later slot moves up by 4.
* **Condition switch** (update `0x309B5CF2`). It has the same cases. The extra calls are case code, such as "on this computer only", that RTM keeps in a separate block reached through the jump table and the update places inline.
* **The rest of the rules code.** The 32-bit builds have no `.pdata`, so functions were bounded another way (`units32c.py`): every target of a direct call starts a function, which ends where the next one starts, and only the instructions reachable from its start were taken (through jumps and switch tables, up to `ret`), so data placed between functions is left out.

  Every such function from `0x309B0000` to `0x30A30000` in RTM that carries a trace tag (317 functions, of 1512 in that range) was matched with the update's by its tags (`upd32cmp.py`), and all 317 were found.

  307 have the same constants and the same number of calls; 236 of them have the same instructions apart from addresses, and the other 71 are compiled differently, for example with other registers or stack offsets. One more, `0x309ED37B` (→ `0x309C1D15`), differs only in a structure it clears and fills in, which grows from 9 to 10 dwords (`0x28` → `0x2C` bytes), and in its stack frame. The other nine are:
  * the action loop (`0x309E2B40` → `0x309B6A01`, which holds the action switch above). The update asks definition method `+0x18` about the action and stops with error `0x380043` when it is refused, as the 2016 update's action loop does ([§11.7](#117-the-2021-update)).
  * three of the folder parameter's routines, matched with Outlook 2016's by their trace tags: its serializer (`0x309ECABA` → `0x309C1563`, which holds the SecondaryStore and folder code at `0x309ECB43` and `0x309ECBAF`; Outlook 2016's `0x14102AC94`), `0x309ECA14` (→ `0x309C1143`; Outlook 2016's `0x141029FB0`) and `0x309ECF86` (→ `0x309C1855`; Outlook 2016's `0x14102A68C`).
    * All three gain error checks with `MAPI_E_CORRUPT_DATA` (`0x8004011B`) and `E_INVALIDARG` (`0x80070057`).
    * The serializer also gains `E_OUTOFMEMORY` (`0x8007000E`) and the new values `0x0262140C`–`0x02621410`, and `0x309ECF86` gains `0x0262141A`–`0x02621422`.
    * The 2016 update adds the same kinds of checks to the same three routines ([§11.7](#117-the-2021-update)).
  * `0x30A0A8A9` (→ `0x309E1AB6`), which sets a rule's RunError bit (state bit `0x10` at `+0x64`) when rule method `+0x2C` returns true (`0x30A0A8BF`–`0x30A0A8CF`).
    * In the update that method is at `+0x30`, and the bit is also set when rule method `+0x20`, with argument `0`, says that one of the rule's elements may not be used (`0x309E1AD3`–`0x309E1AED`), the check the rule serializer makes above.
    * It calls `SendMessageA` and tests element IDs such as `0x012C`, `0x0139`, `0x0144` and `0x0147`, so **[Inferred]** it belongs to the Rules and Alerts dialogs.
    * The 2016 update's `0x14101CB74` carries the same trace tags.
  * the reply-with-template handler (`0x309FE4BC` → `0x309D3B49`) and the small routine `0x309FE2FA` (→ `0x309D3722`). The update's handler is shorter (297 instructions, was 511): nine of its 14 trace tags are now in code that no direct call reaches (from `0x309D38B0`), so it couldn't be compared whole.
  * `0x309B9BB8` (→ `0x30986CF8`), a helper with 25 callers across `OUTLOOK.EXE`. One of them is in this range (`0x309DED5C`, in a method that a vtable at `0x30411154` holds).
    * It skips any leading `BLOCKED::` (`0x309B9C39`–`0x309B9C63`), parses the rest with `MSO.DLL` ordinal 3826 and flags `0x780` (`0x309B9C71`), and treats the result specially when its method `+0x40` returns `7` (`0x309B9C96`–`0x309B9CAE`).
    * The update first parses the string with flags `0x180` as well (`0x30986DB7`). When that parse gives `-1` and the string starts with `\` or `/`, it doesn't treat the string as kind `7` (`0x30986E42`–`0x30986E68`).
    * **[Inferred]** The helper opens links, and the update changes how it handles links that start with a path separator. Nothing in it is specific to rules.
  * `0x309E763F` (→ `0x309BBA4D`), called at `0x309E84BF` and `0x309E88DC`. It passes the string IDs 41008 and 41009 to `0x300FF578` (`0x309E7B08`, `0x309E7B3A`), and reads `PR_ENTRYID` (tag list `0x301E5CAC`, `0x309E7BF6`).
    * Outlook 2016's resources give those strings as "Server-Requested Client Action" and "Cannot find destination folder. …". **[Inferred]** It reports a deferred move or copy whose destination folder can't be found.
    * The update adds a second path to that report (`0x309BBD3E`–`0x309BBDF2`).
      * It first passes the destination's entry ID (`0x309BBD51`–`0x309BBD5F`) to `0x30753A4C` (`0x309BBD70`) and tests the result with `0x3042770D`.
      * That test is true when the result is a failure that `0x3079BB8C` turns into Outlook's error `0x40002A` (`0x3042772D`).
      * Then Outlook builds a message from that error's text and string 41008 (`0xA030`, `0x309BBDBB`), shows it (`0x309BBDE3`), and doesn't make the old report.
      * Otherwise it makes the old report (`0x309BBDF4`).
    * What `0x30753A4C` does and what error `0x40002A` says weren't traced.

  Functions without a trace tag that are called directly were paired as for Outlook 2016's update ([§11.7](#117-the-2021-update)), with `pair32.py`. Of the 1195 in that range, 1037 have the same instructions apart from addresses, 70 the same constants and calls, and three differ only in field offsets; five differ and weren't traced, and 80 couldn't be paired.

  **Methods reached only through pointer tables** (`units32v.py`). The units above start only at direct call targets. Each entry of a run of three or more pointers into `.text` (vtables and other function tables) that no such unit reaches now starts a unit of its own, bounded in the same way. 880 of them start in this range, 145 with trace tags. They were paired with the update's as above. 613 were paired: 567 have the same instructions apart from addresses, 36 the same constants and calls, and two differ only in field offsets. The other eight are:
  * definition method `+0x18` (`0x30A2C1AB`), which gains the refusal of unsafe actions above;
  * `0x309E0DC5` (the address parameter's serializer, [§2.9](#29-parameters)) and `0x309E12BD`, which read a field at `+0x20` instead of `+0x1C`;
  * `0x30A0CD80` (→ `0x309E40E5`, slot `+0x37C` of vtable `0x30222150`). It builds a text from message `0x2E0057` or `0x2E0058` and the names of up to 18 flags from a table (RTM `0x30A0CFA0`). The update checks the result of each string load and append (`0x309E421E`, `0x309E4245`, `0x309E4268`), with three new trace tags (`0x6F766374`–`0x6F766376`) and `E_OUTOFMEMORY` (`0x8007000E`). Its frame is larger, so its stack offsets moved.
  * `0x309F21EE` (→ `0x309C6F0F`, slot `+0x4` of vtable `0x30221418`, which is stored at `0x309F2175` and `0x309F21B1`). It allocates an array of a count plus one 32-bit values at `+0x34`. RTM computes the size as count × 4 + 4 (`0x309F2390`); the update computes it with two overflow-checked steps (`0x309C70C5`, `0x309C70D3`), as Outlook 2016's update does in `0x14102B90C` ([§11.7](#117-the-2021-update)). These are the four new calls and the two changed constants.
  * `0x309DFC4D`, `0x309EE67E` and `0x30A22E83` don't differ. The first two looked different because the update's units started inside them; compared from their real starts (`0x309B2FCB`, `0x309C302A`), they have the same instructions apart from addresses. RTM's `0x30A22E83` stopped before a block that has the trace tag `0x6F786E72` (`0x30A2307D`), which the update's unit reaches; compared linearly, only one branch is inverted.

  So all eight are accounted for. The other 267 (2894 instructions; 135 of them five instructions or fewer) couldn't be paired this way. They and the 80 directly called functions that couldn't be paired were then looked for in the whole update by their text with addresses masked (`textpair32.py`), and the rest by their code followed through every jump, which doesn't depend on layout (`deschash.py`, built on `desc32.py`, against every unit from `0x30960000` to `0x30A40000`):
  * Of the 80 called directly, 4 have exactly one function with the same text in the update and 45 have several. 31 (2617 instructions) don't match.
  * Of the 267, 36 have exactly one match (two of them only by their code followed through jumps), 174 have several, and 10 differ only in constants. 47 (1074 instructions) don't match.

  The 78 left were then sorted (`leftover.py`). A unit is a fragment if it starts inside an instruction of a real function (a direct call target, followed through every jump), or if it doesn't start like a function (after padding, a `ret` or a `jmp`, with a function prologue). The rest were paired by the similarity of their code followed through jumps, by their callers (`viacaller.py`), or by their own trace tags, and compared with inverted branches counted as the same (`bagdiff.py`):
  * **41 are fragments:** 15 start inside an instruction, and 26 don't start like a function (for example `0x309C3096`, which decodes as `popal`).
  * **20 functions are the same** apart from inverted branches (for example `0x309B1AC9` → `0x3097C3E1`).
  * **Five differ by an instruction or two:** `0x309E19EB` → `0x309B4CDF` swaps two operands; `0x309BD94A` → `0x3098B578` drops one exception-state store; `0x309B7ECF` → `0x309847F3` saves one more register; `0x309B56D8` → `0x30980105` divides unsigned where RTM divided signed; and `0x309DB7EC` → `0x309AE6D6` adds a call whose result it checks, with trace tag `0x65693775`.
  * **Two pass their arguments differently:** `0x309FE43B` → `0x309CE956` and `0x309FE3FE` → `0x309CE926` (one call fewer). Both are called from the update's reply-with-template code (`0x309D38FA`, `0x309D38EB`), as RTM's are from its handler.
  * **Two are the same but bounded differently:** `0x309D634C` moved to `0x3078A9AA`, with the same trace tags (RTM's unit runs on into a helper it jumps to, which the update calls). `0x309D43A0` → `0x309A45BB` has 9 of its 11 trace tags; RTM's unit runs on into text bytes after the function.
  * **Two were rewritten:** `0x309B8EC3` → `0x30985E55` (paired through its caller `0x309B9664` → `0x309867AA`) grows from 266 to 400 instructions and from 32 to 55 calls. Three of `0x309DB425`'s six trace tags are in `0x309AC1AB`, an 832-instruction function, and the other three are gone: **[Inferred]** it was folded into that function.
  * **Six couldn't be paired:** `0x309DB60C`, `0x309DB8AC`, `0x309DB6D9`, `0x309C2FE8`, `0x309DB228` and `0x309DB093`. They are called only from outside the rules code (`0x303D0F90`–`0x303D110C`, `0x3030CE84`, `0x302F80D3`) or by each other, and none of their trace tags is in the update.

  Code outside that range apart from the functions cited in this appendix wasn't compared.

Outlook 2010 reads and writes the same layout as Outlook 2007; stamp `0x140000` adds no fields. [§9.1](#91-format)–[§9.6](#96-rules-and-alerts-dialogs) describe the differences, and [§9.7](#97-unchanged-from-outlook-2007) what was checked and found unchanged.

### 9.1 Format

* **Version table** (`0x302219C4`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`. An unknown stamp now gets index 8 (`0x3015D6D2`), whose entry is `0` ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0x302E66CD`, save `0x3015E14E`, copy `0x30A04CD2`). Same fields and handling as Outlook 2007.
  * A first u32 with a top-four bit set is G0, read as 970102; a stamp above `0x140000` is read as `0x140000`.
  * New profiles (constructor `0x3015BB87`) get stamp `0x140000` and WriterVersion `0x00140000`: the constructor sets the index from stamp `0` (`0x3015BBF3`, called with `0` at `0x3015BBC9`), which gives index 0. The loader raises it to 6 when the rules are next read (`0x302E6770`).
  * Unknown2, Unknown3 and the footer's Unknown are used only by the loader, saver, copy routine and new profiles ([Rules §4.2](Rules.md#42-unknown13)); ExtraData only by the loader and saver.
* **Rule** (`0x3015E5D4`, rule vtable `0x302219F8`, object size `0x84`). Same fields in the same order: VersionStamp `+0x60`, Name, Enabled (state bit `0x8` at `+0x64`), RunError (state bit `0x10`, new), ServerRule `+0x74`, Flags `+0x70` (from 970812), ServerRuleId `+0x68` and DataSize (from 1000000).
  * Because RunError is now a bit, Outlook 2010 writes it back as `0` or `1` ([Rules §5.1](Rules.md#51-ruleheader)).
  * Rules above `0x140000` are kept unparsed (`0x303D2631`), the Download Options rule (Flags `0x40`) has no element list only at exactly 1100000, and errors in rules with Flags `0x1`/`0x2` are tolerated (`0x303D274B`).
  * New rules start at 1000000 (`0x3015D5F7`).
* **Element list** (`0x3015EA55`) and **element** (`0x3015ED0A`). Same tags and identifiers; `0x00EA` (older form of junk senders) is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), and an unknown identifier fails the load with error `0x00380069`. New: no element is dropped for its rule-set mask, because the mask is gone ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). At 970812 at most one parameter is written (`0x3015EE4E`).
* **Version needed** (`0x30A2C032`). As in Outlook 2007, plus `0x140000` for `0x0153` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).
* **Saving** (`0x3015DFE7`). Deletes the old junk-mail rules as before (`0x3015E020`), and now also every rule whose name starts with `#NET`, such as `#NET FOLDERS#` (`0x3015E09E`, a 4-character compare; [Rules §5.2](Rules.md#52-rule-flags), [§2.6](#26-rule-flags-and-outlooks-own-rules)).
* **Export** (`0x30A08049`). Four file types as before, with the first capped at `0x140000` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).
  * When the rule list has been changed in the dialog (bit `0x1` at `+0x15F0` of the dialog object, set when a rule is edited or changes state, `0x30A07E8A` and `0x30A09B53`, and cleared when the list is reloaded, `0x30A0A078`), Outlook first checks that every element with a parameter has a complete description (rule method `+0x2C`, `0x30A04136`, which skips kinds `0x21` and `0x2A`), and otherwise stops with message `0x380030`.
  * Outlook 2007 has the same check: its Export Rules (`0x304E87D0`) tests bit `0x1` at `+0x15B4` (`0x304E882C`), asks every rule through rule method `+0x2C` (`0x304E884A`) and otherwise stops with message `0x380030` (`0x30285E12`); the bit is cleared at `0x306589AA`.
* **Upgrades** to `0x140000` ([Rules §9.1](Rules.md#91-version-words)).
* **Migrating older rules** (removed). When a store has no rules message, Outlook 2010 no longer looks for a `<profile name>.RWZ` file. It starts with an empty rule list (`0x3015BC2B`, [§7.7](#77-the-rules-message-and-cached-exchange-mode)).

### 9.2 Definitions and parameters

* **Definition tables** (48-byte records from `0x3015A398`, built by `0x3015A303` through `0x3015B718`): item type (1), conditions (37), actions (35), exceptions (30), event (1). Compared with Outlook 2007:
  * **New:** action `0x0153`, "apply retention policy: %s" (kind `0x2B`, string `0xD00`).
  * **Removed:** `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification").
  * **Event masks:** bit `0x2` is cleared in every record (`7` → `5`, `3` → `1`) ([EventParameter](Parameters/EventParameter.md)).
  * **Rule-set mask** (record `+0x2C`): `0` in every record, and no longer copied into the definition objects (class vtable `0x30224374`, object size `0x34`) ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
  * **The `+0x24` flag** changes for 41 elements: for example it becomes `0` for `0x00C9` ("sent only to me"), `0x00CA` ("where my name is not in the To box"), `0x012F` ("reply using *a specific template*"), `0x0131`–`0x0133` and most client-only actions, and `1` for `0x00E3` ("where my name is in the To or Cc box"), `0x013F` ("perform *a custom action*"), `0x0142` ("stop processing more rules"), `0x020A` ("except if it has an attachment") and `0x020F` ("except where my name is in the To or Cc box"). As before, the definition objects don't copy it, so it still has no effect.
  * **UI text:** `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), `0x00EC` ("containing adult content or from *Adult Content Senders*") and `0x0143` ("do not search message for commercial or adult content") now point to "(none)" (`0x797E`).
  * Group, order, string ID, client-only flag and Outlook 2002's field are unchanged.
* **Definition methods** (vtable `0x30224374`): slot `+0x2C` (`0x30A2C1D7`) says whether an element is available, which matters only for `0x0153` (retention policies must be available); slots `+0x8` and `+0xC` still pick out InfoPath (`0x00F4`, `0x0218`) and "any RSS feed" (`0x00F7`, `0x021B`).
* **Parameter factory** (`0x3015DB20`, jump table `0x30255FD7`, kinds 1–`0x2B`). Kinds 1–`0x23` are unchanged.
  * Outlook 2007's kind `0x24` (`0x014D`'s) is gone, and its kinds `0x25`–`0x2B` move down by one: `0x24` coloured flag, `0x25` Alert E-mail, `0x26` importance action, `0x27` follow-up flag, `0x28` InfoPath form type, `0x29` RSS title words and `0x2A` any RSS feed.
  * The new `0x2B` is the retention policy ([RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md)).
  * Kinds `0x18`–`0x1B` (the junk-mail sender lists) now create the plain String class after a debug assertion ([SendersListParameter](Parameters/SendersListParameter.md)).
  * The kind isn't written to the file, so the renumbering doesn't change the format.
* **Folder parameter** (kind 4): the object grows from `0x28` to `0x30` bytes, but the serializer (`0x309ECB43`) writes the same fields ([FolderParameter](Parameters/FolderParameter.md)).
* **Document properties** ([FormParameter](Parameters/FormParameter.md)): four constructors set Unknown1 to `1`; only the serializer and copy routine use it.
* **Parameter Reserved field:** base class vtable `0x30220B5C`, still no getter or setter ([Rules §8](Rules.md#8-parameters)).

### 9.3 Exchange server rules

* **Actions** (switch `0x30A221E7`): `0x012C` ("move it to the *specified* folder"), `0x012D` ("delete it"), `0x012E` ("forward it to *people or public group*"), `0x0134` (as move), `0x0135` (as forward), `0x0139` ("move a copy to the *specified* folder"), `0x0142` ("stop processing more rules"), `0x0144` ("redirect it to *people or public group*"), `0x0146` ("have server reply using *a specific message*"), `0x0147` ("forward it to *people or public group* as an attachment"), `0x0152` (as in Outlook 2007, [§8.4](#84-exchange-server-rules)) and, new, `0x0153` ("apply retention policy: *retention policy*"): two `OP_TAG` actions setting `PR_POLICY_TAG` to the policy GUID and `PR_RETENTION_PERIOD` to the period (`0x30A1F746`).
* **Reading server rules back** (`0x309F67C9` onwards). An `OP_TAG` on `PR_SENSITIVITY` still becomes `0x0138` ("mark it as *sensitivity*") and the Keywords tag `0x0152` (rule raised to 1200000), and an `OP_TAG` on `PR_POLICY_TAG` now becomes `0x0153` ("apply retention policy: *retention policy*"), with the rule raised to `0x140000`.
* **ServerRule** is set by the same six callers as before ([Rules §5.1](Rules.md#51-ruleheader)); the skip path is for stamps above `0x140000`.
* **Deferred action messages** are matched to their rule by ServerRuleId, for rules from 1000000 to `0x140000` (`0x309E8720`).
* `PR_RULE_PROVIDER` is still `RuleOrganizer` (`0x3023841C`). The server code also compares `PR_RULE_NAME` with `#NET FOLDERS#` (`0x30A22F65`). When Outlook 2010 reads the server's rules (`0x3016B7AF`), it removes every server rule whose `PR_RULE_NAME` starts with `#NET` (`0x303D2C29`, compared through `MSO.DLL` ordinal 5098), with a `ROW_REMOVE` on its `PR_RULE_ID` (`0x30A0523E`). The same pass resets the ServerRuleId counter and finds the newest provider-data timestamp ([Rules §5.1](Rules.md#51-ruleheader), [Rules §6](Rules.md#6-rulesfooter)).
* **Hidden rules note.** On an Exchange server of version 14 or later, the rules window asks the server's "ExchangeMailboxRules14" interface whether the mailbox has rules Outlook can't show (`0x30A069CC`). If so, it shows "There are rules created with a different version of Outlook or Outlook Web Access that are not shown" (dialog 2300, control `0x3F3`). **[Inferred]** These are rules created by Outlook Web Access or Exchange 2010 that the RWZ format can't express.

### 9.4 Running client rules

* **The run** (`0x30161E24`) copies the context's mode into the message (`+0x168`) and goes through the rules in order, checking the abort and stop flags, the server-capable test with the move-or-copy check (`0x30A041CF`, `0x30A03E7A`; [§7.4](#74-running-client-rules)) and Enabled (rule method `+0x10`), then tests the conditions (`0x3016217E`) and runs the actions (`0x309E322C`). The event test (`0x30162959`) and the move/copy mode test (`0x309FD69B`) are as in Outlook 2003 ([§7.4](#74-running-client-rules)).
* **Condition switch** (`0x30162789`, table for `0x0064`–`0x00F4` at `0x30162A73`; later IDs and the exceptions are handled by comparisons and smaller tables after it, such as `0x302550DF` and `0x302551D3`). The same elements as Outlook 2007. `0x00E7` (Net Folders) and `0x00E9`–`0x00EC` share a case that raises a debug assertion and doesn't match (`0x30254FDC`).
* **Deferred actions** (`0x309E337E`). As Outlook 2007, including the RSS conditions ([§8.5](#85-running-client-rules)). The mode passed is `0` or `4`.
* **Action switch** (`0x309E2B8A`, `0x012C`–`0x0153`). Changes from Outlook 2007:
  * `0x0153` (`0x309E30B5`) sets the retention properties ([RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md)).
  * `0x0141` (Net Folders) no longer stops processing; it shares `0x0143` ("do not search message for commercial or adult content")'s case, which only raises a debug assertion (`0x309E2D1D`).
  * `0x014D` goes to the default case (no handler), with `0x0134`, `0x0135`, `0x013D`, `0x0140` (hidden, no text) and `0x014E` (`0x309E30C4`). None of them does anything or gives an error ([§9.9](#99-evidence-for-each-element)).
  * `0x013F` (custom action) still runs (`0x309E309B`).
  * `0x0142` sets the stop flag (`+0x10`, `0x309E2D44`), and "delete it" also marks the message as deleted (`+0x18`) and stops.
* **Run errors** (`0x309E322E`). After each action Outlook sets RunError through rule method `+0x50` and, on failure, turns the rule off (`+0xC`) and adds it to "Rules in Error", posting that to the main thread when needed.
* **Scripts** run Name, as in Outlook 2003 and 2007 ([ScriptParameter](Parameters/ScriptParameter.md)).

### 9.5 Import

* `HrImportRules` (exported, `0x309E5E40`) now gets an `ImportRules` function from `IMPMAIL.DLL` itself (`0x309E5D9A`): it loads the DLL through Office's component ID `0x170018`, which is `IMPMAIL.DLL` (the same ID is used next to the message "Failed loading impmail.dll!", `0x30383E0C`), and calls `GetProcAddress` for `ImportRules`, failing with `CO_E_ERRORINDLL` (`0x800401F9`) if it is missing.
* Outlook 2010's `IMPMAIL.DLL` (14.0.4760.1000) no longer exports `ImportRules` and no longer contains the Outlook Express rules-manager CLSID (`{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`); it still has the identity manager's CLSID and still names `outlook.exe` and `HrImportRules`.
  * So the RTM build can't import Outlook Express or Windows Mail rules, even though the Import and Export Wizard still offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail" and the resources keep the rule-naming string "Outlook Express or Windows Mail rule #".
  * The dialog "Importing Inbox Rules" (2325) and the message "%1 rules imported. Go to Tools | Rules and Alerts…" are gone.
* `HrImportRules` still passes `ImportRules` a table of 16 callbacks (built at `0x309E5D21`), and they map the import codes exactly as in Outlook 2002 ([§6.6](#66-outlook-express-rule-import)): conditions 0–9 at `0x309E57F4` and actions 1, 2, 3, 7, 9, 10 and 100 at `0x309E592E`. Around the call it loads the rules (`0x3015A022`) and saves them afterwards (`0x3015DDBD`). The table is built only after `ImportRules` has been found (`0x309E5E04`), so with `ImportRules` missing from `IMPMAIL.DLL` this mapping code is never reached.

### 9.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2007's:

* **Main window (2300):** the RSS checkbox becomes "Enable rules on all messages downloaded from RSS Feeds", and the window gains the hidden-rules note ([§9.3](#93-exchange-server-rules)).
* **Options (2322):** "We recommend that you upgrade your rules for better performance, unless you also use Outlook 2002 or earlier".
* **Run Rules Now (2330):** adds Select All and Unselect All.
* **New Item Alerts (2321)** becomes "New Mail Alerts".
* **Retention policies:** new dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361), used outside the Rules Wizard; the rule's parameter text is "retention policy".
* **Wording:** "people or distribution list" becomes "people or public group", the Out of Office condition becomes "which is an automatic reply", and "on this machine only" becomes "on this computer only". The blank-rule templates become "Apply rule on messages I receive" and "Apply rule on messages I send", and the template "Delete a conversation" is gone.
* **Removed:** the junk-mail texts ("from senders on my %s", "suspected to be junk e-mail or from %s", "containing adult content or from %s", "Do not search message for commercial or adult content" and the three list names), and the string table entry "Rules Wizard" (`0xE000`). The dialogs are still titled "Rules Wizard", and "Select Custom Action" (2309) is still there.
* **Export file types:** still in `OUTLLIBR.DLL`, as string `0x18006B` ([§9.9](#99-evidence-for-each-element)).

### 9.7 Unchanged from Outlook 2007

These were checked and are the same as in Outlook 2007:

* **Header fields and footer** ([Rules §4](Rules.md#4-rulesheader), [Rules §6](Rules.md#6-rulesfooter)), including the 260-character limit on TemplateDirectory (`0x303AAE4C`) and the "none" timestamp `0x5AE980E0`.
* **The Clear categories rule** (`0x3015D25F`, [§8.2](#82-the-clear-categories-on-mail-rule)).
* **Name split at the first tab** (`0x3015E65F`) and **import mode clearing ServerRuleId** (`0x303D2628`).
* **Version-dependent fields** ([Rules §3.4](Rules.md#34-version-dependent-fields)): footer, document properties, folder SecondaryStore and rule Flags.
* **The "upgrade" prompt for rules below 1000000** ([Rules §9.1](Rules.md#91-version-words)).
* **Out of Office condition** `0x00DC` ("which is an automatic reply") on the client and the server.
* **Condition tests:** words in the subject and body ([WordParameter](Parameters/WordParameter.md)), document properties, including the load-time name lookup ([FormParameter](Parameters/FormParameter.md)), this computer ([ProfileStampParameter](Parameters/ProfileStampParameter.md)) and Alert E-mail ([AlertParameter](Parameters/AlertParameter.md)). Outlook 2010 now calls `wcsstr` and `wcsrchr` directly for the alert test.
* **Follow-up action** ([FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md)).
* **The timestamp comparison** with the server's rules ([Rules §6](Rules.md#6-rulesfooter)).
* **The move-or-copy check** for server-capable rules ([§7.4](#74-running-client-rules)).
* **Import code mapping** ([§9.5](#95-import)).

### 9.8 Running its load and save functions

Outlook 2010's own functions that load and save rules were called without starting Outlook, as Outlook 2007's were ([§8.9](#89-running-its-load-and-save-functions)). `OUTLOOK.EXE` was loaded with the libraries it uses, and the run-time library's set-up and the program's static constructors were run (`0x30002BB5`, `0x30002DAE`). A collection of rules was then created (`0x3015BB84`), loaded (`0x302E66CD`) and saved (`0x3015E14E`) on streams in memory. This shows what the two functions do with a file, and not what Outlook asks or shows around them.

The files were this library's 4,195 samples. Files stamped 0, or 1000000 and above, were loaded as Outlook's own copy (mode 0) and the others as an import (mode 2). Each was saved at its own version and exported (mode 4) at `0x140000`, 1000000, 980413 and 970812. 4,150 files loaded, and all 20,750 saves of them reported success.

**Loading.** The files that load and those that don't are the same as for Outlook 2007:

* The two Outlook 97 files stamped 970101 and the unsigned (G0) files with a long or empty first rule name fail ([Outlook bugs §44](OutlookBugs.md#44-outlook-2002-to-2010-cant-load-some-outlook-97-files)). First names of 0, 256, 269, 271, 4096, 4097, 4111 and 4352 characters failed. Names of 1, 100, 254, 255, 272, 4095, 4112 and 4351 loaded.
* `NoSignatureFromOutlook2003.rwz`, stamped 0, fails as Outlook's own copy and loads as an import.
* `Outlook2002_Junk_2002.rwz`, whose rule keeps version 970812 in a file stamped 1000000, fails as Outlook's own copy and loads as an import. Outlook 2002, 2003 and 2007 do the same.
* 7 of the 8 samples in `Bugs/` fail, as do two Outlook 97 files cut short by a full disk and 30 of the 34 damaged Outlook 98 files.

**Unknown elements.** With one condition's identifier changed in a file of version 1000000, the same ten identifiers as in Outlook 2007 made loading fail right after the identifier: `0x00D1`, `0x00D4`, `0x00D5`, `0x00D6`, `0x00D8`, `0x00D9`, `0x00DA`, `0x00DB`, `0x00DD` and `0x00F2`.

**Empty slots.** In a file of version 1000000 with two elements, a null tag (`0x0000`) was put between them and the number of elements raised to 3. Outlook 2002, 2003, 2007 and 2010 all stopped at the same byte with the error they give for an unknown identifier ([Outlook bugs §4](OutlookBugs.md#4-outlook-20022024-write-an-empty-slot-they-cant-read-back)).

**Address lists.** The bytes that MAPI's property structure leaves unused are cleared: AlignPad, the upper half of a 4-byte value, and the last 4 bytes of a string's entry. Outlook 2007 and earlier versions keep them as they were in the file. After reading a list, Outlook 2010 hands it to its parameter object (`0x309E0D97`), which copies it with `HrConvertADRLIST` of `OLMAPI32.DLL` (`0x30BA6B1E`), and the copy has zeros there. Every list the parameter takes goes through the same function (15 callers), including one chosen in a dialog.

**Saving at the same version.** Of Outlook 2007's own samples, all came back byte for byte except those with an address list, which differ in the cleared bytes, and those with document properties, which differ in the named property IDs. The samples at `0x140000`, which Outlook 2010 or a later version wrote, came back byte for byte, including one with an address list. The other differences are those of Outlook 2007.

**Exporting to older formats.**

* Outlook 2010 read back every export at 970812, 980413, 1000000 and `0x140000`.
* Rules imported from Outlook 97 files, and rules with the elements Outlook 2000 added, are exported correctly ([Outlook bugs §42](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them), [§43](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)).
* 565 samples were also exported by Outlook 2007 at 970812, 980413, 1000000 and 1200000, and 1,872 of the 2,260 pairs of files were the same. The others differ only in the cleared bytes, the property IDs, WriterVersion for files that have none, and rules newer than Outlook 2007.

**Files stamped 0.** They are imported as by Outlook 2007. 28 samples with document properties were exported at version 0, and none could be imported again (`0x800300FD`). Each of the 188 other samples exported at version 0 could ([Outlook bugs §45](OutlookBugs.md#45-outlook-2007-and-2010-cant-import-a-version-0-file-with-document-properties)).

### 9.9 Evidence for each element

Where the code for the Outlook 2010 rows is, for the pages whose rows link here. Texts and other strings are given by their number in `OUTLLIBR.DLL`, and addresses are in `OUTLOOK.EXE` unless another file is named. `OUTLLIBR.DLL` keeps most of its strings in an encoded resource (type 234) and not in string tables.

* **[`0x0064`](Elements/0x0064.md).**
  * Running: Condition function `0x30162789` (byte table `0x302553F6`, jump table `0x3025536E`). Case for `0x64`: `0x30162A8F`, always a match.
  * Server: The condition switch handles ids from `0xC8` (`0x30A21990`), so `0x64` writes nothing; the exist restriction is made at `0x30A2262F`–`0x30A22637` by `0x30A1F425` with argument 1.
* **[`0x00C8`](Elements/0x00C8.md).**
  * Running: `0x309FD0D3`. Recipient method `0x309FCDA9`: table read `0x309FA6DD`, own addresses `0x309F9300`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30A219C9`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3C6C` (true `0x309F3CF3`, false `0x309F3D55`).
  * Wizard: Record `0x3015A4B8`, masks `0x10001`, client-only 0, text 3200; exception record `0x3015B208`, text 3500; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00C9`](Elements/0x00C9.md).**
  * Running: `0x309FD0EE`. Recipient method `0x309FCDA9`: table read `0x309FA6DD`, own addresses `0x309F9300`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30A219F1`, `0x30A214FF` (";" `0x30237704` at `0x30A21586`, `RES_NOT` at `0x30A215C1`, empty string `0x3023770C`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back `0x309F5A7C`–`0x309F5AA2`, `0x309F3575`.
  * Wizard: Record `0x3015A488`, masks `0x10001`, client-only 0, text 3201; exception record `0x3015B1D8`, text 3501; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00CA`](Elements/0x00CA.md).**
  * Running: `0x309FD10C`; an unread table gives no match here too. Recipient method `0x309FCDA9`: table read `0x309FA6DD`, own addresses `0x309F9300`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30A21A57`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3D55`.
  * Wizard: Record `0x3015A5D8`, masks `0x10001`, client-only 0, text 3202; exception record `0x3015B328`, text 3502; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00CB`](Elements/0x00CB.md).**
  * Running: `0x309F97EB`, then `0x309F9507`: key `0x309F8F3F`, type and address `0x309F8F7F`, name `0x309F8FD7`. An entry that has only an entry ID gets its key from the address book at `0x3079469A`.
  * Server: Case `0x30A21A7F` → `0x30A20530` → `0x30A1FFA4` (`RES_OR` `0x30A20019`), each address `0x30A1FBCB`: `OpenEntry` `0x30A1FD2A`, provider test `0x30A1FDB7`, relation 100 at `0x30A1FDF2`, comment `0x30A1F977`, name test `0x30A1FB70` (flags `0x50001`). `0xD6` and `0xD8` use the same case, as does the exception `0x1F7`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F43A2` (content test) and `0x309F44E5` (equality).
  * Wizard: Record `0x3015A3C8`, masks `0x10001`, client-only 0, text 3203; exception record `0x3015B148`, text 3503; templates `0x30A29EC5`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00CC`](Elements/0x00CC.md).**
  * Running: `0x309FAFE6` (To) and `0x309FB017` (Cc), then `0x309FA98D` and `0x309FA780` (`CCMAIL` test there); names `0x309FA906`.
  * Server: Case `0x30A21BEF` → `0x30A20576`, then as `0x00CB`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F4670`; the content test in `0x309F5A20` (`0x309F5D84` onwards) and `0x309F4B0C` (`0x309F56A5`).
  * Wizard: Record `0x3015A608`, masks `0x50001`, client-only 0, text 3204; exception record `0x3015B358`, text 3504; templates `0x30A29EC5`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00CD`](Elements/0x00CD.md).**
  * Server: Case `0x30A21AA2` → `0x30A212BF`, flags `0x10001`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3FE8`.
* **[`0x00CE`](Elements/0x00CE.md).**
  * Running: `0x309F980B` with argument 1 (body); the search is `MSO.DLL` ordinal 9139 (`0x390F1B95`) with argument 1 (ignore case).
  * Server: Case `0x30A21B0B` → `0x30A212BF`, flags `0x10001`; `0xD9` uses the same case. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F46FF`.
  * Wizard: Record `0x3015A638`, masks `0x50001`, client-only 0, text 3206; exception record `0x3015B388`, text 3506; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00CF`](Elements/0x00CF.md).**
  * Running: `0x309F980B`, called twice: argument `0x18` (`PR_SUBJECT`), then 1 (body).
  * Server: Case `0x30A21B35` → `0x30A213DE`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F4B0C`: counts per property `0x309F4FAD`–`0x309F4FFB`, the equal counts `0x309F52C4`–`0x309F52D0`, question `0x38004D` at `0x309F52D6` (7 = No, `0x309F52EE`), the element made at `0x309F530D`–`0x309F5343` (`add eax, 0xCF`), one word taken from every second test (`0x309F5378`–`0x309F53D6`). Outlook 2007's `0x304E30BF` has the same code (`0x303AC837`–`0x303ACA02`), so the page's Outlook 2007 row, which says "never makes this condition", is wrong.
  * Wizard: Record `0x3015A668`, masks `0x50001`, client-only 0, text 3207; exception record `0x3015B3B8`, text 3507; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00D0`](Elements/0x00D0.md).**
  * Running: `0x309FB355`; "Any" is string `0x28A0`; comparison `0x307CD95D`. List index `0x20` is `0x8530` in PSETID_Common.
  * Server: Case `0x30A21C0E` → `0x30A21638` ("Any" `0x28A0` at `0x30A216A4`; the pair at `0x30A216EE`–`0x30A21764`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3842` and `0x309F48CC`–`0x309F48FA`.
  * Wizard: Record `0x3015A548`, masks `0x10001`, client-only 0, text 3208; exception record `0x3015B298`, text 3508; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00D2`](Elements/0x00D2.md).**
  * Running: `0x309F9914`; the default is set when the message is read, at `0x30161470`–`0x30161486` (`1` for list index 9, `0` for the others).
  * Server: Case `0x30A21B55`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3BA5`.
  * Wizard: Record `0x3015A4E8`, masks `0x50001`, client-only 0, text 3209; exception record `0x3015B238`, text 3509; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00D3`](Elements/0x00D3.md).**
  * Running: `0x309F9939`; the default is set when the message is read, at `0x30161470`–`0x30161486` (list index `0x16`).
  * Server: Case `0x30A21B86`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F38CB`.
  * Wizard: Record `0x3015A518`, masks `0x50001`, client-only 0, text 3210; exception record `0x3015B268`, text 3510; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00D4`](Elements/0x00D4.md).**
  * Running: The byte table `0x302553F6` sends the id to entry 33 of the jump table `0x3025536E`, the default (no match). Definition tables `0x3015A398`; load failure at `0x303D2D76` in the element reader `0x3015ED0A` (string `0x380069`).
  * Server: Byte table `0x30A21D68` gives the default (24) for `0xD4` and `0xD5`. Load failure `0x303D2D76`.
* **[`0x00D5`](Elements/0x00D5.md).**
  * Running: The byte table `0x302553F6` sends the id to entry 33 of the jump table `0x3025536E`, the default (no match). Definition tables `0x3015A398`; load failure at `0x303D2D76` in the element reader `0x3015ED0A` (string `0x380069`).
  * Server: Byte table `0x30A21D68` gives the default (24) for `0xD4` and `0xD5`. Load failure `0x303D2D76`.
* **[`0x00D7`](Elements/0x00D7.md).**
  * Running: `0x309FD163` with argument 0: split at `0x309FD235`, comparison `0x3010B437`. A piece that matched goes on to the next one (`0x309FD2C1` to `0x309FD304`). A piece that matched no category leaves the loop at `0x309FD2C9`–`0x309FD31E` and returns 1, no match. Outlook 2007's code (`0x30329FE8`) does the same: `0x3032A125`–`0x3032A128` goes to the exit `0x3032A1F2` after a piece without a match. So the page's Outlook 2007 row, which says "any of the pieces", is wrong.
  * Wizard: Record `0x3015A728`, masks `0x50001`, client-only 1, text 3214; exception record `0x3015B478`, text 3514; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00DA`](Elements/0x00DA.md).**
  * Running: Case in the jump table `0x3025536E`, `0x309FB017` only. The element reader `0x3015ED0A` fails on an id it doesn't find, with string `0x380069` (`0x303D2D76`). Definition tables `0x3015A398`.
  * Server: Byte table `0x30A21D68` gives the default (24) for `0xDA` and `0xDB`. Load failure `0x303D2D76`.
* **[`0x00DB`](Elements/0x00DB.md).**
  * Running: Shares the case of `0xCC` in the jump table `0x3025536E` (`0x309FAFE6`, `0x309FB017`). The element reader `0x3015ED0A` fails on an id it doesn't find, with string `0x380069` (`0x303D2D76`).
  * Server: Byte table `0x30A21D68` gives the default (24) for `0xDA` and `0xDB`. Load failure `0x303D2D76`.
* **[`0x00DE`](Elements/0x00DE.md).**
  * Running: `0x309F995E`; header-only test `0x300FF643`; the property is list index `0x2F`, resolved in `0x30160946`.
  * Server: Case `0x30A21C2D` → `0x30A1F5BC` (`BMR_NEZ`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back `0x309F35BB` (`0xDE` at `0x309F3627`, `0x20A` at `0x309F366C`; any other flag asks for `0xDD`, `0x309F36C1`).
  * Wizard: Record `0x3015A7B8`, masks `0x50001`, client-only 0, text 3219; exception record `0x3015B508`, text 3519; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E0`](Elements/0x00E0.md).**
  * Running: `0x309F99D8`; the property is list index `0x2E`, resolved in `0x30160946`.
  * Server: Case `0x30A21BB7` → `0x30A205F4` (relations 2, `RELOP_GT`, and 0, `RELOP_LT`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F40AD`.
  * Wizard: Record `0x3015A7E8`, masks `0x50001`, client-only 0, text 3221; exception record `0x3015B538`, text 3521; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E1`](Elements/0x00E1.md).**
  * Running: `0x309FB87B`; conversion `0x3000F50C` and `0x3000F527`, which adds half a minute (`0x3000F554`–`0x3000F55E`), divides by a minute (`0x23C34600`) and calls no time-zone function. The server form converts the same value from local time (below).
  * Server: Case `0x30A21BD3` → `0x30A206C4`; `0x30A2049A` converts with `LocalFileTimeToFileTime` (`0x30A204C1`); relations 2 and 0. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F420E`.
  * Wizard: Record `0x3015A818`, masks `0x10001`, client-only 0, text 3222; exception record `0x3015B568`, text 3522; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E2`](Elements/0x00E2.md).**
  * Running: `0x309FD127`. Recipient method `0x309FCDA9`: table read `0x309FA6DD`, own addresses `0x309F9300`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30A21A10` → `0x30A1F508`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3F26`; first in a `RES_AND` `0x309F5AD3` → `0x309F3598`.
  * Wizard: Record `0x3015A578`, masks `0x10001`, client-only 0, text 3223; exception record `0x3015B2C8`, text 3523; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E3`](Elements/0x00E3.md).**
  * Running: `0x309FD145`. Recipient method `0x309FCDA9`: table read `0x309FA6DD`, own addresses `0x309F9300`; bits 1 = a To row, 2 = a Cc row, 4 = one of these in a table of exactly one row.
  * Server: Case `0x30A21A2F`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3EBB`; the `RES_OR` `0x309F4CBC`–`0x309F4F0B`.
  * Wizard: Record `0x3015A5A8`, masks `0x10001`, client-only 0, text 3224; exception record `0x3015B2F8`, text 3524; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E4`](Elements/0x00E4.md).**
  * Running: `0x309FB929`; comparison `0x30035285`.
  * Server: Case `0x30A219A9` → `0x30A211CB`, flags `0x50002`; the `RES_OR` is written for one form too. The RSS conditions' test is `0x30A1F425` with argument 0 (`0x30A21CD4`; equality at `0x30A1F477` with the empty string `0x302376B6`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F39DC`; the empty string `0x309F3991`–`0x309F39BB` → `0x309F2F6D` (`0xF7` or `0x21B`, stamp `0x124F80` at `0x309F3005`).
  * Wizard: Record `0x3015A848`, masks `0x50001`, client-only 0, text 3225; exception record `0x3015B598`, text 3525; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E5`](Elements/0x00E5.md).**
  * Running: `0x309FB9EA` (`CharUpperA`).
  * Wizard: Record `0x3015A6C8`, masks `0x50001`, client-only 1, text 3226; exception record `0x3015B418`, text 3526; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E6`](Elements/0x00E6.md).**
  * Running: `0x309F9A62` (`CharUpperA`).
  * Server: Case `0x30A21C72` → `0x30A20355`, flags 1 (`FL_SUBSTRING`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F43B3`.
  * Wizard: Record `0x3015A6F8`, masks `0x10001`, client-only 0, text 3227; exception record `0x3015B448`, text 3527; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00E7`](Elements/0x00E7.md).**
  * Server: Byte table `0x30A21D68` gives the default (24) for `0xE7`; Outlook 2007 had the case `0x30665FD7`. Rules deleted on save `0x3015E09E`, on the server `0x303D2C29` (Decompilation §9.1 and §9.3).
  * Wizard: Record `0x3015A968`, masks `0x0`, client-only 0, text 31102; the rule's mask test, rule method `+0x4C` (`0x30A03CC6`), called on each page (`0x309DCB25`, `0x309E50C0`, `0x309EB9ED`).
* **[`0x00E8`](Elements/0x00E8.md).**
  * Running: `0x309FCCFA` (`wcsstr`).
  * Server: Case `0x30A21C92` → `0x30A212BF`, flags `0x10001`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back in `0x309F3756`, `0x309F3DB7`–`0x309F3E37`.
  * Wizard: Record `0x3015A698`, masks `0x10001`, client-only 0, text 3228; exception record `0x3015B3E8`, text 3528; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00EE`](Elements/0x00EE.md).**
  * Wizard: Record `0x3015A428`, masks `0x50001`, client-only 1, text 60107; exception record `0x3015B1A8`, text 60108; `0x30A061B6` tests the id with `0x30A05AC9` (table `0x30A05AEC`: `0x136`, `0x149`, `0x14B`, `0xEE`, `0x214`, `0xF0`, `0x215`), and `0x30A0FA90` → `0x309E4E27` adds `0xEF`; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x38004F`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00EF`](Elements/0x00EF.md).**
  * Server: Record `0x3015AA88` is client-only, so element method `+0x28` (definition method `0x30A2C250`) fails at `0x30A2217F`: the element is skipped and the rule marked as needing the client. Deferred run `0x309E3377`: a condition that isn't server-capable sets the retest flag at `0x309E3441`, except `0xEF` (`0x309E3439`).
* **[`0x00F0`](Elements/0x00F0.md).**
  * Wizard: Record `0x3015A998`, masks `0x10001`, client-only 1, text 60110; exception record `0x3015B5F8`, text 60111; `0x30A061B6` tests the id with `0x30A05AC9` (table `0x30A05AEC`: `0x136`, `0x149`, `0x14B`, `0xEE`, `0x214`, `0xF0`, `0x215`), and `0x30A0FA90` → `0x309E4E27` adds `0xEF`; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x38004F`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00F1`](Elements/0x00F1.md).**
  * Running: `0x309F8E8E`; comparison `0x30035285`.
  * Server: Case `0x30A21ACC` → `0x30A217F2`, flags `0x10002`. Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). None of the read-back routines (`0x309F5A20`, `0x309F4B0C`, `0x309F3756` and the small ones they call) makes `0xF1`.
  * Wizard: Record `0x3015A9C8`, masks `0x50001`, client-only 0, text 60114; exception record `0x3015B628`, text 60115; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x00F3`](Elements/0x00F3.md).**
  * Server: Case `0x30A21AEB` → `0x30A218C2`, flags `0x10001`; the text comes from `0x30A2CDEF` (`wcsrchr` for character 1). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). None of the read-back routines makes `0xF3`.
* **[`0x00F6`](Elements/0x00F6.md).**
  * Server: Case `0x30A21CB5` → `0x30A1F5E1` (`RES_EXIST`; tag from `0x309F2EEE`). Condition switch `0x30A2195F` (byte table `0x30A21D68`, jump table `0x30A21D04`). Read back `0x309F5B98`–`0x309F5BE2` → `0x309F3463`.
  * Wizard: Record `0x3015A758`, masks `0x50001`, client-only 0, text 3215; exception record `0x3015B4A8`, text 3515; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x012C`](Elements/0x012C.md).**
  * Wizard: Record `0x3015AAB8`, masks `0x10001`, client-only 0, text 3300; templates `0x30A29EC5`; `0x30A0A8A9`: for `0x12C` and `0x139` it calls the folder's method `+0xC` (`0x309ECE10`, true when SecondaryStore is 0) at `0x30A0A989`, and adds `0xEF` at `0x30A0AA18` when that is false; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x012D`](Elements/0x012D.md).**
  * Server: `0x30A22286` → `0x30A208CD`: folder `0x30046B95` with 3 (Deleted Items), store `PR_STORE_ENTRYID`, action from `0x30A1F6FA`; the stop is the output set at `0x30A222A5`, which adds `0x10` at `0x30A2267A`. Action switch `0x30A221E7`–`0x30A2230B` in `0x30A21EBC`.
* **[`0x012E`](Elements/0x012E.md).**
  * Running: `0x309FE2FA`: meeting test `0x309F8E8E`, then `0x309FE20C`; shared filter `0x309FB27F` (`Mobile` loop `0x309FB2B0`–`0x309FB2E6`, report classes `0x3025550A`, last 20 characters of subject and address `0x309FB04A`, cache `0x30A1AE9C`). A filtered message gives `0x80040113`, which is treated as success (`0x309FE35D`). The work is done on Outlook's main thread by "::FForwardFg" (`0x309F9D0C`) through `0x309F912E`.
  * Server: `0x30A22243` → `0x30A207AB` with 0 (no flavour); `0x0147` passes 4 and `0x0144` passes 3. Action switch `0x30A221E7`–`0x30A2230B` in `0x30A21EBC`.
  * Wizard: Record `0x3015ABA8`, masks `0x10001`, client-only 0, text 3302; templates `0x30A29EC5`; `0x30A0A8A9`: for `0x12E`, `0x147`, `0x144` and `0x13C` it calls `0x309E123E` at `0x30A0A96F`, which compares each `PR_ADDRTYPE` (`0x3002001F`) with "Mobile" without regard to case, and adds `0xEF` at `0x30A0AA18`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x012F`](Elements/0x012F.md).**
  * Running: `0x309FE4BC`, shared by `0x12F` and `0x146`. Names `0x309FEB0C` (Postmaster, Postman, Postoffice, Mailer, daemon, mmdf, root, uucp, services, owner, request, bounce); once per address `0x309FB048` with argument 1 (last 40 characters of the address); marking `0x309FEA3D`–`0x309FEA88`, list indices `0x31`, `0x32` and `0x33`; `RFNoTrack` descriptor `0x30284A84`; string `0x1A019E`.
  * Server: Record `0x3015AC68`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AC68`, masks `0x10001`, client-only 1, text 3303; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0130`](Elements/0x0130.md).**
  * Running: `0x309FA1EC`, then `0x309F9FD0` with "::FNotifyMeWithFg" (`0x309F9F60`) on Outlook's main thread; `0x30A1AD99` creates the window once (`0x30D37D0C`) and adds the message.
  * Server: Record `0x3015AF08`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x0131`](Elements/0x0131.md).**
  * Running: `0x309FCBBD`: flag text list index `0x20`, `0x85C0` index `0x46`, meeting test at `0x309FCC4D`, indices `0x25`, `0x24`, `0x1E` and `0x1F` at `0x309FCC60`–`0x309FCC7B`; days times 1440 at `0x309FCC8C`; `LocalFileTimeToFileTime` `0x309FCCB4`; indices `0x1D`, `0x22` (`0x8560`) and `0x23` (`0x8502`) at `0x309FCCC4`–`0x309FCCDE`.
* **[`0x0132`](Elements/0x0132.md).**
  * Running: `0x309F91B9`: the state 2 ("remove") is stored in the array at message +4 for list indices `0x25`, `0x1E`, `0x1F`, `0x22`, `0x23`, `0x20` and `0x46` only when the meeting test `0x309F8E8E` fails, and for the others always; `0x0E2B0003` is index `0x39`.
  * Server: Record `0x3015AD28`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AD28`, masks `0x10001`, client-only 1, text 3306; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0133`](Elements/0x0133.md).**
  * Running: `0x309FEB48` calls `0x309FD163` with argument 1: each piece that isn't found is appended (`0x309FD2CF`–`0x309FD2FF`), and the list is stored at `0x309FD3B2`. `0x309FC581`, called at `0x309FD3A4`, tests for a meeting request (`0x309F8E8E`) and runs "::FUpdateCategoriesOnAssociatedItemFg" (`0x309FC400`), which gets the associated item from the open message and changes its categories (`0x30956E75`).
  * Server: Record `0x3015AAE8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AAE8`, masks `0x50001`, client-only 1, text 3307; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0136`](Elements/0x0136.md).**
  * Running: `0x309E2F04`, then `0x309E2A02`: `MSO.DLL` ordinal 8093 first, length check `0x309E2A46`, `_wfopen_s` `0x309E2AD7`, 10,000 ms at `0x309E2A5F`, play `0x30642944` with flags `0x30001`; error string `0x1E0233`.
  * Server: Record `0x3015ADE8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015ADE8`, masks `0x10001`, client-only 1, text 3310; templates `0x30A29EC5`; `0x30A061B6` tests the id with `0x30A05AC9` (table `0x30A05AEC`: `0x136`, `0x149`, `0x14B`, `0xEE`, `0x214`, `0xF0`, `0x215`), and `0x30A0FA90` → `0x309E4E27` adds `0xEF`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0137`](Elements/0x0137.md).**
  * Running: `0x309FA38B` (list index 9).
  * Server: Record `0x3015AD88`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AD88`, masks `0x50001`, client-only 1, text 3311; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0138`](Elements/0x0138.md).**
  * Running: `0x309FA3B5` (list index `0x16`).
  * Wizard: Record `0x3015AF68`, masks `0x40001`, client-only 1, text 3312; the server test `0x30A041CF` refuses event bit 4 (`0x30A041FC`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0139`](Elements/0x0139.md).**
  * Server: `0x30A22225` → `0x30A20A64` (action type 2, `OP_COPY`, at `0x30A20AD0`). Action switch `0x30A221E7`–`0x30A2230B` in `0x30A21EBC`.
  * Wizard: Record `0x3015AB78`, masks `0x50001`, client-only 0, text 3313; `0x30A0A8A9`: for `0x12C` and `0x139` it calls the folder's method `+0xC` (`0x309ECE10`, true when SecondaryStore is 0) at `0x30A0A989`, and adds `0xEF` at `0x30A0AA18` when that is false; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x013A`](Elements/0x013A.md).**
  * Running: `0x309F9253` (list index `0x11`).
  * Server: Record `0x3015AF98`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AF98`, masks `0x40001`, client-only 1, text 3314; the server test `0x30A041CF` refuses event bit 4 (`0x30A041FC`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x013B`](Elements/0x013B.md).**
  * Running: `0x309F925F` (list index `0x10`).
  * Server: Record `0x3015AFC8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AFC8`, masks `0x40001`, client-only 1, text 3315; the server test `0x30A041CF` refuses event bit 4 (`0x30A041FC`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x013C`](Elements/0x013C.md).**
  * Running: `0x309F9F06`: value 2 written into the parameter's own rows at `0x309F9F3C`, then `ModifyRecipients` through `0x30285669` with flag 2 (`MODRECIP_ADD`).
  * Server: Record `0x3015AFF8`, client-only 0. The action switch in `0x30A21EBC` has no case for it: it falls through to the condition switch `0x30A2195F`, whose byte table gives the default (24).
  * Wizard: Record `0x3015AFF8`, masks `0x40001`, client-only 0, text 3316; `0x30A0A8A9`: for `0x12E`, `0x147`, `0x144` and `0x13C` it calls `0x309E123E` at `0x30A0A96F`, which compares each `PR_ADDRTYPE` (`0x3002001F`) with "Mobile" without regard to case, and adds `0xEF` at `0x30A0AA18`; the server test `0x30A041CF` refuses event bit 4 (`0x30A041FC`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x013E`](Elements/0x013E.md).**
  * Running: `0x309FA528`: current time `0x3000F475`, minutes added at `0x309FA54E`, `LocalFileTimeToFileTime` `0x309FA56F`, then list indices 2 and 3 with the same value (`0x309FA57F`, `0x309FA58C`). Outlook 2007's table has `PR_DEFERRED_SEND_NUMBER` and `PR_DEFERRED_SEND_UNITS` there; Outlook 2010's (`0x30D2C9CC`) has `0x3FEF0040`.
  * Server: Record `0x3015B028`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015B028`, masks `0x40001`, client-only 1, text 3318; the server test `0x30A041CF` refuses event bit 4 (`0x30A041FC`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x013F`](Elements/0x013F.md).**
  * Server: Record `0x3015AED8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x0140`](Elements/0x0140.md).**
  * Server: Record `0x3015B058`, client-only 0. The action switch in `0x30A21EBC` has no case for it: it falls through to the condition switch `0x30A2195F`, whose byte table gives the default (24).
  * Wizard: Record `0x3015B058`, masks `0x0`, client-only 0, text 3320; the rule's mask test, rule method `+0x4C` (`0x30A03CC6`), called on each page (`0x309DCB25`, `0x309E50C0`, `0x309EB9ED`).
* **[`0x0141`](Elements/0x0141.md).**
  * Server: Record `0x3015B088`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015B088`, masks `0x0`, client-only 1, text 31102; the rule's mask test, rule method `+0x4C` (`0x30A03CC6`), called on each page (`0x309DCB25`, `0x309E50C0`, `0x309EB9ED`).
* **[`0x0142`](Elements/0x0142.md).**
  * Wizard: Record `0x3015AEA8`, masks `0x50001`, client-only 0, text 3321; templates `0x30A29EC5`; question string `0x38003D` asked at `0x30A09654`–`0x30A096AE`; the test `0x30A03D34` calls each condition's and exception's definition method +0 (`0x30A2C250`, "not client-only"); `0x300793AA` reads bit 1 of `IMAPIOffline::GetCurrentState` (`0x300793D1`; `MAPIOFFLINE_STATE_OFFLINE`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0143`](Elements/0x0143.md).**
  * Server: Record `0x3015B0B8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x0144`](Elements/0x0144.md).**
  * Running: Switch `0x309E2B40`, entry for `0x144`, `0x309E2DE9`; string `0x38001A`. Failure handling from `0x309E322E`.
* **[`0x0145`](Elements/0x0145.md).**
  * Server: Record `0x3015AF38`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x0147`](Elements/0x0147.md).**
  * Running: `0x309FE20C`: filter `0x309FB27F` at `0x309FE248`; "::FForwardAsAttachFg" (`0x309FDF07`) makes an `IPM.Note`, attaches the original (`0x309FE0A8`), prefix string `0xE73E`, sends (`0x309FE1CC`).
  * Wizard: Record `0x3015ABD8`, masks `0x10001`, client-only 0, text 60102; `0x30A0A8A9`: for `0x12E`, `0x147`, `0x144` and `0x13C` it calls `0x309E123E` at `0x30A0A96F`, which compares each `PR_ADDRTYPE` (`0x3002001F`) with "Mobile" without regard to case, and adds `0xEF` at `0x30A0AA18`; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x380050`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0148`](Elements/0x0148.md).**
  * Running: `0x309FC1E4`, then "::FPrintFg" (`0x309FC01C`): property `0xF083` of the item gives its permission object; `0x3012FF27` asks `MSO.DLL` ordinal 9781 whether the right `0x10` is missing, and `0x309FC13D`–`0x309FC13F` then skips the printing and returns success. Print `0x3084E903`. In Office's object model `0x10` is `msoPermissionPrint` (16). Other callers of `0x3012FF27` show "You cannot perform this action. Permission to this message is restricted." (`0x304DBCB5`, string `0x1E02A3`).
  * Server: Record `0x3015ADB8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015ADB8`, masks `0x10001`, client-only 1, text 60104; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x380050`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0149`](Elements/0x0149.md).**
  * Server: Record `0x3015AE18`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x014A`](Elements/0x014A.md).**
  * Running: Switch `0x309E2B40`, entry for `0x14A`, `0x309E2D4C`: setting `0xC1` (record `0x30D27040`, name "Receipt Response" `0x3023B39C`, default 2) read by `0x30015452`, then `0x309FA360` (as `0x014C`), then `0x309FBF0A` (`DeleteMessages` at `0x309FBFA1`). Before the deletion "::FDeletePermFg" (`0x309FBE5F`) opens the item and calls its method `+0xD0`; its purpose wasn't followed, and a failure there is ignored. A partial completion (`0x40680`) counts as access denied.
  * Server: Record `0x3015AB48`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AB48`, masks `0x10001`, client-only 1, text 60106; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x380050`; second question string `0x380052` at `0x30A2C173`; the added action comes from the table `0x30A06324`, which holds only `0x14A` (`0x30A061D5`, `0x30A061EB`); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x014C`](Elements/0x014C.md).**
  * Running: `0x309FA360`: flags `0x9` (`SUPPRESS_RECEIPT`, `MAPI_DEFERRED_ERRORS`), then `0x68` (`CLEAR_RN_PENDING`, `CLEAR_NRN_PENDING`, `MAPI_DEFERRED_ERRORS`).
  * Server: Record `0x3015AE48`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015AE48`, masks `0x10001`, client-only 1, text 60113; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x38004F`; warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x014F`](Elements/0x014F.md).**
  * Running: `0x309FA264`, then `0x3097624B`, which posts request `0x12` to Outlook's main window (`0x3018D633`). Its handler calls `0x30643FAF` (`0x303A86AA`, `0x30645247`). The caller for new mail, `0x3019B645`, first reads setting `0x171` ("NewmailDesktopAlerts", `0x303C8242`–`0x303C824A`) and passes 1 as the second argument at `0x303C828D`; the rule passes 0.
  * Server: Record `0x3015B0E8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015B0E8`, masks `0x10001`, client-only 1, text 3325; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0150`](Elements/0x0150.md).**
  * Running: `0x309FCAA0`: a value outside 0–6 becomes 0 (`0x309E496C`); colour 0 at `0x309FCB06`, icon index `0x34`, status index `0x25`, text indices `0x20` and `0x46` (`0x309FCB82`–`0x309FCBA1`).
  * Server: Record `0x3015ACC8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
* **[`0x0151`](Elements/0x0151.md).**
  * Server: Record `0x3015ACF8`, client-only 1. Element method `+0x28` fails at `0x30A2217F`, so the action is skipped and the rule is marked as needing the client.
  * Wizard: Record `0x3015ACF8`, masks `0x10001`, client-only 1, text 3327; templates `0x30A29EC5`; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0152`](Elements/0x0152.md).**
  * Running: `0x309FEB59`: `0x309FC581` with no new categories, then an empty list stored for list index `0x1A` (`0x309FEB8F`), whose state is set to 2 ("remove") at `0x309FEB9B`. For the associated item see `0x0133`.
  * Wizard: Record `0x3015AD58`, masks `0x50001`, client-only 0, text 3308; version question `0x30A1A891`, version needed `0x30A2C032`, string `0x390031` (the server can run the rule) or `0x390032` (it can't); warning string `0x380066` at `0x30A0FC39`–`0x30A0FC5E`, shown when the server test `0x30A041CF` fails and wizard field `+0x9DC` is 0; `0x309E4749` sets the field when the rules object's state is `0x10` (no Exchange server rules, `0x3015CF2E`).
* **[`0x0190`](Elements/0x0190.md).**
  * Wizard: Templates and blank rules `0x30A29EC5` (blank rules `0x30A2A8B8` with 1, `0x30A2A943` with 4; names `0x4E32` and `0x4E2F`); choice to event `0x309F77CF`–`0x309F77F4`; question string `0x380038` at `0x309F7805`–`0x309F781E`.
* **[AccountParameter](Parameters/AccountParameter.md).**
  * Wizard: Edit `0x30A01094`, dialog 2333; it lists every account of `CLSID_OlkMail` (`0x301A1EC0`) and leaves none out: Outlook 2007's test for `CLSID_OlkHotmailAccount` is gone, and so are its two messages that rules can't filter HTTP accounts (`0x1A01BD`, `0x390028`); properties `0x0002001F` at `0x30A011D5` and `0x00030003` at `0x30A01214`.
* **[AddressBookParameter](Parameters/AddressBookParameter.md).**
  * Wizard: Edit `0x309E28C5`, dialog 2998; list filled at `0x309E2476`, stored at `0x309E17DC`.
* **[AddressParameter](Parameters/AddressParameter.md).**
  * Wizard: Edit `0x309E2558`; box `0x309E2702`–`0x309E2788` (strings `0xE75D`, `0xE75C`); `0x309E1BA1`: public group question string `0x410003` at `0x309E1DE4`–`0x309E1E10`, for the box "From" (`0x309E2783`) and an `EX` address with `PR_DISPLAY_TYPE` `DT_DISTLIST` (1) or `DT_PRIVATE_DISTLIST` (5) (`0x309E1D13`–`0x309E1D22`); contact group question string `0x370075` at `0x309E1EB6`, Yes at `0x309E1F85`, clearing `0x309E0D81`; description `0x309E14E7`. Outlook 2007 has neither the first question nor its text, and asks the second about "a personal distribution list" in dialog 2320, which Outlook 2010 doesn't have.
* **[AlertParameter](Parameters/AlertParameter.md).**
  * Wizard: Dialogs 2302, 2334 and 2335 in `OUTLLIBR.DLL`, the same as Outlook 2007's; `0x00F3` is hidden by the definition's method +4 (`0x30A2C259`, record flag 0), called at `0x309DCB57` and `0x309E50EC`.
* **[ApplicationParameter](Parameters/ApplicationParameter.md).**
  * Wizard: Edit `0x309EBDE6`; filter string `0x1A005A`, title `0x180068`, dialog and storing of the whole path `0x309EBC98`.
* **[CategoryParameter](Parameters/CategoryParameter.md).**
  * Wizard: Edit `0x309E42D3`, prompt string `0x370293`; joined by `0x309568DB` with the separator `0x30237704` (";"), only when the result is 1 (`0x309E436E`); description `0x309E4095`, string `0xE716`.
* **[DeferParameter](Parameters/DeferParameter.md).**
  * Wizard: Edit `0x309EA8ED`, dialog 2310; limits `0x309EA5C1` and `0x30A19F22`, string `0x380068`.
* **[FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md).**
  * Wizard: Edit `0x30A2B9C1`, dialog `0x3069174D` (template 2337); texts `0x1A008A`–`0x1A0093`, or `0x36000D`–`0x360016` in the other branch, filled at `0x3069184C`–`0x30691920`; "For:" table `0x30DD7378` (strings `0x2E0176`–`0x2E017A` and `0x2F00DC`, values 1, 2, 3, 4, 7 and 10); OK `0x30691A5A`, which uses the text kept at `+0x74` ("Follow up", `0x3069190E`) when the box is empty (`0x30691AAC`).
* **[FlagParameter](Parameters/FlagParameter.md).**
  * Wizard: Edit `0x30A29BFA`, dialogs 2316 and 2307; days `0x30A296D3` (string `0x38004B`); texts `0xE866`–`0xE86F` (`0x30A2954D`); start `0xE714` or `0x28A0` ("Any") at `0x30A29C2F`–`0x30A29C43`; empty text `0x30A2966C`–`0x30A296B1` (string `0x38004A`).
* **[FolderParameter](Parameters/FolderParameter.md).**
  * Wizard: Edit `0x309ED9D1` → `0x309ED37B`; `PR_ACCESS` (`0x0FF40003`) bit `0x10` at `0x309ED544`–`0x309ED579` (string `0x380033`); read-only `0x309ED5BD` (`0x39007F`); special `0x309ED5F0` (`0x1F0036`); Unicode `0x309ED742`–`0x309ED7AF` (`0x39003C`), which also needs OLMAPI32's `FMultilingualScenario`. Outlook 2007's test for a rule version of 1000000 or more (`0x304E082B`) is gone. SecondaryStore: `0x309ED7E9` calls `0x309ECA14`, which returns 1 when `IMAPISession::CompareEntryIDs` (`0x309ECA75`) finds the folder's store different from the rules' store, whose entry ID the edit saved at `0x309EDA61`, and `0x309ECB35` stores it at field `+0x2C`. The entry ID is saved only when that store is the Exchange mailbox, or `0x30169C8F` accepts it for another reason, one of them being bit `0x10000000` (`STORE_RULES_OK`) of `PR_STORE_SUPPORT_MASK` (`0x340D0003`) (`0x30159CD0`); without it the result is 0. The result is also 0 when method `+0x24` of the folder object (interface {00067080-…}) gives a non-zero answer; that method wasn't followed.
* **[FormTypeParameter](Parameters/FormTypeParameter.md).**
  * Wizard: Editor `0x30A0B212`, title string 60000 at `0x30A0B69B`, `IMAPIFormMgr::SelectMultipleForms` at `0x30A0B6E3`; question string `0x380050` at `0x30A0B707`–`0x30A0B718`, `0x30A1A810`. InfoPath edit `0x30A2BE63`.
* **[ImportanceParameter](Parameters/ImportanceParameter.md).**
  * Wizard: Edit `0x309F29A5`, dialog 2312, label `0x309F2CAA` (string `0x2E010C`).
* **[MessageParameter](Parameters/MessageParameter.md).**
  * Wizard: Edit `0x309FF26F`, dialog 2313.
* **[ProfileStampParameter](Parameters/ProfileStampParameter.md).**
  * Wizard: The adding elements are the table `0x30A05AEC`, tested by `0x30A05AC9` when an element is ticked (`0x30A061B6`); the folder and `MOBILE` recipient tests are in `0x30A0A8A9` (`0x30A0A989`, `0x30A0A96F`), and `0x30A0FA90` → `0x309E4E27` adds `0x00EF`; `0x30A03D8E` finds whether anything still needs it. None of these reads a rule-set mask, unlike Outlook 2007's `0x3032AE86`.
* **[ScriptParameter](Parameters/ScriptParameter.md).**
  * Wizard: Edit `0x309F8C25`, dialog 3001; list `0x309F88E7`, copy `0x309F8A9A`; cleared by `0x309F881C` when the list is empty (`0x309F8CBD`). The title and buttons are the only differences from Outlook 2007's dialog 3001.
* **[SensitivityParameter](Parameters/SensitivityParameter.md).**
  * Wizard: Edit `0x30A1DEB1`, dialog 2314.
* **[ServerReplyParameter](Parameters/ServerReplyParameter.md).**
  * Wizard: Edit `0x30A034C3` → `0x30A032D5`; class name `0x30A02EC0`, new message `0x30A02CD7` in the folder `IMsgStore::GetReceiveFolder` gives (`0x30A0358B`); editing `0x30A031A1`; subject or string `0x1A01A0` at `0x30A033A4`–`0x30A033F7`; an abandoned new message (`0x80004004`, `0x30A0341E`) goes to the deletion and clearing at `0x30A03448`, an abandoned existing one (`0x30A03446`) doesn't, and any other error does.
* **[SizeParameter](Parameters/SizeParameter.md).**
  * Wizard: Edit `0x30A1EF58`, dialog 2315; length `0x30A1E381` (6), limits `0x30A1E321` → `0x30A19F22` (999999, string `0x380068`), empty box string `0x7618` (`0x30BA0B50`).
* **[SoundParameter](Parameters/SoundParameter.md).**
  * Wizard: Edit `0x309EBD29`; filter string `0x1A0059`, title `0x180069`, dialog and storing of the whole path `0x309EBC98`.
* **[StringParameter](Parameters/StringParameter.md).**
  * Wizard: `0x00F5` editor `0x30A0AFFB`, question string `0x160044` at `0x309DCFCA`, called at `0x30A0B0C2`–`0x30A0B0D8`. The question can also be skipped by a policy (`0x30029BD1`) or because it was dismissed for good (`0x3065F3D7`). The definitions `0x014D` and `0x014E` are gone.
* **[TemplateParameter](Parameters/TemplateParameter.md).**
  * Wizard: Edit `0x30A2A9B8`, title string `0x18006A`; path stored at `0x30A2AB0C`, folder global `0x30D361B4` set at `0x30A2AB29`–`0x30A2AB68` (cut at the last "\").
* **[TimeParameter](Parameters/TimeParameter.md).**
  * Wizard: Edit `0x30A2B72F`, dialog 2318; times `0x30A2B7AB`–`0x30A2B7DB` (`0x17`:`0x3B` for After, 0:0 for Before); refusal string `0x38004C` at `0x30A2B00F`–`0x30A2B052`; a date that isn't valid gives "Enter a valid date." (`0x380034`, `0x30A2B06D`).
* **[WordParameter](Parameters/WordParameter.md).**
  * Wizard: Editor `0x30A0AFFB`, dialog 2331; question string `0x38004E` at `0x30A0B156`–`0x30A0B166`; comparison and raise `0x30A1A810`.

**The Rules Wizard** ([Rules Wizard §3](RulesWizard.md#3-dialogs-by-version)).

* **Templates.** `0x30A29EC5`, called at `0x309F8504`; InfoPath test `0x30A2A349`. The added `0x0142` has the trace tags `0x61343275`–`0x61343279`.
* **A public group as the sender.** String `0x410003`, `0x309E1DE4`–`0x309E1E10`.
* **A contact group.** String `0x370075`, `0x309E1EB6`.
* **The client-only warning.** `0x30A0FC39`–`0x30A0FC5E`; the field it tests is set at `0x309E4749` and `0x30A1BE45`.
* **The question about "stop processing more rules".** `0x30A09654`–`0x30A096AE`, offline test `0x300793AA`.
* **The question about Unicode.** `0x309ED742`–`0x309ED7AF`.
* **"On this computer only".** `0x30A061B6`, `0x30A0A8A9`.
* **HTTP e-mail accounts.** Outlook 2007's strings `0x1A01BD` and `0x390028` are gone.
* **The version questions.** `0x30A1A891`.
* **Actions for the server only.** The test is `0x30A2C1AB`, by element number, and the definitions' server-only field isn't used. It is called at `0x309DCB25`–`0x309DCB57`, `0x30A0B2D4`–`0x30A0B340` and `0x30A07DE5`. It refuses `0x00ED` and `0x0145` in every store.
* **An error reading the server's rules.** String `0x380065`, `0x30A04420`.
* **Create Rule.** String `0x1E02A6`, `0x309DF4AC`.
* **Export file types.** String `0x18006B`, used by Export (`0x30A08020`) and Import (`0x30A0989C`).

**Actions without a handler** ([Running §5](Running.md#5-errors)). The switch's default is `0x309E30C4`. It calls element method `+0x18` (`0x30A0A709`) with argument 1, and gives string `0x380043` (`0x309E30DB`) only when that returns 0. The method goes to `0x30A2C1AB`, which refuses only `0x0144`, `0x0145`, `0x0146` and `0x00ED`.

**Actions on the main thread** ([Running §4](Running.md#4-actions)). `0x309F912E`; `0x80004004` when Outlook is closing.

**Uploading** ([Server rules §2](ServerRules.md#2-uploading-rules)). The second try after a refused rule is `0x30A22D73`–`0x30A22DC0`: the "Clear categories on mail" rule, found by `0x3015D4B6`, is removed from the server and turned off. Outlook 2007: `0x3032B760`–`0x3032B7A6`. "Updating the server" is at `0x30A22C2A`.

**Reading back `0x00CF`** ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The number of subject tests is compared with the number of body tests, a question is asked, and the element is made from `0xCF`: Outlook 2002 `0x34AAF880`–`0x34AAF8EA` (string `0x1701E0`), Outlook 2003 `0x3060D026`–`0x3060D0A0` (string `0x320059`), Outlook 2007 `0x303AC837`–`0x303ACA02` (string `0x38004D`) and Outlook 2010 `0x309F5331`.

**SecondaryStore** ([FolderParameter](Parameters/FolderParameter.md)). `0x309ECA14` compares the store of the chosen folder with the rules' store, using `IMAPISession::CompareEntryIDs` (`0x309ECA75`), and returns 1 when they differ. It returns 0 without comparing when the edit saved no store for the rules, or when method `+0x24` of the folder object gives a non-zero answer. In the samples of Outlook 98 to 2007 whose folder is in the Exchange mailbox the field is `0` (349 folders), and in those whose folder is in Personal Folders it is `1` (315 folders).

**Counts.** `0x3015E519` writes 2 bytes below 65535, and otherwise `0xFFFF` and 4 bytes. The numbers of rules, elements and document properties all go through it (`0x3015E478`, `0x3015EBA4`, `0x309EDEBB`); reading is `0x302E698E`.

**Copying a profile's files.** The caller of `0x305D3E5C` makes a copy of a MAPI profile, named "*profile* - 2010", with `IProfAdmin::CopyProfile`, makes it the default, and then copies the four kinds of file (`0x305D4340`; `0x305D443A`, `0x305D4468`, `0x305D448B`; string `0x370093`).

**Outlook bugs** ([Outlook bugs](OutlookBugs.md)). What Outlook 2010's code shows for each bug whose section mentions it, apart from those in [§9.8](#98-running-its-load-and-save-functions).

* **§5.** `0x309FB87B`; the conversion `0x3000F50C` and `0x3000F527` calls no time-zone function. The server form is in the row of [`0x00E1`](Elements/0x00E1.md#on-the-exchange-server).
* **§6.** `0x30A22193`–`0x30A221C4` writes restriction type 2 with the condition inside, for definition group `0x58`.
* **§9.** `0x309E6BEE`–`0x309E6C0E`: `wcschr` for ";", `_wtoi`, then a zero word at the ";" of the string passed in, which is the parameter's field +8 (`0x309E6E7B`); no ";" gives 1 (`0x309E6C14`); `GetProcAddress` by number at `0x309E6C3E`.
* **§10.** `0x309FA87E`–`0x309FA89F`, type test `0x3002F11D`.
* **§12.** The choice is page field `+0x1A4`, set only for event 1 (`0x309F84DB`) or 4 (`0x309F84E7`). Constructor `0x309F805D` sets `+0x1A8` and `+0x1B0` but not it. It is read at `0x309F71C2` and `0x309F77D4`.
* **§13.** `0x30A227B7`–`0x30A227C9` and `0x30A22801`–`0x30A2281B`.
* **§16.** `0x309E116F`–`0x309E1178` (`ScRelocProps`) and `0x309E11A9` → `0x309E0D97` (`HrConvertADRLIST`). `OLMAPI32.DLL`: `ScRelocProps` `0x4085DCB4` adds the new base to each pointer (`0x4085DD6A`); the copy of a binary value is a plain `memcpy` of its length (`0x40822CB1` → `0x40822DB4`). Whether anything catches the access violation wasn't followed.
* **§17.** Load `0x309E1176`–`0x309E117A`, with type 0 refused at `0x4085DD18`–`0x4085DD1A` and types 1 to 7 accepted at `0x4085DD20`. Save `0x309E0EE1`–`0x309E0EEA` checks `ScDupPropset` (`OLMAPI32.DLL` `0x4083E809`), whose count refuses type 0 (`0x4083018F`) and accepts types 1 to 7 (`0x40830197`).
* **§18.** `0x30073D9B`–`0x3032C0AB`, `0x30B9409F`.
* **§23.** [§9.8](#98-running-its-load-and-save-functions); file types at `0x30A08053`–`0x30A080A5`.
* **§24.** `0x30A20530` passes the list to `0x30A1FFA4`, which reads it at `0x30A1FFDA`.
* **§25, §26, §34 and §35.** `0x3015BC2B`, [§7.7](#77-the-rules-message-and-cached-exchange-mode).
* **§27.** Export `0x30A08125`–`0x30A08149` (string `0x380067`), `0x30A081E5`–`0x30A08249`. Import `0x30A09A4A`: errors `0x80030104` (no message), `0x8007000E` and `0x8004010F` are left out, and all others get string `0x380040` at `0x30A09AB6`.
* **§28.** `0x30A22BA7`: the upload's result at `0x30A22D6D`, rule method `+0xC` with 0 at `0x30A22E0A`, message string `0x380041` at `0x30A22E6E`.
* **§29 and §32.** `0x30162B72`, `0x303D135E`–`0x303D1378` (`0x8004010F` and `0x80040107`).
* **§30.** `0x30A22759` keeps the results at `0x30A22976` and `0x30A2299C`, and renames at `0x30A22A9F`–`0x30A22B0B` (strings `0x340005` and `0x340006`, chosen by `0x80040117`); loop `0x30A23046`–`0x30A2306F`, which ends only on an error (`0x30A23052`); message string `0x380049` at `0x30A0440E`.
* **§36.** String `0x380066` at `0x30A0FC49`.
* **§37.** Call `0x309E6EF1` in `0x309E6E50`. The exception tables of `0x309E6E50`, `0x309E2B40`, `0x309E322C`, `0x30161E24` and `0x3016063F` have no try blocks. The callers of `0x3016063F` weren't followed.
* **§38.** All uses of the name: `0x3015E0B0`, `0x303D2C34`, `0x30A22F73` and `0x30A22FC9`.
* **§39.** `0x30A0E88E`: the ids `0xE9` to `0xEC` only raise a debug assertion (`0x30A0E8D3`).
* **§40.** The rows of [`0x00E6`](Elements/0x00E6.md); own test `0x309FBCA2`.
* **§41.** `CONTAB32.DLL` (base `0x3FC00000`) `0x3FC12DB9`–`0x3FC12E92`; length function `0x3FC16791` → `0x3FC16723`, which returns `0x80070057` for a null pointer (`0x3FC1672D`). Outlook 2007's `0x3835B941`–`0x3835B95F` has plain loops instead.

**Not settled.**

* What method `+0x24` of the folder object says, which can also set SecondaryStore to `0`.
* What the user sees for a rule whose event has neither `0x1` nor `0x4`.
* Whether anything outside the rules code catches a custom action's exception, or an access violation from an address value outside its block.
* What the server does with an action of type 0 (`0x0140`), and which rules the `ExchangeMailboxRules14` interface reports.
* Which program calls `HrImportRules`.
* Whether Outlook 2010 has the bugs §8, §20, §21, §22, §24, §29, §32, §33 and §37, and §41 for a `PT_NULL` value whose unused part isn't zero.

## 10. Outlook 2013

The ISO (`Office_2013_32bit.iso`) holds 32-bit Office 2013 Professional Plus. These findings come from `OUTLOOK.EXE` 15.0.4420.1017 (RTM, 1 October 2012) from `ProPlus.WW/propsww2.cab`, `OLMAPI32.DLL` from the same cab, and the English resources `OUTLLIBR.DLL` from `outlook.en-us/outlklr.cab`. The rules code is still in `OUTLOOK.EXE`, but its image base is now `0x400000` (Outlook 2007 and 2010: `0x30000000`), so no address can be compared with an earlier one. Functions were matched to Outlook 2010's by their constants, strings and imports, by the ULS trace tags they pass to Office's logging (the same values as in Outlook 2010, for example `0x6F756F65` in the header loader), and by comparing the instructions reachable through all branches. The vtables now sit in `.text`.

The ISO's `updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 15.0.4517.1509 (20 July 2013). Compared with RTM, it has the same version table (`0x8BA290`) and the same 104 element definitions. The 28 rules functions compared, among them the header loader and saver, the rule serializer, the element list and element, the definition builders, the parameter factory, the run, the action loop, the deferred actions, the server-rule builder and the server-rules read, have the same instructions, ignoring addresses and code layout. The condition switch, action switch and parameter factory map every case to the same handlers.

For the rest of the rules code, functions were bounded as for Outlook 2010's update ([§9](#9-outlook-2010)): from each direct call target, the instructions reachable before the next one. Every such function from `0xEC0000` to `0xF30000` in RTM that carries a trace tag (290 functions, of 1307 in that range) was matched with the update's by its tags, and all 290 were found. All 290 have the same constants, the same number of calls and the same instructions apart from addresses.

The functions without a trace tag that are called directly were paired as for Outlook 2010's update. Of the 1017 in that range, 957 have the same instructions apart from addresses and one the same constants and calls; one differs, and 58 couldn't be paired. The one that differs (`0xED62FD` → `0xEDA4F5`, called at `0xED4DA2` and `0xED5103`) gains three checks: when `0x113CBB0`, called with a value from `0x13B64F0`, `0x13B64F4` or a third global, returns a success code other than `0` (`0xEDA5A1`, `0xEDA5F1`), the update fails with `E_FAIL` and a new tag (`0x2DC3DC`–`0x2DC3DE`, through `MSO.DLL` ordinal 8158). What it reads wasn't traced.

Methods reached only through pointer tables were bounded and paired as for Outlook 2010's update too ([§9](#9-outlook-2010)). The vtables sit in `.text`, so many runs of pointers there aren't vtables, and the comparison is less certain. 1837 such units start in that range, 124 with trace tags. 444 have the same instructions apart from addresses, ten the same constants and calls, and three differ only in constants. Of the 56 that differ, and those three, 29 have the same code from their start to their first `ret`. The other 30 couldn't be compared that way, because the two builds lay out or bound their code differently; among them is the address parameter's serializer (`0xEFB573`).

A second comparison (`desc32.py`) follows each method's code from its start, through every jump and into cold parts, but not into calls, and compares the instructions whatever their order. For a method with trace tags, it first finds the real start in each build: the nearest function start before the tags whose code holds them all. With it:

* All 124 methods with trace tags have the same instructions in both builds, apart from addresses. That includes the 29 that differed and the four that couldn't be paired (for example `0xEFB573` → `0xEFF6C2`, `0xF020CD` → `0xF06245`, and `0xEFBF5B` → `0xF000AA`). Several of the 29 were entered through a pointer into their middle, such as `0xEE2FC8` (real start `0xEE2FBE`, → `0xEE711E`).
* Of the other 30 among the 59, which have no trace tags, 15 have the same instructions from the starts paired. The other 15 don't begin like a function in RTM (for example `0xED1284` decodes as `and al, 0x1a`, and `0xED580E` starts inside `mov ebp, esp`): their pointers come from runs in `.text` that aren't vtables.

So the methods with trace tags that are reached only through pointer tables are settled: they don't change. 1324 units couldn't be paired, 939 of them five instructions or fewer. The four with trace tags are the ones settled above. The other 1320, and the 58 directly called functions that couldn't be paired, were looked for in the update as for Outlook 2010 (`textpair32.py`, then `deschash.py` against every unit from `0xEA0000` to `0xF50000`; the four tagged units come out the same, unique, which checks the method):
* Of the 58 called directly, 4 have exactly one match, 42 several, and 5 differ only in constants. 7 (401 instructions) don't match.
* Of the 1320, 103 have exactly one match (61 of them only by their code followed through jumps), 295 several, and 51 differ only in constants. 871 (8918 instructions, 343 of them five instructions or fewer) don't match. Many of them aren't functions: as above, they start at pointers from runs in `.text` that aren't vtables, so following their code from there reaches far into other code.

The 878 were then sorted and paired as for Outlook 2010 (`leftover.py`, `viacaller.py`, `bagdiff.py`):
* **871 are fragments:** 652 start inside an instruction of a real function, and 219 don't start like a function.
* **Seven are functions,** and the update moved most of them out of this range:
  * `0xED498E` → `0x10F5F26` is the same (paired through its caller `0x51200F` → `0x52E3C4`).
  * `0xEDBAB6` → `0x113CBB0` and `0xEDBB3D` → `0x113CC5B` are called at the same places in `0xED62FD` → `0xEDA4F5` (above): `0x113CBB0` is the routine whose result the update's three new checks test. `0xEDB9D0` → `0x113CAC6` and `0xEDB8EB` → `0x113C9E7` are called by them. All four have new trace tags (`0x1027C7`–`0x1027D6` become `0x2DB483`–`0x2DB492`) and check more results; `0x113C9E7` passes on the error it gets instead of `E_FAIL`, with one more tag (`0x2DC3DF`).
  * `0xED37D6` → `0xED7B16` (through its caller `0xED35C5` → `0xED7905`) was rewritten: 114 instructions become 223, and 17 calls 39, with new trace tags `0xC33D4`–`0xC33D7`. `0xED463F`, which only it called, isn't called by the update's version: **[Inferred]** it was inlined.

So every unit is accounted for. Code outside that range apart from the functions cited in this appendix wasn't compared. Neither build has the `EnableUnsafeClientMailRules` value; it came with later updates, as in Outlook 2010 ([§9](#9-outlook-2010)).

Outlook 2013 reads and writes the same layout as Outlook 2010. It still writes stamp `0x140000`: nothing in its code uses `0x150000` except the version table. [§10.1](#101-format)–[§10.6](#106-rules-and-alerts-dialogs) describe the differences, and [§10.7](#107-unchanged-from-outlook-2010) what was checked and found unchanged.

### 10.1 Format

* **Version table** (`0x8AFA78`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010. No new stamp. The index lookup (`0x570F50`, loop at `0x7ED112`) gives an unknown stamp index 8, whose entry is `0` ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0xEF10EF`, save `0xEF1986`, copy `0xEF1D89`). Same fields and handling as Outlook 2010.
  * A first u32 with a top-four bit set is G0, read as 970102 (`0xEF1147`); a stamp above `0x140000` is read as `0x140000` (`0xEF119F`).
  * New profiles (constructor `0x570EE1`) get stamp `0x140000` and WriterVersion `0x00140000`: the constructor sets the index from stamp `0` (`0x570F38`), which gives index 0, and the loader raises it to 6 when the rules are next read (`0xEF11F2`). So **Outlook 2013 writes `0x140000`, not `0x150000`**.
  * The saver writes ExtraDataSize `0` when it holds no bytes (`0xEF1B23`).
* **Rule** (`0xEF0770`, slot `+0x58` of the rule vtable `0x742288`). The vtable has the same 23 slots as Outlook 2010 RTM's, matched one to one; Outlook 2013 RTM doesn't have the slot the Outlook 2010 update inserted at `+0x24`. Same fields in the same order. New rules start at 1000000 with state `9` (`0xEEFF33`). Rules above `0x140000` are kept unparsed (`0xEF09B9`), so a rule stamped `0x150000` is kept as bytes, the Download Options rule has no element list only at exactly 1100000, and errors in rules with Flags `0x1`/`0x2` are tolerated (`0xEF0B6D`).
* **Serializer modes.** The rules in the mailbox are loaded and saved in mode `0`, which always writes each rule's VersionStamp and ServerRuleId; Export Rules uses mode `4` (target version as each rule's stamp) and import mode `2` (clears ServerRuleId) ([the open questions](#appendix-open-questions), question 4).
* **Element list** (`0xEEF119`) and **element** (`0xEF372F`). `0x00EA` (older form of junk senders) is read as `0x00EB` (`0xEF3822`), an unknown identifier fails the load with error `0x00380069` (`0xEF3850`), and at 970812 at most one parameter is written (`0xEF3781`). No element is dropped.
* **Version needed** (definition method `+0x30`, `0xEF9B1C`). As in Outlook 2010, including `0x140000` for `0x0153` (`0xEF9B97`).
* **Clear categories rule** (removed). Outlook 2013 no longer creates the "Clear categories on mail (recommended)" rule: the code after loading (`0x570F68`) no longer calls the routine that made it, and the registry value `AcceptCategories` and the rule's name (string 30009) are gone. It still loads and saves ClearCategoriesRuleCreated ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)).
* **Saving.** The save loop is now part of the save routine (`0xEF155D`). It still deletes the old junk-mail rules (test `0xEF0580`) and every rule whose name starts with `#NET` (`0xEF0561`, a 4-character compare).
* **Export** (`0xF11EFC`). Four file types; the first is capped at `0x140000` (`0xF120F7`).
* **Upgrades.** "Upgrade Now" passes `0x140000` and is enabled only below it (`0xF0ED7B`, `0xF0EDC1`). The prompt for rules below 1000000 (message `0x390030`) raises them to `0x140000` (`0xF24A81`).
* **No migration of older rules**, as in Outlook 2010. A store with no rules message starts with an empty rule list (`0x570F68`), and the `.RWZ` name is gone from `OUTLOOK.EXE` ([§7.7](#77-the-rules-message-and-cached-exchange-mode)).

### 10.2 Definitions and parameters

* **Definition tables** (48-byte records from `0x56F798`, built by `0x56F705` through `0x570B18`): item type (1), conditions (37), actions (35), exceptions (30), event (1). The same 104 elements as Outlook 2010, in the same order, with the same groups, kinds, orders, string IDs, masks and flags, except:
  * **Relevance is switched off.** Condition `0x00ED` ("with a relevance *in a specific range*") and action `0x0145` ("add *number* to relevance") now have parameter kind `0` and empty item-type and event masks (Outlook 2010: kinds `0x14` and `0x1C`, masks `0x10001` and `0x50001`). So the wizard can't offer them, and a parameter of either is created by the factory's default case: the plain String class, not the layouts in [RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md) and [RelevanceParameter](Parameters/RelevanceParameter.md).
* **Definition methods** (class vtable `0x62D408`; the constructor `0x570BE4` keeps the kind at `+0xC`):
  * **Slot `+0x18`** (`0xEF99F8`) says whether an element may be used. It now refuses only "perform a custom action" (`0x013F`); Outlook 2010 RTM's refused relevance (`0x00ED`, `0x0145`). With a non-zero argument both also refuse `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"), the elements whose Outlook 2002 field is set (slot `+0x14`, `0x45578E`); the wizard passes a non-zero argument when the store has no Exchange server rules ([the open questions](#appendix-open-questions), question 9).
  * **Slot `+0x4`** (`0xEF9986`) is the wizard's "hide this element" test ([§2.11](#211-how-outlook-uses-rules)). Outlook 2013 adds `0x013F` ("perform *a custom action*") to it.
  * **Slot `+0x2C`** (`0xEF9AF7`) says whether an element is available. As in Outlook 2010 it checks `0x0153` (retention policies, `0xEAF066`).
    * New: it also checks "mark it as *importance*" (`0x0137`). Outlook opens the store (`IMAPISession::OpenMsgStore` with flags `0xB9`, `0xEFB41E`) and offers the action only when the store does **not** support the interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (test `0x442754`, used by 18 callers).
    * The same interface ID is in Outlook 2013's `OLMAPI32.DLL`, where a small helper queries a store for it (`0x101D4B90`). That helper belongs to an object `OLMAPI32.DLL` creates from its class-factory table (`0x10085B48`) for the class `{4BA7E6C0-9E16-4701-9DCE-1BD606080420}` (create function `0x101D499C`). Neither ID is documented anywhere public, and the only name in the surrounding code is `HrCreateOsmSyncShareTask`.
    * Of all the executables in the ISO's two main cabs, only `OUTLOOK.EXE`, `OLMAPI32.DLL` and `PSTPRX32.DLL` (the "Proxy Store Provider", 15.0.4420.1017) contain this ID, and only `PSTPRX32.DLL` implements it: a QueryInterface (`0x1006819E`, vtable `0x100063FC`) returns it, next to `{1291AD2F-…}` and the proxy-store ID `{29F3AB18-554D-11D0-A97C-00A0C911F50A}` (Microsoft documents the `IProxyStoreObject` IDs as `0x29F3AB10` plus a number).
    * That object is built (`0x10067F52`, called at `0x10068BF4` and `0x10068FFB`) in the part of `PSTPRX32.DLL` that holds its Exchange ActiveSync code, between the exports `HrEasSetOriginatingServerId` and `HrEasCreateSendMailTask`, and away from `HrConfigureIMAPStore`; every other code use of the ID is in that part too, apart from one near `MSProviderInit` (`0x10015EE7`).
    * **[Inferred]** So the stores that support it are Exchange ActiveSync stores, such as an Outlook.com account added in Outlook 2013, and Outlook 2013 doesn't offer "mark it as importance" for them.
* **Parameter factory** (`0xEF9BFA`, jump table `0xEFA2B7`, kinds 1–`0x2B`). The same kinds as Outlook 2010, and every class's serializer writes the same fields in the same order. Changes:
  * Kind `0x1C` (add to relevance) no longer has a class: it goes to the default case, which creates the plain String class (`0xEFA255`, constructor `0xEEEC3A`), without the debug assertion that kinds `0x18`–`0x1B` still raise (`0xEFA24A`).
  * Kind `0x14` (relevance range) keeps its class (`0xEFE8DA`), but no definition uses it now.
  * The String class's serializer (`0xEEEAF2`) writes Reserved itself with the `u32` helper instead of calling the base `Serialize` (`0xEEEADF`); the bytes are the same.
* **Base parameter class:** vtable `0x62D248`, `Serialize` `0xEEEADF`; the helpers are `0x4864A7` (`u32`) and `0xEF4E37` (String). Still no getter or setter for Reserved ([Rules §8](Rules.md#8-parameters)).
* **Folder parameter** (kind 4, vtable `0x8AFAD0`, object size `0x30`): serializer `0xEFD2B8`, the same fields ([FolderParameter](Parameters/FolderParameter.md)).
* **Document properties** ([FormParameter](Parameters/FormParameter.md)): four constructors still set Unknown1 (`+0x34`) to `1` (`0xEE31BA`, `0xEE322E`, `0xEE32A1`, `0xEE354C`); the copy routine copies it (`0xEE3C53`).
* **Retention policy** (kind `0x2B`, vtable `0xEFB378`): serializer `0xEFE288`, the same fields ([RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md)).

### 10.3 Exchange server rules

* **Actions** (builder `0xEF63E6`, switch at `0xEF6736`): the same twelve as Outlook 2010:
  * `0x012C` ("move it to the *specified* folder");
  * `0x012D` ("delete it");
  * `0x012E` ("forward it to *people or public group*");
  * `0x0134`;
  * `0x0135`;
  * `0x0139` ("move a copy to the *specified* folder");
  * `0x0142` ("stop processing more rules");
  * `0x0144` ("redirect it to *people or public group*");
  * `0x0146` ("have server reply using *a specific message*");
  * `0x0147` ("forward it to *people or public group* as an attachment");
  * `0x0152` ("clear message's categories") and `0x0153` ("apply retention policy: *retention policy*").

  The retention action still builds two `OP_TAG` actions for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0xEF9174`).
* **Reading server rules back** (`0xEE48FB`): an `OP_TAG` on `PR_POLICY_TAG` still becomes `0x0153` (`0xEE5024`), with the rule raised to `0x140000`, and the Keywords tag still becomes `0x0152` (`0xEE4FDA`), with the rule raised to 1200000.
* **ServerRule and ServerRuleId** are set by the same code as Outlook 2010 (for example the reset of every rule at `0xF25C4A`, and the counter when the server actions are built, `0xEF69D0`).
* **Deferred action messages** are matched to their rule by ServerRuleId, for rules from 1000000 to `0x140000` (`0xEE0DB7`, test at `0xEE0F34`).
* `PR_RULE_PROVIDER` is still `RuleOrganizer` (`0x6357E0`). When Outlook reads the server's rules (`0x59929E`), it still removes every rule whose `PR_RULE_NAME` starts with `#NET` (`0x7ED9DC`).
* **Timestamp comparison** (`0x5991AF`, slot `+0x20` of vtable `0x62D3E4`) and the ServerRuleId counter (reset `0x5992C7`, raised `0x7EDA81`) work as in Outlook 2010 ([Rules §5.1](Rules.md#51-ruleheader), [Rules §6](Rules.md#6-rulesfooter)).
* **Hidden rules note.** The rules window still asks `ExchangeMailboxRules14` (`0xF12C46`); there is no `ExchangeMailboxRules15`.

### 10.4 Running client rules

* **The run** (`0xEDDEFD`, reached through `0xEDF6C1`) is the same as Outlook 2010's: the conditions are tested by `0xEDE46D` and the actions run by `0xEDEE04`, which updates RunError after each. Deferred actions: `0xEDE1A9`. `HrCleanupDAM` (`0xEDF97C`) and the Run Rules Now folder run (`0xF25BFD`, `0xF25F91`) are unchanged.
* **Condition switch** (`0xEDE504`, table for `0x0064`–`0x00F5` at `0xEDEC6C`, index bytes at `0xEDECF4`). The same cases as Outlook 2010, except that **`0x00ED` (relevance range) now shares the case of `0x00E7` (Net Folders) and `0x00E9`–`0x00EC`**, which raises a debug assertion and fails (`0xEDE865`). Outlook 2010 had its own case for it (`0x30254FEF`).
* **Action switch** (`0xEDEF18`, `0x012C`–`0x0153`, table `0xEDF50D`). Changes from Outlook 2010:
  * **`0x013F` (perform a custom action) no longer runs.** It goes to the default case with `0x0134`, `0x0135`, `0x013D`, `0x0140` (hidden, no text), `0x014D` ("have server reply using *a specific message*") and `0x014E` (`0xEDF4DB`, error `0x380043` at `0xEDF4ED`).
  * **`0x0145` (add to relevance)** now shares the case of `0x0141` (Net Folders) and `0x0143` ("do not search message for commercial or adult content"), which only raises a debug assertion (`0xEDF161`).
  * The other cases map to the same handlers as in Outlook 2010, including `0x0153` (`0xEDF4CC`).
* **Scripts** run Name; the error string is still `0x1E025C` (`0xEDF42C`) ([ScriptParameter](Parameters/ScriptParameter.md)).

### 10.5 Import

* `OUTLOOK.EXE` no longer exports `HrImportRules` and has no `ImportRules` or `impmail` string. The code that mapped the Outlook Express element codes is gone too: neither of Outlook 2010's mapping routines has a match. No `IMPMAIL.DLL` is in `propsww.cab` or `propsww2.cab`.
* `OUTLLIBR.DLL` drops the Outlook Express and Windows Mail import: the strings "Outlook Express 4.x, 5.x, 6.x or Windows Mail" (3124), "Outlook Express or Windows Mail" (13012) and "Outlook Express or Windows Mail rule #" (3154), the rules messages (3152, 3156), the `Software\Microsoft\Outlook Express` keys (3146, 3153), and the dialogs "Outlook Import Tool" (3129), "Import Addresses" (3130) and "Import Summary" (3133). So the Import and Export Wizard no longer offers it, and Outlook 2013 can't import Outlook Express or Windows Mail rules.

### 10.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2010's:

* **Removed:** "Select Custom Action" (2309) and the string "a custom action" (4319), with the custom action itself ([§10.4](#104-running-client-rules)). The UI text "perform %s" is still in the string table, and the definition still points to it.
* **Main window (2300), finish page (2306) and Run Rules Now (2330)** each lose one `NativeFontCtl` control; their texts are unchanged.
* **Unchanged:** the client/server prompt (234), 2301–2305, 2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361). The relevance texts ("with a relevance %s", "add %s to relevance") and "apply retention policy: %s" are still there.
* `outlklr.cab` adds index files (`OUTLLIBR.DLL.IDX_DLL_1033`, `OUTLLIBR.REST.IDX_DLL_1033`). The dialogs and strings above are still in `OUTLLIBR.DLL` itself.

### 10.7 Unchanged from Outlook 2010

These were checked and are the same as in Outlook 2010:

* **Header fields and footer** ([Rules §4](Rules.md#4-rulesheader), [Rules §6](Rules.md#6-rulesfooter)): Unknown1 is discarded and written as `0`, Unknown2 and Unknown3 (`+0x2C`, `+0x30`) are loaded, saved and copied in the same way (the search described in [Rules §4.2](Rules.md#42-unknown13) found no other use), the 260-character limit on TemplateDirectory holds (`0xEF1442`), and the server settings are written as `0`.
* **Name split at the first tab** (`0xEF081A`) and **import mode clearing ServerRuleId** (`0xEF09B3`).
* **Version-dependent fields** ([Rules §3.4](Rules.md#34-version-dependent-fields)): footer, document properties, folder SecondaryStore and rule Flags.
* **RunError** as state bit `0x10` (rule slot `+0x50`, `0xEEFD12`).
* **Parameter serializers** for every kind ([Rules §8](Rules.md#8-parameters)).
* **Condition tests** for words, account (`0xEE9696`), this computer and document properties, which use the same switch cases.
* **The move-or-copy check** for server-capable rules (`0xEEF96F`, [§7.4](#74-running-client-rules)).
* **The export check** that every element with a parameter has a complete description (rule method `+0x2C`, `0xEEFADE`, the same instructions as Outlook 2010's `0x30A04136`).
---

## 11. Outlook 2016

The ISO (`Microsoft Office 2016_x64.iso`) is not a Microsoft image. It is a repack of 64-bit Office 2016 Professional Plus with an "activator", which was not run. Nothing from it was run. The files used were checked first: every one carries a valid Microsoft Authenticode signature. The setup files are in the folder `Setup Office16.0.5149.1000 (x64)`. These findings come from `OUTLOOK.EXE` 16.0.4266.1001 (RTM, 30 July 2015) and `OLMAPI32.DLL` from `proplus.ww/propsww.cab`, and the English resources `OUTLLIBR.DLL` from `outlook.en-us/outlklr.cab`.

This is the first 64-bit build studied. `OUTLOOK.EXE` is an x64 image based at `0x140000000`, so no address can be compared with an earlier one. Functions were matched to Outlook 2013's by the ULS trace tags they pass to Office's logging, which are the same values as in Outlook 2013 (for example `0x6F756F65` in the header loader), and by their constants and strings. The `.pdata` section gives every function's exact bounds, including the cold parts that the compiler moves away from the rest of a function.

Objects are laid out differently, because pointers are 8 bytes: for example, WriterVersion is at `+0x6C` of the rules object (Outlook 2013: `+0x4C`), and vtable slots are 8 bytes apart. Several `switch` statements that Outlook 2013 compiled as jump tables are now trees of comparisons. Each switch below was compared by sending every ID through both versions' code and checking that the IDs fall into the same groups.

`MSO.DLL` is now split: `OUTLOOK.EXE` also imports `Mso20Win32Client.dll`, `Mso30Win32Client.dll`, `mso40uiWin32Client.dll` and `Mso99LWin32Client.dll`, all delay-loaded.

The ISO's `updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 16.0.5149.1000 (22 March 2021), with `OLMAPI32.DLL` and `OUTLLIBR.DLL` from the same month. [§11.7](#117-the-2021-update) describes it.

Outlook 2016 reads and writes the same layout as Outlook 2013. It still writes stamp `0x140000`: no code in either build uses `0x150000`, only the version table holds it. [§11.1](#111-format)–[§11.6](#116-rules-and-alerts-dialogs) describe RTM, [§11.7](#117-the-2021-update) the update, and [§11.8](#118-unchanged-from-outlook-2013) what was checked and found unchanged.

### 11.1 Format

* **Version table** (`0x1417E0860`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010 and 2013. No new stamp. The index lookup (`0x14019F0C4`, loop at `0x14051CA4E`) gives `0` for stamp `0`, the position of an exact match, or index 8, whose entry is `0`, for an unknown stamp ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0x141017FE8`, save `0x141018C20`, called from the save routine `0x14101864C`; copy `0x1410176B8`). Same fields and handling as Outlook 2013.
  * The loader reads, in order:
    * the stamp;
    * WriterVersion from 1000000 (`+0x6C`);
    * Unknown1, which it discards (`0x141018197`);
    * Unknown2 and Unknown3 (`+0x40`, `+0x44`);
    * ClearCategoriesRuleCreated (`+0x34`);
    * the two server settings, which it discards (`0x141018267`, `0x14101829B`);
    * the two Inbox Assistant fields (`+0x38`, `+0x3C`);
    * ExtraData from 1000000 (`+0x78`);
    * the rules (`0x14101A028`);
    * the footer: TemplateDirectory from 960723 (`0x14101842F`, at most 260 characters, `0x1410184A5`), Timestamp from 960820 (`+0x48`, `0x141018581`) and Unknown from 960925 (`+0x4C`, `0x1410185B7`).
  * The saver writes Unknown1 and both server settings as `0` (`0x141018CE9`, `0x141018DC3`, `0x141018DF8`) and ExtraDataSize `0` when there are no bytes (`0x141018EB7`).
  * The copy routine copies every field, ExtraData included (`0x141017825`).
  * A first u32 with a top-four bit set is G0, read as 970102 (`0x141018092`, `0x1410180D4`); a stamp above `0x140000` is read as `0x140000` (`0x14101810E`).
  * When the table entry at WriterVersion's index is below the stamp, the loader recomputes the index (`0x141018162`–`0x141018189`).
* **New profiles** (constructor `0x14019F024`) get ClearCategoriesRuleCreated `0` (`0x14019F097`), both Inbox Assistant fields `1` (`0x14019F089`, `0x14019F08C`), Unknown2 and Unknown3 `0` (the allocators zero the object, `0x14001C4A8`), stamp `0x140000` (`+0x68`) and WriterVersion `0x00140000` (`+0x6C`): the constructor sets WriterVersion's index from stamp `0`, which gives index 0 (`0x14019F095`). So a new profile starts at index 0, as in Outlook 2003, until the loader recomputes the index to 6 on the next load. Outlook 2010 and 2013 do the same ([§9.1](#91-format), [§10.1](#101-format)).
* **Rule** (`0x14101980C`, slot `+0xA0` of the rule vtable `0x1416CB7A0`). Same fields in the same order: Enabled and RunError are state bits `0x8` and `0x10` at `+0x9C`, and VersionStamp is at `+0x98`.
  * New rules start at 1000000 with state `9` (`0x1410160C9`).
  * Rules above `0x140000` are kept unparsed (`0x141019BD1`).
  * The Download Options rule has no element list only at exactly 1100000 (`0x141019DF9`).
  * Errors in rules with Flags `0x1`/`0x2` are tolerated (`0x141019E08`).
  * The serializer splits the name at the first tab (`0x141019951`), writes Flags from 970812 (`0x141019B16`), and writes VersionStamp and ServerRuleId from 1000000 or in mode `0` (`0x14101985F`, `0x141019B58`); mode bit `0x4` writes the target version (`0x141019868`), and mode `2` clears ServerRuleId (`0x141019B96`).
  * The mailbox copy is loaded in mode `0` (`0x14051CAD2`), Import Rules uses mode `2` (`0x14104A4B5`) and Export Rules mode `4` (`0x14104A1AB`).
* **Elements** (`0x14101CE40`) and the **element list** (`0x1410191E8`): at 970812 at most one parameter (`0x14101CECE`); `0x00EA` is read as `0x00EB` (`0x14101CFC0`); any other unknown ID fails with `0x00380069` (`0x14101CFEC`); the list writes `0xFFFF` and the class name for the first element, `0x8001` for the others (`0x1410193B5`), and the null tag for an empty slot (`0x1410192C1`).
* **Saving** (`0x14101864C`). The save loop deletes a rule when its state bit `0x2` is set, when the junk-mail test (`0x14101A698`) matches (Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`), or when its name starts with `#NET` (`0x1410188B0`–`0x1410188BD`: the first 4 characters of `#NET FOLDERS#`, through `Mso30Win32Client.dll` ordinal 114).
  * Outlook 2013's loop is the same (`0xEF16F7`–`0xEF171D`), and so, for the name, is Outlook 2010's (`0x3015E09E`) ([§2.6](#26-rule-flags-and-outlooks-own-rules)).
  * Another routine (`0x141017EA8`, five callers) makes the same 4-character test (`0x141017EDB`).
* **Export** (`0x141049E74`). Four file types, as before: 970812, 980413, 1000000, and the stamp at WriterVersion's index, capped at `0x140000` (`0x14104A051`).
* **Upgrades.** A routine (`0x141043548`) passes `0x140000` to the upgrade routine (`0x14101AB0C`, call at `0x141043576`) and then saves.
  * A test next to it (`0x1410434F4`) calls `0x1410435F0` with `0` once WriterVersion is `0x140000` or above (`0x141043527`).
  * **[Inferred]** These are "Upgrade Now" and the test that disables it, as in Outlook 2013; they weren't matched by trace tags.
  * The prompt for rules below 1000000 (`0x141061FE0`, message `0x390030`) works as in Outlook 2013.
    * With rules, it asks; Yes raises them to `0x140000` (`0x14106205E`), and Cancel fails with `MAPI_E_USER_CANCEL` (`0x80040113`, `0x14106207A`).
    * With no rules, it raises them without asking.
    * It has three callers, as in Outlook 2010 and 2013.
* **No migration of older rules** and **no "Clear categories" rule**: `OUTLOOK.EXE` has neither the `.RWZ` name nor the registry value `AcceptCategories`. The routine that loads a store's rules (`0x14019F0D8`) skips the header load when there is no rules message (`0x14019F21C`) and goes straight on (`0x14019F261`) ([§7.7](#77-the-rules-message-and-cached-exchange-mode), [§10.1](#101-format)).

### 11.2 Definitions and parameters

* **Definition tables.** The records are still 48 bytes. The item type record is at `0x1416CBA68`, the conditions start at `0x1416CBAA0`, and the event record is at `0x1416CCDC0`. Between the separate tables there are 8 bytes of padding. The 104 definitions are the same as Outlook 2013's: the same IDs in the same order, with the same groups, kinds, orders, string IDs, masks and flags.
* **Definition methods** (class vtable `0x1416CCDF0`). The vtable has **one slot fewer** than Outlook 2013's. Outlook 2013's slot `+0x8` (`0xEF99C6`), which returned true for the InfoPath elements (`0x00F4`, `0x0218`), has no counterpart; the "any RSS feed" test (`0x00F7`, `0x021B`; Outlook 2013: `+0xC`) now follows the hide test directly (`+0x10`, `0x141025914`). The others match Outlook 2013's one for one:
  * **Hide test** (`+0x8`, `0x141025930`; Outlook 2013: `+0x4`). It returns true when the definition's flag (`+0x20`) is clear, or for "perform a custom action" (`0x013F`). Outlook 2013's version also returned true for the InfoPath elements when InfoPath wasn't available (`0x4F6B4F`); Outlook 2016's no longer checks InfoPath ([§2.11](#211-how-outlook-uses-rules)).
  * **May this element be used** (`+0x28`, `0x1410258E0`; Outlook 2013: `+0x18`). As in Outlook 2013: it refuses `0x013F`, and with a non-zero argument also the elements whose Outlook 2002 field is set (getter at `+0x20`, `0x14017BB70`, call at `0x1410258F7`).
  * `+0x30` (`0x14102597C`): the "permanently delete it" (`0x014A`) check, which asks with message `0x380052` (`0x1410259AE`).
  * **Available** (`+0x50`, `0x141025950`; Outlook 2013: `+0x2C`). It still checks only "mark it as *importance*" (`0x0137`, `0x1410257D0`) and the retention policy (`0x0153`, `0x140FBC7E0`). For `0x0137`, Outlook opens the store with flags `0xB9` (`0x141025835`) and offers the action only when the store doesn't support `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (test `0x1400685F8`, which queries for it at `0x14006863A`).
  * **Version needed** (`+0x58`, `0x141027978`). The same table as Outlook 2013's, which, unlike Outlook 2010's, no longer lists the relevance elements `0x00ED` and `0x0145` ([§2.7](#27-elements)).
* **The wizard's element list** (`0x1410385B8`) asks "may this element be used" (`0x14103863E`) and then the hide test (`0x141038689`), as in Outlook 2013 ([§2.11](#211-how-outlook-uses-rules)).
* **Parameter factory** (`0x141025B7C`). Now a tree of comparisons on the kind at `+0x10` of the definition (Outlook 2013: a jump table on `+0xC`). The kinds fall into the same groups as in Outlook 2013: kinds 1–`0x2B` each have their own case, apart from kinds `0`, `3`, `0xB`, `0xD`, `0x1C` and `0x29`, which take the default case (`0x141026339`), and kinds `0x18`–`0x1B`, which share one case (`0x141026256`) that raises the debug assertion and then creates the plain String class (`0x141026330`). No new kind.
* **Parameter classes.** Each kind's class was found from its factory case through the constructor and vtable, and its serializer (slot `+0x8`) compared with Outlook 2013's: every class writes the same fields in the same order, with the same version checks.
  * The base class's `Serialize` (`0x141015E60`) writes Reserved with the `u32` helper (`0x14029B7F0`); the String class (`0x141015F34`) writes Reserved and then the String (`0x14101E91C`).
  * The folder class (`0x14102A53C`) writes SecondaryStore from 970718 (`0x14102A632`).
  * Kind `0x11`'s case calls the IsCondition setter with `1` (`0x141025F92`); kind `0x0C`'s doesn't.
* **Addresses.** The address parameter's serializer (`0x141028340`) makes the same MAPI calls below 1000000 (`HrConvertSPropValues` at `0x1410284AA`, `OLMAPI32.DLL` ordinals 174 and 172 at `0x1410284D9` and `0x141028506`). It writes the address list and then MatchAny (`+0x18`) and IsCc (`+0x1C`).
* **Document properties.** The item serializer (`0x141006944`) writes the same fields: Unknown1 is now at `+0x40` and MatchIfMissing at `+0x54`, written from 970102 (`0x141006EBA`), and `PT_UNICODE` is still changed below 1000000 (`0x141006CC4`). The constructors still set Unknown1 to `1` (`0x141005DCE`, `0x1410064D5`, `0x14100658A`).

### 11.3 Exchange server rules

* **Actions** (switch at `0x14101FD78`): the same twelve as Outlook 2013, in the same groups:
  * `0x012C` ("move it to the *specified* folder") with `0x0134`;
  * `0x012D` ("delete it");
  * `0x012E` ("forward it to *people or public group*") with `0x0135`;
  * `0x0139` ("move a copy to the *specified* folder");
  * `0x0142` ("stop processing more rules");
  * `0x0144` ("redirect it to *people or public group*");
  * `0x0146` ("have server reply using *a specific message*");
  * `0x0147` ("forward it to *people or public group* as an attachment");
  * `0x0152` ("clear message's categories") and `0x0153` ("apply retention policy: *retention policy*").

  The retention action still builds two `OP_TAG` actions, for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0x141023936`, `0x14102394C`).
* **Reading server rules back** (`0x1410071DC`). An `OP_TAG` on `PR_POLICY_TAG` still becomes `0x0153` (`0x14100758F`, `0x1410075BC`), with the rule raised to `0x140000` (`0x141007617`). The Keywords tag still becomes `0x0152`, with the rule raised to 1200000 (`0x14100756F`).
  * **Compared case by case with Outlook 2013's routine** (`0xEE48FB`, up to its `ret 0x14` at `0xEE531B`). `sw.py` sent every action type from `0` to `0xC` through both switches (Outlook 2013: from `0xEE49C0`, jump table `0xEE531E`; Outlook 2016: compares from `0x1410072FB`, with `0` and below going to `0x141007B69` at `0x1410072F5`), and twelve property tags, among them `PR_IMPORTANCE`, `PR_SENSITIVITY` and `PR_POLICY_TAG`, through the `OP_TAG` tests (Outlook 2013 from `0xEE4E99`, Outlook 2016 from `0x1410073DF`). The groups are the same, and each case builds the same elements:

    | Case | Outlook 2013 | Outlook 2016 | Element |
    |---|---|---|---|
    | `OP_MOVE`, `OP_COPY` | `0xEE49D7` | `0x141007AA9` | `0x012C` for `OP_MOVE`, `0x0139` for `OP_COPY` (Outlook 2013 adds `0xD` to `0x012C`, `0xEE49F1`–`0xEE49F9`; Outlook 2016 picks with `cmove`, `0x141007AC6`–`0x141007AD1`). The folder comes from the action's store and folder entry IDs (Outlook 2013 `0xEFCE63`, called at `0xEE4A4E`; Outlook 2016 `0x14102A68C`, called at `0x141007B5E`). |
    | `OP_REPLY` | `0xEE4A5B` | `0x141007936` | Opens the template (`IMsgStore::OpenEntry`, `0xEE4A87`, `0x141007972`), reads `PR_SUBJECT_W` (`0x0037001F`, `0xEE4A99`, `0x141007985`) and builds `0x0146` (`0xEE4B43`, `0x141007A5F`). |
    | `OP_DEFER_ACTION` | `0xEE4B8E` | `0x1410077A9` | Only data that starts with `n` (`0xEE4B91`, `0x1410077AD`). `atoi` of the data from offset 3 (`0xEE4B9E`, `0x1410077BA`); when it isn't `0`, `0x0136` with the text from offset 9 (`0xEE4BCA`, `0x1410077EA`). When the second character is `T` (`0xEE4C61`, `0x141007893`), `0x0130` with the text from offset 9, without a leading `;` (`0xEE4C89`, `0x1410078C0`). |
    | `OP_FORWARD` | `0xEE4CF2` | `0x14100763F` | `0x012E`; `0x0144` when flavor bits `0x1` and `0x2` are both set (Outlook 2013 adds `0x16` to `0x012E`, `0xEE4D06`; Outlook 2016 `0x141007654`); otherwise `0x0147` when bit `0x4` is set (`0xEE4D11`, `0x14100765B`). The address list is copied entry by entry. |
    | `OP_TAG` | `0xEE4E42` | `0x141007385` | `0x0131` when the fifth argument is set (`0xEE4E60`, `0x1410073AD`). Otherwise `PR_IMPORTANCE` (`0x00170003`) → `0x0137` (`0xEE4EBC`, `0x14100740F`); `PR_SENSITIVITY` (`0x00360003`) → `0x0138` (`0xEE4F43`, `0x1410074A3`); the Keywords tag, of any type but `PT_ERROR` and with a value count of `0` (`0xEE4FB9`, `0x14100751A`) → `0x0152`; `PR_POLICY_TAG` → `0x0153`. Any other tag adds nothing (`0xEE5158`, `0x141007BC6`). |
    | `OP_DELETE` | `0xEE50BD` | `0x141007336` | `0x012D` (`0xEE50D5`, `0x141007356`). |
    | `OP_DELEGATE` | `0xEE5158` | `0x141007BC6` | None: the loop goes on to the next action. |
    | `0`, `OP_OOF_REPLY`, `OP_BOUNCE`, `OP_MARK_AS_READ`, `0xC` | `0xEE510B` | `0x141007B69` | None. |

    Both routines carry the same 33 trace tags. The helpers that fill in each element's parameter weren't compared.
  * **The `0x0131` branch in earlier versions.**
    * Outlook 2010 RTM's routine (`0x309F61D1`) has it: it tests its fifth argument (`0x309F66ED`) and creates `0x0131` (`0x309F6709`). Its only direct caller is the rebuild routine (`0x30A22759`), which passes its own fifth argument (`0x30A2297E`, call at `0x30A22997`). That comes from the third argument of the server-rules method `+0x18` (`0x30A22E83`, vtable `0x30223CE4`, stored at `0x3015C6B3`), passed at `0x30A23034` (call at `0x30A23046`). The routine for "the server wins" (`0x30A043A6`, error `0x380065` at `0x30A04423`) calls that method with `0` (`0x30A043D5`–`0x30A043DD`). The three routines that create a server-rules object (calls of `0x3015C657` at `0x3015C570`, `0x30A06A47` and `0x30A073A3`) don't call it. Other virtual calls through slot `+0x18` weren't followed.
    * In Outlook 2013, the rebuild routine (`0xEF6E48`) reads its fifth argument (`0xEF6EF7`) and passes it on (`0xEF70A9`, call at `0xEF70B6`). It comes from the third argument of the server-rules method `+0x18` (`0xEF738D`, vtable `0x62D3E4`; Outlook 2016's `+0x30`), passed at `0xEF755B`. The routine for "the server wins" (`0xEF229A`, Outlook 2016's `0x141016620`; error `0x380065` at `0xEF2312`) calls that method with `0` (`0xEF22C5`–`0xEF22CB`). The three routines that create a server-rules object (`0x57154C`, `0xF128A1` and `0xF12C46`, through `0x5716B5`) don't call it. Other virtual calls through slot `+0x18` weren't followed.
* `PR_RULE_PROVIDER` is still `RuleOrganizer` (`0x1416DEE70`). When Outlook reads the server's rules, it still removes every rule whose `PR_RULE_NAME` (`0x6682001F`) starts with `#NET` (`0x14051D86C`). It compares the first 4 characters of `#NET FOLDERS#` through `Mso30Win32Client.dll` ordinal 114.
* **Provider name** (`0x14101AD90`): `RuleOrganizer`, then `2` from 1000000 (`0x14101AF37`–`0x14101AF4F`), then the "on this computer only" GUID as 32 hex digits (`0x140181790`).
* **ServerRule** (`+0xB4`) is set by the same six callers as in Outlook 2013 ([§2.5](#25-ruleheader)). **ServerRuleId**: the builder gives a rule the next number (`0x141020198`–`0x1410201A1`, counter at `+0x124`); the read pass (`0x1401A01F0`) resets the counter (`0x1401A022B`), raises it to the highest ID at offset 4 of the provider data (`0x14051D90A`), and finds the newest timestamp, starting from "none" `0x5AE980E0` (`0x1401A0225`, `0x14051D8F9`). Deferred action messages are matched by ServerRuleId for rules from 1000000 to `0x140000` (`0x14100365E`).
* **Timestamp comparison** (`0x1401A0060`): the same branches as Outlook 2013's ([§2.8](#28-rulesfooter)).
* **Stores without Exchange server rules.** When the rules table can't be opened as `IExchangeModifyTable` (`E_NOINTERFACE`, `0x14019F88D`), the rules object's state (`+0x80`) becomes `0x10` (`0x14019F983`), and the wizard tests it in the same places as Outlook 2013 (for example `0x141030794`, `0x14104581F`).
* **Flags from server rules.** The routine that rebuilds a rule from a server rule still copies `cb` − `0x18` bytes from offset `0x18` of the provider data into Flags (`0x141021517`–`0x14102152B`, stored at `0x14102188A`). Editing a rule with Flags bit `0x1` or `0x2` still clears all its Flags (`0x141049DD2`).
* **Hidden rules note.** The rules window still asks `ExchangeMailboxRules14` (`0x141047CA2`); there is no `ExchangeMailboxRules15` or `ExchangeMailboxRules16`.
* **Server form of `0x00DC`** (`0x141022CD8`): a content restriction on `PR_MESSAGE_CLASS` that ignores case, as in Outlook 2013.
* **Exchange assistants.** `OLMAPI32.DLL` still has the provider names `MSFT:TDX OOF Rules` and `MSFT:TDX Rules`, and `MAPIR.DLL`'s four Exchange assistant dialogs (15105, 15106, 15109, 15110) are identical to Outlook 2013's. `OUTLOOK.EXE` uses the names only in the deferred-action provider test (`0x141001A04`, names at `0x141001A8E` and `0x141001ABD`, next to `RuleOrganizer` at `0x141001A5F`).

### 11.4 Running client rules

* **Condition switch** (from `0x140FFF537`). A tree of comparisons instead of Outlook 2013's jump table.
  * Every ID from `0x0064` to `0x021F` falls into the same group as in Outlook 2013: 68 groups, including the shared case of `0x00E7` and `0x00E9`–`0x00ED` (`0x140FFF877`), which only calls the debug assertion helper (`0x140254FE0`) and then takes the default case.
  * The InfoPath elements keep their own cases (`0x00F4`: `0x140FFFA0A`; `0x0218`: `0x140FFFEFD`), but the form test both cases call (`0x14001DA48`) is now a stub that always returns `1`.
  * Outlook 2013's called a real test (`0xEE9508`, from its case at `0xEDE5BF`), which compares the message class with each parameter's. So in Outlook 2016 RTM "of the *specific* form type" never matches, and its exception never excludes a message.
  * Outlook 2019 folds the two cases into the default case and the case of `0x0064` ([§12.5](#125-running-client-rules)).
* **Action switch** (`0x141000112`, `0x012C`–`0x0153`, table `0x1410008E0`). The same groups as Outlook 2013. `0x012F`, `0x0146` share one case (`0x14100048A`), as do `0x0141`, `0x0143` and `0x0145` (`0x14100032F`). `0x0134`, `0x0135`, `0x013D`, `0x013F`, `0x0140`, `0x014D` and `0x014E` take the default case (`0x1410007D5`), so "perform a custom action" still doesn't run. "Start *application*" (`0x0149`, `0x1410006AB`) and "run *a script*" (`0x014B`, `0x1410006E0`) still have their own cases.
* `HrCleanupDAM` (`0x141001D74`, named by its debug messages) is unchanged. It reads the stale flags (`0x0E2E0003`, `0x141001E62`). When bit `0x1` is clear, it sets bit `0x2` (`0x141001ED8`), runs the deferred actions (`0x141002BB8`) and clears the bit again.
* **The run's loop** makes the same checks in the same order as Outlook 2013's (`0xEDDEFD`), at matching offsets:
  1. the mode is copied into the message (`0x141000C3D`; Outlook 2013: `0xEDDF3A`);
  2. before each rule, the abort flag (context `+0x1C`, `0x141000C57`; Outlook 2013: `+0x18`, `0xEDDF51`) and the abort test (`0x140181CEC`; `0x51C8E4`);
  3. for deferred actions, rules from 1000000 on are skipped (`0x141000C7B`; `0xEDDF71`);
  4. then the server tests of step 3;
  5. then rule method `+0x20` (`0x141000D2A`; Outlook 2013: `+0x10`, `0xEDE007`), the Enabled test of step 4.

  Every check of Outlook 2013's loop has its counterpart, so the steps that Outlook 2013 shares with Outlook 2010 are all there; then the conditions and actions (`0x140FFF408`, `0x140FFF144`; `0xEDE46D`, `0xEDEE04`).

  After the rule, the rules are marked to be saved when an action reported its own error (`0x141000DD6`; `0xEDE094`), and the run stops when the stop flag is set (context `+0x14`, `0x141000E3B`; Outlook 2013: `+0x10`, `0xEDE0FB`).

  At the end the rules are saved if needed (`0x14101864C`, at `0x141000F7F`; Outlook 2013: `0xEF155D`, at `0xEDE10F`).
* **The run** (`0x141000BE0`, reached through `0x141000FD8`) asks whether the rule can run on the server (`0x14101A730`), reads the online bit of the MAPI offline state (`0x14012D1A0`, through `0x1400596AC` and `0x1400596D0`), and makes the move-or-copy check (`0x141016800`), in that order. The action loop sets RunError after each action through rule method `+0x90` (`0x140FFF1BA`, method `0x14101A8A8`).
* **Event test** (`0x14100E0C4`): the run mode is at message `+0x190`; event bit `0x1` matches modes `0` and `4`, bit `0x4` modes `2` and `4`.
* **Triggers.** The run entry (`0x141000FD8`) has four callers, as in Outlook 2013, and each builds the run's context (`0x140FFEE8C`) with the same mode: new mail `0` (`0x140649C54`), a sent message `2` (`0x1405374C3`), deferred action messages `0` or `4` (`0x1410037B7`–`0x1410037BF`) and the folder run `4` (`0x141063FBE`).
* **Deferred actions.** The retest (`0x141000980`, called after the ServerRuleId match) retests the client-only conditions and exceptions other than `0x00EF`, and the RSS ones `0x00F5`, `0x00F7`, `0x0219` and `0x021B`. The Run Rules Now folder run has the same trace tags as Outlook 2013's (`0x141063580`, `0x141063AC0`).
* **Condition tests.** Words (`0x141014750`, `Mso30Win32Client.dll` ordinal 43 with mode `1`); account (`0x14100EB68`, by the account's `PROP_ACCT_MINI_UID` (`0x00030003`)); address book (`0x141011CE0`, with `PR_SENDER_EMAIL_ADDRESS_W`, `PR_EMAIL_ADDRESS_W` and `PR_ADDRTYPE_W`); Alert E-mail (`PR_TRANSPORT_MESSAGE_HEADERS_W` searched with `wcsstr`, `0x14100EB3A`).
* **Actions.** Scripts still report error `0x1E025C` (`0x14100072A`); the follow-up action (`0x141012220`) has the same branches and sets the same properties as Outlook 2013's ([§2.9](#29-parameters)).

### 11.5 Import

`OUTLOOK.EXE` exports no rules function (none of its 74 exports is about rules), and has no `ImportRules`, `impmail` or `HrImportRules` string. So Outlook 2016 still can't import Outlook Express or Windows Mail rules ([§10.5](#105-import)).

### 11.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2013's:

* **Unchanged:** the client/server prompt (234), the main window (2300) and 2301–2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Run Rules Now (2330), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361). The dialogs that changed are message and reading-pane layouts (for example 1200, 1330 and 1521, where a `RichEdit20WPT` control is replaced), and the welcome dialog (13000), which now names Outlook 2016.
* **Element texts:** "perform %s", "start %s", "run %s", "with a relevance %s", "add %s to relevance", "apply retention policy: %s" and the InfoPath "of the %s form type" are all still there.
* `outlklr.cab` no longer has Outlook 2013's index files (`OUTLLIBR.DLL.IDX_DLL_1033`, `OUTLLIBR.REST.IDX_DLL_1033`).

### 11.7 The 2021 update

The ISO's `updates/outlook-x-none.msp` holds a cabinet with `OUTLOOK.EXE` 16.0.5149.1000 (22 March 2021). Its title names "KB2345678", which isn't a real update number, but the files themselves are signed by Microsoft. The cabinet stream was read out of the patch's compound file and unpacked with `cabextract`. Compared with RTM:

* **The same format.** The version table (`0x14181EFF0`) and the 104 element definitions (from `0x1417111D8`) are the same, and no code uses `0x150000`. The constructor still sets WriterVersion's index from stamp `0` (`0x1401A06F8`, `0x1401A0711`).
* **The same switches.** The condition switch (`0x14101EFA7`), the action switch (`0x14101FBF3`), the server action switch (`0x14103FA3E`) and the parameter factory (`0x1410458F0`) put every ID into the same groups as RTM's. The handlers for "start *application*" and "run *a script*" (`0x141020164`, `0x1410201A3`) are the same as RTM's.
* **Unsafe actions** (new). The update reads the registry value `EnableUnsafeClientMailRules` under Outlook's `Security` key (descriptor `0x1417F4148`, kept at `0x141E6F468`). It reads it once and caches the result (`0x141045603`, cache at `0x141E8EEC4`).
  * RTM has no such value.
  * The definition method "may this element be used" (`0x1410455C4`) now refuses "start *application*" (`0x0149`) and "run *a script*" (`0x014B`) unless the value is non-zero, as well as "perform a custom action" (`0x013F`) as before.
  * Outlook 2010's later updates did the same ([§9](#9-outlook-2010), [Running §6](Running.md#6-unsafe-actions)).
  * **In the wizard**, the element list (`0x141058C50`) asks this method first (`0x141058CD6`) and leaves out an element it refuses, even when the rule already contains it. So the wizard no longer offers either action.
  * **In the rule serializer** (`0x14103939C`), rule method `+0x30` (`0x141036450`) checks every element of the rule with "may this element be used" and argument `0`. When saving, a rule that fails is written with RunError `1` (`0x141039647`). When loading, a rule that fails gets its RunError bit set (`0x141039BB8`, through the new rule method `+0x98`, `0x14103A490`). The rule vtable (`0x141710F00`) has one more slot than RTM's, for that setter. The serializer writes the same fields.
  * **A new definition method** (`+0x30`, `0x141045678`) returns true for exactly `0x013F`, `0x0149` and `0x014B`, which it picks out with the bit mask `0x1401`.
    * The definition vtable (`0x141712560`) has one more slot than RTM's for it.
    * In the update it is reached through a new rule method (`+0x38`, `0x141036414`, in the rule vtable `0x141710F00`), which goes through the rule's elements (`+0x38`) and returns true if any element answers true, as Outlook 2019's `0x141572978` does.
    * The update has neither of Outlook 2019's diagnostic events (`0x4FBB`, `0x4FBC`).
    * The callers of rule method `+0x38` are virtual calls, and none was found. No vtable other than the rule vtable places the method (at `0x141710F38`). Of the 79 calls through slot `+0x38` in the rules code (`0x140FF0000`–`0x141080000`), only one passes no arguments and tests a true or false result (`0x141067258`), but it isn't made on a rule.
    * That call is in `0x1410671AC`, slot `+0x170` of the Rules Wizard's page class (vtable `0x1417152E0`, constructor `0x14106684C`) and of its three subclasses, which are the four vtables that hold it (at `0x141715450`, `0x141713760`, `0x141712EA8` and `0x141713B18`): the conditions page (dialog 2303, constructor `0x1410572DC`, vtable `0x1417135F0`), the actions page (2304, `0x14104F748`, `0x141712D38`) and the exceptions page (2305, `0x141058BF0`, `0x1417139A8`).
    * The method goes through the items of the page's list box (`LB_GETCOUNT`, `0x1410671E4`).
      * Each item holds an element definition (`[rsi + 0x10]`, vtable `0x141712560`), whose ID (`+8`) it compares with `0x0142` (`0x1410672A4`).
      * For each checked item it calls two definition methods.
        * Method `+0x40` (`0x1410453E0`) gets the version the element needs (method `+0x60`, RTM's "version needed" `+0x58`) and raises the rule's version (the low 24 bits of `+0x98`) when it is lower, to at least 970102 (`0x141045441`–`0x141045469`).
        * Method `+0x38` (`0x1410456C4`, RTM's `+0x30`) is the "permanently delete it" (`0x014A`) check, which asks with message `0x380052`.
    * When both return true, it calls `0x141036868` with the rule and the definition. That routine adds an element for the definition to the rule. It first looks for one in the rule's element list (`+0x38`, `0x141036560`) and returns `1` if there is one. Otherwise it creates the element (`0x58` bytes, constructor `0x14103BA40`, vtable `0x141711048`), which holds the definition at `+8` and the rule at `+0x10`. It gives the element a copy of the parameter the definition holds at `+0x38`, through the parameter's copy method (slot `+0x30`), and appends it to the rule (`0x141036AE4`).
    * So the wizard's pages don't use the unsafe-element method. In Outlook 2019 the method (`0x141586690`) is called by a routine that finds a rule's unsafe elements (`0x141572978`, [§12.3](#123-definitions-and-parameters)). No such routine was found in the 2016 update.
* **The rest of the rules code.** Every function from `0x140FF0000` to `0x141080000` in RTM that carries a trace tag (417 functions, with their split-off parts) was matched with the update's by its tags, and all 417 were found.

  364 have the same constants and the same number of calls. 39 others differ only in field offsets, shifted by `0x10` or `0x20` (for example `0x14103E4C8` → `0x14105EB50`: `0x1308` → `0x1318`); **[Inferred]** an object of the Rules and Alerts dialogs grew.

  The other 14 are:

  * the condition switch (`0x140FFF4FC` → `0x14101EF6C`, re-encoded, with the same groups as above);
  * the action loop (`0x1410000B0` → `0x14101FB20`, which gains the refusal of unsafe actions, error `0x380043`);
  * the deferred-action retest (`0x141000980` → `0x141020438`, one offset);
  * `0x1410084BC` (two data references);
  * the header loader (`0x141017FE8` → `0x141037B40`, one more call);
  * the rule serializer (`0x14101980C` → `0x14103939C`, the RunError marking above);
  * `0x14101CB74`, `0x14101D7D4`, `0x141027D98`;
  * the address parameter's serializer (`0x141028340` → `0x14104809C`);
  * four routines next to the document-property parameter's (`0x141029FB0`, `0x14102A68C`, `0x14102AC94` and `0x14102B90C`, which indexes its records).

  `0x14102A68C` (→ `0x14104A4DC`) almost doubles in size. Three of the four are the folder parameter's. They carry the trace tags of Outlook 2010's folder routines, which Outlook 2010's update changes in the same way ([§9](#9-outlook-2010)): `0x14102AC94` is the folder parameter's serializer, `0x14102A68C` is the routine the read-back calls with a move or copy's store and folder entry IDs ([§11.3](#113-exchange-server-rules)), and `0x141029FB0` is Outlook 2010's `0x309ECA14`. They gain the same kinds of error checks as there, with `MAPI_E_CORRUPT_DATA` (`0x8004011B`), `E_INVALIDARG` (`0x80070057`) and new trace values from `0x0262140A`. `0x14101CB74` carries the trace tags of Outlook 2010's `0x30A0A8A9`, which sets a rule's RunError bit. The other changes:
  * `0x14101CB74` (→ `0x14103C764`) sets or clears a rule's RunError bit (bit `0x10` of `+0x9C`) from rule method `+0x48` (the update's `+0x50`). The update also sets it when rule method `+0x30`, with argument `0`, says that one of the rule's elements may not be used (`0x14103C795`–`0x14103C7B6`), as Outlook 2010's update does.
  * `0x14101D7D4` (→ `0x14103D3D8`) makes a one-entry address list from a message's sender. It reads `PR_SENDER_ADDRTYPE_W`, `PR_SENDER_NAME_W`, `PR_SENDER_EMAIL_ADDRESS_W`, `PR_SENDER_ENTRYID` and `PR_SENDER_SEARCH_KEY` (tags at `0x14181F088`), stores them as `PR_ADDRTYPE_W`, `PR_DISPLAY_NAME_W`, `PR_EMAIL_ADDRESS_W`, `PR_ENTRYID` and `PR_SEARCH_KEY` (`0x14181F0A0`), adds `PR_RECIPIENT_TYPE` `1` (`MAPI_TO`, `0x14103D541`), and passes the list to `IAddrBook::PrepareRecips` (slot `+0xF8`, `0x14103D5D8`).
    * When the message lacks one of the properties, RTM fails if its fourth argument is set, and otherwise leaves that property out (as type `PT_ERROR`).
    * The update also fails when the missing property is `PR_SENDER_ENTRYID` and update `0x2F` is on (`0x14103D4F0`–`0x14103D50E`).
    * It asks that through `0x14103E080`, which caches the answer of `OLMAPI32.DLL`'s export `FIsUpdateMonthEnabled` (`0x1407D4F38`, which counts a missing export as on).
    * Its callers are `0x1410269E4` (→ `0x141046730`; RTM's call at `0x1410273E1` passes `1`), which fills a rule's elements from a message (it tests `0x00CB` and reads `PR_IMPORTANCE`, `PR_SUBJECT_W` and `PR_SENSITIVITY`), and `0x141033558` (→ `0x141053B80`; calls at `0x141033BED` and `0x141034024` pass `0`), which reads `PR_MESSAGE_FLAGS` and `PR_NORMALIZED_SUBJECT_W`. **[Inferred]** Both make rules from a selected message.
  * `0x141027D98` (→ `0x141047AE4`) is the address parameter's copy method (slot `+0x30` of its vtable `0x1416CD1A8`, constructor `0x141027AB4`, which the factory uses for kinds `1` and `2`). It copies the address list entry by entry, then MatchAny and IsCc. When copying an entry fails, the update frees the partly copied list (`0x141047CB4`); RTM leaves it allocated.
  * `0x1410084BC` (→ `0x141027F78`) is unchanged: only the addresses of the two small tables it reads moved, and their contents are the same. It handles conditions on single properties, such as `PR_SENT_REPRESENTING_NAME`, `PR_IMPORTANCE`, `PR_MESSAGE_CLASS`, `PR_MESSAGE_TO_ME` and `PR_TRANSPORT_MESSAGE_HEADERS`, when a rule is rebuilt from a server rule: the rebuild routine (`0x141021414`) calls its caller (`0x141009BFC`) at `0x14102173B`, just before it calls the action read-back (`0x1410071DC`, at `0x14102176D`).
  * The address parameter's serializer has the same calls and constants; only registers and stack offsets differ.
  * `0x14102B90C` (→ `0x14104BF24`) gains checks that stop Outlook (`_invalid_parameter_noinfo_noreturn`) when a record count or index read from the stream would overflow 32 bits.
  * **Functions without trace tags** (`untag64.py`). The 1370 functions in that range without a trace tag were paired with the update's through the code that refers to them: direct calls and function addresses at matching places in functions already paired, neighbouring slots in pointer tables, and code that is the same, alone or with its constants masked, apart from addresses.

    1186 were paired. 1054 have the same instructions apart from addresses, 57 have the same constants and calls, and 65 differ only in constants, all field offsets like those above.

    Of the other ten, two differ only in data placed inside the code, and one only in field offsets. `0x141024AF4` (→ `0x1410447B8`) now asks about update `0x2F` too (`0x1410448B3`, `0x1410448CD`). `0x140FFAF74`, `0x140FFB44C`, `0x140FFB828` and `0x140FFCDB8` gain tests or calls (for example at `0x14101A6E5`, `0x14101ABE0` and `0x14101C42E`).

    They lie in this range, but they aren't rules code: every caller is elsewhere in `OUTLOOK.EXE`. `0x140FFAF74` is reached from `0x140FFAED0`, called at `0x1405301F7`, `0x140D1EBE8`, `0x140E534A6` and `0x140E5375D`; `0x140FFB828` from `0x140FFB780`, called at `0x1405302AC` and `0x140E53558`; `0x140FFB44C` is called at `0x140B8BEE1`, `0x140B8C050` and from `0x140FFAF74`; and `0x140FFCDB8` at `0x140B88235`, `0x140B887B3`, `0x140C78B32` and from `0x140FFD028`, which `0x14076D6EF` calls. So they weren't traced further.

    The two pairs that looked mismatched are these:
    * `0x14101549C` (→ `0x141034F58`) is paired correctly: both condition switches call it at the same place. It is the test of `0x00E1` ("received *in a specific date span*", the case at `0x140FFF92E`). The update changes it (below).
    * `0x14102A088` was paired wrongly with `0x141049D20`. It is the folder parameter's routine that frees its two entry IDs (`+0x18`, `+0x28`), called by the class's destructor (`0x141029F2C`, vtable `0x1417E0948`) and by `0x14102A68C` and `0x14102AC94`. The update's routine is `0x141049EC8` (called at `0x141049CB7`, `0x14104A5B3`, `0x14104B17F` and `0x14104B25E`). It also sets `+0x50` to `1` and empties the member at `+0x40` (`0x141049ED0`–`0x141049EDB`) before freeing the two entry IDs.
  * **The date-span test** (`0x14101549C` → `0x141034F58`). Both versions convert the message's received time (`FILETIME` at `+0x2A8` of the message's data) to minutes, read the TimeParameter's HasAfter, After, HasBefore and Before (`0x14102DCE4`, from `+0x10`, `+0x18`, `+0x14` and `+0x1C`), and match when the time is not before After and not after Before, for each bound that applies.

    **New:** when update `0xD` is on (`OLMAPI32.DLL`'s `FIsUpdateMonthEnabled`, through `0x140254CCC`, `0x141034F85`), the update first converts the time with `0x140390A34` (`0x141034F9B`), from UTC to this computer's local time.

    `0x140390A34` passes two zones to `0x14039423C`: first UTC (`0x140054D50` returns `0x141762120`, an all-zero zone in `.rdata`), then the local zone (`0x14001E1F4` refreshes it with `GetTimeZoneInformation`, at `0x14025362A`, and returns `0x141DC0920`). `0x14039423C` adds the first zone's bias to the time (`0x140394297`–`0x1403942A3`) and subtracts the second's (`0x1403942A7`, `0x1403942C1`). For each zone it uses the daylight or the standard bias, as applies at that time (`0x1400313B0`).

    RTM's routine also made three date objects (`0x140029278`) that the comparison doesn't use; the update doesn't.

    The other 184 (6417 instructions; 25 of them longer than 100 instructions) couldn't be paired. Of those 25, 17 are near-copies of one routine that differ only in field offsets (`0x141059C20`–`0x14105B828`). Their text with all constants masked (`shape64.py`) has two shapes, which 19 and 2 functions of RTM's range have, and so do 19 and 2 of the update's (for example `0x14107A2C0` and `0x14107B600`). So they differ at most in constants. Of the other eight, four are called only from outside the rules code (`0x140FF0610`, `0x140FF2E64`, `0x140FFC1A4` and `0x140FFD908`, called at `0x140510C48`, `0x14052CCCE`, `0x1409D1F56` and `0x14073BF31`), and four are reached only through pointer tables (`0x140FF648C`, `0x140FF856C`, `0x140FFA1FC` and `0x14104DDF0`, at `0x1416C84B8`, `0x1416C9438`, `0x1416C8658` and `0x1416D0450`).

    These eight and the 159 shorter ones were then looked for anywhere in the update's `OUTLOOK.EXE` by their instruction text with addresses masked (`textpair.py`):
    * **The same code exists in the update.** 9 have exactly one function with the same text, among them five of the eight: `0x140FF0610` → `0x14100F9A8`, `0x140FF2E64` → `0x1410121F8`, `0x140FF648C` → `0x141015924`, `0x140FFC1A4` → `0x14101B7D0` and `0x140FFD908` → `0x14101D320`. 143, most of them short (2428 instructions in all), have the same text as several of the update's functions, so which one is their partner isn't known, but their code is in the update unchanged.
    * **Seven differ only in constants:** `0x14104B7E8`–`0x14104B980`, 19 instructions each, reached only through the table at `0x1416D0278`–`0x1416D0338`.
    * **Seven don't match.** Six were paired through their pointer tables (`ptpair.py`: the update's copy of the table is the one that holds the partners of the neighbouring slots) or through their caller, and compared (`mdiff.py`):
      * `0x140FF856C` → `0x141017A04` (slot `0x1416C9438` → `0x14170EB98`). RTM shows message `0x37001F`/`0x370020` (style `0x212`, option `0x20`) when a value it reads is `2`. The update first, when update switch `0xA` is on (`0x141017AC3`) and the value `ForceWarnAboutExternalContent` under a `Preferences` key is non-zero (descriptor `0x1417F4A00`, `0x141017AE0`), shows the same message with style `0x210` and without the option (`0x141017B0E`). **[Inferred]** It is Outlook's warning about external content, not rules code.
      * `0x140FFA1FC` → `0x1410196F8` (slot `0x1416C8658` → `0x14170DDB8`). When update switch `0x24` is on (`0x141019763`), it calls method `+0x88` of the interface it asked for (IID `0x1416E2090`) instead of the older path, with a new error tag (`0x30303030`).
      * `0x14104DDF0` → `0x14106E4C0` (slot `0x1416D0450` → `0x141715C80`). Where RTM stops Outlook when an object pointer is null (`0x14104DE2F`, a write to address `0` and `int 0x29`), the update reports trace tag `0x7A0720` (`0x14106E4FC`) and returns null.
      * `0x140FF94A8` → `0x141018998` (slot `0x1416C9478` → `0x14170EBD8`). The update checks a pointer for null first and calls slot `+0x298` instead of `+0x290`.
      * `0x140FFA7AC` → `0x141019CF4`, called at the same place in `0x140FFB44C` → `0x14101AA54` (`0x140FFB5CB` → `0x14101ABD3`). When update switch `9` is on, the test that sets bit `0xF` also compares a value with the word at `+0x5A`, as well as with `+0x58`.
      * `0x1410258E0` → `0x1410455C4` is the definition method "may this element be used", described above. (The table search gives `0x141045678`, because the update's definition vtable has one more slot.)

      The seventh, `0x140FFCD28`, is called only from outside the rules code (`0x140456FDA`, in `0x140456CDC`). Its partner is the function before `0x140FFCDB8`'s partner, `0x14101C354`, which is called at the matching place (`0x140454C42`). The only difference is one added call (`0x14101C3CB`) to `0x14101E298`, which reads a setting once (`0x1407D4F38` with `0x31`) and caches it; the result isn't used there. So all 167 are accounted for.
    * `0x1410008DF` isn't the start of a function in the update's function table; it is part of another function.

  Code outside that range wasn't compared.

### 11.8 Unchanged from Outlook 2013

These were checked and are the same as in Outlook 2013:

* **Format:** the G0 test, the cap at `0x140000`, the header's fields and the version checks on the footer, the rule fields and their state bits, the serializer modes, rules kept unparsed above `0x140000`, the Download Options rule, the element reader, the save loop and Export Rules' four types ([§11.1](#111-format)).
* **Element definitions**, the **parameter kinds and classes**, the **availability** tests for `0x0137` and `0x0153`, and the version-needed table ([§11.2](#112-definitions-and-parameters)).
* **Server rules:** the actions, the read-back of `0x0152` and `0x0153`, the removal of `#NET` rules, the provider name, ServerRule and ServerRuleId, the timestamp comparison, the Flags copied from provider data, and the Exchange assistants ([§11.3](#113-exchange-server-rules)).
* **Running rules:** the condition and action groups, the run's checks, RunError after each action, the event test, deferred actions, `HrCleanupDAM` and the condition tests ([§11.4](#114-running-client-rules)).
* **The dialogs** and element texts ([§11.6](#116-rules-and-alerts-dialogs)).

Also checked: the four triggers and their modes, the server form of `0x00DC`, the parameter base class's vtable (no getter or setter for Reserved), and the follow-up action, the document-property dialog and the matcher, each compared with Outlook 2013's by their reachable code (trace tags, constants and branches).

## 12. Outlook 2019

The ISO (`Microsoft.Office-x64.v2019.iso`) is not a Microsoft image either. It is a repack of 64-bit Office 2019 with an "activator", which was not run. Nothing from it was run.

Office 2019 installs through Click-to-Run, so the files are not in cabinets. They are stored in `Office/Data/16.0.12026.20320/stream.x64.*.dat`, and the platform manifests (`Stream.Platform*.man.xml`) list each file's pieces as `<Range>` entries. Each entry gives the piece's offset and length in the file and in the stream, and the SHA-256 of the stored bytes. Each file was rebuilt from its ranges, inflating the ones stored with zlib. Every range's hash and the hash of the whole file matched the manifest, and every file carries a valid Microsoft Authenticode signature.

The findings come from `OUTLOOK.EXE` 16.0.12026.20320 (4 October 2019), `OLMAPI32.DLL`, and the English resources `OUTLLIBR.DLL` and `MAPIR.DLL`. The license names in the stream mention `Outlook2019R` (retail).

`OUTLOOK.EXE` is again an x64 image based at `0x140000000`, but every address differs from Outlook 2016's. Functions were matched to Outlook 2016's in the same way as before: by their ULS trace tags, which are the same as Outlook 2016's, by their constants and strings, and by comparing the code reachable from them. Each switch was compared by sending every ID through both versions' code.

Virtual calls now go through Control Flow Guard: the code loads the slot (`mov rax, [rax + slot]`) and calls a guard routine (`call [0x141BA98A8]`).

`MSO.DLL` is split differently again. The delay imports are `MSO.dll`, `Mso98Win32Client.dll`, `mso40uiWin32Client.dll`, `Mso30Win32Client.dll` and `Mso20Win32Client.dll`, and the ordinals have changed: the 4-character compare is now `Mso30Win32Client.dll` ordinal 1357 (Outlook 2016: 114).

Outlook 2019 reads and writes the same layout as Outlook 2016. It still writes stamp `0x140000`, and no code uses `0x150000`. What changed:

* the header's Inbox Assistant fields and the footer's Unknown are now kept as `0` or `1` ([§12.1](#121-format));
* a second hidden message, `IPM.RuleOrganizer.ClientRules`, read and written in a new serializer mode `8`, behind two feature flags ([§12.2](#122-the-clientrules-message));
* new ServerRuleIds fill gaps first, and a rule without one is matched to its server rule by `PR_RULE_SEQUENCE` ([§12.4](#124-exchange-server-rules)).

The unsafe-action checks of Outlook 2016's 2021 update are already here ([§12.3](#123-definitions-and-parameters)). [§12.8](#128-unchanged-from-outlook-2016) lists what was checked and found unchanged.

### 12.1 Format

* **Version table** (`0x141E9A4C0`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010–2016. No code uses `0x150000`. The only `0x160000` constants (`0x140427C50`, `0x14113718A`) are in code that has nothing to do with rules.
* **Header** (load `0x141573DD4`, trace tag `0x6F756F65` at `0x141573E4A`; save `0x141574EF8`; copy `0x141573618`). The loader reads the same fields in the same order as Outlook 2016's.
  * A first u32 with a top-four bit set is G0, read as 970102 (`0x141573E61`); a stamp above `0x140000` is read as `0x140000`.
  * WriterVersion is at `+0x74`, and the loader recomputes its index when needed (`0x141573F02`–`0x141573F24`).
  * It discards Unknown1 and the two server settings, and keeps Unknown2 (`+0x3C`), Unknown3 (`+0x40`), ClearCategoriesRuleCreated (`+0x34`), ExtraData from 1000000 (`+0x80`) and the footer Timestamp (`+0x44`, `0x14157422A`).
  * It reads TemplateDirectory only up to 260 characters (`0x104`).

  Two things changed:
  * **The Inbox Assistant fields are now bytes** (`+0x38`, `+0x39`). The loader stores `1` for any non-zero value and `0` otherwise (`0x14157401A`, `0x141574047`), and the saver writes them back as `0` or `1` (`0x1415751B3`, `0x1415751EB`). Outlook 2016 kept them as 32-bit fields and wrote back what it read.
  * **The footer's Unknown is now a byte** (`+0x48`). The loader stores `1` for any non-zero value (`0x141574277`) and the saver writes `0` or `1` (`0x14157544D`).
  * The saver still writes Unknown1 and both server settings as `0`. The copy routine copies every header and footer field, ExtraData included (`0x141573764`).
  * A search of the rules code for functions that use `+0x3C`, `+0x40` or `+0x48` together with WriterVersion (`+0x74`) found only the loader, the saver, the copy routine and the constructor. So Outlook 2019 also only preserves Unknown2 and Unknown3, and the footer's Unknown, apart from making it `0` or `1`.
* **New rules** get `0x0190` ("apply this rule *after the message arrives*") and then `0x0064` ("for each *message*") first, each with value `1` (`0x141573BCC`: `0x141573BED`, `0x141573C3D`; the same 12 callers as the rule constructor).
* **New profiles** (constructor `0x140343A30`) get stamp `0x140000` (`+0x70`), WriterVersion index 0 (the index of stamp `0`, `0x140343AC1`), both Inbox Assistant fields `1` (one 16-bit store of `0x101`, `0x140343A6B`), and `0` for everything else (the object is zeroed when allocated).
* **Rule** (`0x141575B24`). The same fields in the same order. The state is at `+0x94` (Enabled `0x8`, RunError `0x10`) and VersionStamp at `+0x90`.
  * New rules start at 1000000 with state `9` (`0x141571D91`, `0x141571DC6`).
  * The serializer splits the name at the first tab (`wcschr`, `0x141575C15`), writes ServerRule (`+0xAC`, `0x141575D76`), writes Flags (`+0xA8`) from 970812 (`0x141575D9C`), and writes ServerRuleId (`+0x98`) from 1000000 or in mode `0`.
  * Rules above `0x140000` are kept unparsed.
  * The Download Options rule has no element list only at exactly 1100000 (`0x1415760BC`).
  * Errors in rules with Flags `0x1`/`0x2` are tolerated (`0x1415760CE`).
  * **New:** loading in mode `2` or mode `8` clears ServerRuleId and sets the rule's server sequence (`+0x9C`, [§12.4](#124-exchange-server-rules)) to −1 (`0x141575DFC`–`0x141575E09`). Outlook 2016 cleared ServerRuleId in mode `2` only.
* **Rule list** (`0x141576340`). In modes `0` and `8`, it writes every rule except those with state bit `0x20` or `0x40` (`0x1415763C7`), as Outlook 2016 does (`0x14101A0A3`). In other modes it gives each rule the target stamp for the length of the write and leaves out the rules that can't be written at it. When loading in mode `8`, it keeps only the rules that the test `0x141572A4C` rejects (`0x14157662E`, [§12.2](#122-the-clientrules-message)).
* **Elements** (`0x141579690`): at 970812 at most one parameter (`0x14157973D`); `0x00EA` is read as `0x00EB` (`0x141579830`); any other unknown ID fails with `0x00380069` (`0x141579860`). The element list (`0x1415754C0`) writes `0xFFFF` and the class name for the first element (`0x1415755F1`), `0x8001` for the others (`0x14157572C`), and the null tag for an empty slot (`0x14157555D`).
* **Saving** (`0x1415742B8`). The save loop deletes a rule when its state bit `0x2` is set (`0x1415744E4`), when the junk-mail test (`0x1415769E8`: Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`) matches, or when its name starts with `#NET` (`0x141574509`–`0x141574514`, through `Mso30Win32Client.dll` ordinal 1357).
* **Modes.** The store's rules are loaded in mode `0` (`0x1407CFC45`) and saved in mode `0` (`0x14157467C`). Import Rules loads in mode `2` (`0x1415AB17A`, after `OpenStreamOnFileW`) and Export Rules saves in mode `4` (`0x1415AAE6B`). **New:** the `ClientRules` message is saved in mode `8` (`0x141574A8D`) ([§12.2](#122-the-clientrules-message)).
* **Export** (`0x1415AAAD0`). Four file types, as before: 970812, 980413, 1000000, and the stamp at WriterVersion's index, capped at `0x140000` (`0x1415AAD02`). It has the same five trace tags as Outlook 2016's and the same messages, including the one for an incomplete description (`0x38003F`, `0x1415AAB60`) and `0x380030` (`0x1415AACBF`). Where Outlook 2016 calls its `#NET` name test and a debug assertion (`0x14101A668`), Outlook 2019 inlines the test and calls the assertion through `Mso20Win32Client.dll` ordinal 154 (`0x1415AABC0`–`0x1415AABCF`).
* **Upgrades.** The upgrade routine (`0x141576E84`) has `0x140000` built in. A routine calls it (`0x1415A3A90`), and a test next to it checks whether WriterVersion is `0x140000` or above (`0x1415A3A74`). **[Inferred]** These are "Upgrade Now" and the test that disables it, as in Outlook 2016. The prompt for rules below 1000000 (`0x1415C2AB8`, message `0x390030` at `0x1415C2B04`) works as before: Yes (`6`) raises the rules, and Cancel fails with `MAPI_E_USER_CANCEL` (`0x80040113`). It has three callers.
* **No migration of older rules** and **no "Clear categories" rule**: `OUTLOOK.EXE` has neither the `.RWZ` name nor `AcceptCategories`.

### 12.2 The ClientRules message

Outlook 2019 knows a second rules message class, `IPM.RuleOrganizer.ClientRules` (`0x141B7DF68`), next to `IPM.RuleOrganizer` (`0x141B7DF88`). The routine that searches a store for its rules message (`0x1402B3050`) looks for the `ClientRules` class instead when bit `0x20` of its flags is set (`0x1402B30D1`, `cmove` at `0x1402B30E3`). The message is read and written with the same stream format, in serializer mode `8`. Everything about it depends on two feature flags, `0x45` and `0x46`, which Outlook asks through `OLMAPI32.DLL`'s `FIsFeatureEnabled` (`0x18007ED50`, which takes IDs up to `0x2AF`).

**The feature flags.** `OLMAPI32.DLL` keeps one 32-byte record per feature ID in a static table at `0x180637FB0` (`0x2B0` records, `0x5600` bytes). A record holds a flags word (`+0`), an optional callback (`+0x8`), the feature's name as a UTF-16 string (`+0x10`) and a second ID (`+0x18`, `0xFFFFFFFF` for none).

The feature object's constructor (`0x1800F5FB8`) points at this table and copies each record's flags word into a cache (`0x1800F6094`–`0x1800F60BA`).

The lookup (`0x18007EE80`) returns a cached answer if it has one. Otherwise it asks Office's settings for the feature by name (`0x180083D4C`, through `Mso20Win32Client.dll` ordinal 2477, the same getter `OUTLOOK.EXE` uses for `EnableUnsafeClientMailRules`).

The setting's default comes from bit `0x1` of the flags word: the descriptor's default method (`0x180131F40`) returns `flags & 1`, and a feature without a name gets `flags & 1` directly.

The two records Outlook uses are:

| ID | Record | Name | Flags | Default |
|---|---|---|---|---|
| `0x45` | `0x180638850` | `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` | `1` | on |
| `0x46` | `0x180638870` | `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` | `0` | off |

Neither record has a callback or a second ID. So, unless Office's settings say otherwise, Outlook 2019 runs with `0x45` on and `0x46` off: it writes rules to the server through the new routine below, but it doesn't use the `ClientRules` message.

**Where Office's settings come from.** `Mso20Win32Client.dll` was rebuilt from the same Click-to-Run stream (`root\vfs\ProgramFilesCommonX64\Microsoft Shared\OFFICE16\Mso20win32client.dll`, 16.0.12026.20312, signed by Microsoft; its SHA-256 matches the manifest). It was only read, never run.

* **Ordinal 2477** (`0x1800410C0`) is `AB_t<bool>::GetValue`, the boolean getter of Office's experimentation framework, which works with "feature gates" and "flights". Its own log messages name it (`0x180041DB0`, `0x180041F06`).
* **A cached answer** is returned at once: when the setting descriptor's byte `+0x28` is set, the getter returns its byte `+0x29` (`0x18004117F`–`0x18004119A`).
* **The flight name.** Otherwise it turns the feature's name into a flight name. It lowercases the name, hashes it with 64-bit FNV-1a (`0x180041873`), folds the hash to 60 bits and writes it as `of` and 13 characters from `abcdefghijklmnopqrstuvwxyz123456` (`0x1800418B3`–`0x1800419C5`).
* **The lookup.** It passes the name and the flight name to the framework's lookup (`0x18003F600`, called at `0x180041B6B`) and keeps the answer in the descriptor (`0x180041CF5`, `0x180041CFE`). On its first use the lookup loads the key `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common\FeatureFlightMapping` (key descriptor `0x1803E5268`, at `0x18003F702`), under a subkey whose name the framework supplies. If the framework has no value, the descriptor's default applies (`flags & 1`, above).
* **The framework's other keys.** The DLL names its registry keys in a tree of descriptors (name, length and parent).
  * Those of the framework are all under `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common`: `Experiment`, `ExperimentConfigs` (with `Ecs`, `ExternalFeatureOverrides`, `FirstSession`, `SDXInfo` and `Tas`), `ExperimentEcs` (with `Overrides` and `UserIdMapping`), `ExperimentTas` and `FeatureFlightMapping`.
  * Two more are under `HKEY_LOCAL_MACHINE\Software\Microsoft\Office\Common`: `Experiment` and `ExperimentDogfood`.
  * None is under `Software\Policies`.
  * The DLL also has the client for Microsoft's Experimentation and Configuration Service (ECS), with strings such as `EcsConfigResponseData`, `ETag` and `Expires`. **[Inferred]** The `Ecs` keys cache the configuration it downloads.
* **External overrides.** `ExperimentConfigs\ExternalFeatureOverrides` has one subkey per application, named from the table at `0x1803F9958` (`Outlook` for Outlook). A value named after the feature turns it on when it is `true` (`0x18038C214`, through `0x18038C0D0`). But only the exports 2462, 2703 and 2793 read it (`0x18038C430`, `0x18038C170`, `0x18038C210`), and export 658 (`0x18038F580`) reads `ExperimentEcs\Overrides`. Ordinal 2477 calls neither.

So the two features' values come from Office's experimentation framework, and without one Outlook uses the defaults above.

Besides the lookup, five routines open the `FeatureFlightMapping` key: `0x18002F048`, `0x18002F608` (which the lookup also calls, at `0x18003FE20`), `0x180180DB0`, export 658 and `0x1803900F8`. They and the framework's stores make their calls through Control Flow Guard's indirect-call check (`0x18040BC58`), so where the values come from couldn't be followed in the code.

The subkey the lookup loads is named by an object that the lookup reads from a global (`0x18062D0F8`, slot `+0x20`, at `0x18003F6DD`–`0x18003F6EF`). Export 2437 (`0x18038AD20`) sets that global: it looks an object up by an ID in a table (`0x18062D070`, through `0x1800C4420`) and stores it (`0x18038AD44`). If no object has that ID, it stops Office with a fail-fast report (`0x285F317`, `0x18038AD3E`). Until then the global is null: the DLL's static initializer for the table (`0x180168CF0`) clears it (`0x180168E09`).

Ordinal 2477 checks the global (`0x180041128`–`0x180041132`, and again in `0x18018DAC0`). When it is null, ordinal 2477 logs "Caller queried FeatureGate before Mso20 is initialized or after Mso20 is uninitialized. Returning default value. Fix the caller." (`0x180408610`, tag `0x16C5384`) and returns the flag's default.

So export 2437 is how Office sets the framework up, **[Inferred]** for one application, chosen by its ID. Nothing in the build imports it.

Every PE file of the build's x-none stream (1039 files, rebuilt in memory and checked against the manifest's SHA-256; 6 more, .NET add-in files and `eqnedt32.exe`, didn't match their hashes and weren't scanned) was searched for an import or delay import of `Mso20Win32Client.dll` ordinal 2437 (`scan2437.py`), and none has one. Among them are `OUTLOOK.EXE`, `OLMAPI32.DLL`, `MSO.DLL`, `Mso30Win32Client.dll`, `Mso40UIWin32Client.dll`, `Mso50Win32Client.dll` and `Mso98Win32Client.dll`, which were also checked one by one first. The same scan finds 76 files that import ordinal 2477, which checks it.

Nine files load the number 2437 (`0x985`) into a register, among them `EXCEL.EXE` and `Mso98Win32Client.dll`, but not `OUTLOOK.EXE` or `OLMAPI32.DLL`; the one in `Mso98Win32Client.dll` (`mov edx, 0x985` at `0x1808686F7`) is a line number for an error report. Inside `Mso20Win32Client.dll`, nothing points to export 2437 apart from its export entry. **[Inferred]** So if anything sets the framework up, it finds the export at run time, for example through `GetProcAddress`.

So which code sets the framework up, and so whether Outlook 2019 gets the framework's values or the defaults, can't be settled from these binaries. Which of the framework's stores fills the lookup, and what Microsoft's service sends for `0x45` and `0x46`, weren't traced.

Outlook 2021's copy (16.0.14334.21048, fetched from the CDN, [§13](#13-outlook-2021)) has the same getter at ordinal 2477 (`0x180057030`), with the same flight-name hash (`0x18005791B`, `0x180057999`), the same keys, and calls that reach `FeatureFlightMapping` (`0x18003D540`, `0x18004FC8C`).

**Which rules go where.** A test (`0x141572A4C`) says whether a rule belongs on the server. It returns true when the rule's stamp is above `0x140000` (`0x141572A5E`), when its event (`0x0190`) has bit `0x1`, "after the message arrives" (`0x141572A65`), or when the rule can run on the server (`0x141576A80`, the same test as Outlook 2016's `0x14101A730`). So it returns false only for a rule that doesn't apply to received messages and can't run on the server, in practice a rule on sent messages.

**Writing to the server** (method `+0x30` of the server-rules object, `0x1415833E0`).

* With feature `0x45` off, Outlook calls the routine it used before (`0x141584D30`).
* With `0x45` on, it walks the rules itself (`0x141583EF3`).
  * A rule that fails the test above is not sent to the server (`0x141583F05`).
  * A deleted rule (state bit `0x2`) is not sent, and neither is a disabled rule (state bit `0x8` clear), unless both features are on: then a disabled rule is sent to the server like the others, and the method reports bit `0x40` to its caller (`0x141583FD6`).
  * A rule that is not sent loses its server copy (below).
  * Outlook 2016's routine (`0x1410243C0`) picks the same rules: enabled ones that pass the same test (`0x14102454B`–`0x141024571`). So with only `0x45` on, the same rules go to the server as before; `0x14157F34C` doesn't send anything: it only records which way the rules are written.
  * It passes its argument to a diagnostic event (`0x4FB1`, through the logging callback at `0x142741FD0`) and, when tracing is on (bit `0x20` of `0x1424CE944`), to a trace (`0x14157F040`).
  * The new routine passes `1` with only `0x45` on and `2` with both features on (`0x14158348E`, `0x141583486`); the old routine passes `0` (`0x141584D99`).

  The new routine's helpers are these:
  * `0x141577CE0` reads every row of the server's rules table (`+0x118`). It moves to the start (`IMAPITable::SeekRow`, slot `+0x50`), sets ten columns (`SetColumns`, slot `+0x38`, list at `0x141B68A70`: `PR_RULE_ID`, `PR_RULE_SEQUENCE`, `PR_RULE_PROVIDER_DATA`, `PR_RULE_STATE`, `PR_RULE_CONDITION`, `PR_RULE_ACTIONS`, `PR_RULE_PROVIDER`, `PR_RULE_LEVEL` and `PR_RULE_NAME` in both forms) and reads all rows (`0x14012C1A0`).
  * `0x141577A6C` adds a row that removes each of those rows. For every row whose first column is `PR_RULE_ID` (`0x141577AC3`), `0x1415779B8` appends a row with flag `ROW_REMOVE` (`4`, `0x141577A44`) and that one property (`0x141577A2D`).
  * `0x14157785C` writes a row list with `IExchangeModifyTable::ModifyTable` (slot `+0x28` of `+0x110`, flags `0`, `0x1415778AE`). It does nothing for an empty list.
  * `0x141580D08` allocates memory through `OLMAPI32.DLL` ordinal 14 when given a parent block, and ordinal 12 otherwise (**[Inferred]** `MAPIAllocateMore` and `MAPIAllocateBuffer`).

  * `0x1415784B0` appends a row with flag `ROW_MODIFY` (`2`, `0x141578627`) that gives a server rule a new `PR_RULE_SEQUENCE`: the position it is given plus 10 (`0x141578579`, `0x141578593`). When it is given provider data and a ServerRuleId, it also copies the server rule's `PR_RULE_PROVIDER_DATA` with that ServerRuleId at offset 4 and a new timestamp at offset 8 (`0x1415785CC`–`0x14157861D`). The timestamp is left alone when the time it is given is "none" (`0x5AE980E0`, `0x1415785A7`).
  * `0x140245DD0` lets go of the rules table and opens it again: `IExchangeModifyTable::GetTable` (slot `+0x20` of `+0x110`, `0x140245E14`), then the same ten columns (`0x140245E39`).
  * `0x141578670` rebuilds the ServerRuleId allocator from the rows it is given, as the read pass does: next number `1`, no free ranges, and every ID found recorded (`0x14157867D`–`0x1415786B6`).

  The method writes up to two row lists, each with one `ModifyTable` call.
  * **First list: removing every server rule.** Only when the state word it is given has bit `0x4` or `0x8` (`0x141583659`). After "Client" is chosen, the state becomes `8` (`0x1407D058C`, [§12.4](#124-exchange-server-rules)).
    * The method reads the table (`0x141583678`), adds a `ROW_REMOVE` row for every row in it (`0x141583893`), and writes the list (`0x141583994`).
    * The table is read with no restriction, so this removes every rule in it, whatever its provider.
    * The routine used before (`0x141584D30`) does the same, through `0x141580B58` and `0x141577B2C`, but on bits `0x2` and `0x8` (`0x141584D90`). So after "Server" is chosen (state `2`), only the old routine removes every server rule before it writes.
  * **Then** the method opens the table again (`0x141583AE1`), reads every row (`0x141583BCB`), rebuilds the ServerRuleId allocator from them (`0x141583E0A`), and builds the second list in three steps.
  * **Step 1, which server rule is whose** (`0x141583EF3`). For each rule that belongs on the server, it looks for the rule's server copy with the match routine (`0x141577E80`, [§12.4](#124-exchange-server-rules)).
    * A deleted rule, or a disabled one when the two features aren't both on, goes to `0x14158417E`. If it has a server copy that no earlier rule has removed (`0x1415841DA`), Outlook adds a `ROW_REMOVE` row for it (`0x14158421F`), clears the rule's ServerRuleId and sets its server sequence to −1 (`0x141584209`–`0x141584210`), and logs event `0x4FB6` (`0x14158423B`, through `0x14157727C`).
    * Any other rule claims its server copy (`0x14158401A`). A rule without one, or whose copy an earlier rule has already claimed, is treated as new; in the second case its ServerRuleId is cleared and its server sequence set to −1 (`0x141584100`–`0x141584107`).
  * **Step 2, the order** (`0x14157D964`, `0x14157D83C`, `0x14157DAE4`). Every server row that no rule claimed or removed is kept: these are the rules that exist only on the server. Outlook puts its own rules in their local order. It places each kept server row just before the first of its own rules whose server copy came after that row on the server (by `PR_RULE_SEQUENCE`), or at the end. It then numbers the list from 0. Each kept server row gets a `ROW_MODIFY` row with only its new sequence (`0x1415840D4`, through `0x1415784B0` with no provider data).
  * **Step 3, Outlook's own rules** (`0x141584377`). Two passes: enabled rules first, then, only when both features are on, disabled ones (`0x14158437D`–`0x141584398`, `0x141584462`, `0x141584491`). Deleted rules and rules that don't belong on the server are left out (`0x1415843FE`, `0x141584438`). For each of the others:
    * If its stamp is at most `0x140000` (`0x141584512`) and it has state bit `0x1` (`0x141584539`), Outlook sets the timestamp it was given to the current time (`0x14158454F`) and writes the rule.
      * If it has a server copy and no state bit `0x4` (`0x14158458A`), `0x141582BAC` gives it a ServerRuleId if it has none, from the allocator (`0x141582C2D`–`0x141582CA5`), and adds a `ROW_MODIFY` row with its new sequence and refreshed provider data (`0x141582CE4`).
      * Otherwise the builder (`0x14157FC10`, `0x141584680`) builds the whole server rule.
      * Its row helper (`0x141577440`) also sets `PR_RULE_SEQUENCE` to the position plus 10 (`0x1415776FC`), and uses `ROW_MODIFY` with the server copy's `PR_RULE_ID` when there is one, and `ROW_ADD` otherwise (`0x141577808`–`0x14157780E`).
    * Otherwise, if it has a server copy, the copy gets a `ROW_MODIFY` row with only its new sequence (`0x14158487A`). A rule without a server copy isn't sent (`0x141584710`). When the rule has no ServerRuleId, it keeps the new sequence as its server sequence (`0x141584899`–`0x1415848A2`).
  * **Writing and checking.** The method writes the second list (`0x141584798`), opens the table again (`0x1415847BC`) and reads it (`0x1415849F6`).
    * Every rule that has a ServerRuleId and isn't deleted must now match a server rule (`0x141584B2B`).
    * One that doesn't is turned off (`0x141584B39`, through `0x14155B66C`, which sets or clears Enabled) and its ServerRule is set to `0` (`0x141584B3E`).
    * Then Outlook shows message `0x380041` (`0x141584C3F`), or, when the method's fifth argument is set, returns `0x8007000E` instead (`0x141584C24`).
    * The old routine shows the same message when a rule fails to be written (`0x141585203`).
  * **[Inferred]** State bit `0x1` marks a rule that must be written to the server again. New rules start with it (state `9`), only rules with it are built again, and Outlook 2021 sets it when it gives a rule a new ServerRuleId ([§13.4](#134-exchange-server-rules)). The Rules and Alerts dialog's code sets bit `0x4` (for example `0x1415A9FE9`, `0x1415AC269` and, with bit `0x1`, `0x1415AC653`); what it means wasn't traced.

  **Compared with the old routine.** The old routine also removes the server copies of deleted and disabled rules first (`0x141584EF6`–`0x141584F36`).

  * It then writes each rule with its own `ModifyTable` call, through `0x1415806E8` or, for the sequence alone, `0x141582D30`.
  * It gives each rule its index in Outlook's list plus 10 as its sequence (`0x141585063`).
  * It turns a rule off as soon as its write fails (`0x14158514C`), and leaves rules that exist only on the server alone.

  The new routine writes everything in one list, keeps the server-only rules in their place among Outlook's, numbers them all, and checks the result after writing.
* With both features on, the method also reports bit `0x20` (`0x1415834B3`).

**Saving** (`0x1415742B8`). The save routine first calls the comparison routine `0x1402B3F38` ([§12.4](#124-exchange-server-rules)), which passes on the bits above (`0x14157448A`).

* **Bit `0x40`:** instead of writing the `IPM.RuleOrganizer` message, Outlook deletes it (`0x141574550`). The routine it calls (`0x141573980`) finds the rules messages, collects their `PR_ENTRYID` (`0x0FFF0102`), and calls `IMAPIFolder::DeleteMessages` (vtable slot `+0xA8`, `0x141573A6A`).
* **Bit `0x20`** (`0x14157496B`): Outlook opens or creates the `ClientRules` message (`0x1402B2EDC`, flags with `0x20` added at `0x141574982`), writes the rules to a virtual stream (`CreateVirtualStream`, `0x141574A1E`) with the header saver in mode `8` (`0x141574A8D`), and copies the stream to the message. Mode `8` writes every rule, as mode `0` does.

**Loading.**

* The routine that loads a store's rules (`0x1402B2BB0`) first looks for `IPM.RuleOrganizer`. If that fails with `MAPI_E_NOT_FOUND` and both features are on, it looks again for `ClientRules` (`0x1402B2E04`–`0x1402B2E81`).
* The `ClientRules` loader (`0x141576B18`) opens the message with flags `0x21` and loads it in the mode its caller asks for.
* When the server wins the timestamp comparison, Outlook deletes its rules, loads `ClientRules` in mode `8`, and then reads the server's rules ([§12.4](#124-exchange-server-rules)). Mode `8` keeps only the rules that fail the test above, and clears their ServerRuleIds.
* When the local side wins and Outlook has no rules, it loads `ClientRules` in mode `0` (`0x1407D0587`).

**[Inferred]** With both features on (not the default), the server's rules table holds every rule that applies to received messages, enabled or not, and the `ClientRules` message holds a full copy from which Outlook takes back only the rules the server can't hold. Once a disabled rule has gone to the server, Outlook no longer needs the `IPM.RuleOrganizer` message and deletes it.

The routine that creates a rules message (`0x1402B2EDC`, cold part `0x1407CFCB0`) sets `PR_MESSAGE_CLASS` to either class (`0x1407CFCF3`–`0x1407CFD04`) and `PR_SUBJECT` to `Outlook Rules Organizer` (`0x141E9A6A0`, `0x1407CFD13`), so both messages have that subject.

### 12.3 Definitions and parameters

* **Definition tables.** The 104 definitions are the same as Outlook 2016's, field by field and in the same order. The tables are now in the opposite order in memory: the event at `0x141B82E40`, the exceptions at `0x141B82E70`, the actions at `0x141B83410`, the conditions at `0x141B83AA0` and the item type at `0x141B84190`.
* **Definition methods** (vtable `0x141B82DC8`). The same slots as Outlook 2016's 2021 update ([§11.7](#117-the-2021-update)), one more than Outlook 2016 RTM:
  * **Hide test** (`+0x8`, `0x141586670`): true when the definition's flag (`+0x20`) is clear, or for `0x013F`. No InfoPath test.
  * "Any RSS feed" (`+0x10`, `0x141586650`: `0x00F7`, `0x021B`).
  * **May this element be used** (`+0x28`, `0x141586580`). It refuses `0x013F`. It refuses `0x0149` and `0x014B` unless `EnableUnsafeClientMailRules` is set: Outlook reads the value once (string at `0x141ED7468`) and caches it (`0x1425ED650`, `0x1425ED654`). With a non-zero argument it also refuses the elements whose Outlook 2002 field is set (getter `+0x20`).
  * **Unsafe elements** (`+0x30`, `0x141586690`): true for `0x013F`, `0x0149` and `0x014B` (bit mask `0x1401`), as in Outlook 2016's update.
  * The "permanently delete it" check (`+0x38`, `0x1415866E0`, message `0x380052`).
  * **Available** (`+0x58`, `0x1415866B0`): only `0x0137` (`0x141586480`) and `0x0153` (`0x14150F1EC`), as before.
  * **Version needed** (`+0x60`, `0x1415885B0`). Sending every ID through it puts the IDs into the same groups as Outlook 2016's, with the same values: 1000000 for `0x00EE`–`0x00F0`, `0x014B`, `0x014C` and `0x0214`; 1100000 for `0x00F1`, `0x00F3`, `0x014F`, `0x0150` and `0x0216`; 1200000 for `0x00F4`–`0x00F7`, `0x0151`, `0x0152` and `0x0218`–`0x021B`; 980413 for `0x0144`, `0x0146`–`0x014A`; `0x140000` for `0x0153`.
* **Unsafe actions.** The rule serializer marks RunError on a rule with an element that "may this element be used" refuses (`0x1415729C0`, which asks every element). Another routine (`0x141572978`) finds a rule's unsafe elements through slot `+0x30`, and two routines next to it (`0x141572760`, `0x1415726FC`) log events `0x4FBB` and `0x4FBC`. **[Inferred]** These are diagnostic events.
* **The wizard's element list** (`0x141597B78`) asks "may this element be used" first (`0x141597C16`), passing the wizard's flag for a store without Exchange server rules (`+0x1094`, `0x141597C0D`, set by the wizard's constructor `0x1415C2D50` from the rules object's state `0x10`), and leaves out an element it refuses, even when the rule contains it, as Outlook 2016's update does. Then it asks whether the rule contains the element (`0x141572B10`), whether the element is available, and the hide test (`0x141597C79`).
* **Parameter factory** (`0x141586860`). Still a tree of comparisons on the kind at `+0x10` of the definition (from `0x14158688F`). The kinds fall into the same 36 groups as Outlook 2016's: kinds `0`, `3`, `0xB`, `0xD`, `0x1C`, `0x29` and anything above `0x2B` take the default case (`0x1415873EC`), and kinds `0x18`–`0x1B` share one case (`0x14158727A`). Kind `0x11`'s case sets IsCondition to `1` directly (`0x141586E65`); kind `0x0C`'s leaves it `0` (`0x141586FEA`).
* **Parameter classes.** For each kind, the class's `Serialize` (vtable slot `+0x8`) was found through its factory case, and the fields it writes were compared with Outlook 2016's.
  * Every class writes the same fields in the same order: the `u32` helper is now `0x1404104E0` and the String helper `0x14157B3C4`, and the base class's `Serialize` is inlined, so each class writes Reserved itself.
  * The only version checks are the folder class's SecondaryStore from 970718 (`0x14158AC20`) and the document properties' 1000000.
  * The retention-policy class (`0x14158C7E0`) and the routine it calls to look a policy up by its GUID (`0x141511A10`) have the same shape as Outlook 2016's (`0x14102C5E4`, `0x140FBF6D8`).
* **Addresses.** The address parameter's serializer (`0x141588E70`) makes the same calls below 1000000 (`0x141589025`: `HrConvertSPropValues` at `0x141589068`, `OLMAPI32.DLL` ordinals 174 and 172 at `0x141589097` and `0x1415890C4`), and then writes MatchAny (`+0x18`, `0x141589195`) and IsCc (`+0x1C`, `0x1415892D8`).
* **Document properties.** The item serializer (`0x141562990`, vtable `0x141E06E00`) has the same 21 trace tags as Outlook 2016's, keeps Unknown1 at `+0x40` and MatchIfMissing at `+0x54`, writes MatchIfMissing from 970102 (`0x141562E13`), and still changes `PT_UNICODE` below 1000000 (`0x141562CF5`). The constructors still set Unknown1 to `1` (`0x14156205B`, `0x1415625F8`, `0x14156269A`).

### 12.4 Exchange server rules

* **Actions** (switch at `0x14157FF94`, in the server-rule builder `0x14157FC10`): the same twelve actions in the same eleven groups as Outlook 2016. The retention action still builds two `OP_TAG` actions, for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0x141582930`, `0x14158294E`).
* **Reading server rules back** (`0x14156314C`). An `OP_TAG` on `PR_POLICY_TAG` still becomes `0x0153` (`0x14156355F`, `0x1415635BD`), with the rule raised to `0x140000` (`0x141563623`), and the Keywords tag `0x0152` (`0x141563513`), with the rule raised to 1200000 (`0x14156353F`).
  * One branch is gone. Outlook 2016's routine had a fifth argument that, when set, turned any `OP_TAG` straight into `0x0131` ("flag message for *action in a number of days*", `0x141007385`–`0x1410073AD`). Outlook 2019's routine has no such branch and never creates `0x0131`: an `OP_TAG` goes straight to the tag tests (`0x141563312`). In Outlook 2016 that branch is dead code.
  * Apart from that branch, Outlook 2019's routine has the same element IDs and property tags as Outlook 2016's (for example, both build move and copy from `0x012C` and `0x0139`, at `0x141563D6B` and `0x141007AC6`). Outlook 2016 raises a rule's version inline (`0x14100757E`, `0x141007626`) where Outlook 2019 passes the stamp to a helper (`0x14156353F`, `0x141563623`), and three of Outlook 2016's error trace tags are gone (`0x6F746564`, `0x6F746573`, `0x6F746576`).
  * The argument comes from the rebuild routine (`0x141021414`, its sixth argument), which gets it from the fourth argument of the server-rules method `+0x30` (`0x141021CE8`, passed on at `0x141021F32`). That method's only caller is the routine for "the server wins" (`0x141016620`), which passes `0` (`0x141016663`); the other routines that create a server-rules object (`0x141047B90`, `0x141047FE4`) don't call it.
  * So no version since at least Outlook 2016 turns an `OP_TAG` into `0x0131`, and removing the branch changes nothing.
* **Rebuilding a rule from a server rule** (`0x141580D28`). It takes ServerRuleId from offset 4 of the provider data (`0x141580E94`), Enabled from bit `0x1` of `PR_RULE_STATE` (`0x141581007`–`0x141581015`), sets ServerRule to `1` (`0x14158101C`), and adds "stop processing more rules" for `ST_EXIT_LEVEL` (`0x10`, `0x141581023`), as Outlook 2016 does. Two things changed:
  * When the provider data has no ServerRuleId, it keeps the server rule's `PR_RULE_SEQUENCE` (`0x66760003`) in the rule's sequence field (`+0x9C`, `0x141580EAC`–`0x141580EB8`); otherwise that field is −1.
  * It still copies Flags from offset `0x18` of the provider data (stored at `0x141581128`), but now copies at most 4 bytes (`0x141580DC3`–`0x141580DE7`). Outlook 2016 copied `cb` − `0x18` bytes into a 4-byte variable (`0x14102151C`), however long the provider data was.
* **Matching local rules with server rules** (`0x141577E80`): by ServerRuleId at offset 4 of the provider data (`0x141577FCA`), or, for a rule whose ServerRuleId is `0`, by `PR_RULE_SEQUENCE` against the sequence field (`0x141577FE5`–`0x141577FEF`). After Outlook saves such a rule to the server, it stores the sequence the server gave it (`0x1415848A2`). The sequence field is never written to the file.
* **ServerRuleId** (allocator at `+0x128` of the rules object: next number at `+0x130`, set of free ranges at `+0x138`).
  * The read pass (`0x140245754`, cold part `0x14078F000`) starts the newest timestamp at "none" (`0x140245626`), sets the next number to `1` (`0x140245635`), empties the free set (`0x140245640`), removes the `#NET` rules (`0x1415778F8`), and records every ID it finds (`0x14157E390`), splitting the free ranges so that the numbers between used IDs stay free.
  * The builder (`0x14157FC10`) gives a new rule the lowest free number first (`0x141580271`–`0x1415802AB`), and otherwise the next number, which it then increases (`0x1415802E4`).
  * If the result is `0`, it sets the rule's sequence field to −1 (`0x1415802F7`).
  * Outlook 2016 always took the next number after the highest ID, so gaps left by deleted rules were never reused.
* **Provider data** (`0x141577440`, called from the builder at `0x14158061E`). `RuleOrganizer` (`0x141B68A48`), then `2` from 1000000 (`0x141577562`–`0x14157757A`), as before. **New:** if the rule's name starts with `#NET` (`0x1415776DB`), it calls `Mso20Win32Client.dll` ordinal 154 with tag `0x64336538` (`0x1415776EA`) and carries on. **[Inferred]** That is a ship assertion: a report that should never happen, since the save loop deletes such rules first. Outlook 2016's routine (`0x14101AD90`) had no such check.
* **Timestamp comparison** (method `+0x38` of the server-rules object, `0x1402455C0`; vtable `0x141B7E0D8`, object built by `0x1402B4118`). The same branches as Outlook 2016's: it counts the enabled rules that could go to the server, tests bit `0x1` (`0x14078EF44`), checks for the main thread (trace tag `0x6F787077`, `0x14078EE9F`), tests bit `0x10` (`0x14078EF9D`), shows the prompt (`0x1415A3FE8`), and turns answer 1 (Client) into result `4` and answer 3 (Server) into result `2`.
* **Acting on the result** (`0x1402B3F38`, the counterpart of Outlook 2016's `0x14019F7D0`; called from the store load at `0x1402B2D3D` and from saving at `0x14157447F`). The state is at `+0x88` of the rules object (Outlook 2016: `+0x80`), and `E_NOINTERFACE` from the rules table still sets it to `0x10` (`0x1402B40FA`). Outlook 2016 compared the state with single values; Outlook 2019 tests its bits:
  * **Server wins** (`0x2`): Outlook 2016 deleted its rules and read the server's (`0x141016620`). Outlook 2019's routine (`0x1415723A0`) deletes its rules (`0x1415723DB`), loads `ClientRules` in mode `8` (`0x14157241C`), and then reads the server's rules (method `+0x28`, `0x141572442`), with the same error handling as Outlook 2016 (messages `0x380049` and `0x380065`).
  * **Client wins** (`0x4`): with no rules, Outlook now loads `ClientRules` in mode `0` (`0x1407D0587`). Either way the state becomes `8`, as in Outlook 2016.
  * **Upload** (`0x1`): Outlook writes the rules to the server (method `+0x30`, `0x1407D05EB`), passes on bits `0x20` and `0x40` of the result (`0x1407D0659`), and clears the state.
* **Stores without Exchange server rules.** The wizard still tests state `0x10` (for example `0x1415A5E23`, `0x1415A97F6`).
* **Flags cleared on edit.** Editing a rule with Flags bit `0x1` or `0x2` still clears all its Flags (`0x1415AAA0F`, control `0x3025` at `0x1415AA9D6`).
* **Hidden rules note.** The rules window still asks `ExchangeMailboxRules14` (`0x1415A86A6`).
* **Server form of `0x00DC`** (`0x14157F614`, called from the builder at `0x1415800EE`): a content restriction on `PR_MESSAGE_CLASS` (`0x001A001E`) with flags `0x10000` (`0x14157FA2F`, `0x141582FB2`), as before.
* **Exchange assistants.** `OUTLOOK.EXE` still uses `MSFT:TDX OOF Rules` and `MSFT:TDX Rules` only in the deferred-action provider test (`0x14155DDCC`, `0x14155DDF4`). `MAPIR.DLL`'s dialogs 15106, 15109 and 15110 are unchanged; 15105 has two new labels of zero size, "From" and "Sent To".

### 12.5 Running client rules

* **Condition switch** (in `0x14155BBF8`, from `0x14155BC35`). The same groups as Outlook 2016, apart from the InfoPath elements. `0x00F4` ("of the *specific* form type") now takes the default case, which never matches (`0x14155BD15`). `0x0218` (its exception) now shares the case of `0x0064` ("for each *message*"), which always passes (`0x14155C5B9`), so the exception never excludes a message. Outlook 2016 behaves the same way, through a stub ([§11.4](#114-running-client-rules)).
* **Action switch** (`0x14155C763`, `0x012C`–`0x0153`, in the action loop `0x14155C604`). The same groups as Outlook 2016. The only difference is that the two small wrappers for `0x013A` and `0x013B` are now inlined (`0x14155CC97`, `0x14155CCAC`), with the same arguments (`0x11` and `0x10`). `0x0134`, `0x0135`, `0x013D`, `0x013F`, `0x0140`, `0x014D` and `0x014E` take the default case (`0x14155CCE3`). "Start *application*" (`0x0149`, `0x14155CBA8`) and "run *a script*" (`0x014B`, `0x14155CBD2`) still have their own cases. Scripts still report error `0x1E025C` (`0x14155CC11`).
* **The run** (`0x14155D0A8`, reached through `0x14155D420`) has the same six trace tags in the same order as Outlook 2016's.
  * One message ID that it formats with the rule's name changed, from `0x370058` to `0x37005C` (`0x14155D20B`).
  * It makes the same three checks in the same order:
    * whether the rule can run on the server (`0x141576A80`, `0x14155D1BE`);
    * the online bit (`0x2`) of the MAPI offline state (`0x140112DC0`, through `HrCreateOfflineObj`; test at `0x14155D1D0`);
    * whether the rule moves or copies the message (`0x1415728B0`, `0x012C` or `0x0139`).
  * It then skips disabled rules (`0x14155D1EA`).
* **RunError.** After the action loop (`0x14155C604`) returns, `0x14155B7B0` sets RunError when the result isn't `0` and clears it otherwise, and turns the rule off on failure (`0x14155B80E`–`0x14155B82E`). Outlook 2016 does the same through rule methods (`0x140FFF1BA`).
* **Triggers.** The run entry (`0x14155D420`) has four callers. Each builds the run's context (`0x14155B210`) with the same mode as before: new mail `0` (`0x14071BB3E`), a sent message `2` (`0x14050FBC3`), deferred action messages `0` or `4` (`0x14155F966`–`0x14155F96F`), and the folder run `4` (`0x1415C4AA3`).
* **Event test** (`0x14156A5C0`): the same code, with the run mode at message `+0x190`.
* **Deferred actions.** The retest (`0x14155CEAC`) has the same trace tags and still exempts `0x00EF`, `0x00F5`, `0x00F7`, `0x0219` and `0x021B`.
  * `HrCleanupDAM` (`0x14155E098`) has the same four trace tags.
  * The routine that handles a deferred action message (`0x14155F5AC`) rebuilds the rule from the message's provider data (`0x14155F79B`) and goes on only for rules from 1000000 to `0x140000` (`0x14155F7A8`–`0x14155F7BC`), as Outlook 2016 does (`0x14100365E`).
  * After the retest, if the rebuilt rule ended up disabled (`0x14155F927`), Outlook looks for the first enabled local rule with the same ServerRuleId (`0x141573AD0`, compare at `0x141573AEB`), turns it off, sets its RunError and saves the rules, as Outlook 2016 does (`0x141017B30`).
  * This lookup uses only ServerRuleId, not the server sequence ([§12.4](#124-exchange-server-rules)).
* **Condition tests.** Words (`0x141570780`, now `Mso30Win32Client.dll` ordinal 538 with mode `1`, `0x1415708B8`);
  * account (`0x14156B034`) and address book (`0x14156E144`), with the same trace tags;
  * Alert E-mail (`0x14156AF88`: `PR_TRANSPORT_MESSAGE_HEADERS_W` (`0x007D001F`), searched with `wcsstr`).
  * The form test for `0x00E4` ("uses the *form name* form", `0x14156F08C`) has the same trace tag and structure as Outlook 2016's (`0x141012CF0`): it compares the message class (`+0xF8`) with each form's class.
  * The document-property matcher (`0x14156EB5C`) has the same trace tags and reads MatchIfMissing in the same place; its new constants come from a helper Outlook 2016 calls and Outlook 2019 inlines.
* **Follow-up action** (`0x14156E680`): the same 13 trace tags as Outlook 2016's, and the same property slots and values. Only one error path moved to the function's cold part.
* **The date-span test** (`0x141571334`, the case of `0x00E1` at `0x14155BFA9`). The same comparison as Outlook 2016's.
  * The time conversion of Outlook 2016's update (`0x140418744`, `0x1415713AA`) no longer depends on an update switch.
  * It runs unless an Office setting is on (`0x14156C2DC`, called at `0x141571392`), the kill switch `Microsoft.Office.Outlook.Ripcord.OfficeMain.3189053` (name at `0x141E9A2F0`). Outlook then records the setting's use with its number `0x30A93D` (3189053, `0x1415713CB`).
  * The conversion refreshes this computer's time zone (`GetTimeZoneInformation`, `0x140086F17`, stored at `0x1424ED060` from `0x140086F75`) and moves the time from UTC (`0x141B49BE8`, an all-zero zone) to that zone.
  * `0x140410590` adds the first zone's bias (`0x1404105EA`–`0x1404105F1`) and subtracts the second's (`0x1404105F5`, `0x140410612`), as Outlook 2016's update does.
* **Scripts.** The script handler (`0x1415A1320`, from the case at `0x14155CBD2`) has the same shape as Outlook 2016's (`0x141041158`).

### 12.6 Import

`OUTLOOK.EXE` exports no rules function (its 77 exports include none about rules), and has no `ImportRules` or `impmail` string. So Outlook 2019 still can't import Outlook Express or Windows Mail rules.

### 12.7 Rules and Alerts dialogs

Outlook 2016's resources were extracted again from the 2016 ISO's `outlook.en-us/outlklr.cab` (`OUTLLIBR.DLL_1033` and `MAPIR.DLL_1033`, both signed by Microsoft) and compared with Outlook 2019's:

* **Unchanged:** the client/server prompt (234), 2301–2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Run Rules Now (2330), the retention dialogs (3663, 1361), and the welcome dialog (13000).
* **Changed text only:** the main window (2300) is now titled "Email Rules" instead of "E-mail Rules", and Create Rule (3002) says "When I get email …".
* **Automatic Replies** (3662) adds "Block my calendar for this period", "Automatically decline new invitations for events that occur during this period", a "Title:" field and a link: "Update your automatic replies on your mobile device. Get the Outlook app".
* **Element texts:** "perform %s", "start %s", "run %s", "with a relevance %s", "add %s to relevance", "apply retention policy: %s", "uses the %s form" and the InfoPath "of the %s form type" are all still there.
* **Document properties:** the dialog functions (`0x14159DB20`, `0x14159ACEC`) have the same trace tags and constants as Outlook 2016's (`0x14103DD48`, `0x14103AEF4`).
* **No old options:** neither Outlook 2016's nor Outlook 2019's resources have an "Update server" or Inbox Assistant option; the only Inbox Assistant string is the warning about importing an Inbox Assistant rule.

### 12.8 Unchanged from Outlook 2016

These were checked and are the same as in Outlook 2016:

* **Format:** the version table, the G0 test, the cap at `0x140000`, the header's fields apart from the Inbox Assistant fields and the footer's Unknown, the rule fields and their state bits, rules kept unparsed above `0x140000`, the Download Options rule, the element reader, the save loop, Export Rules' four types, the upgrade routine and the below-1000000 prompt ([§12.1](#121-format)).
* **Element definitions**, the **parameter kinds and classes**, document properties, the **availability** tests and the version-needed table ([§12.3](#123-definitions-and-parameters)).
* **Server rules:** the actions, the read-back of `0x0152` and `0x0153`, the removal of `#NET` rules, the provider name, the timestamp comparison, Flags cleared on edit, and the server form of `0x00DC` ([§12.4](#124-exchange-server-rules)).
* **Running rules:** the action groups, the run and its checks, RunError, the triggers and their modes, the event test, deferred actions and their ServerRuleId match, `HrCleanupDAM`, the condition tests, the matcher, the script handler and error, and the follow-up action ([§12.5](#125-running-client-rules)).

## 13. Outlook 2021

The files come from Microsoft's own Click-to-Run CDN, not from an ISO. Office LTSC 2021's channel (PerpetualVL2021, `5030841d-c919-4594-8d2d-84ae4f96e58e`) names its current build in `Office/Data/v64.cab` (`VersionDescriptor.xml`): **16.0.14334.21048**. That build's folder holds the same files as the 2019 ISO (`s640.cab`, `s641033.cab`, `stream.x64.x-none.dat`, `stream.x64.en-us.dat`), and the CDN serves byte ranges, so only the ranges of the files needed were downloaded (about 23 MB of the streams' 1.9 GB). Nothing was run.

The manifests are now **binary only**: the cabinets hold `stream.x64.x-none.man.dat` (89 MB) and `stream.x64.en-us.man.dat`, but no `Stream.Platform*.man.xml`. Their layout was worked out from Outlook 2019's cabinets, which hold both: a parser for the binary form gives exactly the ranges of the XML for all four 2019 files.

* **File record:** a 19-byte header, then the file's path in UTF-16 with its NUL. The header holds the file's size (`u32`), the path's length in characters including the NUL (`u16`), the offset of one of the file's range records (`u32`), three zero bytes, a `u16` (`0x10`) and a `u32`.
* **Range record** (59 bytes): seven bytes ending `FF 00`, then the offset of the file record (`u32`), the range's start and end in the file (two `u32`), its start and end in the stream (two `u32`), and the SHA-256 of the stored bytes (32 bytes). A range is zlib-compressed unless its two lengths are equal.
* A file's ranges are the range records that point back to its file record. The binary form has no hash of the whole file, so each range's hash was checked, then the file's Authenticode signature.

The files are `OUTLOOK.EXE` and `OLMAPI32.DLL` 16.0.14334.21048 (built 7 November 2026; x64, based at `0x140000000` and `0x180000000`), `OUTLLIBR.DLL` 16.0.14332.20000 and `MAPIR.DLL` 16.0.14026.20016, all signed by Microsoft. `OUTLLIBR.DLL` is 1.5 MB instead of 11 MB because its bitmaps and icons are gone; its dialogs and strings are still there. Functions were matched to Outlook 2019's by their trace tags (every tag-bearing function in §12 has a counterpart with the same tags) and compared by their reachable code; switches by sending every ID through both builds.

Outlook 2021 reads and writes the same format as Outlook 2019, and nearly all of its rules code is the same. What changed: **the `ClientRules` behaviour is now on by default** ([§13.2](#132-the-clientrules-message)); the server write gained a step for rules whose server copy has no ServerRuleId ([§13.4](#134-exchange-server-rules)); and Outlook logs more diagnostic events.

### 13.1 Format

* **Version table** (`0x141F33CA0`): the same eight stamps, then `0`. No code uses `0x150000`.
* **Unchanged code.** These have the same trace tags, constants and branches as Outlook 2019's:
  * the header loader (`0x14158E8F0`, tag `0x6F756F65` at `0x14158E95C`; so the G0 test, the cap at `0x140000`, the Inbox Assistant bytes and the footer's Unknown kept as `0`/`1`, and the footer's version checks are all unchanged);
  * the saver (`0x14158F60C`);
  * the rule serializer (`0x141590224`);
  * the element reader (`0x14159A3E0`);
  * the rule list (`0x141590A10`, with the mode-`8` filter);
  * the element list writer (`0x14158FBC0`);
  * the copy routine (`0x14158E17C`);
  * Export Rules (`0x141596E90`, cap at `0x141597093`);
  * the upgrade routine (`0x141591568`) and the below-1000000 prompt (`0x1415AFC2C`, message `0x390030` at `0x1415AFC78`, three callers).
* **New profiles** (constructor `0x1402D14EC`): both Inbox Assistant bytes `1` (`0x1402D1543`), stamp `0x140000` (`0x1402D1552`), WriterVersion index from stamp `0` (`0x1402D156C`), everything else `0`.
* **New rules** start at 1000000 with state `9` (`0x14158C9F9`) and get `0x0190` and then `0x0064` first (`0x14158E710`, `0x14158E731`).
* **Saving** (`0x14158EDC0`). The same loop: state bit `0x2` (`0x14158EFC7`), the junk-mail test (now its own function, `0x1415910EC`), and the `#NET` test (also its own function, `0x1415910C4`, still `Mso30Win32Client.dll` ordinal 1357). Bit `0x40` deletes the `IPM.RuleOrganizer` message (`0x14158E4F8`, `0x14158F00C`); the normal save is mode `0` (`0x14158F0F8`); bit `0x20` (`0x14158F297`) saves the `ClientRules` message in mode `8` (`0x14158F35F`).
* **Other uses of the header fields.** A search of the rules code for functions that use `+0x3C`, `+0x40` or `+0x48` together with WriterVersion (`+0x74`) found only the loader, the saver, the copy routine and the constructor. The other hits are UI code or pointer fields of other objects.
* `OUTLOOK.EXE` still has neither `.RWZ` nor `AcceptCategories`.

### 13.2 The ClientRules message

The mechanism is the one in [§12.2](#122-the-clientrules-message), with new feature IDs and new defaults.

* **Feature IDs.** Outlook 2021 asks `FIsFeatureEnabled` for `0x4E` and `0x4F`. A small helper (`0x1415BDDE0`) returns true only when both are on; it has seven callers, in the store load (`0x1407B22BA`) and the server write (`0x1415BB79B`, `0x1415BB7AF`, `0x1415BBC69`, `0x1415BC2DF`) among them. The server write also asks `0x4E` alone (`0x1415BB761`).
* **Their names and defaults.** In Outlook 2021's `OLMAPI32.DLL`, `FIsFeatureEnabled` (`0x1800937D0`) takes IDs up to `0x35F`.
  * The feature table is at `0x180613F80` (set by the constructor `0x1800EC5A4`, at `0x1800EC5D2`).
  * The lookup (`0x180093890`) builds a setting descriptor (vtable `0x18060EA60`) whose default method (`0x1801371E0`) returns `flags & 1`, and asks Office's settings through `Mso20Win32Client.dll` ordinal 2477 (`0x180093B31`).
  * That ordinal is the experimentation getter described in [§12.2](#122-the-clientrules-message).
  * Outlook 2021's `Mso20Win32Client.dll` (16.0.14334.21048) was fetched from the same CDN build as one 3 MB block, which matched the manifest's SHA-256 and is signed by Microsoft.

  | ID | Record | Name | Flags | Default |
  |---|---|---|---|---|
  | `0x4E` | `0x180614940` | `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` | `1` | on |
  | `0x4F` | `0x180614960` | `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` | `1` | **on** |

  In Outlook 2019, ReliableUpdate was off by default. So **unless Office's settings say otherwise, Outlook 2021 uses the `ClientRules` message**: it sends disabled rules to the server too, deletes the `IPM.RuleOrganizer` message once one has gone, saves all its rules to `IPM.RuleOrganizer.ClientRules`, and loads that message when a store has no `IPM.RuleOrganizer` message.
* **Store load** (`0x1402D15DC`, cold part `0x1407B226C`). When the search for the rules message fails with `MAPI_E_NOT_FOUND` (`0x1407B22CE`), flag `0x20` isn't set yet (`0x1407B22D9`) and the helper returns true, it searches again with `0x20` added (`0x1407B231C`, through `0x1402D2524`). The rules-message search (`0x1402D1FC8`) and the routine that creates the message (`0x1402D2524`, `PR_MESSAGE_CLASS` from either class at `0x1407B2AF7`) are the same as Outlook 2019's.
* **The comparison's caller** (`0x1402D2378`) and the "server wins" routine (`0x14158D030`) are the same as Outlook 2019's.

### 13.3 Definitions and parameters

* **Definitions.** The 104 records are byte-identical to Outlook 2019's (tables from `0x141BC7C30`).
* **Definition methods** (vtable `0x141BC7BB8`, the same 15 slots as Outlook 2019's). Every method has the same code as Outlook 2019's:
  * the hide test (`0x1415C88F0`);
  * "any RSS feed" (`0x1415C88D0`);
  * "may this element be used" (`0x1415C8800`);
  * the unsafe-elements method (`0x1415C8910`, mask `0x1401` at `0x1415C891D`);
  * the `0x014A` check (`0x1415C8960`), "available" (`0x1415C8930`) and "version needed" (`0x1415CA1B0`, which gives every ID the same value as Outlook 2019's).

  Only the method that loads an element's text (`+0x48`, `0x1415C96E0`) adds `0x7D0` to the string ID, a change in how resources are numbered.
* **The wizard's element list** (`0x14156B4A0`) asks "may this element be used" first (`0x14156B531`), passing the wizard's flag for a store without Exchange server rules (`+0x10C4`, set by the wizard's constructor `0x1415B1664` at `0x1415B1815` from the state test at `0x14155A113`, `0x141596CFB` or `0x14159829B`), then whether the rule contains the element (`0x14158D794`), whether it is available (`0x141590ED0`), and the hide test (`0x14156B57D`).
* **Parameter factory** (`0x1415C8AB8`, kind at `+0x10`, tree from `0x1415C8AD9`): the same 36 groups as Outlook 2019's. Every parameter class writes the same fields in the same order (`u32` helper `0x1404F4E60`, String class `0x141588B50`), and the folder class still checks 970718. Kind `0x1F` uses the String class (vtable `0x141DD4C80`), as in Outlook 2019.
* **Addresses and document properties:** the address parameter's serializer (`0x14155EFA0`, which calls `HrConvertSPropValues` at `0x14155F177` and writes MatchAny and IsCc from `+0x18` and `+0x1C`) and the document properties' item serializer (`0x14156F500`) have the same trace tags and constants as Outlook 2019's.

### 13.4 Exchange server rules

* **Unchanged:** the server action switch (in the builder `0x1415B7EFC`, from `0x1415B8261`: the same eleven groups; the retention action's `OP_TAG`s at `0x1415BABD4` and `0x1415BABEE`),
  * the read-back (`0x14157549C`: `0x0152` at `0x141575791` with 1200000 at `0x1415757BD`, `0x0153` at `0x1415757FB` with `0x140000` at `0x14157585C`; still no `0x0131`);
  * the rebuild from a server rule (`0x1415B8F20`: Flags copied from offset `0x18` with the 4-byte cap at `0x1415B8FC1`, `PR_RULE_STATE` at `0x1415B8FF2`, the server sequence at `0x1415B9071`–`0x1415B907D`, ServerRule `1` at `0x1415B91E5`);
  * the match (`0x1415924B0`);
  * the provider data (`0x141591A5C`, `2` from 1000000 at `0x141591B8A`, the `#NET` assertion with tag `0x64336538` at `0x141591D03`);
  * the read pass (`0x140369E14`);
  * the timestamp comparison (`0x140369C60`; main-thread tag `0x6F787077` at `0x1407FFA65`, `E_ABORT` tag `0x35356567` at `0x1407FFB69`);
  * the wizard's tests of state `0x10` (`0x14158B123`, `0x141595CE6`, `0x1415989C9`, `0x1415992AE`);
  * Flags cleared on edit (control `0x3025` at `0x141596DB3`, clear at `0x141596DDD`);
  * `ExchangeMailboxRules14` (`0x141594C6B`; still no `…15` or `…16`);
  * the TDX provider names (`0x141565EC8`, `0x141565EF0`).
* **ServerRuleId allocation** is now a function of its own (`0x1415B5370`): the lowest free number from the set of free ranges, otherwise the next number, which it then increases (`0x1415B53D3`). The builder calls it (`0x1415B851C`) and stores the result (`0x1415B852D`), setting the server sequence to −1 when it is `0` (`0x1415B8525`). That is the same rule as Outlook 2019's.
* **The server write** (`0x1415BB720`; Outlook 2019: `0x1415833E0`). The same frame: with `0x4E` off it calls the older routine (`0x1415BCA24`, `0x1415BB786`); with both features on it reports bit `0x20` (`0x1415BB7B8`); its loop skips a rule that fails the "belongs on the server" test (`0x14158D6D0`, the same code as Outlook 2019's `0x141572A4C`), and reports bit `0x40` for a disabled rule sent to the server (`0x1415BBC7F`). One step is new, and one is as in Outlook 2019:
  * **Giving a server rule its missing ServerRuleId** (`0x1415BBE5F`–`0x1415BBF07`). When a rule matches a server rule whose provider data has ServerRuleId `0` at offset 4 (`0x1415BBE5C`), an Office setting is on (number `0x39728D`, read once through `0x140110788` and cached; `0x1415BDCFC`), and bit `0x2` of the state word Outlook passed in is set (`0x1415BBE6C`), Outlook
    1. marks the server rule as removed (`0x1415BBEA5`);
    2. takes a new number from the allocator (`0x1415BBEC9`);
    3. stores it as the rule's ServerRuleId (`0x1415BBED9`);
    4. adds a `ROW_REMOVE` row for the old server rule (`0x141591FDC`, Outlook 2019's `0x1415779B8`);
    5. sets bit `0x1` of the rule's state (`0x1415BBF07`);
    6. treats the rule as new (`0x1415BBF19`, Outlook 2019's `0x14157D614`).

    So the rule is written to the server again as a new rule, with its new number. **[Inferred]** This repairs server rules that Outlook 2019 matched only by `PR_RULE_SEQUENCE`, so that they are matched by ServerRuleId again. A failure to add the row is logged with tag `0x23698389` (`0x1415BBEF2`, `0x1415BC108`), and a rule already treated as new with tag `0x23698388` (`0x1415BBF31`).
  * **Rules being removed** (`0x1415BC04F`), as in Outlook 2019 (`0x14158417E`, [§12.2](#122-the-clientrules-message)). For a deleted rule (state bit `0x2`), or a disabled one when the two features aren't both on, Outlook looks for its server rule (`0x1415BC066`); if there is one, it clears the rule's ServerRuleId and sets its server sequence to −1 (`0x1415BC090`–`0x1415BC097`), and adds a `ROW_REMOVE` row for the server rule (`0x1415BC0A5`). A failure is logged with tag `0x1055419` (`0x1415BC1C1`), as in Outlook 2019 (`0x141584281`).
  * Both steps log the rule's index, ServerRuleId and provider data as a diagnostic event (`0x141591880`: event `0x4FB6`, written only when a logging flag is set).
* **The server form of `0x00DC`** still uses the class name `IPM.Note.Rules.OofTemplate.Microsoft` (`0x141D06910`, referenced at `0x1415B7D17` in the builder's code).

### 13.5 Running client rules

* **Switches:** the condition switch (from `0x141561E08`, ID in `ecx`, `r14 = 1`) puts every ID into the same 66 groups as Outlook 2019's, InfoPath folded included; the action switch (`0x141562843`) the same 30 groups. "Start *application*" (`0x141562C37`) and "run *a script*" (`0x141562C5D`, handler `0x1415859CC`, the same code as Outlook 2019's; error `0x1E025C` at `0x141562C93`) keep their cases; `0x013F` and the other unhandled actions take the default case (`0x141562D47`).
* **The run entry** (`0x1415633C0`) has four callers, each building the context (`0x14156166C`) with the same mode: new mail `0` (`0x14156B3BE`), a sent message `2` (`0x1407B2889`), deferred action messages `0` or `4` (`0x1415677B2`–`0x1415677BB`), the folder run `4` (`0x1415B31E8`). Its test for an Exchange mailbox (`PR_MDB_PROVIDER`, `0x34140102`, equal to `pbExchangeProviderPrimaryUserGuid` `{C0A19454-7F29-1B10-A587-08002B2A2517}`, or an address type of `EX`; `0x14156352D`) is now inline; Outlook 2019 made the same test through `0x140330C10`.
* **The run** (`0x14156309C`) makes the same checks in the same order, with the same message ID (`0x37005C`, `0x1415631EF`). RunError is set as before (`0x141561AFC`).
* **New: action logging.** The action loop (`0x1415626E0`) logs a diagnostic event (`0x4FB9`) with the action's ID before running it (`0x14156274B`–`0x141562789`), when the same logging flag is set.
* **Unchanged:** the event test (`0x14157EADC`), the retest (`0x141562EDC`), the deferred-action handler (`0x141567490`) and its ServerRuleId match, `HrCleanupDAM` (`0x141566174`), the words test (`0x1415843E0`), the address book test (`0x141581FA0`), Alert E-mail (`0x14157F434`, `PR_TRANSPORT_MESSAGE_HEADERS` (`0x007D001F`) at `0x14157F485`), the `0x00E4` form test (`0x141582E64`), the follow-up action (`0x14158249C`) and the document-property matcher (`0x141582960`, which calls the `FILETIME` helper again instead of inlining it).
* **The account test** (`0x14157F4F0`) still compares the account's `PROP_ACCT_MINI_UID` (`0x00030003`, `0x14157F5F5`). Its lookup of the message's account gained a fallback (`0x14020DE54`, error tag `0x23650760`).
* **The date-span test** (`0x141584F0C`, the case of `0x00E1` at `0x141562172`) has the same steps as Outlook 2019's, with the same kill switch: its number `0x30A93D` is recorded at `0x141584F6D` (through `0x1408F3330`). It also converts from UTC to the local zone: `0x1405A5B60` passes `0x141BA1C38` (all zeros) and then `0x1422BB700` to `0x1404F9728`.

### 13.6 Import

`OUTLOOK.EXE` has 77 exports, none about rules, and no `ImportRules` or `impmail` string.

### 13.7 Rules and Alerts dialogs

Every rules dialog in `OUTLLIBR.DLL` is byte-identical to Outlook 2019's: 234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000. So are `MAPIR.DLL`'s 15105, 15106, 15109 and 15110. The resources still have no "Update server" or Inbox Assistant option.

### 13.8 Unchanged from Outlook 2019

Everything in [§12](#12-outlook-2019) was checked again and is the same in Outlook 2021, except the feature IDs and defaults ([§13.2](#132-the-clientrules-message)), the two new server-write steps ([§13.4](#134-exchange-server-rules)) and the new diagnostic events. Outlook 2021's counterparts of the main Outlook 2019 functions:

| Outlook 2019 | Outlook 2021 | What |
|---|---|---|
| `0x141573DD4` / `0x141574EF8` / `0x141573618` | `0x14158E8F0` / `0x14158F60C` / `0x14158E17C` | Header loader / saver / copy |
| `0x140343A30` | `0x1402D14EC` | New-profile constructor |
| `0x141575B24` / `0x141573BCC` | `0x141590224` / `0x14158E710` | Rule serializer / new-rule elements |
| `0x141579690` / `0x1415754C0` / `0x141576340` | `0x14159A3E0` / `0x14158FBC0` / `0x141590A10` | Element reader / element list / rule list |
| `0x1415742B8` | `0x14158EDC0` | Save routine |
| `0x1402B2BB0` / `0x1402B3050` / `0x1402B2EDC` | `0x1402D15DC` / `0x1402D1FC8` / `0x1402D2524` | Store load / message search / create |
| `0x1402B3F38` / `0x1415723A0` / `0x141572A4C` | `0x1402D2378` / `0x14158D030` / `0x14158D6D0` | Comparison caller / "server wins" / "belongs on the server" |
| `0x1415833E0` / `0x14157FC10` / `0x141577440` | `0x1415BB720` / `0x1415B7EFC` / `0x141591A5C` | Server write / builder / provider data |
| `0x14156314C` / `0x141580D28` / `0x141577E80` | `0x14157549C` / `0x1415B8F20` / `0x1415924B0` | Read-back / rebuild / match |
| `0x140245754` / `0x1402455C0` | `0x140369E14` / `0x140369C60` | Read pass / timestamp comparison |
| `0x141B82DC8` / `0x141586860` / `0x141597B78` | `0x141BC7BB8` / `0x1415C8AB8` / `0x14156B4A0` | Definition vtable / factory / wizard element list |
| `0x14155D420` / `0x14155D0A8` / `0x14155C604` | `0x1415633C0` / `0x14156309C` / `0x1415626E0` | Run entry / run / action loop |
| `0x14155CEAC` / `0x14155F5AC` / `0x14155E098` | `0x141562EDC` / `0x141567490` / `0x141566174` | Retest / deferred actions / `HrCleanupDAM` |
| `0x1415AAAD0` / `0x141576E84` / `0x1415C2AB8` | `0x141596E90` / `0x141591568` / `0x1415AFC2C` | Export / upgrade / below-1000000 prompt |

## 14. Outlook 2024

The files come from Microsoft's Click-to-Run CDN, as for Outlook 2021 ([§13](#13-outlook-2021)). Office LTSC 2024's channel (PerpetualVL2024, `7983bac0-e531-40cf-be00-fd24fe66619c`) names its current build in `Office/Data/v64.cab`: **16.0.17932.21140**. Its manifests are binary, in the format described in §13, and only the byte ranges of the four files were downloaded (about 24 MB of the streams' 3.2 GB). Every range's hash and every file's Authenticode signature checked out, and nothing was run.

The files are `OUTLOOK.EXE`, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.17932.21140 (built 7 November 2026) and `MAPIR.DLL` 16.0.17126.20014; `OUTLOOK.EXE` is again based at `0x140000000`.

Outlook 2024's code is arranged differently from Outlook 2021's: many small helpers are inlined and some functions are split, so several functions are larger or smaller than before.

Functions were matched by their trace tags and compared by their reachable code and constants; where a 2021 function had become part of a larger one, the larger one was compared.

The behaviour is the same as Outlook 2021's, with two exceptions: **the `ClientRules` features can no longer be turned off** ([§14.2](#142-the-clientrules-message)), and **the ServerRuleId repair no longer depends on an Office setting** ([§14.4](#144-exchange-server-rules)).

### 14.1 Format

* **Version table** (`0x142016258`): the same eight stamps, then `0`.
* **Header loader** (`0x140B2C6F0`). It now inlines the helper that reads each `u32` (hence its extra trace tags and the read errors `STG_E_UNKNOWN` (`0x800300FD`) and `E_INVALIDARG` (`0x80070057`)), but reads the same fields with the same checks: the Inbox Assistant bytes kept as `0`/`1` (`0x140B2CAD4`, `0x140B2CB29`), the footer's Unknown as a byte (`0x140B2CBCA`), the footer's version checks (960723, 960820, 960925), TemplateDirectory capped at `0x104` characters (`0x140B2D154`) and ExtraData at `+0x80`.
* **The same code as Outlook 2021's:**
  * the saver (`0x141747528`);
  * the copy routine (`0x1417463A8`);
  * the rule serializer (`0x14098A3E4`);
  * the element list writer (`0x14098BEC0`);
  * the rule list (`0x140989F78`);
  * the save routine (`0x1417469A8`);
  * Export Rules (`0x14174CE90`);
  * the upgrade routine (`0x14174823C`, which has `0x140000` built in);
  * the below-1000000 prompt (`0x141764CE0`, three callers, message `0x390030` at `0x141764D2C`) and the new-profile constructor (`0x140487C40`: both Inbox Assistant bytes `1` at `0x140487C80`).

  The element reader (`0x14098B790`) inlines more of its callees but makes the same checks: `0x00EA` read as `0x00EB` (`0x14098B819`), at most one parameter at 970812 (`0x14098BB81`), error `0x00380069` (`0x14098BBC8`). New rules start at state `9` (`0x14098B0BF`) and get `0x0190` and `0x0064` first (`0x14098A320`).
* `OUTLOOK.EXE` still has neither `.RWZ` nor `AcceptCategories`.

### 14.2 The ClientRules message

* **Feature IDs.** Outlook 2024 asks for `0x1000003E` and `0x1000003F`; a helper (`0x140B78230`) returns true when both are on. It has seven callers, among them the store load's retry with `ClientRules` (`0x1403D935E`, in `0x1403D9030`) and the server write. The server write also asks `0x1000003E` alone (`0x14176DE2A`).
* **Always on.** Outlook 2024's `OLMAPI32.DLL` no longer contains the names `RulesWizard.BatchedUpdate` and `RulesWizard.ReliableUpdate`.
  * Its `FIsFeatureEnabled` (`0x180071D40`, then `0x180071DE0`) first looks the ID up in a table of four ranges (`0x18063BEC0`); an ID inside a range gets the answer of that range's own gate (`0x180071E92`–`0x180071F85`).
  * `0x1000003E` and `0x1000003F` are in the range `0x10000000`–`0x100000BB`, whose gate is `0x28393C19`, and the gate routine (`0x180075580`) returns true for that gate at once (`0x18007559D`, `0x180075665`).
  * So both features are always on in Outlook 2024, and Office's settings can no longer turn them off.
  * **[Inferred]** The features were finished and the switch removed; Office keeps such features on through a gate that is always true.
* **The rest is unchanged:** the store load (`0x1403D9030`: on `MAPI_E_NOT_FOUND` at `0x1403D9372`, and flag `0x20` not set, it retries with `0x20` added at `0x1403D940C`), the rules-message search (`0x1403D9910`), the routine that creates the message (`0x1403D94C4`), the comparison's caller (`0x1403D9C0C`), "server wins" (`0x140B77F98`), and the save routine's bits `0x40` and `0x20`.

### 14.3 Definitions and parameters

* **Definitions.** The 104 records are byte-identical to Outlook 2021's (tables from `0x141FAA450` to `0x141FAB7A0`).
* **Definition methods** (vtable `0x141DC6A38`). The same as Outlook 2021's:
  * the hide test (`0x14177A300`);
  * "any RSS feed" (`0x14177A2E0`);
  * "may this element be used" (`0x140AB1D50`);
  * the unsafe-elements method (`0x140AD76C0`);
  * the `0x014A` check (`0x14177A3C0`) and "version needed" (`0x14177ADC0`, the same value for every ID).

  "Available" (`0x14177A320`) is arranged differently but makes the same two tests: for `0x0137` it calls `0x14177A148`, which opens the store with flags `0xB9` and asks for `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (through `0x1401B9970`, GUID used at `0x1401B9A46`); for `0x0153` it now inlines the retention-policy test (method `+0xB0`, bits `0x6`), which Outlook 2021 called (`0x1414E256C`).
* **Parameter factory** (`0x14098D03C`, tree from `0x14098D05F`): the same 36 groups. Every parameter class writes the same fields in the same order; several now inline their helpers. The retention-policy class (`0x141742460`) still writes Reserved, the 16-byte GUID and Name, and its policy lookup (`0x1416B5FE0`) is the same as Outlook 2021's.
* **Document properties** (list `0x140A10D90`, item `0x141731280`, dialog functions `0x141735870` and `0x1417330C0`), the **wizard's element list** (`0x14172E514`) and its tests of state `0x10` (`0x141744303`, `0x14174BD6F`, `0x14174E555`, `0x14174ED3C`) are the same.

### 14.4 Exchange server rules

* **The same as Outlook 2021:** the builder (`0x14176AFD0`), the read-back (`0x140988910`), the rebuild from a server rule (`0x140989794`), the match (`0x140A71CDC`), the provider data (`0x141748760`), Flags cleared on edit (control `0x3025` at `0x14174CDB3` and `0x14174DED8`), `ExchangeMailboxRules14` and the TDX names (`0x14211E918`, `0x14211C568`, `0x14211C580`), and the class name used by the server form of `0x00DC` (`0x141D1D850`).
* **Timestamp comparison** (`0x14031F830`, which now calls the read pass `0x140278B18`/`0x140278CE4` instead of containing it). The same branches: it counts the enabled rules that could go to the server (inlining the test Outlook 2019 called, `0x14031F89F`, `0x14031F921`), checks for the main thread (trace tag `0x6F787077`, `0x14031F9C4`), shows the prompt (`0x1417429A8`) and turns answer 1 into result `4` and answer 3 into result `2`.
* **The server write** (`0x14176DDE0`). The same frame and loop as Outlook 2021's (bit `0x20` at `0x14176DE79`, bit `0x40` at `0x14176E341`, the step for rules being removed at `0x14176E5F4` with its failure tag `0x1055419` at `0x14176E70D`, the repair's failure tag `0x23698389` at `0x14176E6AD`, the diagnostic event `0x4FB6` at `0x141748574`).
  * One change: **the ServerRuleId repair no longer checks a setting.**
    * It runs whenever bit `0x2` of the state word is set (`0x14176E40A`) and the matched server rule has no ServerRuleId (`0x14176E415`).
    * Only a call that records the setting's use remains (`0x14090DA50`, with the setting number `0x39728D` and the name `Rules conflict server bug fix`, `0x142110AB8`).
    * Outlook 2021 passes the same number and name to the same kind of call right after its check (`0x1415BBE7E`, name at `0x141F34408`), which names that setting.
  * The allocator's code is now inline here (`0x14176E46E`–`0x14176E4E0`): the lowest free number first, otherwise the next number.
  * The rule's state bit `0x1` is still set (`0x14176E510`).

### 14.5 Running client rules

* **Switches:** the condition switch (from `0x14098E032`, ID in `ecx`, `r14 = 1`) and the action switch (`0x140B36857`) put every ID into the same groups as Outlook 2021's (66 and 30). "Start *application*" (`0x140B36D13`), "run *a script*" (`0x140B36D3B`, handler `0x14173F0A8`, the same as Outlook 2021's; error `0x1E025C` at `0x140B36D71`) and `0x0153` (`0x140B36E26`) keep their cases; the unhandled actions take the default case (`0x140B36E36`).
* **Triggers.** The run entry (`0x14098EBD0`) has four callers with the same modes: a sent message `2` (`0x14069F460`), the folder run `4` (`0x14092DD7A`), new mail `0` (`0x14098B490`), and deferred action messages `0` or `4` (`0x140AF1AA8`–`0x140AF1AB1`).
* **The run** (`0x14098DBDC`) makes the same checks; it inlines the "newer than `0x140000`, or state bit `0x20`/`0x40`" test (`0x14098DD5F`). The message ID it formats with the rule's name is now `0x370062` (`0x14098DD08`; Outlook 2021: `0x37005C`), a change in how resources are numbered.
* **The action loop** (`0x140B367B0`) moved its diagnostic event `0x4FB9` into a small function (`0x140B36F68`, called at `0x140B3680E`).
* **The same as Outlook 2021:** the event test (`0x14098CF90`, mode at message `+0x190`), RunError (`0x140B366CC`), the retest (`0x141728D4C`), the deferred-action handler (`0x140AF1680`), `HrCleanupDAM` (`0x140A27B88`), and the tests for words (`0x140AE3764`), accounts (`0x14173AA98`), the address book (`0x14173C4B0`), Alert E-mail (`PR_TRANSPORT_MESSAGE_HEADERS` (`0x007D001F`) at `0x14173AA2D`) and `0x00E4` (`0x14173D338`), the matcher (`0x14173CE48`) and the follow-up action (`0x14173C984`).
* **The date-span test** (`0x14173E4B8`, the case of `0x00E1` at `0x14098E423`) has the same steps, with the same kill switch (`0x30A93D` at `0x14173E519`). It converts from UTC to the local zone: `0x140BEBE54` passes `0x141D50C88` (all zeros) and then `0x14248BD40` to `0x1405B0918`.

### 14.6 Import

`OUTLOOK.EXE` has 78 exports, none about rules, and no `ImportRules` or `impmail` string.

### 14.7 Rules and Alerts dialogs

Every rules dialog in `OUTLLIBR.DLL` (234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000) and `MAPIR.DLL`'s 15105, 15106, 15109 and 15110 are byte-identical to Outlook 2021's. The element texts are all there, and there is still no "Update server" or Inbox Assistant option.

### 14.8 Unchanged from Outlook 2021

Everything in [§13](#13-outlook-2021) was checked again and is the same in Outlook 2024, apart from the feature IDs and their removed switch ([§14.2](#142-the-clientrules-message)) and the ServerRuleId repair running without its setting ([§14.4](#144-exchange-server-rules)). The two searches were repeated afterwards, at the same time as Microsoft 365's ([§15.1](#151-format)):

* **Other uses of the header fields.** In 104 functions of `OUTLOOK.EXE`, one register is used both with WriterVersion (`+0x74`) and with `+0x3C`, `+0x40` or `+0x48`.
  * Most use `+0x38` or `+0x48` as 4- or 8-byte values, or `+0x40` as a byte, where the rules object has a byte, a byte and a 4-byte value, so they work on other objects.
  * Five use these fields with the rules object's sizes and at least two of its other fields. Three of them are the saver, the copy routine and the constructor. (The loader reads the fields by address.)
  * The other two are layout code (`0x1418E7060`, which adds `+0x40` to `+0x30` and multiplies by a row height) and a property getter (`0x14192A21C`, which returns fields by property ID). They are the same kinds of code as Outlook 2021's (`0x141755AC0`, `0x1417C57EC`).
  * So Outlook 2024 uses Unknown2, Unknown3 and the footer's Unknown nowhere else.
* **Flags.** A rule (constructor `0x14098B070`) has no vtable; its `+0x8C` and `+0x9C` start at `-1` and its state at `9`.
  * `OUTLOOK.EXE` makes 35 constant stores to `+0xA8` of an object (not the stack) with bit `0x1` or `0x2`.
  * 14 of them are in functions that also use that object's `+0x90`, `+0x94` or `+0xAC`. None of those 14 is to a rule.
    * They set MAPI property tags (for example `0x7FF8001F`), fill a numbering table (`0x1405C0ACF`), or set up an object that holds a `VARIANT` (`0x14192A7EC`).
    * One is dialog state (`0x141A281EC`) and one another object's constructor (`0x1408E857A`).
    * Two belong to objects whose `+0x90` is a pointer (`0x140158F4D`, `0x140968A77`).
  * The store Outlook 2021 already set aside (`0x1415693E0`) is `0x14172CDA5` here.

| Outlook 2021 | Outlook 2024 | What |
|---|---|---|
| `0x14158E8F0` / `0x14158F60C` / `0x14158E17C` | `0x140B2C6F0` / `0x141747528` / `0x1417463A8` | Header loader / saver / copy |
| `0x1402D14EC` / `0x14158E710` | `0x140487C40` / `0x14098A320` | New-profile constructor / new-rule elements |
| `0x141590224` / `0x14159A3E0` / `0x14158FBC0` / `0x141590A10` | `0x14098A3E4` / `0x14098B790` / `0x14098BEC0` / `0x140989F78` | Rule serializer / element reader / element list / rule list |
| `0x14158EDC0` / `0x1402D15DC` / `0x1402D2524` | `0x1417469A8` / `0x1403D9030` / `0x1403D94C4` | Save routine / store load / create |
| `0x1402D2378` / `0x14158D030` / `0x1415BDDE0` | `0x1403D9C0C` / `0x140B77F98` / `0x140B78230` | Comparison caller / "server wins" / both-features helper |
| `0x1415BB720` / `0x1415B7EFC` / `0x141591A5C` | `0x14176DDE0` / `0x14176AFD0` / `0x141748760` | Server write / builder / provider data |
| `0x14157549C` / `0x1415B8F20` / `0x1415924B0` | `0x140988910` / `0x140989794` / `0x140A71CDC` | Read-back / rebuild / match |
| `0x140369C60` / `0x140369E14` | `0x14031F830` / `0x140278CE4` | Timestamp comparison / read pass |
| `0x141BC7BB8` / `0x1415C8AB8` / `0x14156B4A0` | `0x141DC6A38` / `0x14098D03C` / `0x14172E514` | Definition vtable / factory / wizard element list |
| `0x1415633C0` / `0x14156309C` / `0x1415626E0` | `0x14098EBD0` / `0x14098DBDC` / `0x140B367B0` | Run entry / run / action loop |
| `0x141562EDC` / `0x141567490` / `0x141566174` | `0x141728D4C` / `0x140AF1680` / `0x140A27B88` | Retest / deferred actions / `HrCleanupDAM` |
| `0x141596E90` / `0x141591568` / `0x1415AFC2C` | `0x14174CE90` / `0x14174823C` / `0x141764CE0` | Export / upgrade / below-1000000 prompt |

## 15. Microsoft 365

Microsoft 365's classic Outlook comes from the same Click-to-Run CDN, on the Current Channel (`492350f6-3a01-4f97-b9c0-c7c6ddf67d60`). On 28 November 2026 its `Office/Data/v64.cab` named **16.0.20625.20142** as the default build; the other builds it lists are only for Windows 7 and 8.1. The files are `OUTLOOK.EXE` 16.0.20625.20142 (built 23 November 2026), `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.20625.20102 and `MAPIR.DLL` 16.0.20625.20044. `OUTLOOK.EXE` is again based at `0x140000000`. Every file's SHA-256 and Authenticode signature checked out, and nothing was run.

**The manifest format changed again.** In this build `stream.x64.x-none.man.dat` and `stream.x64.en-us.man.dat` are empty. Each cabinet instead holds a `stream.x64.*.db` that starts with `C2RxUnityDB`, a short header and the build string, then `OMR\0` and a zlib stream. The zlib stream holds a SQL text dump of a SQLite database.

Its main tables are `Directories` and `Paths` (file names), `Files` (each file's whole-file hash), `Blocks` (a file's pieces, each with its offset and size in the file) and `BlockSource` (each block's offset and size in the stream). `Hashes` and `Digests` hold SHA-256 values in base64. A block's digest is that of its stored (zlib) bytes.

The dump was parsed as text, not run as SQL, and only the four files' blocks were downloaded (about 26 MB of the streams' 3.4 GB).

Microsoft 365 was compared with Outlook 2024 ([§14](#14-outlook-2024)) in the same way as before: functions were matched by their trace tags, then compared by their code, constants and calls. Where the code was rearranged, the behaviour was compared step by step. The behaviour is the same as Outlook 2024's wherever it was checked. The one change found is that the `ClientRules` feature IDs are numbered differently ([§15.2](#152-the-clientrules-message)). [§15.8](#158-not-traced) lists what wasn't checked.

### 15.1 Format

* **Version table** (`0x142228E38`): the same eight stamps, then `0`.
* **Header loader** (`0x140983AF0`): the same trace tags and constants as Outlook 2024's.
* **Saver** (`0x1409853C0`). The same fields in the same order: WriterVersion (`+0x74`), Unknown2 and Unknown3 (`+0x3C`, `+0x40`), `+0x34`, the two Inbox Assistant bytes (`+0x38`, `+0x39`), ExtraData, TemplateDirectory (`+0x44`) and the footer's Unknown (`+0x48`). It writes through two routines, `0x14059DC50` and `0x140599B50`, which match Outlook 2024's two (`0x1405B5820`, `0x1405B0D50`). They write the same bytes and differ only in the error codes they return.
* **Element reader** (`0x140B97D10`). The same checks: `0x00EA` read as `0x00EB` (`0x140B97DA7`), 970812 (`0x140B980EB`) and error `0x00380069` (`0x140B980A2`).
* **Rule list** (`0x140B969E4`). It sets each rule's stamp as Outlook 2024's does: the index from the version table (`0x1402F45F4`, the same routine as Outlook 2024's `0x14031EB9C`) in the top byte, over the version, which is at least 970102.
* **Serializer modes.** The same as Outlook 2024's. The save routine calls the saver in mode `0` (`0x140984C1E`) and, for the `ClientRules` message, mode `8` (`0x140984FD8`). Export Rules calls it in mode `4` (`0x141B601A6`). The store load calls the loader in mode `0` (`0x140160AC9`). Import Rules calls it in mode `2` (`0x1414E153F`, after `OpenStreamOnFileW`).
* **New-profile constructor** (`0x140489D64`): the same instructions. Both Inbox Assistant bytes are `1` (`0x140489DA0`), and WriterVersion starts at index 0.
* **The same as Outlook 2024's:** the copy routine (`0x141492634`), the rule serializer (`0x140B96DC4`), the element list (`0x140B99898`), the save routine (`0x140984830`), the new-rule elements (`0x140B97C48`) and Export Rules (`0x141B5FE04`). The upgrade routine (`0x141B5CD94`, with `0x140000` built in, two callers) and the below-1000000 prompt (`0x141492EF4`, message `0x390030` at `0x141492F43`, three callers) are also the same.
* **Element definitions.** The 104 records are byte-identical to Outlook 2024's (`0x141FBC270`–`0x141FBD050`). Only two tables are in different places: the item type (`0x0064`) now comes first and the event (`0x0190`) sits inside the block.
* `OUTLOOK.EXE` still has neither `.RWZ` nor `AcceptCategories`.
* **The two searches** described in [§14.8](#148-unchanged-from-outlook-2021) give the same answers.
  * Of 110 functions that use one register with `+0x74` and with `+0x3C`, `+0x40` or `+0x48`, the only ones that use the rules object's sizes are the saver, the copy routine, the constructor and the layout code (`0x141257390`).
  * Of 108 constant stores to `+0xA8` with bit `0x1` or `0x2`, 12 are in functions that also use the object's `+0x90`, `+0x94` or `+0xAC`, and none is to a rule. They are the same objects as in Outlook 2024 (for example the numbering table `0x1405A8ED8`, and `0x141B49F68`, Outlook 2024's `0x14172CDA5`). Two more are constructors of other objects (`0x140236553`, `0x1414790FF`).

### 15.2 The ClientRules message

* **New feature IDs.** The helper that is true when both features are on (`0x1409839B0`) now asks for `0x10000035` and `0x10000036` (Outlook 2024: `0x1000003E`, `0x1000003F`). The server write asks `0x10000035` alone (`0x14097C6D5`). The IDs are numbered differently in this build: `0x1000003F` is now used by code that has nothing to do with rules (`0x140A5DDB8`).
* **Still always on.** `OLMAPI32.DLL` still has no `RulesWizard` names. Its `FIsFeatureEnabled` (`0x180249750`, then `0x180248B90`) looks the ID up in a table of four 12-byte ranges (`0x180689560`). The first range is now `0x10000000`–`0x100000AC` (Outlook 2024: `…0x100000BB`) and its gate is still `0x28393C19`. The gate's answer is cached (`0x180246F20`) and comes from `0x180246DE0`, which returns true for `0x28393C19` at once (`0x180246DF1`). So both features are always on, as in Outlook 2024.
* **The store load** (`0x140160820`) still retries with `ClientRules` when the helper is true, the error is `MAPI_E_NOT_FOUND` (`0x140160CB2`) and flag `0x20` isn't set (`0x140160B8C`); the retry adds `0x20` (`0x140160B5B`). The search (`0x140161290`), the routine that creates the message (`0x140160CC4`), the comparison's caller (`0x14016145C`) and "server wins" (`0x140983724`) match Outlook 2024's.

### 15.3 Definitions and parameters

* **Definition methods** (vtable `0x141FDC3B8`): the same 15 slots as Outlook 2024's.
  * Byte-identical: "any RSS feed" (`0x141B79A20`), "may this element be used" (`0x140CE87F0`), the unsafe-elements method (`0x140D0B040`) and "version needed" (`0x141B7A900`). "Version needed" gives every ID the same answer.
  * Rearranged by the compiler but with the same logic: the hide test (`0x141B79A40`), the `0x014A` check (`0x141B79B00`, message `0x380052`) and "available" (`0x141B79A60`). "Available" still makes its two tests: `0x0137` through `0x141B79878`, and `0x0153` through the retention-policy method (`+0xB0`, bits `0x6`).
* **Parameter factory** (`0x140B98740`, tree from `0x140B98763`): the same 36 groups. The retention-policy class (kind `0x2B`, vtable `0x142140620`) reads and writes its fields in a routine (`0x141114AD0`) with the same constants and calls as Outlook 2024's (`0x141742460`), and its policy lookup (`0x141114C7C`) matches Outlook 2024's (`0x1416B5FE0`).
* **Document properties:** the list (`0x140B58E10`) and the item (`0x141B4CB70`) have the same trace tags and constants. The dialog functions match Outlook 2024's. `0x141B50990` has Outlook 2024's helper `0x1417310B4` inline: the same trace tags, the same calls and the same fields set. `0x141B4E8C8` differs only in its stack frame and an inlined zero-fill.
* **The wizard** (element list `0x141B4B578`) is the same. It still tests state `0x10` in four places (`0x140982274`, `0x140FE0F74`, `0x140FE1283`, `0x141B60ABA`), and each passes the result to the same routine (`0x140B965C8`, Outlook 2024's `0x140989C88`).

### 15.4 Exchange server rules

* **The same as Outlook 2024:** the builder (`0x14142D9D8`), the read-back (`0x140B94928`, which still turns a server action's flags into `0x012E`, `0x0144` or `0x0147`), the rebuild (`0x140B960E0`), the match (`0x14098308C`) and the provider data (`0x14142D5D0`). The strings are still there: `ExchangeMailboxRules14`, the TDX names and the `0x00DC` server form's class name (`0x141F0BD40`). Editing a rule with Flags bit `0x1` or `0x2` still clears its Flags (control `0x3025`: `0x141B5FD24`, cleared at `0x141B5FD4E`; also `0x141B6041B`).
* **Timestamp comparison** (`0x14015FD30`, read pass `0x140160320`/`0x1401604E0`): the same constants and calls. The conflict prompt (`0x141B59AB8`, dialog 234) is the same. The store load (`0x140160820`) still sets the comparison's bit `0x1` ([§2.8](#28-rulesfooter)), now a little later (`0x14016090B`), and passes the word to the comparison's caller (`0x140160B05`).
* **The server write** (`0x14097C690`). The same steps: bit `0x20` (`0x14097C749`), bit `0x40` (`0x14097CCF4`), the step for rules being removed (`0x14097D15D`–`0x14097D1AA`, failure tag `0x1055419` at `0x14097D29D`) and the repair (failure tags `0x23698388` at `0x14097D028` and `0x23698389` at `0x14097D213`).
  * The ServerRuleId repair still doesn't check a setting: it runs when bit `0x2` of the state word is set (`0x14097CF27`) and the server rule has no ServerRuleId (`0x14097CF32`).
  * The record of the setting's use remains (`0x140BB1390`, setting `0x39728D`, name `Rules conflict server bug fix` at `0x14236A400`).
  * The allocator is a function again (`0x140F21990`). It gives out the lowest free number first, otherwise the next number. A routine (`0x140EB1EE0`) stores the result, and a `0` there still sets `+0x9C` to `-1`.
  * The repair's two early exits now log trace tags (`0x2369838A`, `0x23698388`) before going on to the next rule, where Outlook 2024 went on silently.
* **Deferred actions** (`0x14097EB60`). They still match only rules from version 1000000 to `0x140000`; the test is now inline (`0x14097EE0A`). The retest (`0x14097F388`) inlines the "newer than `0x140000`, or state bit `0x20`/`0x40`" test (`0x14097F3E5`, `0x14097F3F0`).

### 15.5 Running client rules

* **Switches.** The condition switch (from `0x140B0209B`, ID in `r8d`) puts every ID into the same 66 groups. The action switch (`0x140B91833`) uses the same 30 groups.
  * The cases: "start *application*" `0x140B91C8A`; "run *a script*" `0x140B91CB0`, with handler `0x14155A4C0`, the same as Outlook 2024's, and error `0x1E025C` at `0x140B91CE6`; `0x0153` `0x140B91EA1`. The unhandled actions take the default case (`0x140B91EB1`).
* **Triggers.** The run entry (`0x140B9ADFC`) has four callers with the same modes: a sent message `2` (`0x1406900D8`), the folder run `4` (`0x1408ECFA9`), new mail `0` (`0x140B9942D`), and deferred action messages `0` or `4` (`0x14097F063`–`0x14097F06C`).
* **The event test** (`0x140B99848`) is the same: it reads the message's mode at `+0x190`.
* **The same trace tags and constants as Outlook 2024's:**
  * the run entry (`0x140B9ADFC`);
  * the action loop (`0x140B9178C`);
  * RunError (`0x140B916CC`);
  * `HrCleanupDAM` (`0x140B03028`);
  * the tests for words (`0x140DC2CC0`), accounts (`0x141B55CB8`), the address book (`0x141B56118`) and `0x00E4` (`0x141431318`).

  So are the follow-up action (`0x1413728E4`) and the small routine that logs `0x4FB9` (`0x140B91F74`, byte-identical).

  The run (`0x140B017E0`) has the same constants, apart from one trace tag fewer and the out-of-memory code `0x8007000E`.

  The matcher (`0x141B5642C`) now has the conversion from `FILETIME` to minutes inline: its only new constants are that conversion's.
* **The date-span test** (`0x141B56D8C`, the case of `0x00E1` at `0x140B02701`) has the same steps, with the same kill switch (`0x30A93D` at `0x141B56E10`). It converts from UTC to the local zone: `0x140E34398` passes `0x141EFED08` (all zeros) and then `0x142808208` to `0x140598FAC`.

### 15.6 Import

`OUTLOOK.EXE` has 77 exports, none about rules. The one that went is `HrShowPubCalWizard`. It still has no `ImportRules` or `impmail` string.

### 15.7 Rules and Alerts dialogs

Every rules dialog in `OUTLLIBR.DLL` (234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000) and `MAPIR.DLL`'s 15105, 15106, 15109 and 15110 are byte-identical to Outlook 2024's. All 797 strings in `OUTLLIBR.DLL` are the same, including every element text.

### 15.8 Not traced

These were not compared with Outlook 2024 in Microsoft 365, so nothing in this document claims they are the same:

* the `0x0137` availability routine (`0x141B79878`) and the store interface it asks for.

This only affects whether the Rules Wizard offers "mark it as *importance*". It doesn't change the format or how rules are loaded, saved or run.

| Outlook 2024 | Microsoft 365 | What |
|---|---|---|
| `0x140B2C6F0` / `0x141747528` / `0x1417463A8` | `0x140983AF0` / `0x1409853C0` / `0x141492634` | Header loader / saver / copy |
| `0x140487C40` / `0x14098A320` | `0x140489D64` / `0x140B97C48` | New-profile constructor / new-rule elements |
| `0x14098A3E4` / `0x14098B790` / `0x14098BEC0` / `0x140989F78` | `0x140B96DC4` / `0x140B97D10` / `0x140B99898` / `0x140B969E4` | Rule serializer / element reader / element list / rule list |
| `0x1417469A8` / `0x1403D9030` / `0x1403D94C4` | `0x140984830` / `0x140160820` / `0x140160CC4` | Save routine / store load / create |
| `0x1403D9C0C` / `0x140B77F98` / `0x140B78230` | `0x14016145C` / `0x140983724` / `0x1409839B0` | Comparison caller / "server wins" / both-features helper |
| `0x14176DDE0` / `0x14176AFD0` / `0x141748760` | `0x14097C690` / `0x14142D9D8` / `0x14142D5D0` | Server write / builder / provider data |
| `0x140988910` / `0x140989794` / `0x140A71CDC` | `0x140B94928` / `0x140B960E0` / `0x14098308C` | Read-back / rebuild / match |
| `0x14031F830` / `0x140278CE4` / `0x1417429A8` | `0x14015FD30` / `0x1401604E0` / `0x141B59AB8` | Timestamp comparison / read pass / conflict prompt |
| `0x141DC6A38` / `0x14098D03C` / `0x14172E514` | `0x141FDC3B8` / `0x140B98740` / `0x141B4B578` | Definition vtable / factory / wizard element list |
| `0x14098EBD0` / `0x14098DBDC` / `0x140B367B0` | `0x140B9ADFC` / `0x140B017E0` / `0x140B9178C` | Run entry / run / action loop |
| `0x141728D4C` / `0x140AF1680` / `0x140A27B88` | `0x14097F388` / `0x14097EB60` / `0x140B03028` | Retest / deferred actions / `HrCleanupDAM` |
| `0x14174CE90` / `0x14174823C` / `0x141764CE0` | `0x141B5FE04` / `0x141B5CD94` / `0x141492EF4` | Export / upgrade / below-1000000 prompt |

## 16. Exchange's assistants (EMSUIX32.DLL)

Supports [Exchange assistants](ExchangeAssistants.md).

`EMSUIX32.DLL` 5.0.1457.3 is Exchange's client extension, from `Office/WMS/Win95/` on the Outlook 97 CD (SHA-256 `9244b412…48d1`, image base `0x6C730000`). It imports MAPI, the C runtime and Windows, and loads `wmsui32.dll` and `winmm.dll` at run time. Its strings say it is "TDX" code (`f:\tdx\xmfc\…`).

**Two builds.** The CD has a second build of the same version for Windows NT, `Office/WMS/WinNT/emsuix32.dll` (SHA-256 `1c874e6aa4363212e223296c926a080b816ade9f4da502deb55a2de40e619c13`, image base `0x6C730000`). Its code section is `0x74459` bytes, against the Windows 95 build's `0x654F9`, so the same function is at a different address in each. Outlook's setup installs the Windows NT copies on Windows NT (group 3104 of `OUTLOOK.STF`), and real Outlook 97, which the harness runs as Windows NT 4.0, loads that build, here called `EMSUIX32NT.DLL`, at `0x6C730000`. The harness's direct calls into single routines (`windowsharness/emsuix.py`) use the Windows 95 build.

Which build each address in this section belongs to was checked against both files, by whether a function starts there and by the instructions:

* The Windows 95 build's: §16.2, §16.3, §16.5, the first Administration bullets of §16.1 (from `0x6C75FECA`), and the rest of §16.1, §16.4 and §16.6, except as below.
* The Windows NT build's: in §16.1, the Delete bullet (`0x6C78BB50`, `0x6C78D2C0`, `0x6C78BB94`), the "In Outlook 97" bullet (`0x6C79AD00`, `0x6C79AD80`, the vtables `0x6C735480` and `0x6C735458`, `Install` at `0x6C79B0D0`, `0x6C79B270`), the Administration sub-bullets marked as the NT build's and the Moderated Folder bullet; in §16.4, "Select Forms", "Installing a form from its .cfg" (`0x6C744C40`, `0x6C743780`–`0x6C743940`), "Reading `0x6808000B`", "The flags `0x68060003`" (the message map `0x6C7320E0`), "A form's property definitions" (`0x6C75B700`) and "Received dates"; in §16.6, the table callback marked as the NT build's (`0x6C775D10`) and "In Outlook 97" (`0x6C777D30`); and all of §16.9.
* §16.7 and §16.8 give no addresses in `EMSUIX32.DLL`; theirs are in `RULESWIZ.DLL` and the other DLLs they name.

**Running it.** The harness (`windowsharness/emsuix.py`, tests in `tests/test_emsuix.py`) runs the DLL's start-up, then either single routines on objects whose fields are set from Python, or the extension as Outlook starts it (`Assistant.start`), with its window messages and timers delivered by `Assistant.pump`. Its C runtime calls are answered by `windowsharness/msvcrt.py`, its MAPI calls by `windowsharness/mapi.py`.

Each routine gets this thread's context (`0x6C786F17`), with the MAPI session at `+0x2AC` and the address book at `+0x2B4`.

`wmsui32.dll`, from the same folder (SHA-256 `be6789e6…37aa`, image base `0x6DEF0000`, 74 exports), is loaded at its own base and run too: its `DllMain`, then the binder `0x6C7894A3`, which gets its functions by ordinal into `0x6C797980`–`0x6C7979BC` and calls its initialiser (ordinal 61).

`winmm.dll`, `riched32.dll` and `oleaut32.dll` are stand-ins: `winmm.dll` gives `mmsystemGetVersion` and records `sndPlaySoundA`, `riched32.dll` is only loaded, and `oleaut32.dll` is the harness's own OLE Automation, which converts text to numbers. Form managers and forms are stand-ins too.

### 16.1 Dialogs and the rule list

* **Dialogs.** 201 and 202 are the Edit Rule dialogs, one class: 201 for the Inbox and Out of Office Assistants, 202 for the Folder Assistant. Its `+0x134` is `0` for 201 and `1` for 202. Run in Outlook 97 with the CD's Exchange client (`tests/test_exchange.py`): the Out of Office Assistant's Add Rule... loaded template 201 (`FindResourceA` with `RT_DIALOG`), its dialog had no Return to Sender (2156), and Delete gave `OP_MOVE` with flags `1`; the Folder Assistant's Edit Rule had 202's controls and gave `OP_DELETE`. 203 is Advanced, 204 Alert Actions, 205 the Inbox Assistant, 206 the Out of Office Assistant, 209 New Items of Interest and 210 Rules in Error. The Folder Assistant is string 23017, and the moderated folder rules strings 23046–23050.
* **In Outlook 97** (run with the CD's Exchange client, `tests/test_exchange.py`). `OUTLOOK.STF` line 5534 ("Register Extensions", in group 5532 of Core Files) writes `HKLM\Software\Microsoft\Exchange\Client\Extensions`, "Exchange Extensions" = `4.0;emsuix32.dll;7;011111111111110;1111011100,`. With it, Outlook called ordinal 7 (`0x6C79AD00`), which makes the extension object (`0x6C79AD80`; `IExchExt` vtable `0x6C735480`, `IExchExtCommands` `0x6C735458`). `Install` (`0x6C79B0D0`) and `InstallCommands` (`0x6C79B270`) ran for the main window, and its Tools menu showed "Inbox Assistant..." and "Out of Office Assistant..." after Synchronize. With the Rules Wizard installed, "Rules Wizard..." was in the Inbox Assistant's place.
* **Delete** (`0x6C78BB50`). Reads Delete's check box (`BM_GETCHECK`), and turns controls 2013 (Move to), 2043 (Custom), 2031 (Copy to) and 2018 (Alert with) (`0x6C733EC0`) off when it is ticked and on when not (`0x6C78D2C0`). It then sets check box 2128, "Do not process subsequent rules", to the same value (`CheckDlgButton`, `0x6C78BB94`) and turns it off or on. Run: ticking Delete ticked 2128, and the saved rule's state was `0x11`.
* **The two modeless windows.** Made once per process by `0x6C779CF4` through `0x6C779BCD`.
  * Each comes from `0x6C779969`: `RegisterClassA`, `CreateDialogParamA`, `ShowWindow` hidden, centred, then `IExchExtCallback::RegisterModeless`, which gives back an `IExchExtModelessCallback` whose `AddWindow` is called.
  * Dialog 209 has the class `RulesNewMailDlgClass` (procedure `0x6C7796C5`, icon `0x78`); its list is control 1003 and its text box 1004.
  * Dialog 210 has `RulesErrorDlgClass` (`0x6C7794DC`, icon `0x77`); its list is 1008 and its Error box 1011.
  * `0x6C76F6B0` keeps both in the table at `[0x6C797568]` (`+0` and `+4`).
  * `0x6C779C52` shows one: `SW_RESTORE`, `BringWindowToTop`, `SetForegroundWindow`.
  * Run (`test_start_up`).
* **Provider test** (`0x6C773965`: provider, base name, suffix, out "an assistant's", out "this profile's"). `strncmp` of the base name, so with case. A provider that is the base name alone is this profile's. Otherwise it is this profile's only when it is exactly 32 characters longer and the rest equals the suffix. Run: `msft:tdx rules`, `MSFT:TDX OOF Rules` against the Inbox's base name, and `RuleOrganizer` all gave `0`, `0` (`test_rule_belongs_to_profile`).
* **Rule list.** The row callback `0x6C774A8F` uses the provider test. The list's kind (`+0x40`, `+0x48`) is `1` Inbox, `2` Out of Office, `3` Folder Assistant; kind `3` also takes `MSFT:MR`. The rule object's `+0x4C` records "this profile's". "Move Rule to this profile" (string 23042, `0x6C771FEA`) gives the rule this profile's suffix through `0x6C773756`.
* **Administration tab.** The folder property pages come from `IExchExtPropertySheets::GetPages` (`0x6C75FECA`). For a folder (`EEPS_FOLDER`) it calls `0x6C76B665` with the folder's store and the folder. Read the code.
  * The store's kind comes from its `PR_MDB_PROVIDER` (`0x6C78B1FD`): `1` Exchange private, `2` Exchange public, `3` personal folders (`MSPST`), `4` Exchange delegate. Any other store gets no pages.
  * An Exchange folder's `PR_RIGHTS` is read (`0x6C76BBBF`); a personal folder counts as `0x7FB`.
  * With `frightsOwner` or `frightsContact` in the rights, dialog 402, Administration, is added (`0x6C76B745`), unless the store answers the check at `0x6C78BDA3` (an interface `{2F63F10C-0A2E-11CF-9FED-00AA00B92B87}`, method `+0x24`, bit 31).
  * Dialog 402's controls start disabled. Its start-up (`0x6C7633CA`) enables 3990–4002 for a public folder's owner, 3990–3991 ("Initial view on folder") for any other owner, and 4001–4002 (the folder path) for a public folder's contact. Folder Assistant (3999) and Moderated Folder (4000) are in the first range only. The check at `0x6C78BDA3` turns both off again.
  * Run in Outlook 97 with the CD's Exchange client (`tests/test_exchange.py`). On Windows NT, Outlook loads `EMSUIX32NT.DLL`, a copy with the same image base whose addresses differ from those above. Its pages were OUTLLIB's General (`0x547`), then 402 Administration, 403 Form, 404 Permissions and 416 Internet News for an owner (`PR_RIGHTS` `0x7FB`), and 410 Summary and 416 Internet News for a user with `0x401`.
  * Administration's procedure (`0x6C76A330` in the NT copy) loads nothing on `WM_INITDIALOG`. Its `WM_PAINT` case (`0x6C76A6DD`) clears a flag at `+0x20` of its `DWL_USER` data and posts itself `WM_USER+0x12D` (`0x52D`). That message, like `PSN_APPLY`, calls `0x6C76A890`, which shows a wait cursor and calls the loader `0x6C76ABA0`, then enables the controls as above.
  * The loader asks the folder for the drag/drop posting flag (`0x3FE5000B`), the owners-only flag (`0x3FE4000B`), `PR_ADDRESS_BOOK_ENTRYID` and `PR_DEFAULT_VIEW_ENTRYID` in one `GetProps`. The drag/drop posting flag sets combo box 3993 (`CB_SETCURSEL`, `1` when true). For a public folder, the owners-only flag checks 3998, "Owners only", when true and 3997 when not. The directory entry goes to the folder path step (`0x6C75F560`, control 4002). Without it that step failed with `0x82070057`, and the page showed "Information on the Administration tab could not be displayed." with every control off.
  * Summary read the folder's permissions table (`RopGetPermissionsTable`) and showed the role Reviewer for `0x401`.
* **Moderated Folder** (button 4000, in the NT copy). Read the code and ran it (`test_a_moderated_public_folder_gets_two_rules_and_a_reply_template`).
  * Add... opens the address book as "Select additional moderators" (string 30271), and To... as "Forward new items to".
  * The recipient filter (`0x6C76CFC0`) calls `IAddrBook::PrepareRecips` (vtable `+0x7C`) for `PR_ENTRYID`, `PR_DISPLAY_NAME`, `PR_OBJECT_TYPE`, `PR_EMS_AB_PROXY_ADDRESSES` (`0x800F101E`), `PR_ADDRTYPE`, `PR_DISPLAY_TYPE`, `PR_SEARCH_KEY`, `PR_RECIPIENT_TYPE` and `PR_EMAIL_ADDRESS`. An entry is kept only with all nine and `PR_ADDRTYPE` at index 4.
  * With the address type `EX` (`0x6C733090`), a proxy address must start with `SMTP:` (`0x6C7A64BC`), first compared with case and then without; the address is the text after it. With `SMTP`, ignoring case, `PR_EMAIL_ADDRESS` must be there.
  * A dropped entry gives `0x8100347A` (string 13434, "...have been removed."). With none left the filter returns `0x8100348A`, and OK shows string 13260 with 13450, "The selected location is not a valid recipient for this feature." No moderators gives 13260 with 13462.
  * Run with Kim picked in both: the entry after `PrepareRecips` had the nine properties, with `SMTP:kim@example.com`. The two rules and the template were as in [Exchange assistants §1](ExchangeAssistants.md#moderated-folders). The forward's data held Kim's `PR_ENTRYID`, `PR_DISPLAY_NAME`, `PR_EMAIL_ADDRESS`, `PR_SEARCH_KEY`, `PR_RECIPIENT_TYPE` and other properties. `OP_TAG`'s data was `PR_INTERNET_APPROVED` (`0x1030001E`) and `kim@example.com`. Unticking the option and OK removed both rules and the template.
  * The Folder Assistant's list drew "Moderated Folder Rule", "Moderate Message" and "Forward to moderator" (strings 23046–23048, cut to fit). Edit Rule on one showed string 23050.
  * "Sent by a moderator." In the NT copy, each moderator's row is searched for `PR_ENTRYID` and `PR_OBJECT_TYPE` (`0x6C76C65F`). The `RES_PROPERTY` on `PR_ACTIVE_USER_ENTRYID` (`0x66520102`, `0x6C76C6D5`–`0x6C76C708`) gets relop `0x64`, `RELOP_MEMBER_OF_DL`, when `PR_OBJECT_TYPE` is `8` (`MAPI_DISTLIST`), and `RELOP_EQ` otherwise: `sub eax, 8`, `cmp eax, 1`, `sbb`, `and eax, 0x60`, `add eax, 4`. Opening the dialog again takes the moderators back from the `RES_PROPERTY` tests on `0x66520102` (`0x6C76C30A`). Of the CD's files searched, only `EMSUIX32.DLL` and its NT copy contain the tag. MFCMAPI's property table (`core/interpret/genTagArray.h`, built from Microsoft's headers) and OpenChange's `libmapi/conf/mapi-properties` both name `0x66520102` `PR_ACTIVE_USER_ENTRYID`; MS-OXPROPS doesn't list it.
  * A distribution list as moderator (`test_a_distribution_list_moderates_a_folder_by_its_membership`). Moderators, a list whose one member is Lee, picked with Add..., and Sam picked in "Forward new items to". The rule tested `0x66520102` with `RELOP_MEMBER_OF_DL` against the list's `PR_ENTRYID`. On the server, Lee's item stayed and Sam's was forwarded to Sam and deleted.
  * `PR_INTERNET_APPROVED`. `OP_TAG`'s value is the SMTP address of the forward address: `0x6C76CFC0` resolves the "Forward new items to" entry with `PrepareRecips`, asking for `PR_EMS_AB_PROXY_ADDRESSES` (`0x800F101E`) among others, and passes the address to the rule builder `0x6C76C530`, which writes it after the tag (`0x6C76C8F3`). In the run above it was `sam@example.com`.
  * Check Names (`test_check_names_in_the_moderated_folder_dialog_resolves_the_forward_recipient`). Typing "Kim" and Check Names sent `NspiResolveNames`. `EMSABP32.DLL` takes a row of the reply only for an entry whose outcome is `MID_RESOLVED` (`2`, MS-OXNSPI 3.1.4.7; `cmp ecx, 2` at `0x6C073D53`). With it, the NT copy put the entry in the box's rich edit control as an OLE object (`EM_GETOLEINTERFACE`, `OleSetContainedObject`). OK saved both rules, and the forward (flavor `3`) held Kim's entry ID.
  * Custom Response (`test_a_moderated_folder_s_custom_response_is_a_template_written_in_an_outlook_97_message_window`). Template... made the associated message `IPM.Note.Rules.ReplyTemplate.Microsoft` in the folder and sent `RopSetMessageReadFlag` on the public folders logon, with its 24 bytes of client data (a long-term ID, MS-OXCMSG 2.2.3.11.1). It opened "Untitled - Message"; Yes to "Do you want to save changes?" saved the subject and body. The template's `PR_MESSAGE_FLAGS` had `MSGFLAG_READ`. `OP_REPLY` had flavor `0`, and its data was the folder's ID, the template's ID and 16 zero bytes.
* **Profile GUID** (`0x6C771DF9`). Opens the profile section `{40DFAC42-5BCA-CD11-B7BA-00AA003CF7F1}` (`0x6C734A20`) and reads "show rules for all profiles" (`0x6001000B`) and the profile GUID (`0x60020048`). When the GUID is missing it makes one (`CoCreateGuid`) and writes both, with "show rules for all profiles" true. Run: existing values, including "show rules for all profiles" false, were left alone (`test_suffix_exit_level_and_profile`). "Show rules for all profiles" sets check box 2114, "Show rules for all profiles" (`0x6C772498`).
  * Run in Outlook 97 with the CD's Exchange client (`test_the_inbox_assistant_hides_other_profiles_rules_when_show_rules_for_all_profiles_is_off`): with a rule of `MSFT:TDX Rules` and one of `MSFT:TDX Rules` plus another GUID, the list had 2 rows with 2114 ticked and 1 after unticking it. OK sent no change for the other profile's rule, and the window opened again with 2114 unticked and 1 row.
* **Suffix** (`0x6C7736FA`). One `%02X` (`0x6C797530`) per byte of the GUID, or 32 spaces with none, then a NUL.

### 16.2 Rule properties and saving

* **Row builder** (`0x6C7877CC`). Writes `PR_RULE_ID`, `PR_RULE_SEQUENCE`, `PR_RULE_STATE`, `PR_RULE_CONDITION`, `PR_RULE_ACTIONS`, `PR_RULE_USER_FLAGS` and `PR_RULE_PROVIDER`, each from a getter of the rule object (`+0x1C`, `+0x24`, `+0x3C`, `+0x44`, `+0x2C`, `+0x34`). The tags of `PR_RULE_PROVIDER_DATA`, `PR_RULE_LEVEL` and `PR_RULE_NAME` appear nowhere in the DLL.
* **Provider** (`0x6C774158`). When the kind is `2`, `MSFT:TDX OOF Rules` (`0x6C734290`) and state bit `0x4`; otherwise `MSFT:TDX Rules` (`0x6C734280`). When the kind is `1` or `2` and `0x6C77387D` finds a client action, the text at `[this+0x60]+0x44` is appended (`0x6C7741A2`).
* **Client action test** (`0x6C77387D`: actions, UI parameter). True at the first `OP_DEFER_ACTION`. For `OP_MOVE` and `OP_COPY`, false only when the store entry ID is longer than 20 bytes, the store opens (`OpenMsgStore` flags `0x24`, `MDB_TEMPORARY` and `MDB_WRITE`) and its `PR_MDB_PROVIDER` is the Exchange private store. Run with a mailbox, a PST, a store that isn't found, a short entry ID, and `OP_REPLY` with `OP_DELETE` (`test_client_only`).
* **State.** A rule's state starts at `1` (`0x6C774128`). `0x6C77D438` sets or clears `0x10` from `+0x60`: run, `1` became `0x11` and `0x15` stayed `0x15` when ticked; `0x11` became `1` and `0x15` became `5` when not.
* **Saving.** `0x6C76E01B` opens a folder's rules (store, entry ID, out rule set, optional restriction). `0x6C78799A` adds a rule (sequence, state, user flags, provider, condition, actions); its arguments go to the setters `+0x18`, `+0x20`, `+0x28`, `+0x30`, `+0x38` and `+0x40`. `0x6C7875AE` saves. Run: one `ModifyTable` with flags `0`, and a `ROW_ADD` for each new rule with exactly `PR_RULE_SEQUENCE`, `PR_RULE_STATE`, `PR_RULE_USER_FLAGS`, `PR_RULE_CONDITION`, `PR_RULE_ACTIONS` and `PR_RULE_PROVIDER` (`test_saving_rules`).
* **AutoReply.** `0x6C772B5C` makes an action of type `4` (`OP_OOF_REPLY`), whose template has `PR_MESSAGE_CLASS` `IPM.Note.Rules.OofTemplate.Microsoft` (`0x6C7729F5`). `0x6C78799A` then adds the rule with sequence `0x32`, state `0xD`, user flags `2`, provider `MSFT:TDX OOF Rules` and no condition (`0x6C772B8F`–`0x6C772BA1`).
  * Run in Outlook 97 with the CD's Exchange client (`test_the_out_of_office_assistant_in_outlook_97_saves_the_oof_state_the_autoreply_and_a_rule`). Out of the Office and OK sent `RopSetProperties` of `PR_OOF_STATE` true on the logon; the window, opened again, read it back and checked "Out of the Office". In the Office and OK set it false.
  * With the Rules Wizard installed (`test_the_out_of_office_assistant_and_the_rules_wizard_leave_each_other_s_rules`), Tools still had Out of Office Assistant. Its AutoReply rule (`MSFT:TDX OOF Rules`, sequence `50`) and the two `RuleOrganizer` rules a Rules Wizard upload added were both kept, with the assistant saved before the upload or after it.
  * The template was made with `RopCreateMessage` in the Inbox, associated, with `PR_BODY` the text, `PR_RTF_COMPRESSED`, `PR_RTF_IN_SYNC` true and `PR_MESSAGE_FLAGS` `MSGFLAG_UNSENT`.
  * `RopModifyRules` sent the rule's `PR_RULE_CONDITION` as the single byte `0xFF`, a `RestrictType` MS-OXCDATA doesn't list. The `OP_OOF_REPLY` data was the Inbox's folder ID, the template's message ID and 16 zero bytes.
  * A rule added with "Hello" in Subject and Delete had sequence `100`, state `0x15` and `OP_MOVE` to Deleted Items with flags `1`.

### 16.3 Conditions

* **Builder** (`0x6C77E068`, thiscall on the Edit Rule dialog: base, out restriction, out "exception", out description). The dialog keeps From (an `ADRLIST`) at `+0xE4`, Sent To at `+0xE8`, "Sent directly to me" at `+0xEC`, "Copied (Cc) to me" at `+0xF0`, the subject at `+0xF4` with its check at `+0xF8`, the body at `+0x100` with `+0x104`, the Advanced restriction at `+0x110`, its description at `+0x114`, and "Only items that do not match" at `+0x120`. Bit `0x2` of `+0x68` picks the "Me" or "Folder" texts. The constructor (`0x6C77CB77`) takes it from its seventh argument. The rule list's Add and Edit (`0x6C773BA3`, `0x6C774034`) pass `1` when the list's kind (`+0x48`) is `1` (Inbox) or `2` (Out of Office), and `0` for `3` (Folder Assistant). Read the code. A part with nothing to test returns `0x81003492`, and is skipped.
* **Words.** `RES_CONTENT` with fuzzy level `0x50001`, split at `;` into a `RES_OR`, each part as typed.
* **People.** Each entry is opened with `IAddrBook::OpenEntry` and asked for `PR_SEARCH_KEY` and `PR_ENTRYID`; anything but `S_OK` falls back to `RES_CONTENT` on the name. An entry longer than 20 bytes whose provider is `MUIDEMSAB` (`dca740c8c042101ab4b908002b2fe182`) and whose `PR_DISPLAY_TYPE` is `1` adds `PR_SENDER_ENTRYID` `RELOP_MEMBER_OF_DL` (`100`) for From. Sent To, "to me" and "cc me" are one `RES_OR` (`0x6C784949`).
* **Run** (`test_subject_and_body`, `test_sent_directly_and_copied_to_me`, `test_from`, `test_sent_to`, `test_conditions_are_anded_and_negated`): each restriction in [Exchange assistants §4](ExchangeAssistants.md#4-conditions), and the descriptions `SUBJECT:hello`, `FROM:Someone;Team`, `TO:Someone`, `NOT:SUBJECT:hello` and `SUBJECT:hello; FROM:Someone; Sent Directly to Me`.

### 16.4 Advanced conditions

* **Builder** (`0x6C7756FC`, thiscall on dialog 203: base, out restriction, out "do not match", out description).
  * Its data exchange (`0x6C7778AA`) keeps
    * At least (2045) at `+0x70`;
    * At most (2046) at `+0x7C`;
    * Received From (2047) at `+0x88` and `+0x98`;
    * To (2048) at `+0x8C` and `+0x90`;
    * Only unread items (2081) at `+0xA0`;
    * attachments (2049) at `+0xA4`;
    * "Only items that do not match" (2082) at `+0xA8`;
    * Importance (2157, list 2004) at `+0xAC` and `+0xB0`;
    * Sensitivity (2161, list 2160) at `+0xB4` and `+0xB8`;
    * "Show properties of" at `+0xBC`: `1` Selected forms (radio button 2083), `2` Folder (2084) or `3` Document (2087), from the code that sets it (`0x6C78368F`), which ticks the button;
    * the forms' check, list and name at `+0xC0`, `+0xC4` and `+0xCC`.
  * "Only items that do not match" is handed back, not applied here.
* Run on real DLLs (`test_the_inbox_assistant_s_advanced_dialog_opens_on_selected_forms_with_folder_and_unread_greyed_out` in `tests/test_o97_real_assistant.py`): in the Inbox Assistant, radio button 2083 (Selected forms) is checked, and 2084 (Folder) and check box 2081 (Only unread items) are disabled, with or without a form in the Inbox's library.
* Run on real DLLs (`test_a_form_property_with_a_list_of_values_takes_names_typed_in_its_box`): an `FPST_ENUM_PROP` record's test is on its `nmidIdx` name's ID with type `PT_LONG`, for `PT_STRING8` too. A record whose `nmidIdx` is all zeros made the dialog write past its tag array and crash.
* **"Show properties of" in Outlook 97** (`test_the_advanced_dialog_s_selected_forms_come_from_the_folder_s_and_the_organization_s_forms_libraries`, `test_the_advanced_dialog_s_document_choice_is_wmsui32_s_document_and_post_forms`). Selected forms saved `1` and Document `3`. Forms... (2086) is enabled only for `1`. In the Folder Assistant (`test_the_folder_assistant_s_advanced_dialog` in `tests/test_o97_real_assistant.py`), the dialog opened with 2083 ticked and 2084, 2087 enabled and "Only unread items" (2081) disabled. Folder with nothing else set gave a rule with only its Subject test; Folder with "At least 5" gave a `RES_COMMENT` with `0x60000003` `2` and `0x68010003` `2` around `PR_MESSAGE_SIZE` `RELOP_GE` `4097`. Document uses the list at `0x6C734348`, `IPM.Document` and `IPM.Post`; the forms' name came back as `Document;Post` and the tests were on `IPM.Document` and `IPM.POST`, the names `wmsui32.dll`'s own standard forms list has.
* **Select Forms** (in the NT copy). The libraries list is a combo box; the forms list has the class `WMSUIVLB` (window procedure `0x6C79DCF4`).
  * Each library is read through its folder's associated contents table, restricted to a `RES_AND` of `PR_MESSAGE_CLASS` `RELOP_EQ` `IPM.Microsoft.FolderDesign.FormsDescription`, `RES_BITMASK` `BMR_EQZ` on `0x68060003` with `4`, and `RES_PROPERTY` `RELOP_EQ` on `0x68051003` with `0x00010005` (multivalued, so any value matches, MS-OXCDATA 2.12.5.1).
  * Its columns: `0x6800001E`, `PR_DISPLAY_NAME`, `0x68040048`, `PR_ROW_TYPE`, `0x6801001E`, `0x6802001E`, `PR_DEPTH`, `0x682F001E`, `0x68070003`, `0x68060003`, `0x6808000B`, `0x68090048` and `PR_MESSAGE_CLASS`.
  * Add is enabled only when the selected row's `+0x48` is `1`, its `PR_ROW_TYPE` `TBL_LEAF_ROW`.
  * The form information's properties map to the description's at `0x6C7578AC`; a named property's ID is moved down by `0x1500`. Installing a form (`0x6C744C63`) writes `0x68060003` as `0`.
* **Installing a form from its `.cfg`** (`0x6C744C40`, one `SetProps` of `0x17` values). The `[Description]` keys are read at `0x6C743780`–`0x6C743940` into the installer's object:
  * `Locale` `+0x130`, `DesignerTool` `+0x154` (written as `0x682D001E`), `DesignerToolGuid` `+0x160` (`0x682E0048`), `DesignerRuntimeGuid` `+0x180` (`0x68090048`), `Number` `+0xCC` (`0x682B001E`), `ComposeInFolder` `+0x190` and `ComposeCommand` `+0x194` (`0x682F001E`).
  * `0x68070003` is `ComposeInFolder` made `0` or `1` (`cmp ebx, 1; sbb; inc`).
  * Run (`test_installing_a_form_keeps_its_description_keys` in `tests/test_realmapi.py`): Vacation Request with `Number=EX-42`, `ComposeCommand=&Vacation Request`, `ComposeInFolder=1`, `DesignerTool`, `DesignerToolGuid` and `DesignerRuntimeGuid`. The local registry's `FRMCACHE.DAT` kept the description as the form's class, a count and that many `SPropValue`s, strings and GUIDs given as offsets from the end of them. Each key had its value, `0x68070003` `1`, `0x68060003` `0`, `0x6803000B` and `0x6808000B` false.
  * `0x6808000B` comes from `0x6C75DB80`, which looks the MAPINAMEID {`0x6C7352E0` = {77F69534-6B7D-101B-9F0D-00AA003BA905}, `MNID_ID`, `0`} up in the installer's `+0x12C` and gives its value; the property is true if that value isn't `0`, false if it isn't there.
  * `+0x12C` is built by `0x6C75D010` from the `.cfg`'s `[Extensions]` section (its strings `Extensions`, `Extension.`, `Type` and `Value`). It holds a count (`+4`), the values (`+0x10`, 16 bytes each, like `SPropValue`s) and the names (`+0x14`, 0x1C bytes each: the GUID at `+0`, the kind at `+0x14`, the ID or name at `+0x18`). `0x6C75DB80` (thiscall, `ret 0xC`) returns the value's tag and a pointer to it (`+8`).
  * Run (`test_a_form_s_conflict_extension_sets_its_conflict_flag` in `tests/test_realmapi.py`): Vacation Request with `[Extensions]` `Extension.A=Conflict` and `[Extension.Conflict]` `Type=3`, `NmidPropset={77F69534-6B7D-101B-9F0D-00AA003BA905}`, `NmidInteger=0`: `Value=1` gave `0x6808000B` true and `Value=0` false, the flags `0` both times.
* **Reading `0x6808000B`** (`0x6C752980`). It reads `0x68040048`, `0x68090048`, `PR_FORM_HOST_MAP`'s description property (`0x68051003`) and `0x6808000B` (tags at `0x6C7329B0`) and gives back the class ID and runtime GUID. When its third argument is set and `0x6808000B` is missing or false, it returns `0x01003441`.
  * `IMAPIFormMgr::IsInConflict` (slot 14 of the vtable at `0x6C732A20`, `0x6C755E30`) calls it with the argument `1` (`0x6C755E84`).
  * `IMAPIFormMgr::LoadForm` (slot 4, `0x6C7548C0`) passes `0x800` of the message status it reads with `GetProps` (`0x6C754A40`); MS-OXCMSG 2.2.1.8 names `0x00000800` of `PidTagMessageStatus` msInConflict.
* **The flags `0x68060003`.** `0x6C73C520` sets `0x4` (`0x6C73CD65`) when a copied property list has `0x68060003`; `0x6C748730` sets `0x2` or `0x1`; `0x6C761D10` sets `0x2` (`0x6C761FEE`).
  * The Forms Manager's message map (`AFX_MSGMAP_ENTRY` `WM_COMMAND` entries, `0x6C7320E0`–`0x6C732248`): Copy `6030` → `0x6C747E50`, Update `6035` → `0x6C7492B0`, Delete `6033` → `0x6C7479E0`, Properties `6032` → `0x6C747290`, Install... `6014` → `0x6C74A460`, Save As `6023` → `0x6C74B2C0`.
  * `0x6C747780` sets the buttons from the selected rows (`+0x48` = `1`, a leaf row). Update is enabled only if every selected row's flags (`+0xB8`) have `0x2` and the list's library has `0x100` at `[this+list*4+0x120]`; Delete needs that bit alone; Properties needs one row; Save As needs one row in the right-hand list.
  * `0x6C748730` (target, source, …, keep host): `CopyTo` from the source with no exclusions, or, when its last argument is set, excluding `0x68280102` and `PR_MESSAGE_ATTACHMENTS` (`0x0E13000D`, the array at `0x6C7487D2`). `0x6C7488F0` then writes `0x68280102`. With the argument set, `0x6C748AD0` reads `0x68051003` and `0x682C1014`, fails with `0x80040119` if the host at `[0x6C7A6C00]` isn't in the map, and sets `0x68051003` to that one host (`0x6C748DD8`). Last it reads `0x68060003` (the tag list at `0x6C732778`) and writes it back OR `2` (`0x6C748882`), or with the argument set the value read OR `1` (`0x6C74888F`), then `SaveChanges`.
  * Copy calls `0x6C748730` from `0x6C748429` with that argument `0`. Update calls it from `0x6C74961B` with bit `0` of the row's flags (`+0xB8`).
  * A scan of every file on the Outlook 97 CD for the dword `0x68060003` found it only in `emsuix32.dll` (13 times in each of its Windows 95 and Windows NT copies), and once each in `mspst32.dll` and `scanpst.exe` as part of a column list.
  * Delete (`0x6C7479E0`) asks with string `0x3453` and the flags `0x4004` (`MB_YESNO` with `MB_HELP`), then sends `RopDeleteMessages`.
  * Opening an item: `0x6C753014` → `0x6C739B40` → `0x6C73C520`, which builds the cached description with `0x68051003` reduced to the host at `[0x6C7A6C00]` and the flags OR `4`.
  * Run (`test_the_forms_manager_s_update_copies_again_and_with_flag_1_keeps_one_host` in `tests/test_exchange.py`): after Copy, the right-hand list showed the copy and Update was enabled in the same dialog. Its `0x68280102` was the public store's entry ID and the original's message entry ID, each after its size. Update gave the flags `2` again. With the copy's flags set to `3` and the dialog opened again, Update gave the flags `1`, `0x68051003` `[0x00010005]`, and the same `0x68280102`. Delete, answered Yes, removed the copy; the original kept `0`.
  * Run (`test_opening_an_item_caches_its_form_with_flags_4`): Vacation Request with `Hidden=1` and the conflict extension (`Value=1`), installed in Personal Forms, then an `IPM.Note.Vacation` item delivered and opened. `FRMCACHE.DAT` then had Vacation Request's description with the flags `4`, and `0x6803000B` and `0x6808000B` true as in Personal Forms; the one in Personal Forms kept the flags `0`.
  * In `FRMCACHE.DAT` a boolean's `SPropValue` holds the value in its first 2 bytes, as MAPI's `SPropValue` union does (`unsigned short b`); the other 2 bytes are whatever was in memory.
  * Run (`test_the_forms_manager_copies_a_form_with_flags_2_and_installs_one_hidden` in `tests/test_exchange.py`): Tools, Options, Ctrl+Tab ten times to the Exchange Server page, Manage Forms... (`4056`). The Forms Manager's lists are `WMSUIVLB` controls; Copy is `6030` and Install... `6014`, and the Form Properties dialog's Hidden is `6046`. Copying Leave Request from the organization's library put its description in Kim's Common Views folder with its properties and the flags `2`; the original kept `0`. Installing Vacation Request with Hidden ticked gave `0x6803000B` true, the flags `0` and `0x6808000B` false. Copying from Personal Forms to the organization's library, and from the organization's library to a public folder's (its Forms page's Manage..., `4011`), also gave `2` through `0x6C748429`.
  * Copy sends the description to the server as a FastTransfer stream: `RopFastTransferDestinationConfigure` (CopyTo) on a new associated message, `RopTellVersion` on both contexts, then `RopFastTransferDestinationPutBuffer` with the source's `RopFastTransferSourceGetBuffer` data.
  * Run: the list of libraries had the Inbox, the public folders' forms library for the user's locale, Personal Forms and Application Forms. A form picked from the Inbox and one from the public library gave the forms' name `Leave Request;Expense Report`, the last added first, and a `RES_OR` of `RES_CONTENT` (`0x40002`) on each form's class. The panel showed the form's comment, version and contact; "Form Number" stayed empty.
* **A form's property definitions** (`0x6C75B700`). On Close the description is opened again, and `0x68340102`, `0x6835001E`, `0x68360102` and `0x68370102` are read. `0x6C75B540` (record, names, rest, named properties' names, GUID cursor) turns each `0x30`-byte record's offsets into pointers: `pszDisplayName` (`+0x14`) into `0x6837`; `lpguid` (`+0x08`) `-2` for `PS_MAPI` and `-3` for `PS_PUBLIC_STRINGS`, else into `0x6837`; for `MNID_STRING` (`+0x0C`), `+0x10` in characters into `0x6836`; for `FPST_ENUM_PROP` (`+0x18`), `pfpev` (`+0x2C`) into `0x6837`, whose 8-byte entries' names point into `0x6835`, and `nmidIdx` the same way. Each `\n` is made a NUL.
  * Run (`test_a_form_s_property_from_its_library_description_gives_a_form_property_test`): a text property `PS_PUBLIC_STRINGS` "Project" was listed as a window with a check box and a rich edit control. Ticking it and typing "Apollo" gave the comment of kind `4` around a `RES_AND` of `RES_EXIST` and `RES_CONTENT` (`0x50001`) on the ID the server gave the name.
* **Form properties.** The Advanced dialog keeps the form's `SMAPIFormPropArray` at `+0xDC` (its count at `+0xD8`) and the properties' tags at `+0xE0`.
  * `0x6C77710F` (thiscall: restrictions, count) makes one editor per property at `+0xE8` (count `+0xE4`), carries over the old editors' settings, and loads the restrictions given.
  * The editor's class comes from the property's type and `nSpecialType` (`FPST_ENUM_PROP`): text `0x6C733998`, a list of values `0x6C7339D8` (text or `PT_LONG`), `PT_I2` and `PT_LONG` `0x6C733958`, `PT_FLOAT` and `PT_DOUBLE` `0x6C733918`, `PT_CURRENCY` `0x6C7338D8`, `PT_BOOLEAN` `0x6C733A18` and `PT_SYSTIME` `0x6C733898`, all based on `0x6C733A58`.
  * An editor is on when `+4` is set. Its `+0x14` points at its `SMAPIFormProp`, and `+0x18` is the tag.
  * The text is a `CString` at `+0x2C`, with its length at `+0x30`; a text editor whose length is `0` turns itself off.
  * The comparison's list index is at `+0x44` (numbers), `+0x34` (dates) or `+0x28` (yes/no). A date is a `FILETIME` at `+0x2C`.
* **Building them** (`0x6C77618D`). Counts the editors that are on (`0x6C776161`); with none it returns `0x81003492`.
  * It makes the `RES_COMMENT` with the comment's kind (`0x60000003`) `4` and "more than one" (`0x6001000B`), and calls slot `+0x34` of each editor that is on.
  * Every editor starts with `0x6C77A7D3`, which writes the `RES_AND` of `RES_EXIST` and the slot for the test.
  * Text goes through `0x6C784250`; a list of values splits its text with `0x6C782940`, and for `PT_LONG` (`0x6C77B1C7`) compares each name with `_stricmp` against `pfpevAvailable`, failing with `0x80004005` when none matches.
  * Numbers are converted by `0x6C782B62`, through `VariantChangeType` from `oleaut32.dll`, which the Advanced dialog binds when it is made (`0x6C7897EB`, called at `0x6C77528E`).
  * The comparisons come from tables: numbers `0x6C733C78` (`0`, `4`, `2`), dates `0x6C733CA0` (`0`, `3`).
  * A `PT_DOUBLE`'s limits are its size times `0x6C733CA8` (`-5e-7`) and `0x6C733CB0` (`5e-7`), added to the value.
  * A `PT_FLOAT`'s are the value times `0x6C733CB8` (`0.9999995`) and `0x6C733CC0` (`1.0000005`), stored as single precision (`0x6C77C272`).
  * A decimal's text is `sprintf` `%g`.
  * A date is set to midnight local time (`FileTimeToLocalFileTime`, `LocalFileTimeToFileTime`) and formatted by `wmsui32.dll`.
  * The Advanced builder adds the result (`0x6C775943`) whenever an editor is on.
* **Run** (`test_form_property`, `test_form_property_decimal`, `test_form_property_decimal_zero_and_negative`, `test_form_properties_combined`, `test_form_property_value_not_in_its_list`): each test in [Exchange assistants §5](ExchangeAssistants.md#form-properties) and each description in [§10](ExchangeAssistants.md#10-rule-descriptions), with properties of every type.
  * As `PT_DOUBLE`, `1.5` gave `1.49999925` and `1.50000075`, `-2` gave `-2.000001` and `-1.999999`, and `0` gave `0` and `0`.
  * As `PT_FLOAT`, `-2` gave a lower limit of `-1.999999` and an upper limit of `-2.000001`.
  * "Low; High" gave a `RES_OR` of `10` and `30`, and "Huge" failed with `0x80004005`.
* **Run** (`test_advanced`, `test_advanced_received`, `test_advanced_forms_and_not_match`): each restriction in [Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions), and the descriptions `SIZE: >=5K; `, `SIZE: <5K; `, `UNREAD; `, `W/ATTS; `, `IMPORTANCE:High; `, `IMPORTANCE:Low; ` and `SENSITIVITY:Confidential; `.
* **Received dates** (in the NT copy). The Received boxes are `MLVIEW_DATE` controls (2129, 2130). On OK, From goes through `0x6C77FCB7` and To through `0x6C77FDD2`: each calls `FileTimeToLocalFileTime`, `FileTimeToSystemTime`, sets the time of day (00:00, or 23:59:30), then `SystemTimeToFileTime` and `LocalFileTimeToFileTime`. Run in Outlook 97 with the CD's Exchange client (`test_the_inbox_assistant_s_received_dates_are_local_days_saved_in_utc`), the clock at 1996-01-01 00:00 UTC and both boxes ticked on their first date: on UTC, `1996-01-01 00:00` and `23:59:30`; on UTC−5, `1995-12-31 05:00` and `1996-01-01 04:59:30`; on UTC+10, `1995-12-31 14:00` and `1996-01-01 13:59:30`.
* **Selected forms' text** (`0x6C7758A3`). The forms' name is a `CString` at `+0xCC` (length `+0xD0`).
  * With a length of 10 or more the text is `FORMS:` (`0x6C797C94`), the name's first 10 characters (`CString::Left`, `0x6C78E48D`) and the text at `0x6C797E20`; otherwise `FORM:` (`0x6C797C90`) and the name.
  * `0x6C797E20` is filled from string 50004 (`...`) by `0x6C78AB35`, which fits a text into a box, the first time it runs (`0x6C78AC4F`, flag `0x6C797A1C`).
  * Its callers are the Advanced dialog's document box (`0x6C778169`, `0x6C778B52`, both only for Document) and the Edit Rule dialog's Move or Copy folder (`0x6C780D83`).
  * Run (`test_selected_forms_text`): `Expense` gave `FORM:Expense`, and `Vacation Request` gave `FORMS:Vacation R`, or `FORMS:Vacation R...` once `0x6C78AB35` had run; one form or two made no difference.

### 16.5 Actions

* **Check boxes.** The Edit Rule dialog's data exchange (`0x6C77EB83`–`0x6C77EC39`) keeps Alert (`2018`) at `+0x40`, Delete (`2076`) at `+0x44`, Copy to (`2031`) at `+0x48`, Move to (`2013`) at `+0x4C`, Forward (`2028`) at `+0x50`, Reply with (`2025`) at `+0x54`, Custom (`2043`) at `+0x58`, Return to Sender (`2156`, only when `+0x134` is `1`) at `+0x5C`, and "Do not process subsequent rules" (`2128`) at `+0x60`.
* **Builder** (`0x6C77D44F`). Counts the check boxes and allocates an `ACTIONS` of version `1` with `0x30`-byte actions, which it fills from the last.
  * Delete, when bit `0x1` of `+0x68` is set, gets `PR_STORE_ENTRYID` and `PR_IPM_WASTEBASKET_ENTRYID` from the store at `+0x128` (`0x6C77D5A9`) and makes `OP_MOVE` with flags `1`; otherwise `OP_DELETE` (`0x6C77D641`).
  * The dialog's reset (`0x6C77CD2F`) sets that bit when `+0x134` is `0` (`0x6C77CE17`).
  * Return to Sender is `OP_BOUNCE` with code `0x26` (`0x6C77D6C0`).
  * Alert is `OP_DEFER_ACTION` (`0x6C77D75F`): `n`, then `T` or `F` from `+0x6C`, then `=%6ld` (`0x6C797554`) of the length at `+0x84`, the string at `+0x80`, `;` and the string at `+0x74`.
  * Forward is `OP_FORWARD` (`0x6C77D91A`) with the flavor at `+0xAC` and the recipients at `+0xB0`.
  * The Method list (`0x6C77F10E`) takes strings 23043–23045 with flavors `0`, `3` and `4` from the table at `0x6C733E90`; when `+0x64` is below `5` it offers only the first.
  * Move and Copy go through `0x6C77DD56`, whose first argument is `1` for a move.
  * Custom is `OP_DEFER_ACTION`: `p`, then `=%8ld` (`0x6C79754C`) of the length at `+0xDC`, the string at `+0xD8`, `;` and the string at `+0xCC`.
  * Reply with is `OP_REPLY` (`0x6C77DBF3`), with the template's GUID from `+0xBC`.
  * Run in Outlook 97 with the CD's Exchange client (`test_an_inbox_assistant_reply_template_is_written_in_an_outlook_97_message_window`). Template... made an associated message in the Inbox (`IPM.Note.Rules.ReplyTemplate.Microsoft`), opened its attachment table (`RopGetAttachmentTable`) and showed it in Outlook's window "Untitled - Message". Closing it asked "Do you want to save changes?"; Yes saved `PR_NORMALIZED_SUBJECT`, `PR_BODY`, `PidLidCurrentVersion` and `PidLidCurrentVersionName` (`8.0`). The `OP_REPLY` data was the Inbox's folder ID, the template's message ID and a GUID of zeros.
* **Run.** Each check box gave the action in [Exchange assistants §6](ExchangeAssistants.md#6-actions) (`test_move_copy_and_reply` to `test_forward`).
* **Description.** The builder's second argument is the text for the rule list.
  * Move and Copy's folder is kept as a size and an entry ID: for Move, the store at `+0xA0` and `+0xA8` and the folder at `+0x9C` and `+0xA4`; for Copy, `+0x90`, `+0x98`, `+0x8C` and `+0x94`.
  * `0x6C78B68F` opens the folder for `PR_ENTRYID`, `PR_DISPLAY_NAME` and `PR_STORE_ENTRYID` (`0x6C797A28`), then the store for `PR_IPM_SUBTREE_ENTRYID` and `PR_DISPLAY_NAME` (`0x6C797A38`), and compares the two entry IDs with `IMAPISession::CompareEntryIDs`.
  * Run (`test_action_text`, `test_move_and_copy_text`): each text in [Exchange assistants §10](ExchangeAssistants.md#10-rule-descriptions).

### 16.6 Deferred actions

* **Start-up.** `ExchangeRegExt` (export 7, `0x6C78C33D`) makes the extension object (`0x3F4` bytes).
  * Its `IExchExt::Install` (`0x6C7706DB`, slot 3 of the vtable at `0x6C73324C`) accepts contexts `2`, `4` and `0xD`, gets the session with `GetSession`, and calls `0x6C77041C`.
  * That starts the watcher (`0x6C76C78B`), makes the two windows ([§16.1](#161-dialogs-and-the-rule-list)) and calls `0x6C770336`, which finds the mailbox and adds it to the watcher (`0x6C76CABD`).
  * Run (`test_start_up`): Install returned `S_OK`, the mailbox was opened with `OpenMsgStore` flags `0x2D`, and its Deferred Action Folder was opened.
* **Another user's mailbox** (`test_another_user_s_inbox_opens_but_the_assistants_keep_to_kim_s_own_mailbox`). File, Open, Exchange Server Folder with "Lee" sent `RopLogon` with Lee's DN (logon flags `1`, open flags `0x0C`) on Kim's session, then opened Lee's root and Inbox and registered for their notifications. Nothing else of Lee's was opened, so Lee's Deferred Action Folder wasn't watched. A deferred action message there for an alert rule naming this profile stayed, and dialog 209 stayed hidden. Lee's window's Tools menu had the Inbox Assistant fifth; it showed Kim's Inbox rules.
* **Stores.** The watcher reads the session's stores table with `PR_MDB_PROVIDER`, `PR_INSTANCE_KEY`, `PR_ENTRYID` and `PR_DEFAULT_STORE` (`0x6C797940`) into a list (`0x6C788909`, one record per row from `0x6C788A04`) and advises on it for `fnevTableModified` (callback `0x6C789080`).
  * `0x6C78B274` sorts each store by its provider GUID: the private store gives flag `2`, the public store `1`, personal folders (`MSPST_UID_PROVIDER`) `0x20` and a delegate store `0x40`; the default store adds `8`.
  * `0x6C78845F` finds a store by flag; `0x6C770336` asks for `2`.
  * A store without `PR_MDB_PROVIDER` and `PR_INSTANCE_KEY` isn't listed.
* **Stores table callback** (`0x6C789080`: list, count, notifications). It checks the list's tag `0x730214F1` and, under the list's lock, sends `TABLE_ROW_ADDED` to `0x6C789183`, `TABLE_ROW_DELETED` to `0x6C789257` and `TABLE_ROW_MODIFIED` to `0x6C789309`; other events do nothing.
  * An added row must have the four columns; the store is opened (`0x6C788B6F`) and its record added.
  * A removed or changed row is found by `PR_INSTANCE_KEY` (`propIndex`).
  * A change sets or clears flag `8` from `PR_DEFAULT_STORE`.
  * Each tells the subscribers whose mask meets the record's flags (`0x6C788DAC`, per thread): `1` added, `2` removed, `4` changed.
  * The watcher subscribes with mask `0xA` (`0x6C76CA01`), which re-reads "back-patched only", adds the store on `1` (`0x6C76CABD`) and removes it on `2` (`0x6C76CA5A`).
  * Run (`test_stores_table_changes`):
    * removing the mailbox emptied the list and a later row in its folder was ignored;
    * adding it again took two ticks for one message, with no sound;
    * clearing `PR_DEFAULT_STORE` changed its flags from `0xA` to `0x2`;
    * personal folders added as the default store were listed with `0x28`, and no Deferred Action Folder was opened;
    * `TABLE_CHANGED` did nothing.
* **Watcher** (constructor `0x6C76C714`, `0x6C` bytes). `+0xC` is its hidden `DafProcessorClass` window (`0x6C76C95B`), `+0x18` and `+0x1C` are the two provider names, `+0x20` this profile's suffix, `+0x44` the time limit, `+0x4C` "whole-folder read" and `+0x68` the timer.
  * The limit comes from `0x6C76C69B`: `FtMulDw` (ordinal 124) of `0x5A0` and one hour (`0x861C46800`), then `FtSubFt` (ordinal 123) of local time now and that.
  * Outlook 97's `0x10016D15` is the same code.
  * Run: with the harness's clock at 1996-01-01, the limit was 1995-11-02.
  * The columns are at `0x6C7331F0`.
  * Adding the mailbox (`0x6C76CABD`) sets bit `0x1` of its record's `+0x20` ("found at start-up") and `+0x4C`, then starts the processor (`0x6C76C8DF`): `SetTimer` with ID `1` and 750 ms, or `PostMessage` of `0x600` if that fails.
* **Processor** (`0x6C76C86C`, the window's procedure). On `0x600` (lParam the watcher) or `WM_TIMER` (the watcher from `GetWindowLong` `0`) it calls `0x6C76CD40`, which handles one row per call and reads 50 rows at a time (`QueryRows` at `0x6C76CE2E`). When a read gives none, it advises on the folder's table for `fnevTableModified` (callback `0x6C76CF5D`), kills the timer and removes any `0x600` left (`0x6C76C91D`). Run (`test_start_up_handles_one_message_per_tick`): 0, 1, 50, 51 and 120 messages took 1, 2, 51, 52 and 121 ticks, with 1, 2, 2, 3 and 4 reads. Run on real DLLs (`test_the_start_up_read_handles_one_message_per_tick`): four deferred action messages in the folder when Outlook 97 started were deleted one at a time, 0.75 seconds apart.
* **Table callback** (`0x6C76CF5D`). A `TABLE_NOTIFICATION` is used only when its row has 10 columns, or for `TABLE_CHANGED` and `TABLE_RELOAD` (`0x6C76CFE6`).
  * `TABLE_CHANGED` and `TABLE_RELOAD` go to `0x6C76D09C`, which reads the whole folder at once.
  * `TABLE_ROW_ADDED` goes to the row handler with "back-patched only" from `0x6C76D562`; `TABLE_ROW_MODIFIED` does too, but only when that is set.
  * Run (`test_a_new_row_needs_all_ten_columns`, with the table's columns changed so that its row had nine): the row was ignored.
  * In Outlook 97's NT copy the callback is `0x6C775D10`, and the test of the row's `cValues` (`+0x34` of the notification) is at `0x6C775D9E`.
  * Run on real DLLs (`test_a_new_row_without_one_of_the_ten_properties_is_still_handled` in `tests/test_o97_real_assistant.py`): a deferred action message without `PR_RULE_IDS`, `PR_CREATION_TIME` or `PR_MESSAGE_CLASS`, announced with `TableRowAdded`, came from the server with an error in that column (MS-OXCDATA 2.8.3.2). EMSMDB32 gave the callback a `TABLE_ROW_ADDED` row with 10 values, the message was deleted, and the alert's sound played only without `PR_CREATION_TIME`.
  * Run (`test_later_reads`): a row added later was handled at once and its alert played; `TABLE_CHANGED` and `TABLE_RELOAD` handled every row at once and, being whole-folder reads, turned off another profile's old rule, which `TABLE_ROW_ADDED` didn't.
  * Run on real DLLs (`test_the_deferred_action_folder_s_table_events` in `tests/test_o97_real_assistant.py`, with EMSMDB32 taking the events from the Exchange server model as MS-OXCNOTIF gives them): `TableRowAdded` handled the new alert at once, with its sound, and left another profile's message from 1 October 1995 alone. `TableChanged` read the whole folder again at once, played the alert and turned the other profile's rule off. `TableRowModified` was ignored with the mailbox as the default store.
* **Back-patched only** (`0x6C76D562`: session, re-read). The answer is kept in `0x6C79750C` after the first call (`0x6C797508`). It opens the global profile section (`{C8B0DB13-05AA-1A10-9BB0-00AA002FC45A}`, `0x6C733220`) for `PR_PROFILE_TRANSPORT_FLAGS` (`0x66050003`). With `TRANSPORT_DOWNLOAD` (`0x1`) set, the answer is `1` unless `0x6C76D4DE` finds a store with flags `0xA`, the mailbox as the default store. Run (`test_back_patched_only`), with and without `TRANSPORT_DOWNLOAD`, with the mailbox and with personal folders as the default store.
* **Row handler** (`0x6C76D2DE`: context, folder, row, "back-patched only"). It tests the provider against both names with `0x6C773965` and the suffix at `+0x20`. When its last argument is set, a row is handled only if `PR_DAM_BACK_PATCHED` is true (`0x6C76D3BB`). A deferred error goes to `0x6C76EB26`, which needs `PR_RULE_FOLDER_ENTRYID`, `PR_RULE_ID` and `PR_RULE_ERROR`, opens the rule (`0x6C76E1AD`), and records `PR_RULE_ERROR` through `0x6C76DB5E`.
* **Another profile's rows.** During a whole-folder read, when `CompareFileTime` of `PR_CREATION_TIME` with the limit is `≤ 0`, it opens the rules of `PR_RULE_FOLDER_ENTRYID`, clears `ST_ENABLED` in each rule whose ID is in `PR_RULE_IDS` (8 bytes each), saves, and deletes the message. Run (`test_another_profiles_old_deferred_actions`): rules of either assistant provider, and a `RuleOrganizer` rule listed in `PR_RULE_IDS`, went from `1` to `0` and `3` to `2`; newer rows, rows outside a whole-folder read, and a `RuleOrganizer` row were left.
* **Executor** (`0x6C76EC05`: context, action, …, "found at start-up", "back-patched only"). Reads each action through `IExchangeRuleAction::GetAction` (action number, out rule ID, out action). `OP_MOVE` and `OP_COPY` go to `0x6C76F46C`, except that `OP_MOVE` is skipped when "back-patched only" is set (`0x6C76EC5B`). `OP_DEFER_ACTION` goes to `0x6C76ECC0` with "found at start-up" as its "quiet" argument. Anything else returns `0x81003491`. Any failure but `0x81003464` goes to `0x6C76E28F`.
* **Move and copy** (`0x6C76F46C`). Opens the store (`OpenMsgStore` flags `0x25`) and folder. `0x6C76D6DA` makes the copy: `CreateMessage` in the folder, `CopyTo` from the original, then the original's `PR_MESSAGE_FLAGS` with bit `0x200` (`MSGFLAG_NRN_PENDING`) cleared (`0x6C76D75C`) set on the copy, and `SaveChanges`. For a move it then calls `SetReadFlag` (`CLEAR_NRN_PENDING`, `0x40`) and `DeleteMessages` on the original's folder. Run (`test_client_side_copy_and_move`, `test_copy_keeps_the_message_flags_but_not_a_read_receipt`): flags `0x211` became `0x11`. Run on real DLLs (`test_a_copy_to_personal_folders_runs_on_the_client_once_back_patched` in `tests/test_o97_real_assistant.py`): `SetProps` on the new Personal Folders message with `PR_MESSAGE_FLAGS` `0x103` for an original with `0x303`.
* **Alert** (`0x6C76ECC0`). Binds `wmsui32.dll` again (`0x6C7894A3`), then opens the original (`0x6C7858BB`) for `PR_SENDER_NAME`, `PR_SUBJECT`, `PR_MESSAGE_DELIVERY_TIME`, `PR_STORE_ENTRYID` and `PR_ENTRYID`; one that can't be opened returns `0x81003464`.
  * The sound is skipped when the 10th character is `;`.
  * Its length is `atol` of the text after `=` when the 3rd character is `=`, and up to the `;` otherwise.
  * When "quiet" is `0` and `mmsystemGetVersion` (bound by `0x6C789723`) gives a version, `sndPlaySoundA` plays it with `SND_ASYNC` (`0x6C76EDEC`).
  * With `T` and the window made, the item is added (`LB_ADDSTRING`, then `LB_SETITEMDATA` and `LB_SETCURSEL`), the window shown, and the store advised on the original for `fnevObjectDeleted` and `fnevObjectMoved` (`0x6C785F77`, callback `0x6C7860CB`).
  * Nothing checks for a message already listed.
  * The date is formatted by `wmsui32.dll`.
  * Run (`test_alert_at_start_up`, `test_alert_when_a_message_arrives`, `test_alert_without_its_original`, `test_alerts_for_the_same_message_are_both_listed`, `test_new_item_leaves_when_its_message_is_deleted_or_moved`): the sound played only for a message added later; the sender `Someone` showed as `Someon...` in its column.
  * Run (`test_alert_sound_needs_a_winmm_version`): with `mmsystemGetVersion` giving `0` no sound was played, and the item was still listed.
  * Run on real DLLs (`test_an_alert_s_sound_needs_winmm_s_version`): for mail arriving while Outlook 97 ran, `mmsystemGetVersion` giving `0x030A` played the sound and `0` didn't; the message was listed either way.
* **New Items of Interest.** Selecting an item (`0x6C76F891`) puts its text in box 1004 and enables Read (1002).
  * Read (`0x6C76FCA3`) opens the message with `IMAPISession::OpenEntry` and, in `0x6C781A51`, asks it for `PR_ENTRYID`, `PR_PARENT_ENTRYID`, `PR_MESSAGE_FLAGS`, `PR_MSG_STATUS`, `PR_ACCESS`, `PR_MESSAGE_CLASS` and `PR_STORE_ENTRYID`, then passes it to `wmsui32.dll`.
  * That calls `MAPIOpenFormMgr` and `IMAPIFormMgr::LoadForm` (flags `8`, status `0`, the message's `PR_MESSAGE_FLAGS`, with a message site, the message and a view context, for `IID_IMAPIForm`).
  * It asks the form for `IPersistMessage`, advises on the form and on the original (`fnevObjectDeleted` and `fnevObjectMoved`), places the window (`SystemParametersInfo`, `GetWindowRect`, `EnumWindows`), and calls `IMAPIForm::DoVerb` with verb `0` and the New Items window as parent. Then it undoes both advises.
  * `IPersistMessage::Load` isn't called.
  * When `LoadForm` fails, it calls `IMAPIFormMgr::GetLastError` and tries `IPM`, then shows "The action could not be completed."
  * Run (`test_read_opens_the_message_in_its_form`), for `IPM.Note` and `IPM.Note.Custom`, with and without a form; the item stayed listed.
* **Custom action.** `p` must be followed by `=`; the length is `atol` of the next 8 characters and the name starts at the 11th. The name is looked up with `RegOpenKeyA` and `RegQueryValueExA` under `HKEY_LOCAL_MACHINE`; the key table at `0x6C734904`–`0x6C734914` also has the Forms Registry and `Client\Options` keys. The DLL's object is asked for `{00020E11-0000-0000-C000-000000000046}`, then Install (context `2`), Command and QueryRelease are called. Run (`test_custom_action`), with the stand-in DLL from Outlook 97's tests. An unregistered name returns `0x8100347D`.
* **In Outlook 97** (with the CD's Exchange client, in the NT copy, where the deferred error routine is `0x6C777D30`).
  * EMSMDB32 doesn't ask the server for `PR_DAM_ORIGINAL_ENTRYID` and `PR_RULE_FOLDER_ENTRYID`. Its `RopSetColumns` on the Deferred Action Folder asks for `PidTagDeferredActionMessageOriginalEntryId` (`0x674100FB`, a server ID) and the rule folder's folder ID (`0x67420014`, which MS-OXPROPS doesn't list) in their place, with `PidTagFolderId`, `PidTagMid` and the instance columns, and turns them back into entry IDs.
  * `0x6C777D30` checks that columns 3, 4 and 5 of the row are `PR_RULE_FOLDER_ENTRYID`, `PR_RULE_ID` and `PR_RULE_ERROR`, and does nothing otherwise. A deferred error message without those server IDs reached it with column 3 as `MAPI_E_NOT_FOUND`, and was deleted without being listed.
  * Run (`test_an_inbox_assistant_alert_reaches_new_items_of_interest_through_a_deferred_action_message`, `test_rules_in_error_lists_a_failed_client_action_and_the_server_s_deferred_error`): an alert rule made in the Inbox Assistant had provider `MSFT:TDX Rules` plus 32 hex digits and `OP_DEFER_ACTION` `nT=     0;Look`; its deferred action message was taken at once and listed in New Items of Interest. A custom action that isn't registered gave a `ROW_MODIFY` to state `3` and code `14`, and a deferred error message with `PR_RULE_ERROR` `6` gave its text; both rules were listed, the second selected, and both messages deleted with `RopDeleteMessages`.
* **Failure** (`0x6C76E28F`). Finds the rule by `PR_RULE_ID` with a restriction through `0x6C76E01B`, sets `ST_ERROR` and saves. The rule list is then updated (`0x6C774415`) and error `14` recorded through `0x6C76DB5E`. Run (`test_failed_client_action_marks_the_rule`, `test_a_failed_action_is_listed_in_rules_in_error`): state `1` became `3`, saved as a `ROW_MODIFY` of `PR_RULE_ID` and `PR_RULE_STATE`, for an `OP_REPLY` and for an unregistered custom action; the rule was listed with code `14`.
* **Other classes** were left alone (`test_other_deferred_messages_are_left`).
* **Rules in Error.** The recorder `0x6C76DB5E` (code, …) returns at once when the table's `+4` is `0`.
  * `0x6C76DAB1` skips a rule already listed, comparing its 8-byte ID.
  * Otherwise it adds the rule's description (`LB_ADDSTRING`) with a block of data (`LB_SETITEMDATA`) that starts with the code, the rule ID and the folder's entry ID, shows the window, makes Edit Rule (1007) the default button (`DM_SETDEFID`) and selects the new item.
  * Selecting (`0x6C76F8F4`) puts string `0x5A3F` + code in the Error box: strings 23104–23116 follow `RULE_ERR_UNKNOWN` (`1`) to `RULE_ERR_TOO_MANY_RECIPS` (`13`), 23117 is code `14`, and 23118 is "Changed".
  * Only `0x6C76E30F` (code `14`) and `0x6C76EBBA` (`PR_RULE_ERROR`) call the recorder.
  * Delete Rule asks with `MB_YESNO`; Yes restricts the rules table to `PR_RULE_ID` and removes the row.
  * Run (`test_deferred_error_is_listed`, `test_rules_in_error_lists_a_rule_once`, `test_rules_in_error_buttons`).

### 16.7 Outlook 97 converting these rules

Outlook 97's conversion was run inside Outlook 97 on Windows Messaging's own MAPI and the CD's Exchange client, on the actions above and each condition, as rows with provider data and a name put on the server (`tests/test_o97_real_conversion.py`: `test_each_action_converts`, `test_each_condition_converts`, `test_the_rules_that_aren_t_converted_are_reported`, `test_a_bitmask_other_than_the_attachment_ends_outlook`). The Inbox Assistant's own row, given provider data and a name, converted too (`test_the_real_assistant_s_rule_with_a_name_and_provider_data_converts`):

* **Actions.** The alert gave `0x0130` with the text after the `;` when its second character was `T`, and `0x0136` with the file when its length wasn't `0`; the custom action gave no element, Delete gave `0x012C` and forwarding as an attachment gave `0x012E`. An alert with a sound gave `0x0136` before `0x0130`. None crashed.
* **Forms.** The Advanced dialog's selected forms (a `RES_OR` of `RES_CONTENT` on `PR_MESSAGE_CLASS` in its comments) gave "…it is too complex"; a plain test of `PR_MESSAGE_CLASS` gave "…form conditions…".
* **An empty comment** (`test_an_empty_comment_stops_the_conversion`). For a rule whose condition was a `RES_COMMENT` with no properties, `EMSMDB32.DLL` gave the comment `cValues` `0` and an `lpProp` that wasn't `NULL`. `0x10035DD3` copies the condition (`0x1001A030`, `0x10019D9A`); the copy's count of the comment's properties (`0x10019201`) refuses `cValues` `0` with an array (`MAPI_E_INVALID_PARAMETER` at `0x100195E6`). `0x10035DD3` returns `E_OUTOFMEMORY` (`0x8007000E`, set at `0x10035FEF`) for any failed copy, and the caller left the loop, as for a row with no provider data.
* **People.** The address list is built at `0x100276DC`: `PR_DISPLAY_NAME`, `PR_RECIPIENT_TYPE` `1`, `PR_SEARCH_KEY` from the test, `PR_ADDRTYPE` pointing at the same string as the display name (`0x1002772E`), `PR_ENTRYID` and `PR_DISPLAY_TYPE` from the comment.
* **Bitmasks** (`0x10028CB0`: rule, tag, mask, relation, "exception"). Only `PR_MESSAGE_FLAGS` with bit `0x10` gives `0x00DE` or `0x020A`. Anything else asks for `0x00DD` (`0x10028EB3`), or `0x0209` as an exception (`0x10028D64`); the lookup returns `0`, and adding the element faults at `0x1003B7CB`, as for `0x013D` ([§3.6](#36-checked-by-running-it)).
* **Words.** A `RES_OR` of `RES_CONTENT` tests of one property gave no element, and the rest of the rule was converted.
* **Other restrictions** (the corpus's `R4x_Convert_Unusual`, `R4x_Convert_ByName_Several` and `R4x_Convert_BareKeys`, with rows another program could write):
  * `RES_CONTENT` `FL_SUBSTRING` on `PR_SENDER_SEARCH_KEY` with 300 bytes of `A` gave `0x00E6` with 254 bytes of `a`.
  * `RES_PROPERTY` `RELOP_EQ` on `PR_SENDER_NAME` gave no element and no message; the rule was saved with only "delete it".
  * `RES_BITMASK` `BMR_EQZ` of `MSGFLAG_HASATTACH` gave the exception `0x020A`.
  * A `RES_AND` of two `RES_PROPERTY` tests of `PR_FLAG_STATUS` gave one `0x00D0` `Any`. The converter reuses the rule's flag element when a second flag test comes (`0x10027EAC`).
  * A `RES_OR` of two people's `RES_COMMENT`s, each around `RES_PROPERTY` on `PR_SENDER_NAME`, gave "Inbox Assistant rule #4 failed to import due to a limitation of the import process."
  * A `RES_OR` of `RES_CONTENT` on `PR_SENDER_NAME` for two people gave one `0x00CB` with both; a `RES_OR` of two `RES_SUBRESTRICTION`s on the recipients around `RES_CONTENT` on `PR_DISPLAY_NAME` gave one `0x00CC` with the first only.
  * **No people** ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-and-98-crash-uploading-a-converted-person-test-with-no-people)). `RES_PROPERTY` `RELOP_EQ` on `PR_SENDER_SEARCH_KEY` outside a person's comment asks for `0x00CB` (`0x10028580`), and on `PR_SEARCH_KEY` outside a recipients' subrestriction for `0x00CC` (`0x100288A1`), with no address list. OK's upload builds their server forms: "from" at `0x10042123` (tests of `PR_SENDER_NAME`, `0x0C1A001E`, through `0x10044DDD`) and "sent to" at `0x1004219F` (a `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS`). Both reach `0x10044F6F`, which counts the list's entries with a non-null `rgPropVals` and reads `cEntries` without checking the pointer: the access violation is at `0x10044F75`, address `0`. Run one row at a time, each faulted there, the `0x00CB` from `0x10042128` and the `0x00CC` from `0x100421A4`. With both rules deleted in the window first, OK went on, and both rows had been turned off.
* **The corpus's cases** (`Convert_Assistant_People`, `Convert_Assistant_ToCc`, `Convert_Assistant_Advanced` and `Convert_Assistant_NotMatch`), with rows as the Inbox Assistant writes them, comments and all:
  * "Only items that do not match" around a person in From, "Sent directly to me", "Copied (Cc) to me" and both gave `0x01F7`, `0x01F4`, `0x020E` and `0x020F`. Around Sent To or an Advanced condition it gave "Inbox Assistant rule #2 failed to import; its type is not supported." The walker (`0x1002944E`) counts the calls made with the exception flag (rule `+0x4C`). With the Inbox Assistant flag, a count above 1 returns `3`, the reason "its type is not supported".
  * Sent To Bob or Zoë gave one `0x00CC` with Bob only, with no message; the element is added to the rule at `0x10033989`. From Bob or Zoë gave one `0x00CB` with both.
  * Sent To Bob or "Sent directly to me" gave `0x00C8` and `0x00CC`.
  * The Advanced conditions gave `0x00D2`, `0x00D3`, `0x00E1` (After `35490.0`, Before `35504.99965277778`), `0x00DE` and `0x00CE`; "hello; world" in the subject was dropped, and the Sales Team list in From gave `0x00CB` "Sales Team".
* **The Inbox Assistant's own rules** (`test_the_rules_wizard_converts_none_of_the_inbox_assistant_s_own_rules`, `test_converting_an_inbox_assistant_rule_with_no_name_ends_outlook_if_the_server_gives_an_error` and `test_converting_an_inbox_assistant_rule_with_provider_data_and_an_empty_name` in `tests/test_exchange.py`, with the CD's Exchange client and a rule the Inbox Assistant had saved).
  * `0x10035DD3` reads one rule (by index): `GetRowCount`, `SeekRow`, `SetColumns` with `PR_RULE_PROVIDER_DATA` alone (`0x10084D50`) and `QueryRows(1)`. It then allocates the value's `cb` (`MAPIAllocateBuffer`, `0x10035ECF`) without checking the type.
  * The column was `PT_ERROR`, so `cb` was `MAPI_E_NOT_FOUND`. `MAPIAllocateBuffer` failed (no heap gives `0x8004010F` bytes), the routine returned `E_FAIL`, and the caller left the loop (`0x100442D6` to `0x1004475E`). No `RopModifyRules` was sent and no message shown.
  * With the server giving an empty value for the column instead (`test_a_server_that_gives_an_empty_value_for_the_missing_provider_data_lets_the_inbox_assistant_s_rule_convert`), `cb` was `0` and the routine went on. The rule was converted, named "Inbox Assistant rule #1", and the Inbox Assistant's rule was turned off, with two `RopModifyRules` and no message.
  * With provider data, the routine went on: `SetColumns` with the 8 tags at `0x10084D18`, `QueryRows(1)`, then `strlen` of the eighth, `PR_RULE_NAME` (`0x10036092`–`0x100360A4`). With the server giving an error, its value was `0x8004010F`: an access violation at `0x100360A4`. With the server giving "", the rule was converted, named "Inbox Assistant rule #1", and the Inbox Assistant's rule was turned off.
* **Form properties** (`test_the_form_properties_convert_only_with_several_values`). A test of one value on a form property, with its `RES_EXIST` and comment or as a bare `RES_CONTENT`, was refused with "Inbox Assistant rule #1 failed to import; its type is not supported.", for text, numbers, yes/no, dates, decimals and two properties. A `RES_OR` of `RES_CONTENT` or `RES_PROPERTY` tests of one form property gave no element, nor did its `RES_EXIST`: the rule was converted with no condition, or with only the subject beside it (`0x00CD`). The Inbox Assistant's rule was turned off each time.

### 16.8 On the server

Supports [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server). The rules were saved by running Outlook 97 with the CD's Exchange client, then mail was delivered by the test server, which runs a folder's rules as MS-OXORULE 3.2.5.1 describes (`tests/test_exchange.py`):

* **AutoReply** (`test_the_server_sends_the_out_of_office_assistant_s_autoreply_once_to_each_sender`). `OP_OOF_REPLY`'s data was the Inbox's FID, the template's MID and a zero GUID. The server knows a sender by `PidTagSenderSearchKey`. Lee's two messages got one reply. Sam's first, with `PidTagAutoResponseSuppress` `0x10`, got none but put Sam on the list, so Sam's second got none. "In the Office" and "Out of the Office" each sent `RopSetProperties` with `PR_OOF_STATE` on the logon, and after them Lee and Sam each got a reply.
* **Reply with** (`test_the_server_sends_the_inbox_assistant_s_reply_with_template`). The reply had the template's `PR_NORMALIZED_SUBJECT` and `PR_BODY`; a message with `PidTagAutoResponseSuppress` `0x20` got none. With the template deleted, the server wrote a deferred error message with `PR_RULE_ERROR` `0x0A` ("Error retrieving the reply template").
* **Return to Sender** (`test_the_server_runs_the_folder_assistant_s_return_to_sender_rule`). Alt+E ticked it; the rule's `OP_BOUNCE` data was `0x26`.
* **MAPI's report** (`test_mapi_s_spooler_reports_a_message_no_transport_takes` in `tests/test_realmapi.py`). A message sent from Outlook 97 to `[FAX:123]`, in a profile whose only transport is Internet Mail, came back from MAPI's spooler as a report in the Inbox:
  * `REPORT.IPM.Note.NDR`, `PR_SUBJECT_PREFIX` "Undeliverable: " (`MAPI32.DLL` string 35), `PidTagOriginalSubject`, `PidTagOriginalSubmitTime`, `PidTagOriginalDisplayTo`, `PidTagParentKey` (the message's `PR_SEARCH_KEY`), and the conversation topic and index;
  * `PidTagSenderEntryId` and `PidTagSentRepresentingEntryId` a one-off for "System Administrator" (string 36), of type `SYSTEM`, with the same names; `PidTagReceivedRepresenting*` the message's sender; `PidTagOriginatorNonDeliveryReportRequested` false;
  * one recipient row, `FAX:123`, with `PR_REPORT_TEXT` "No transport provider was available for delivery to this recipient." (string 37), `PR_NDR_REASON_CODE` `0`, `PR_NDR_DIAG_CODE` `-1` and `PR_REPORT_TIME`;
  * the message as an embedded attachment.
  * `PR_REPORT_TAG`. `MAPI32.DLL` reads the message's properties for its report with a list of 33 tags at `0x6DC420D0`, `PR_REPORT_TAG` first (`0x6DC09C8A`), and puts the value in the report when the message has one (`0x6DC0A6A8`).
* **Opening the report** (`test_outlook_opens_the_server_s_non_delivery_report`). Kim's Outlook 97 sent Sam "Hello", and the server returned it as for `OP_BOUNCE`. The message as sent had `PR_SUBJECT_PREFIX` and `PR_NORMALIZED_SUBJECT` but no `PR_SUBJECT`, and no `PR_REPORT_TAG`. Kim opened the report: "Undeliverable: Hello - Report", from System Administrator, its text naming the subject "Hello" and "Sam Hill" as not reached, and no error messages.
* **Moderated folders** (`R7E_Moderated_On`, `R7E_Moderated_Post`). The cases check the rules and the reply template `EMSUIX32.DLL` saves, and record the properties of Outlook 97's own post. Which posts the rules match isn't checked: they test `PR_ACTIVE_USER_ENTRYID`, which the post doesn't have and no Microsoft document describes, and MS-OXCDATA 2.12.9.1 leaves a restriction on a missing property undefined ([Exchange assistants §12](ExchangeAssistants.md#12-on-the-server)).
* **Opening the replies** (`test_outlook_opens_the_server_s_replies`). Lee opened the AutoReply, "Untitled - Message", and Sam the Reply with reply, "Away - Message", each from "Kim Ellis" with the template's text and no error messages.
* **Meeting requests** (`test_outlook_sends_a_meeting_request_that_the_delegate_rule_copies_and_both_open`). Kim added Lee on the Delegates page; Sam's Outlook 97 sent Kim "Planning" (Ctrl+Shift+Q). Kim's and Lee's copies were `IPM.Schedule.Meeting.Request`, Lee's with `PR_RCVD_REPRESENTING_NAME` "Kim Ellis". Each opened as "Planning - Meeting", organizer "Sam Hill", with no error messages.
  * The form's To box (`4106`, a RichEdit) reads as one space. It holds one embedded object (`IRichEditOle::GetObject`), of class `{000611F0-0000-0000-C000-000000000046}`, whose full user type is "Outlook Recipient". The object draws "Kim Ellis" (`IViewObject::Draw`). So Outlook 97 shows each resolved recipient as an object, not as text (`test_the_meeting_form_s_to_box_holds_the_recipient_as_an_object`).
  * The time zones. `OUTLLIB.DLL` opens `HKEY_LOCAL_MACHINE\Software\Microsoft\Windows NT\CurrentVersion\Time Zones` (`0x6E072C48`; the `Windows` key instead when the global at `0x6E338428` is 0) and reads each zone's `Display`, `Std`, `Dlt` and `TZI` (`0x6E072D80`). With no key it returns `E_OUTOFMEMORY` (`0x6E13BE8B`), which became the error. It finds the machine's zone by `Std` against `GetTimeZoneInformation`'s standard name, else by bias (`0x6E072EDB`).
  * The global object ID. `0x6E0633D1` writes the 16 bytes at `0x6E334238` (`04 00 00 00 82 00 E0 00 74 C5 B7 10 1A 82 E0 08`, the Byte Array ID MS-OXOCAL gives a Global Object ID) and the data it is given. Its caller (`0x6E062495`) gives it the appointment's `PR_SEARCH_KEY` (`0x6E06247F`), unchecked.
  * The untyped request. `0x6E073717` calls `GetProps` on the message with each tag's type cleared. `EMSMDB32.DLL` reads each answer's type, then its flag, as MS-OXCDATA 2.11.6 gives them; a reply it can't read fails the call with `MAPI_E_CALL_FAILED` ("The client operation failed.", its string `0x501`).

* **A delegate answering** (`test_a_delegate_answers_the_delegate_rule_s_copy_as_themself`, `test_a_delegate_answers_in_kim_s_inbox_on_kim_s_behalf`). Both start from the server after the meeting request run. Lee accepted with Alt+C, then Enter.
  * `OUTLLIB.DLL` names `PR_RCVD_REPRESENTING_ENTRYID`, `_NAME`, `_ADDRTYPE`, `_EMAIL_ADDRESS` and `_SEARCH_KEY` only at `0x6E13C87D`, which writes them, never in a request for properties, typed or not. That is Outlook's own copy of a meeting request to the recipient's delegates (below).
  * Named properties. In the server's request log, Lee's Outlook sent `RopGetPropertyIdsFromNames` only on its own logon, then read Kim's Inbox (another logon, the same REPLGUID) with those IDs.
  * The busy and response statuses are `PidLidBusyStatus` and `PidLidResponseStatus` (PSETID_Appointment `0x8205` and `0x8218`): `2` and `3` (busy, accepted) on the appointment Lee accepted, `1` and `5` (tentative, not responded) on the one Lee's Outlook filed.
  * Lee's rights on Kim's Inbox come from the Delegates page: Kim added Lee with Inbox set to Editor in Delegate Permissions (the Inbox box is `1212`), giving `0x7B`.
* **Outlook's own copy to delegates** (`test_outlook_mails_the_delegates_in_the_recipient_s_free_busy_unless_told_not_to`, [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule)).
  * The path. Sending, `0x6E073BBA` (a method, in the table at `0x6E074600`) calls `0x6E073C23`. That builds a column set (`PR_ENTRYID`, `PR_OBJECT_TYPE`, `PR_DISPLAY_TYPE`, `PR_RECIPIENT_TYPE`, `PR_SEARCH_KEY`) and compares the address type at `+0x10` of the sender's address object (from `+0x860`, which also holds "Sam Hill" and Sam's DN) with `EX` (`0x6E07C87C`). The result goes in the first field of the context it hands, with the callback `0x6E0740BD`, to the walk over the message's recipients (`0x6E073DAF`).
  * The callback (`ret 0x14`) reads each recipient's `PR_DISPLAY_TYPE` and `PR_ENTRYID`. With the field 0 (not `EX`) it goes to `0x6E13C546`: it makes the context's free/busy reader once (`0x6E0CBE66`, then its method `+0xC`), and for a recipient with an entry ID asks it (method `+0x20`, `0x6E2C283C`) for the delegate information.
  * The reader opens the recipient's free/busy message (in Sam's run: the public store's SCHEDULE+ FREE BUSY folder, the folder `EX:/o=Example/ou=Site`, a contents table restricted on the subject `USER-/CN=RECIPIENTS/CN=KIM`). It reads `0x68410003`, `0x6842000B`, `0x6843000B`, `0x6844101E`, `0x68451102`, `0x686D000B`, `0x686E000B` and `0x686F000B`, and `0x6E097B65` copies them into a structure: the resource type at `+0`, the count of delegates (the smaller of the two lists) at `+4`, the names at `+8`, the entry IDs at `+0xC`, `0x6842` at `+0x10`, `0x6843` at `+0x14` and the last three at `+0x18`–`+0x20`. With no folder the reader gives `MAPI_E_NOT_FOUND` (`0x8004010F`).
  * `0x6E13C6C0` goes on only with a count above 0 and `+0x14` (`PidTagScheduleInfoDontMailDelegates`) 0. It then makes a message in the Outbox, adds each delegate as a To recipient (`0x3001001E`, `0x3002001E`, `0x0FFF0102`, `0x0C150003` from the address book), reads the recipient's own `PR_ENTRYID`, `PR_ADDRTYPE`, `PR_EMAIL_ADDRESS`, `PR_SEARCH_KEY` and `PR_DISPLAY_NAME`, and at `0x6E13C87D` sets six values: `0x00430102`, `0x0E01000B` (1), `0x0077001E`, `0x0078001E`, `0x00520102` and `0x0044001E`. It submits the message with method `+0x50`.
  * The run. Sam's `0x6E073D3A` was made to store 0 where the comparison had given 1. With `0x6843000B` true the count was 1 and nothing was sent. With it false Outlook passed `EX` and `/o=Example/ou=Site/cn=Recipients/cn=kim` for `0x0077001E` and `0x0078001E`, but `EMSMDB32.DLL`'s `RopSetProperties` held only `PidTagSentMailSvrEID`, `0x00430102`, `0x0E01000B`, `0x00520102` and `0x0044001E`. `EMSMDB32.DLL` keeps a table of each address set's address-type and address properties (from `0x6C1190F0`: `0x0C1E`, `0x0064`, `0x0066`, `0x0068`, …, `0x0075`, `0x0077`, then the addresses `0x0C1F`, `0x0065`, …, `0x0078`).
  * Kim's own free/busy. Kim's Outlook 97, left idle for 20 minutes after the Delegates page, created its message in the public folders with `0x68410003` `0` and `0x6846000B` true only. The delegates were only on the Freebusy Data folder's message (with `0x6842000B` and `0x6843000B` true). Saving it Outlook first sent `RopSetReceiveFolder`.
* **Responses and cancellations through the delegate rule** (`test_the_delegate_rule_copies_a_response_that_the_delegate_opens`, `test_the_delegate_rule_copies_a_cancellation_that_the_delegate_opens`).
  * The response: Kim sent "Review" to Sam, Sam accepted it, and Kim's and Lee's Outlook each opened their copy (End, then Enter). Lee's copy had `PR_RCVD_REPRESENTING_NAME` "Kim Ellis" and `PidTagDelegatedByRule` true.
  * The cancellation: Sam's Outlook went to the Calendar (Ctrl+Y, then "Cal"), selected the appointment (Tab, then Esc to leave its in-place edit) and pressed Delete. The question's choices were "&Send cancellation and delete meeting." and "Delete without sending a &cancellation."; Enter took the first and opened the cancellation, which Alt+S sent. Outlook 97's strings have no "Cancel Meeting".


### 16.9 The assistants' windows in Outlook 97

Supports [Exchange assistants §2–§7](ExchangeAssistants.md#2-which-rules-belong-to-which-assistant) and [Outlook bugs §31](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid). The addresses here are the Windows NT build's (`EMSUIX32NT.DLL`, above). Everything was run in real Outlook 97 with the CD's Exchange client and the server model, in 97 corpus cases (`R6D_Oof_*` in Tools, Out of Office Assistant..., and `R6D_Inbox_*` in a second Outlook 97 without the Rules Wizard, logged on to another mailbox on the same server, since the Rules Wizard removes the Inbox Assistant's command). Each case compares every row the window writes, with its properties, condition and actions, against the expected bytes.

* **Coverage.** Over the 151 earlier real-Outlook tests that run the assistants, 58 earlier corpus cases and the 97 new ones, the build's code ran 14,655 blocks before the new cases and 15,204 after. 51 sides untaken before were taken, and 62 new untaken sides are in code the new cases reached for the first time. MFC and the C run-time are `0x6C79C39D` to the end of the code section (`0x6C7A5459`): from there function starts aren't aligned, the range holds MFC's window classes ("AfxWnd" at `0x6C79E2AF`, "AfxFrameOrView" at `0x6C7A30AE`) and exception helpers (`0x6C79CA82`, `0x6C79C9F8`), and from `0x6C7A3238` it holds only import thunks. `ExchangeRegExt` (`0x6C79AD00` to about `0x6C79B8D0`) is the extension's own.
* **Sequence numbers** (`0x6C77DB60`, called from `0x6C77BA5C` and from Add Rule at `0x6C77DFB2`). The first rule gets `100`, a rule below the last gets the last plus `5`, a rule between two whose sequences differ by more than `1` gets b − (b − a) / 2 in integers, and otherwise the rule takes the sequence at its place and the loop at `0x6C77DC3F` numbers the rules below it on by `5`. Run: `R6D_Oof_Two_Rules`, `R6D_Oof_Insert_Between` (`103` between `100` and `105`), `R6D_Oof_Insert_Renumber` (`3`, `4` became `3`, `4`, `9`), `R6D_Oof_Add_Unselected` (`7` became `7`, `12`), `R6D_Oof_Delete_Key` and `R6D_Oof_Saved_Then_Deleted` (no renumbering), `R6D_Oof_Other_Order` (Move Down swapped `3` and `7`). A renumbered or edited rule was a `ROW_MODIFY` with the six properties and `PR_RULE_ID` (`R6D_Oof_Saved_Then_Edited`, `R6D_Oof_Other_Edited`, `R6D_Inbox_Other_Edited`; another client's `PR_RULE_NAME` and `PR_RULE_PROVIDER_DATA` stayed).
* **The reply GUID.** `0x6C7898CC`–`0x6C7898F9`, in `0x6C788A40`, copy 16 bytes from the rule object's `+0xBC` into `OP_REPLY`'s ReplyTemplateGUID. No instruction writes `+0xBC`–`+0xCB` after the object is allocated; Template... sets only the size at `+0xB4` and the entry ID at `+0xB8` (`0x6C7888FB`, `0x6C788901`, `0x6C790755`) (read in the code). Run (`R6D_Oof_Reply_Template`, `R6D_Oof_Reply_Reopened`): the server got `00 00 00 00 00 00 00 00 20 15 07 6C 00 00 00 00` both times. `0x6C071520` is in `EMSABP32.DLL`. The AutoReply rule's `OP_OOF_REPLY` GUID was zeros.
* **States.** Run: Out of Office with Delete `0x15` (`R6D_Oof_Subject`), with a move `0x5` (`R6D_Oof_Move_Projects`), with Forward and "Do not process subsequent rules" `0x15` (`R6D_Oof_Forward_Exit`); Inbox Assistant with Delete `0x11` (`R6D_Inbox_Subject_Delete`).
* **On and off.** `WM_LBUTTONDOWN` (`0x6C77B4D0`, message map entry `0x6C73332C`) toggles `ST_ENABLED` only when x is 2 to 18 (`R6D_Oof_Click_Box_Off`, x 10). `WM_VKEYTOITEM` (`0x6C77EC60`, map entry `0x6C73349C`) handles Space and `VK_SELECT`, which toggle, and Delete (`R6D_Oof_Space_Off`, `R6D_Oof_Space_Twice`, `R6D_Oof_Delete_Key`). `0x6C77D000` doesn't toggle a rule with `ST_ERROR` (`R6D_Oof_Other_Error`). Another client's rule in state `0x14` was turned on (`R6D_Oof_Other_Off_On`).
* **AutoReply and the Out of Office state.** Run: `R6D_Oof_No_Text`, `R6D_Oof_In_Office_Text`, `R6D_Oof_Text_Changed`, `R6D_Oof_Rule_And_Reply`, `R6D_Oof_Back_In_Office`. At logon with `PR_OOF_STATE` set, `0x6C7799A0` asks string `0x59FC`, "Out of Office is currently on.  Would you like to turn it off?"; Yes cleared it and No left it (`R6D_Oof_On_At_Start_Yes`, `R6D_Oof_On_At_Start_No`).
* **Reading a condition back** (`0x6C78A5C0`). `RES_CONTENT` is read on `PR_SUBJECT`, `PR_BODY`, `PR_SENDER_NAME` and, inside `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS`, `PR_DISPLAY_NAME`. `RES_PROPERTY` is read only on `PR_MESSAGE_TO_ME` and `PR_MESSAGE_CC_ME` with `RELOP_NE` and `0`; any other gives `0x81003466`, string `0x3466` ("The rule is too complex to be implemented.") after "The Out Of Office Assistant could not be displayed.", and the rule is left (`R6D_Oof_Other_ToMe_True`, `R6D_Oof_Other_ToMe_True_Listed`). Other types fall through at `0x6C78A5EB` with no error (`R6D_Oof_Other_Exist`, `R6D_Oof_Other_Size`, `R6D_Oof_Other_CompareProps`: rows unchanged). Edited, the rule got string `0x59EC`, "This rule will fire for all incoming messages.  Is this what you want?", and Yes saved the condition as `0xFF` (`R6D_Oof_Other_Exist_Edited`, `R6D_Oof_No_Condition`). A rule with every box, opened and saved again, was written with the same bytes (`R6D_Oof_Every_Box_Read_Back`).
* **Names not resolved** (`R6D_Oof_From_Unresolved`, `R6D_Oof_SentTo_Unresolved`): `RES_CONTENT` `0x50001` on `PR_SENDER_NAME`, and `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS` around `RES_CONTENT` on `PR_DISPLAY_NAME`, without comments.
* **Combining** (`R6D_Oof_SentTo_Or_ToMe`, `R6D_Oof_Anded`, `R6D_Oof_ToAndCcMe`): the `RES_OR` of Sent To and to-me has the `PR_MESSAGE_TO_ME` test first; Subject, From and to-me give a `RES_AND` in that order.
* **Invalid actions** (string `0x59FA`). Run for `OP_DELETE` (`R6D_Oof_Other_Op_Delete`, `R6D_Oof_Other_Op_Delete_Edit`, `R6D_Oof_Other_Op_Delete_Edit_No`) and `OP_TAG` on `PR_IMPORTANCE` (`R6D_Oof_Other_Op_Tag`): asked only in Edit Rule. After Yes, OK with no action gave "The rule could not be edited." (string `0x33A6`) and "You must select one or more actions to be taken.".
* **Action order** (`R6D_Oof_Several_Actions`): `OP_COPY`, `OP_FORWARD`, `OP_DEFER_ACTION`.
* **Other profiles' rules.** They are counted in the window's `+0x50` (`0x6C77C157`) and listed after this profile's. `WM_RBUTTONDOWN` (`0x6C77B550`) calls `0x6C77B880`, which shows a menu with string `0x5A02`, "Move Rule to this profile", command `0x877`, only on another profile's rule. Run: `R6D_Oof_Move_To_Profile`, `R6D_Inbox_Move_To_Profile`, `R6D_Oof_Right_Click_Own`, `R6D_Oof_Other_Profile`, `R6D_Oof_Other_Profile_Hidden`.
* **The two assistants** (`R6D_Oof_Other_Inbox_Rule`, `R6D_Inbox_Leaves_Oof`): each left the other's rule, and the Inbox Assistant numbered its rule `100` beside the Out of Office rule. A rule that needs the client got the profile's GUID (`R6D_Oof_Move_Personal`, `R6D_Oof_Alert_Text`, `R6D_Inbox_Alert`).
* **Messages.** "Are you sure you wish to delete the rule?" (string `0x59ED`; `R6D_Oof_Delete_Rule`, `R6D_Oof_Delete_Rule_No`), "Some rules have been modified, but have not yet been saved, do you really wish to discard your changes?" (string `0x59F3`, from Cancel at `0x6C77ECE0`; `R6D_Oof_Cancel`), and "You must take an alert action or press cancel" (string `0x59DE`, at `0x6C774C90`; `R6D_Oof_Alert_No_Action`).
* **The Rules Wizard's prompt.** An Inbox Assistant rule turned off with Space didn't make Outlook 97's Rules Wizard offer to convert it (`R6D_Inbox_Off`), as [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) says; one with an alert did (`R6D_Inbox_Alert`).
* **Editing in two places** ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)). String `0x3475`, "Rules for this folder are currently being edited elsewhere and cannot be edited here at the same time.", is shown as `0x81003475` at `0x6C7794A6`. `0x6C779480` enters the critical section at `0x6C7A6F30` and tests `[[0x6C7A6568]+0xC]`; if it is clear, it sets it (`0x6C7794C2`), runs the dialog and clears it (`0x6C77953A`). Its callers are the Inbox Assistant (`0x6C7797B0`), the Out of Office Assistant (`0x6C779760`), both from `DoCommand` (`0x6C77A0F0`), and the folder property page (`0x6C779580`, from `0x6C76BBE0`). The flag is in the DLL's data section, which isn't shared between processes (characteristics `0xC0000040`), and nothing is sent to the server. No run reached `0x6C7794A6`:
  * `R7F_TwoWindows_Oof`: while the Out of Office Assistant was open, Outlook disabled both explorers (`EnableWindow` from `OUTLLIB.DLL`, among others at `0x6E0CEBBA`), with no message.
  * `R7F_TwoComputers_Oof`: two Outlook 97s on the same mailbox, both assistants open; each OK sent only its own new rule, each with sequence `100`.
  * `R7F_ExchangeClient_TwoWindows`: the CD's Exchange client (`EXCHNG32.EXE`) started next to Outlook as its own process, with two viewers. While the Inbox Assistant was open, `EMSUIX32.DLL` disabled its owner (`0x6C79D741`) and `WMSUI32.DLL`'s viewer procedure disabled the other viewer in its handler for its message `0x511` (`0x6DEF9E7C`, `0x6DEF9E90`), so the Out of Office Assistant chosen from the second viewer's menu bar did nothing.
  * `R7F_ExchangeClient_WithOutlookOof` and `R7F_ExchangeClient_BothOk`: Outlook's Out of Office Assistant and the client's Inbox Assistant open at once, with no message. The client's OK left "beta" (`MSFT:TDX Rules`, sequence `100`, state `17`), and Outlook's added "alpha" (`MSFT:TDX OOF Rules`, sequence `100`).
  * `R7F_ExchangeClient_StartedAgain`: `EXCHNG32.EXE` creates the mutex `!Microsoft Exchange!` (`0x4012C0`); a second copy finds the first's window (`0x401CB0`) and sends it `WM_COPYDATA` with its command line, every 100 ms while the answer is `0x65`, then ends. With the Inbox Assistant open, the running copy showed `WMSUI32.DLL`'s strings `0x2B55` and `0x270C` (from `0x6DEF6CF7`) and answered `0x64`.
  * MS-OXORULE defines no lock on a folder's rules table (MS-OXORULE 3.2.5.1 and 3.2.5.2).
* **The address book pickers** ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)). Tools, Address Book (Alt+T, B) opened and Esc closed it (`R7E_Address_Book_Menu`). From... (2002), Sent To... (2005) and Forward's To... (2029) open `WMSUI32.DLL`'s address book (`0x6C78B650`, `0x6C765B40`), run by the `R7E_*_Pick_*` cases: a person or an Exchange distribution list from the Global Address List, a contact from Contacts, two picks in one visit, a pick added to a resolved name, and Cancel.
* **Personal distribution lists** ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)). The refusal is `0x6C78FA20` (`DialogBoxParamA` at `0x6C78FE97`), string `0x59F8`, control 2164, with OK (6) and Cancel (2). Its callers are `0x6C76D914`, `0x6C78C5C7`, `0x6C78C5ED`, `0x6C78C613`, `0x6C78D5B1` and `0x6C79029B`; it is taken by the `R7E_Pdl_*` cases for From, Sent To and Forward, typed and resolved or picked, answered OK or Cancel. The list, "Friends" with two members, was made in the Personal Address Book (`MSPST AB`) through MAPI's own calls before Outlook started.
* **The Advanced dialog's checks and received dates** ([Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions)). The size checks are `0x6C783279` and `0x6C7832E3`, and the date check `0x6C783467`; each message begins with string `0x33E3`. Opening a received-dates rule again reads its dates back (`0x6C782330`, `0x6C7823A8`; `R7E_Oof_Advanced_Received_Edited`). Most of round 6's other untaken Advanced sides are in the form property editors (`0x6C7850F0`, `0x6C786710`, `0x6C786E60`, `0x6C787970`): MFC `CATCH` clauses, allocation failures (`0x81003422`), and editors for property types the forms in the runs don't have.
* **The Alert Actions dialog** ([Exchange assistants §6](ExchangeAssistants.md#6-actions)). Sound... (2059) opens `comdlg32`'s Open dialog, and Test (2159) calls `sndPlaySound` with `SND_ASYNC` (`R7E_Oof_Alert_Browse`). Cancel in the Open dialog and OK with Play ticked gave the refusal (`R7E_Oof_Alert_Browse_Cancel`). The code is in `0x6C774C90` and `0x6C774FE0`.
* **Other clients' rules** ([Exchange assistants §4](ExchangeAssistants.md#reading-a-rule-back)). `R7E_Other_*`: `RES_CONTENT` on another tag (`0x6C78A634`), `RES_PROPERTY` on another boolean (`0x6C78A6BB`), `PR_MESSAGE_CC_ME` with `RELOP_EQ` or true (`0x6C78A6C2`, `0x6C78A6C9`), a top-level comment of kind `3` (`0x6C78A6EE`), and a `RES_OR` whose first member is a `RES_AND` or `RES_NOT` (`0x6C78A79A`, `0x6C78A7AF`). `R7E_Other_Or_CcMe_ToMe` left `0x6C78A895`, a `RES_OR` whose first member is the to-me test, untaken.
* **The Folder Assistant and Moderated Folder** ([Exchange assistants §1](ExchangeAssistants.md#moderated-folders), [§12](ExchangeAssistants.md#12-on-the-server)). On a public folder, "Discussions", owned by Kim, reached through Go to Folder, File, Folder, Properties, and Folder Assistant... (3999) or Moderated Folder... (4000). `R7E_Folder_*` ran each condition and action, Edit Rule, Delete Rule, Move Down and another client's rule, and mail sent to the folder's address where an action changes it. `R7E_Moderated_*` ran the dialog with and without a response, a distribution list as moderator, turning it off, both refusals, Edit Rule (`0x6C77D7E6`, `0x6C77D82C`, string `0x5A0A`) and Delete Rule (`0x6C77CEF1`, string `0x5A09`) on a moderator rule (`0x6C77CDF0`, `0x6C77D700`), and a Folder Assistant rule added above the moderator rules.
  * `R7E_Moderated_Post`: Compose, New Post in This Folder (Ctrl+Shift+S), and Post (Alt+S). `EMSMDB32.DLL` sent `RopCreateMessage` in the public folder, one `RopSetProperties` and `RopSaveChangesMessage`, with no `RopSubmitMessage` and no `RopModifyRecipients`.
* **Seventh round coverage.** The round's 63 cases took the build from 15,204 blocks to 15,592, and its untaken sides from 2,311 to 2,320, as the new blocks bring sides of their own. Of the 62 sides round 6 reached for the first time, 12 were taken. Of the other 50:
  * 21 are in the window's functions (`0x6C77B210`–`0x6C77ED46`): Delete Rule and Edit Rule with nothing selected (`0x6C77CE40`), which greyed buttons prevent; checks of `LB_GETITEMDATA` for `0` or `-1`; exception handling; and `0x6C77DB60`'s path for an insertion at or past the end of the list (`0x6C77DBC1`), whose caller `0x6C77BA5C` passes the rule count as the index. No user action was found that reaches it.
  * 6 are MFC `CATCH` clauses and 3 out-of-memory sides.
  * 3 are further "too complex" shapes in `0x6C791A60` (`0x6C791FC0`, `0x6C791FF2`, `0x6C7920F7`): a person comment whose restriction isn't a comment, and nested comments.
  * 17 are the extension's start-up (`0x6C74C501`, `0x6C74CE39`, `0x6C74CE3D`), a `DestroyIcon` (`0x6C75AD1A`), `0x6C78A895`, and the rest of the person-comment reader `0x6C791A60`.
* **Windows 95.** The 82 assistant cases of round 6 gave the same 164 rules files on Windows 95 as on Windows NT; the server rules' provider GUIDs differed in their first byte, a counter. The Windows 95 build ran 9,331 blocks, with 1,492 untaken sides, and has no `W` imports. Its `GetVersion` sites that ran (`0x6C777CB5`, `0x6C77EF6A`, `0x6C780B1B`, `0x6C7898D6`, `0x6C78B131`) compare the major version only. `GetVersionExA` at `0x6C74A277`, `0x6C75D93C` and `0x6C771196` didn't run, nor did the Windows NT build's at `0x6C74D2D4`, `0x6C763B75` and `0x6C77A92A`.
* **Not driven.** The other form property types and comparisons, the forms code, the property pages, Rules in Error and New Items of Interest, and the extension's registration were left to the earlier tests.

## 17. Outlook 97's Delegate Access extension (DLGSETP.DLL)

Supports [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule).

`DLGSETP.DLL` 8.0 ("Microsoft Outlook Delegate Access Extension") is from `Office/` on the Outlook 97 CD (SHA-256 `3b668bef…200c`, image base `0x6E470000`). Setup installs it with `DLGSETP.ECF` in Core Files. It imports MAPI, the C runtime, OLE, common controls and Windows. It was run in Outlook 97 with the CD's Exchange client (`tests/test_exchange.py`), where it loaded at `0x6E560000`; the addresses below are the image's.

* **Dialogs.** 2255 is the Delegates page: list 1102, Add... 1105, Remove 1106, Permissions... 1107, Properties... 1108, and 1110, "Send meeting requests and responses only to my delegates, not to me". 2256 is Delegate Permissions: the six role boxes 1210–1215 (Calendar, Tasks, Inbox, Contacts, Notes, Journal), 1230 "Delegate receives copies of meeting-related messages sent to me" and 1231, the summary message. Strings 4–7 are the role names; 20–35 are the summary message's text. 1109, "This account represents a conference room or other resource", has style `0x40012406`, without `WS_VISIBLE`, and no code shows it.
* **Roles.** The rights for choices 1–4 are at `0x6E480010`: `0`, `0x1`, `0x1B`, `0x7B`. The rights-to-choice lookup (`0x6E47676C`) gives 5 for rights not in the table. A new delegate's choices are at `0x6E480020`: 4, 4, 1, 1, 1, 1 (Editor on Calendar and Tasks, None on the rest).
* **Reading.** Run, with every MAPI call through a vtable logged:
  * The user's address book entry (`IAddrBook::OpenEntry`), then `PR_EMS_AB_PUBLIC_DELEGATES` opened as an `IABContainer` (`0x6E4755DE`) and its contents table: the delegates listed.
  * The Inbox's rules: `OpenProperty(PR_RULES_TABLE, IExchangeModifyTable)` (`0x6E47DA16`), then the columns `PR_RULE_SEQUENCE`, `PR_RULE_STATE`, `PR_RULE_CONDITION`, `PR_RULE_ACTIONS`, `PR_RULE_PROVIDER`, `PR_RULE_LEVEL` and `PR_RULE_NAME`, and up to 0x400 rows.
  * Each folder's `PR_ACL_TABLE` (`0x6E47D5E8`), with the columns `PR_ENTRYID`, `PidTagMemberRights` and `PidTagMemberName`. The Freebusy Data folder is found by its display name (`FindRow`).
* **Remove** (`0x6E4793EB`) takes the selected names (`LB_GETSELCOUNT`, `LB_GETSELITEMS`, `LB_GETTEXT`), finds each delegate's row by `PR_DISPLAY_NAME` and marks it removed: its `0x6001000B` became `1` in the run.
* **Saving** (`0x6E4777C4`, called from the page's Apply at `0x6E478C25`):
  * It queries the delegates' rows and blanks every row marked removed.
  * The delegate list (`+0x158`) compares the old list with the new (`0x6E4756B5`): `IABContainer::DeleteEntries` (`0x6E4757EA`) for each delegate removed, `CopyEntries` (`0x6E475847`) for each added.
  * The permissions (`+0x12C`) are written to each folder.
  * The rule (`0x6E476FC5`). Its actions (`0x6E476DF8`) take each row whose private data `0x60000102` has bit 2 at `+0x18`, the "receives copies" box, and pass them to `IAddrBook::PrepareRecips` with `PR_SEARCH_KEY`, `PR_EMAIL_ADDRESS`, `PR_ENTRYID`, `PR_RECIPIENT_TYPE`, `PR_OBJECT_TYPE`, `PR_DISPLAY_NAME` and `PR_ADDRTYPE`. The condition is made at `0x6E476B90`. With no such row there are no actions.
  * The rule list (vtable `0x6E472B50`) then finds the delegate rule (slot 2, `0x6E47A04C`) by the two values at `0x6E480068`: `PR_RULE_PROVIDER` "Schedule+ EMS Interface" (`0x6E472AA4`) and `PR_RULE_NAME` "" (`0x6E472AA0`), set at `0x6E47590A`. The match (`0x6E474B8D`) finds each property by its exact tag and compares it with `RELOP_EQ`, so a row whose `PR_RULE_NAME` is an error doesn't match. Found, the rule is changed (slot 5) or, with no actions, deleted (slot 3); not found, it is added (slots 9 and 4).
  * The commit (`0x6E47E370`) writes every rule in the list with one `ModifyTable`, `ROWLIST_REPLACE` and a `ROW_ADD` for each. The permissions are written the same way.
* **Run.** With the server returning an error for `PR_RULE_NAME`, the page opened again didn't find its rule, and its actions step found no row with the "receives copies" bit, so nothing was changed: removing a delegate wrote the old rule back, still naming them. With the server returning "", removing a delegate rewrote the rule without them. This is why [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) concludes that Exchange 5.0 returned "".
* **The page's flags.** The page keeps a flags word that it loads with the delegate list (`0x6E479ABD`). Outlook gives it a structure, which `OUTLLIB.DLL` fills from the Freebusy Data message (`0x6E097B65`):
  * `PidTagScheduleInfoResourceType` (`0x68410003`) at `+0`;
  * the delegate count, names and entry IDs at `+4`, `+8` and `+0xC`;
  * `PidTagScheduleInfoDelegatorWantsCopy` (`0x6842000B`) at `+0x10`;
  * `PidTagScheduleInfoDontMailDelegates` (`0x6843000B`) at `+0x14`;
  * the three auto-accept settings (`0x686D000B`–`0x686F000B`) at `+0x18`–`+0x20`.

  The loader sets bit 0 from `+0x10`, bit 1 from `+0x14`, and bit 2 when `+0` is `1` (`0x6E479B95`–`0x6E479BC1`). Saving writes the three back the same way (`0x6E479CC6`). The page ticks 1110 from bit 0, inverted (`0x6E4786BD`), and 1109 from bit 2. If loading fails, it turns off 1105, 1109 and 1110 (`0x6E478794`).
  * In the runs, ticking 1110 changed the saved `PidTagScheduleInfoDelegatorWantsCopy` from true to false.
  * Setting `PidTagScheduleInfoResourceType` or `0x686D000B` on the server's message while Outlook ran didn't change the page.
  * Set to `1` before Outlook started (`test_the_hidden_resource_box_shows_the_free_busy_message_s_resource_type`), it ticked 1109, which stayed hidden. OK kept `1`; after a click sent to 1109, OK wrote `0`.
* **The summary message** (`test_the_delegate_summary_message_reaches_the_delegate_and_stays_in_the_outbox`). With 1231 ticked, OK made a message in the Outbox, passed the delegate to `IAddrBook::PrepareRecips` and `IMessage::ModifyRecipients`, and submitted it (`RopSubmitMessage`). The delegate received it.
  * EMSMDB writes an Exchange recipient's DN in the `RecipientRow` against the server's `szDNPrefix` (`EMSMDB32.DLL`, `0x6C0CE142`–`0x6C0CE196`). It upper-cases each letter of the DN in place and compares it with the prefix's character, then stops at the first that differs. That count (at most 255) is `AddressPrefixUsed`, and the rest of the DN follows.
  * With a prefix of `/o=Example/…`, only "/" matched. The row carried `1` and `O=Example/ou=Site/cn=Recipients/cn=lee`, and the server built `/O=Example/…` back from the prefix.
* **Permissions...** (`test_delegate_permissions_from_the_delegates_page_change_a_folder_s_rights`) opened "Delegate Permissions: Lee Park" with the roles as saved. Changing Inbox to Reviewer saved `0x1` on Kim's Inbox.
* **The rule on the server** (`test_the_server_runs_the_delegate_rule`). Mail delivered to Kim with the delegate rule saved: a meeting request reached Lee with Kim's `PidTagReceivedRepresenting*` and `PidTagDelegatedByRule`; one already delegated, a Private one and an ordinary message weren't delegated; with 1110 ticked, Kim's copy was deleted.
* **Properties...** (`test_a_delegate_s_properties_are_the_address_book_s_details_from_the_server_s_template`) opened the address book's details, a property sheet from `WMSUI32.DLL`.
  * EMSABP asked the server for the template with `NspiGetTemplateInfo`: flags `0x61` (`TI_TEMPLATE` and the two help-file flags), display type `0` (`DT_MAILUSER`), code page 1252, locale `0x409`.
  * The server gave MS-OXOABKT §4.2's example template. The sheet was titled "Lee Park", with the tabs General, Organization, Phone/Notes, Member Of and E-mail Addresses.
  * General showed the directory's values in read-only edits: Display "Lee Park" and Alias "lee".

## Appendix. Open questions

[Rules Appendix A](Rules.md#appendix-a-open-questions) summarises these questions. This is the full record of each, with what was searched. None of them can be answered from the versions studied.

1. RulesHeader Unknown1–3 and the footer's Unknown. Not answerable from the versions studied.
   * Outlook 97–2016 only preserve them (Outlook 2002 and later discard Unknown1); Outlook 2013 was searched as Outlook 2007 and 2010 were ([Rules §4.2](Rules.md#42-unknown13)).
   * Outlook 2007's loader (`0x3078B710`) keeps Unknown2 and Unknown3 at `+0x2C` and `+0x30` of the rules object, and Outlook 2010's loader (`0x302E66CD`) at the same offsets.
   * A search of the other code of both versions found only the constructor and the copy routine besides the loader and saver ([Rules §4.2](Rules.md#42-unknown13)).
   * Outlook 2013 keeps them at the same offsets and loads, saves and copies them in the same way ([Rules §4.2](Rules.md#42-unknown13)).
   * Outlook 2016 keeps them at `+0x40`, `+0x44` and `+0x4C`, and a search of its rules code found only the loader, saver and copy routine using them ([§2.4](#24-rulesheader)).
   * Outlook 2019 doesn't write them either: it still discards Unknown1 and keeps Unknown2 and Unknown3 (`+0x3C`, `+0x40`), and it writes the footer's Unknown as `1` only when it read a non-zero value there ([§12.1](#121-format)).
   * Neither does Outlook 2021, whose rules code uses them nowhere else ([§13.1](#131-format)), nor Outlook 2024 or Microsoft 365, whose code also uses them nowhere else ([§14.8](#148-unchanged-from-outlook-2021), [§15.1](#151-format)).
   * No version studied writes a `1` it didn't read, so what wrote the `1`s reported in the mailbox copy is outside them: **[Inferred]** most likely a version after the Microsoft 365 build studied.
2. DocumentProperty Unknown1. Not answerable from Outlook's code.
   * It is always `1`, and never read by Outlook 97–2003.
   * Outlook 2007's three constructors still set it to `1`, as does its record-creating routine, and Outlook 2010's four do, with only the serializer and copy routine using it ([FormParameter](Parameters/FormParameter.md)).
   * Outlook 2013's four constructors still set it to `1`, and only its serializer and copy routine use it.
   * Outlook 2016's constructors still set it to `1` (`+0x40`, [§2.9](#29-parameters)), as does a routine that creates a record; only the serializer and copy routine use it.
   * Outlook 2019's constructors also set it to `1` ([§12.3](#123-definitions-and-parameters)), and Outlook 2021's item serializer is the same ([§13.3](#133-definitions-and-parameters)).
   * In Outlook 2016–2024 no code that indexes the records touches it.
   * Microsoft 365's document-property list, item and dialog code is the same as Outlook 2024's ([§15.3](#153-definitions-and-parameters)).
   * Nothing in any version reads it, so its meaning can't be found in Outlook's code.
3. Rule Flags bits `0x1`/`0x2`. Not answerable from the versions studied.
   * Outlook 97–2024 and Microsoft 365 never set them (in Outlook 2013–2024 and in Microsoft 365 the whole `OUTLOOK.EXE` was searched);
   * Outlook 2010–2024 can still take them from offset `0x18` of an Outlook 98 or 2000 server rule's provider data ([Rules §5.2](Rules.md#52-rule-flags));
   * Outlook 2003–2024 forgive errors in single rules that have them, and every version from 98 to 2024 clears all the flags when the user edits such a rule ([Rules §5.1](Rules.md#51-ruleheader), [Rules §5.2](Rules.md#52-rule-flags)).
   * That supports the guess that they mark errors.
   * But nothing studied writes them, so whatever sets them is outside the versions studied: **[Inferred]** a later Outlook or an Exchange client.
4. The meaning of the definition flag at `+0x24` ([§3.1](#31-element-definitions)). Not answerable from Outlook's code.
   * Outlook 97–2003 never read it, and from Outlook 2003 no definition object holds it.
   * In Outlook 2010 the record's `+0x24` flag changes for 41 elements, but the definition objects still don't copy it ([§9.2](#92-definitions-and-parameters)).
   * Outlook 2013's records have the same values, and its definition constructor (`0x570BE4`) doesn't copy it either.
   * Microsoft 365's definition records are byte-identical to Outlook 2024's ([§15.3](#153-definitions-and-parameters)).
   * The other flag, `+0x20`, means "the wizard may offer this element" ([§2.11](#211-how-outlook-uses-rules)).
5. The meaning of bit `0x1` of the rule-set mask Outlook 2003 added ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). Not answerable from Outlook's code.
   * Outlook 2003 and 2007 never use it, and the Out of Office rules don't explain it ([§7.9](#79-out-of-office-rules)).
   * Only `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have it, and nothing creates them.
   * Outlook 2010 removes the mask, `0x014D` and `0x014E` altogether, so it can't answer the question either.
   * Neither can Outlook 2013, 2016, 2019, 2021, 2024 or Microsoft 365, whose records are the same ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
   * So the only versions that have the bit never use it.
