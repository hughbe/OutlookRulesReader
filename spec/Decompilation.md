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
* [4. Outlook 98](#4-outlook-98)
  * [4.1 Server forms of elements](#41-server-forms-of-elements)
  * [4.2 Exchange server rules](#42-exchange-server-rules)
  * [4.3 Client and server rules conflict](#43-client-and-server-rules-conflict)
  * [4.4 Running client rules](#44-running-client-rules)
* [5. Outlook 2000](#5-outlook-2000)
* [6. Outlook 2002](#6-outlook-2002)
  * [6.1 Format](#61-format)
  * [6.2 Definitions and parameters](#62-definitions-and-parameters)
  * [6.3 Exchange server rules](#63-exchange-server-rules)
  * [6.4 Running client rules](#64-running-client-rules)
  * [6.5 Rules Wizard UI](#65-rules-wizard-ui)
  * [6.6 Outlook Express rule import](#66-outlook-express-rule-import)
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
* [8. Outlook 2007](#8-outlook-2007)
  * [8.1 Format](#81-format)
  * [8.2 The "Clear categories on mail" rule](#82-the-clear-categories-on-mail-rule)
  * [8.3 Definitions and parameters](#83-definitions-and-parameters)
  * [8.4 Exchange server rules](#84-exchange-server-rules)
  * [8.5 Running client rules](#85-running-client-rules)
  * [8.6 Import](#86-import)
  * [8.7 Rules and Alerts dialogs](#87-rules-and-alerts-dialogs)
  * [8.8 Unchanged from Outlook 2003](#88-unchanged-from-outlook-2003)
* [9. Outlook 2010](#9-outlook-2010)
  * [9.1 Format](#91-format)
  * [9.2 Definitions and parameters](#92-definitions-and-parameters)
  * [9.3 Exchange server rules](#93-exchange-server-rules)
  * [9.4 Running client rules](#94-running-client-rules)
  * [9.5 Import](#95-import)
  * [9.6 Rules and Alerts dialogs](#96-rules-and-alerts-dialogs)
  * [9.7 Unchanged from Outlook 2007](#97-unchanged-from-outlook-2007)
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
* [Appendix. Open questions](#appendix-open-questions)

## 1. Sources and method

### 1.1 Binaries

| Version | Binaries studied | Findings |
|---|---|---|
| Outlook 97 | The Rules Wizard add-in, `docs/Internals/RULESWIZ.DLL`, disassembled. This shows how Outlook 97 writes and uses each field. | [§3](#3-outlook-97-ruleswizdll) |
| Outlook 98 | `OUTLLIB.DLL` from the Outlook 98 CD. | [§4](#4-outlook-98) |
| Outlook 2000 | `OUTLLIB.DLL` and its Turkish resource DLL `1055/OUTLLIBR.DLL` from an Outlook 2000 CD. | [§5](#5-outlook-2000) |
| Outlook 2002 | `OUTLLIB.DLL` and `IMPMAIL.DLL` from an English Outlook 2002 CD. | [§6](#6-outlook-2002) |
| Outlook 2003 | `OUTLLIB.DLL` and `OUTLLIBR.DLL` from an English Office 2003 DVD. | [§7](#7-outlook-2003) |
| Outlook 2007 | `OUTLOOK.EXE`, which now holds the rules code, and `OUTLLIBR.DLL` from an English Office 2007 Ultimate DVD. | [§8](#8-outlook-2007) |
| Outlook 2010 | The 32-bit `OUTLOOK.EXE` 14.0.4760.1000, `OUTLLIBR.DLL` and `IMPMAIL.DLL` from an English Office 2010 Professional Plus SP2 ISO. | [§9](#9-outlook-2010) |
| Outlook 2013 | The 32-bit `OUTLOOK.EXE` 15.0.4420.1017, `OLMAPI32.DLL` and `OUTLLIBR.DLL` from an English Office 2013 Professional Plus ISO, with the update build 15.0.4517.1509 compared against it. | [§10](#10-outlook-2013) |
| Outlook 2016 | The 64-bit `OUTLOOK.EXE` 16.0.4266.1001, `OLMAPI32.DLL` and `OUTLLIBR.DLL` from a repacked Office 2016 Professional Plus ISO (all signed by Microsoft), with the update build 16.0.5149.1000 compared against it. | [§11](#11-outlook-2016) |
| Outlook 2019 | The 64-bit `OUTLOOK.EXE` 16.0.12026.20320, `OLMAPI32.DLL`, `OUTLLIBR.DLL` and `MAPIR.DLL`, rebuilt from the Click-to-Run streams of a repacked Office 2019 ISO (all signed by Microsoft). | [§12](#12-outlook-2019) |
| Outlook 2021 | The 64-bit `OUTLOOK.EXE` and `OLMAPI32.DLL` 16.0.14334.21048, `OUTLLIBR.DLL` and `MAPIR.DLL`, rebuilt from byte ranges fetched from Microsoft's Click-to-Run CDN (Office LTSC 2021; all signed by Microsoft). | [§13](#13-outlook-2021) |
| Outlook 2024 | The 64-bit `OUTLOOK.EXE`, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.17932.21140 and `MAPIR.DLL`, rebuilt from byte ranges fetched from Microsoft's Click-to-Run CDN (Office LTSC 2024; all signed by Microsoft). | [§14](#14-outlook-2024) |
| Microsoft 365 | The 64-bit `OUTLOOK.EXE` 16.0.20625.20142, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.20625.20102 and `MAPIR.DLL` 16.0.20625.20044, rebuilt from blocks fetched from Microsoft's Click-to-Run CDN (Current Channel, November 2026; all signed by Microsoft). | [§15](#15-microsoft-365) |

Each version's section says where its files came from and how they were extracted. An earlier analysis's element names and client-only flags are in [Rules §7.8](Rules.md#78-element-names-and-server-support). `docs/Internals/RWZ Decompilation Notes.docx` holds notes from a disassembly of a modern 64-bit Outlook build.

### 1.2 Addresses

Addresses are virtual addresses in the binary named, at its preferred image base, so they can be looked up directly in a disassembler. Outlook 2003's `OUTLLIB.DLL` is based at `0x30040000`, and Outlook 2007's and 2010's `OUTLOOK.EXE` at `0x30000000`. Outlook 2013's `OUTLOOK.EXE` is based at `0x400000`, so none of its addresses can be compared with earlier ones. Its functions were matched to Outlook 2010's by their constants, strings and imports, by the ULS trace tags they pass to Office's logging, and by comparing the instructions reachable through all their branches ([§10](#10-outlook-2013)). Outlook 2016's `OUTLOOK.EXE` is a 64-bit image based at `0x140000000`; its functions were matched to Outlook 2013's by the same trace tags and by their constants, and its switches by sending every ID through both versions ([§11](#11-outlook-2016)). Outlook 2019's is also based at `0x140000000`, but none of its addresses match Outlook 2016's; it was matched to Outlook 2016 in the same way ([§12](#12-outlook-2019)). Outlook 2021's is based there too, and was matched to Outlook 2019's in the same way ([§13](#13-outlook-2021)); so was Outlook 2024's, to Outlook 2021's ([§14](#14-outlook-2024)), and Microsoft 365's, to Outlook 2024's ([§15](#15-microsoft-365)).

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

* **[O98–2024]** Outlook 98 and later no longer use MFC's `CArchive`, but their own archive classes write the same bytes ([Rules §2.5](Rules.md#25-object-tag), [§4](#4-outlook-98)).

**[O2000]** Outlook 2000 no longer uses MFC's `CArchive`, but its own archive class writes the same bytes. Its writer emits the class descriptor once per archive (a flag on the archive object) and `0x8001` after that. Its reader is looser than MFC's: after `0xFFFF` it reads Schema, NameLength and the name into a 456-byte buffer without checking the name, and it treats **any** other tag as a reference to `CRuleElement`.

**[O2002–2013]** Outlook 2002–2013 read tags the same way. When they write a rule whose element list has an empty slot, they write the null tag `0x0000` with nothing after it, which their own reader would then misread. No sample contains one. **[O2007]** Outlook 2007 (`0x307E5ADA`) reads the class name into a 260-byte buffer, still without checking it, and writes the null tag at `0x3070D3A8`. **[O2010–2013]** Outlook 2010 and 2013 read and write tags in their element lists (Outlook 2010: `0x3015EA55`; Outlook 2013: `0xEEF119`), writing `0xFFFF`, the schema and the class name for the first element and the class tag `0x8001` for the others (`0x3015EBE3`). For an empty slot they write the null tag `0x0000` (Outlook 2010: `0x303D2432`; Outlook 2013: `0xEEF304`), and Outlook 2010's reader (`0x3015EAD9`) has no case for that tag. **[O2016]** Outlook 2016's element list (`0x1410191E8`) writes the tags in the same way: `0xFFFF` and the class name for the first element (`0x1410192AD`), `0x8001` for the others (`0x1410193B5`), and the null tag for an empty slot (`0x1410192C1`).

### 2.2 Format detection

Supports [Rules §3.2](Rules.md#32-identifying-the-format) and [Rules §3.5](Rules.md#35-version-0-streams-g0s).

**[O2002]** Outlook 2002 tests differently: a first u32 with any of its top four bits set (`0x10000000` or more) is G0, which it reads as version 970102. Any stamp above 1000000 is read with the Outlook 2002 layout, and rules whose own stamp is newer are kept unparsed ([Rules §5.1](Rules.md#51-ruleheader)). **[O2003]** Outlook 2003 does the same with 1100000 in place of 1000000: any stamp above 1100000 is read with the Outlook 2003 layout and kept as 1100000. **[O2007]** Outlook 2007 does the same with 1200000. **[O2010–2024]** Outlook 2010–2024 do the same with `0x140000` (Outlook 2010: `0x302E66CD`; Outlook 2013: `0xEF10EF`; Outlook 2016: `0x141017FE8`; Outlook 2019: `0x141573DD4`): a G0 stream is read as 970102, and any stamp above `0x140000` is read with the Outlook 2010 layout, which is the Outlook 2002 layout ([§9.1](#91-format), [§10.1](#101-format), [§11.1](#111-format), [§12.1](#121-format)). So Outlook 2013–2019 read a stream stamped `0x150000` with that layout too.

**G0s** has two samples (`Versions/Outlook2003/*`). The layout is G1 with VersionStamp = 0 and without the rule's Flags. The missing field follows from its version stamp: rule Flags are only read and written when the version is 970812 or later, and 0 is below that **[O98–2016]**.

**[O2003]** Outlook 2003's Export Rules writes it. Its default file type, "Rules Wizard rules", uses the stamp at WriterVersion's index in its version table ([Rules §4](Rules.md#4-rulesheader)). When WriterVersion holds a stamp the table doesn't have, such as Outlook 2010's `0x140000`, the index is the table's length, 7, and the entry there is the table's terminating `0`. Outlook then writes the whole file at version 0: no WriterVersion or ExtraData, no rule VersionStamp, Flags, ServerRuleId or DataSize, no folder SecondaryStore or DocumentProperty MatchIfMissing ([Rules §3.4](Rules.md#34-version-dependent-fields)), ANSI strings, and the footer, which its writer always adds. Neither G0s sample has a folder or document property to confirm the last two.

The rest of the G0s header fits too: Outlook 2003 writes both server settings as `0` and keeps ClearCategoriesRuleCreated as it found it, here `1`, which Outlook 2007 had set and Outlook 2010 kept ([Rules §4](Rules.md#4-rulesheader)). Outlook 2003 imports such a file at version 0, reading the same fields, but stops before the footer, which its loader only reads from version 960723 on ([Rules §6](Rules.md#6-rulesfooter)).

### 2.3 Version tables and version-dependent fields

Supports [Rules §3.3](Rules.md#33-version-stamps) and [Rules §3.4](Rules.md#34-version-dependent-fields).

v15 (Outlook 2013). Known to Outlook; never observed in a file. **[O2010]** Outlook 2010's table already has it. **[O2013]** Outlook 2013's table has it too, but nothing in Outlook 2013 writes it: Outlook 2013 still writes `0x140000`, keeps a rule stamped `0x150000` unparsed, and reads a stream stamped `0x150000` with the Outlook 2002 layout ([§10.1](#101-format)). **[O2016]** Outlook 2016's table (`0x1417E0860`) is the same, and Outlook 2016 handles `0x150000` as Outlook 2013 does; no code in RTM or the 2021 update uses the value ([§11.1](#111-format)). **[O2019]** So is Outlook 2019's (`0x141E9A4C0`), and no code in it uses the value either ([§12.1](#121-format)). **[O2021]** So is Outlook 2021's (`0x141F33CA0`) ([§13.1](#131-format)). **[O2024]** So is Outlook 2024's (`0x142016258`) ([§14.1](#141-format)).

Indices 0–7 match the order of a table found in a disassembly of a modern 64-bit Outlook build (`docs/Internals/RWZ Decompilation Notes.docx`). Outlook 2002 has the same table up to index 5, then 1300000 at index 6 (a v13 that never shipped) **[O2002]**. Outlook 2003's table is the same as Outlook 2002's, ending with a `0` at index 7 **[O2003]**. Outlook 2007's table already has `0x140000` at index 6, as later versions do, so it knows Outlook 2010's stamp before Outlook 2010 existed **[O2007]**. Outlook 2010's table (`0x302219C4`) has all eight stamps, with `0x150000` at index 7, and ends with a `0` at index 8 **[O2010]**. Outlook 2013's table (`0x8AFA78`) is the same **[O2013]**, and so is Outlook 2016's (`0x1417E0860`) **[O2016]**. The index is used by RulesHeader.WriterVersion ([Rules §4](Rules.md#4-rulesheader)) and the rule header's VersionStamp ([Rules §5.1](Rules.md#51-ruleheader)).

Unsigned (G0) streams count as version 970102. Every later version reads and writes the same fields under the same checks **[O97–2024]**: Outlook 2002 at `0x34AB9A4F`–`0x34AB9B28` (footer), `0x34AAA497` (document properties), `0x34AA9896` (folder) and `0x34AB88BC` (rule Flags); Outlook 2003 at `0x306194E5`–`0x306195BE` (footer); Outlook 2007 at `0x3078B94C`–`0x3078BA39` (footer), `0x304E106F` (document properties), `0x307E5F6B` (folder) and `0x309ACF12` (rule Flags); Outlook 2010 at `0x302E68BF`–`0x302E6963` (footer), `0x309EE5EE` (document properties), `0x309ECBAF` (folder) and `0x3015E6F3` (rule Flags); Outlook 2013 at `0xEF13DF`–`0xEF1511` (footer), `0xEE3963` (document properties), `0xEFD324` (folder) and `0xEF092C` (rule Flags); Outlook 2016 at `0x14101842F`–`0x1410185BD` (footer), `0x141006EBA` (document properties), `0x14102A632` (folder) and `0x141019B16` (rule Flags); Outlook 2019 at `0x14157411E`–`0x14157423F` (footer), `0x141562E13` (document properties), `0x14158ACAB` (folder) and `0x141575D9C` (rule Flags). G0s streams are version 0, so they have none of these fields except the footer, which Outlook 2003 always writes but reads only from 960723.

### 2.4 RulesHeader

Supports [Rules §4](Rules.md#4-rulesheader).

**[O2000–2024]** Outlook 2000 and later read and write these fields in the same order (Outlook 2010: load `0x302E66CD`, save `0x3015E14E`; Outlook 2013: load `0xEF10EF`, save `0xEF1986`; Outlook 2016: load `0x141017FE8`, save `0x141018C20`; Outlook 2019: load `0x141573DD4`, save `0x141574EF8`).

New profiles: Outlook 2013's constructor is `0x570EE1`. The other versions' constructors are given in their sections: Outlook 2002 `0x3463EA33` ([§6.1](#61-format)), Outlook 2003 `0x300C3BF4` ([§7.1](#71-format)), Outlook 2007 `0x309BAFBC` ([§8.1](#81-format)) and Outlook 2010 `0x3015BB87` ([§9.1](#91-format)).

* **PromptToConvertInboxAssistantRules.** **[O97]** The "Prompt to convert Inbox Assistant rules" option: `1` = ask whether to convert the old Exchange Inbox Assistant rules found on the server. Cleared by "Do not prompt me again". Always `1` observed. **[O98]** Outlook 98 has the same option and prompt ([§4.2](#42-exchange-server-rules)). **[O2000]** Outlook 2000's Options dialog (2322) no longer has the option, but the prompt (dialog 2323) is unchanged, so "Do not prompt me again" still clears it. **[O2002–2016]** Only kept: Outlook 2002 and later load, save and copy it unchanged (Outlook 2016: `+0x38` and `+0x3C`, copied at `0x14101775E`–`0x141017767`). No such option was found in Outlook 2003's, 2007's, 2010's, 2013's or 2016's resources. **[O2019]** Outlook 2019 keeps both fields as bytes (`+0x38` and `+0x39`): it loads any non-zero value as `1` (`0x14157401A`, `0x141574047`) and writes back `0` or `1` (`0x1415751B3`, `0x1415751EB`). New profiles still get `1` for both (`0x140343A6B`). So a stream that holds another value comes back from Outlook 2019 with `1` ([§12.1](#121-format)). **[O2021]** Outlook 2021 does the same (its loader and saver have the same code, [§13.1](#131-format)). **[O2024]** So does Outlook 2024 (loader `0x140B2C6F0`, at `0x140B2CAD4` and `0x140B2CB29`; new profiles `0x140487C80`; [§14.1](#141-format)).
* **ConvertInboxAssistantRules.** **[O97]** The last answer to that prompt: `1` = Yes (convert), `0` = No. Always `1` observed, but `0` is valid. Readers MUST accept both. **[O98]** **[O2000]** Outlook 98 and 2000 still show the prompt (dialog 2323, with Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead"). **[O2002–2016]** Only kept, as PromptToConvertInboxAssistantRules. **[O2019]** Kept as `0` or `1`, as PromptToConvertInboxAssistantRules. **[O2021]** The same in Outlook 2021. **[O2024]** And in Outlook 2024.

**Unknown1–3.**

* **[O97–2000]** Outlook 97–2000 load and save Unknown1–3 and ClearCategoriesRuleCreated unchanged; nothing else reads or writes them, and new profiles start with 0.
* **[O2002–2024]** Outlook 2002–2024 discard Unknown1 when loading and always write `0` (Outlook 2016: `0x141018197`, `0x141018CE9`; Outlook 2019: `0x141573DD4`, `0x141574EF8`). They still load and save Unknown2 and Unknown3 unchanged.
* **[O2007–2010]** Outlook 2007 and 2010 keep Unknown2 and Unknown3 at `+0x2C` and `+0x30` of the rules object. Besides the loader and saver, only two routines use them: the constructor for new profiles, which sets them to `0` (Outlook 2007: `0x309BAFBC`; Outlook 2010's constructor `0x3015BB87` doesn't set them, but its allocator `0x30009ADF` fills the object with zeros), and the routine that copies the rules object, which copies them (Outlook 2007: `0x304E7AF6`; Outlook 2010: `0x30A04CD2`). So both versions only preserve them. **[Inferred]** The search looked for code that reads or writes those offsets near the other header fields (`+0x20`, `+0x24`, `+0x28`, `+0x4C`), so a use in an unrelated routine could still be missed.
* **[O2013]** Outlook 2013 keeps Unknown2 and Unknown3 at the same offsets (loader `0xEF1235`; the copy routine `0xEF1D89` has the same instructions as Outlook 2010's). A search of its rules code for code that touches `+0x2C`, `+0x30` or `+0x38` together with the stamp and WriterVersion (`+0x48`, `+0x4C`) found only the loader, saver and copy routine, apart from constructors that zero other objects (for example `0xED565B`, `0xF00111`). So Outlook 2013 also only preserves them.
  * **[O2016]** Outlook 2016 keeps Unknown2 and Unknown3 at `+0x40` and `+0x44` (loader `0x1410181CB`, `0x1410181FF`; saver `0x141018D1E`, `0x141018D55`; copied as one 8-byte value at `0x141017743`). Its constructor doesn't set them, but both allocators zero the object (`0x14001C4A8`), so a new profile has `0`. A search of the rules code for other code that uses `+0x40`, `+0x44` or `+0x4C` of an object together with WriterVersion (`+0x6C`) found only the saver and the copy routine (the loader reads into these fields by address). So Outlook 2016 also only preserves them. **[O2019]** Outlook 2019 keeps them at `+0x3C` and `+0x40` and copies them as one 8-byte value ([§12.1](#121-format)); a new profile still has `0`. The search described in [§14.8](#148-unchanged-from-outlook-2021) finds only the loader (`0x141573DD4`), the saver (`0x141574EF8`), the copy routine (`0x141573618`) and the constructor (`0x140343A30`) using them as the rules object does. The one other match without a size conflict is layout code (`0x141789650`), as in Outlook 2021 and 2024. (This replaces an earlier note that other uses weren't searched for.) **[O2021]** The same in Outlook 2021, where a search of the rules code found no other use ([§13.1](#131-format)). **[O2024]** Outlook 2024's loader, saver and copy routine handle them in the same way, and the same search found no other use ([§14.8](#148-unchanged-from-outlook-2021)). **[O365]** Neither did the search of Microsoft 365 ([§15.1](#151-format)).

**ClearCategoriesRuleCreated.** **[O97–2003]** Outlook 97–2003 only preserve the field (new profiles get 0). **[O2007]** Bit `0x1` records that Outlook 2007 has created its "Clear categories on mail (recommended)" rule ([§8.2](#82-the-clear-categories-on-mail-rule)). Outlook 2010 and later keep a `1` they find. **[O2010]** Outlook 2010 runs the same code as Outlook 2007 (`0x3015D25F`): it creates the same rule, still with VersionStamp 1200000, and sets, keeps or clears the bit in the same cases. Every sample with `1` was written by Outlook 2007 (stamp 1200000), by Outlook 2010+ over rules that had been through Outlook 2007, or by Outlook 2003 exporting such rules (the G0s samples). **[O2013]** Outlook 2013 still loads and saves the field (`+0x20`, loaded at `0xEF1279`), but no longer makes the rule: the registry value `AcceptCategories` and the rule's name (string 30009) are gone, and the code after loading (`0x570F68`) no longer calls a routine like `0x3015D25F`. So it keeps a `1` it finds. In Outlook 2013's rules code the only writes to it are the new-profile constructor (`0`, `0x570F29`), the loader and the copy routines, so nothing in Outlook 2013 sets the bit. This field was called Unknown4 before Outlook 2007 explained it. **[O2016]** Outlook 2016 still loads, saves and copies the field (`+0x34`: `0x141018227`, `0x141018D8C`, `0x141017758`), new profiles get `0` (`0x14019F097`), and it has no `AcceptCategories` value, so it doesn't make the rule either.

**Server settings.**

* **ServerRulesOutOfDate** **[O97]** is set when the rules or options change, or when an upload fails for lack of server space, and cleared after a successful upload. When updates are automatic, Outlook uploads at startup if it's set.
* **ServerUpdateMode** **[O97]** **[O98]** **[O2000]** (Outlook 98's and 2000's Options dialogs still have the setting, with Update Now): `1` = Manually (only when the user clicks "Update Now"), `2` = Automatically. `0` = not set, as written by Outlook 2010+. Switching from Manually to Automatically triggers an immediate upload.
* **[O2002–2024]** Outlook 2002–2024 discard ServerRulesOutOfDate and ServerUpdateMode when loading and write `0` for both (Outlook 2016: read into a scratch value at `0x14101825E` and `0x141018292`, written as `0` at `0x141018DC3` and `0x141018DF8`; Outlook 2019: the same in `0x141573DD4` and `0x141574EF8`), which is why later writers have `(…, 0, 0)` below. No "Update server" option was found in Outlook 2003's, 2007's, 2010's, 2013's or 2016's resources.

**ExtraData.** **[O2002–2024]** Outlook 2002–2024 load these bytes and write them back unchanged, and nothing else reads them. **[O2002]** Outlook 2002's routine that copies the header (`0x34AB9F95`) leaves them out: its loader keeps them at `+0x4C`, which the copy routine never touches. **[O2003–2024]** From Outlook 2003 the copy routine copies them too (Outlook 2003: `0x3061A0D1`, ExtraData at `+0x58`, copied from `0x3061A160`; Outlook 2007: `0x304E7AF6`, copied from `0x304E7AC8`, continuing at `0x302857CC`; Outlook 2010: `0x30A04CD2`, copied at `0x30A04DC2`–`0x30A04E00`; Outlook 2013: `0xEF1D89`, copied at `0xEF1E77`–`0xEF1ECD`; Outlook 2016: `0x1410176B8`, ExtraData at `+0x78`, copied from `0x141017825`; Outlook 2019: `0x141573618`, ExtraData at `+0x80`, copied from `0x141573764`). (This corrects an earlier note, which said that every version's copy routine leaves them out.) Outlook 2010–2016 write nothing of their own there: their savers write ExtraDataSize `0` when they hold no bytes (Outlook 2010: `0x3015E2AE`; Outlook 2013: `0xEF1B23`; Outlook 2016: `0x141018EB7`). **[Inferred]** Room for later versions to add header data that older ones keep.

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
  * **[O2016]** Outlook 2016's rule constructor also starts new rules at 1000000 with state `9` (`0x1410160C9`), and a rule rebuilt with a retention-policy action still gets `0x140000` (`0x141007617`). It doesn't make the Clear categories rule either. **[O2019]** Nor does Outlook 2019: new rules start at 1000000 with state `9` (`0x141571D91`, `0x141571DC6`), and a rebuilt retention-policy rule gets `0x140000` (`0x141563623`). **[O2021]** Nor does Outlook 2021 (`0x14158C9F9`, `0x14157585C`). **[O2024]** New rules in Outlook 2024 also start at state `9` (`0x14098B0BF`), and its rebuild routine is the same as Outlook 2021's (`0x140989794`).
* **Name.**
  * **[O97]** Outlook 97 writes `<rule name>` TAB `<template name>`, where the template is the wizard template the rule was made from, for example `Forward within 20 days\tBuild as I go`. Every Outlook 97 sample has the tab; samples from later versions sometimes do.
  * **[O98–2024]** Outlook 98 and later split the name at the first tab when loading and save only the part before it, so they drop the template name (Outlook 98: `0x6E454A6A`, which keeps the template name in memory at rule `+0x48`; Outlook 2003: `0x30618C1A`; Outlook 2007: `0x308B2E88`; Outlook 2010: `0x3015E65F`; Outlook 2013: `0xEF081A`; Outlook 2016: `wcschr` for the tab at `0x141019951`; Outlook 2019: at `0x141575C15`).
* **RunError.**
  * **[O97]** New rules get `0`; Outlook 97 copies and saves it but never reads it.
  * **[O98]** Outlook 98 runs the actions one by one (`0x6E408F3B`). After each it sets RunError to the action's HRESULT, so a failure stores an error code such as `0x80004005` rather than `1`, and sets Enabled to whether the action succeeded. A failure also shows an error naming the rule; the remaining actions still run, and a later success resets both fields. Readers SHOULD treat any non-zero RunError as an error.
  * **[O2000]** When an action of a client rule fails, Outlook 2000 sets this field to `1`, turns the rule off (Enabled = `0`) and shows an error message naming the rule. A rule that runs without error gets `0`.
  * **[O2002]** Outlook 2002 does the same as Outlook 2000, but adds the rule to a "Rules in Error" window instead of showing a message, and doesn't turn a rule back on when it later runs without error.
  * **[O2002–2007]** Outlook 2002–2007 run the actions one by one and, after each, set RunError to whether that action failed (Outlook 2002: `0x34AA0749`; Outlook 2003: setter `0x30335DAB` called at `0x305FD240`; Outlook 2007: `0x30569244`). When an action fails they also turn the rule off and add it to the "Rules in Error" list. Because the field is set after every action, a later action that succeeds sets it back to `0`, though the rule stays off.
  * **[O2010–2024]** Outlook 2010–2024 do the same (Outlook 2010: `0x309E322E`; Outlook 2013: `0xEDEE04`; Outlook 2016: `0x140FFF1BA`; Outlook 2019: `0x14155B80E`–`0x14155B82E`, inline), through a rule method (Outlook 2013: `+0x50`, `0xEEFD12`; Outlook 2016: `+0x90`, `0x14101A8A8`), but no longer keep RunError as a separate word. Like Enabled (bit `0x8`), it is a bit (`0x10`) of the rule's in-memory state (Outlook 2010 and 2013: `+0x64`; Outlook 2016: `+0x9C`). Loading sets the bit for any non-zero value, and saving writes `1` or `0` (Outlook 2010: `0x3015E6AE`; Outlook 2013: in `0xEF0770`; Outlook 2016: `0x141019AD6`). So an older error code such as the `0x80004005` Outlook 98 stores is written back as `1`.
* **ServerRule.** **[O97]** Outlook 97 serializes the rule and writes `PR_RULE_PROVIDER_DATA`, `PR_RULE_STATE` and the other server-rule properties through MAPI, then sets this to `1`. It is cleared again if saving fails or the server rules are reset. **[O98–2007]** Later versions read and write the field in the same place, and every version sets it through a one-line setter called only from the server-rules code. In every version the setter is called to:
  * set `1` once a rule's server copy has been written;
  * set `0` when that fails or the rule isn't uploaded;
  * reset every rule to `0` before the server rules are rebuilt.

  **[O98]** Setter `0x6E76D301` (rule `+0x6C`), called four times: the upload loop sets `1` after writing a row (`0x6E777097`) and `0` on failure (`0x6E77742B`).
  **[O2000]** Setter `0x3A5256A5` (rule `+0x6C`), called seven times, including the same upload pair (`0x3A5254E8` sets `1`, `0x3A87E7CD` sets `0`) and a loop that sets `0` (`0x3A8831CF`). Two more calls set `1` (`0x3A87EB61`, `0x3A87ECE4`; the second also enables the rule). Both are in the routine that builds local rules from the rows of the server's rules table (`0x3A87E8C4`). The second is on the branch that copies Flags from offset `0x18` of `PR_RULE_PROVIDER_DATA` (`0x3A87EC0E`–`0x3A87EC2B`, `cb` − `0x18` bytes into a 4-byte value, as in Outlook 2010 and 2013, [Rules §5.2](Rules.md#52-rule-flags)), turns the rule on when `PR_RULE_STATE` has `ST_ENABLED` (`0x3A87ECCD`), sets ServerRule, and then tests `ST_EXIT_LEVEL` (`0x3A87ECE9`) to add "stop processing more rules". The first is on the other branch (chosen at `0x3A87EA6C`), which puts the data into a memory stream (`CreateStreamOnHGlobal`) and builds a new rule object from it (`0x3A52653E`) before setting ServerRule. What that stream holds was not traced.
  **[O2002]** Setter `0x34AB9555` (rule `+0x70`), called six times:
  * `0x34AC445C` sets every rule to `0`;
  * `0x34AC70F8` sets `1` once the rule's server actions are built;
  * `0x34AC72AC` sets `1` if saving the server rule (`0x34ABAFD0`) succeeded, else `0`;
  * `0x34AC7E96` sets `1` after the server row is written;
  * `0x34AC8045` sets `1` on a rule Outlook builds from a server rule it didn't create, naming it from `PR_RULE_NAME` (or a generated name, string `0x180088`) and enabling it if the server rule's `ST_ENABLED` bit is set;
  * `0x34AC830A` sets `0` on a rule the upload loop skips (stamp above 1000000, among other checks).

  **[O2003]** Rule `+0xA4`. The setter is shared with unrelated classes by identical-code folding (`0x301DEED1`), which is why it wasn't found before. It has the same six callers as Outlook 2002: `0x3062582D` (all `0`), `0x3062BC3C`, `0x3062BE3E` (save at `0x3061A780`), `0x30629D98`, `0x3062A9E8` (server rule Outlook didn't create) and `0x3062C094`. Besides the serializer and copy routine, one other routine reads ServerRule (`0x30619E21`). When the junk-mail options (`0x305FA19B`) or Download options (`0x305FE8BF`) save their own special rule, it keeps the stored rule unchanged if its ServerRule and Enabled match the new one. Otherwise it replaces the rule and marks the rules changed (collection `+0x54`). An earlier note said Outlook 2003 reads ServerRule at `0x3062E65C`. That code reads an account-settings row, not the rule.
  **[O2007]** Rule `+0x90`, setter `0x3004459A` (also shared by folding). The same pattern appears at `0x304DC30B` (all `0`), `0x304EFFC2` (server rule Outlook didn't create), `0x306658D0`, `0x3099D357` and `0x3099D426` (`1`). The skip path is at `0x302891C1`, for stamps above 1200000.
  **[O2010]** Rule `+0x74`, setter `0x3013FB51` (shared by folding; 12 callers, six in the rules code). `0x30A1C9D3` sets every rule to `0`; `0x30A22475` sets `1` once the server actions are built; `0x30A226F6` sets `1` if saving the server rule succeeded, else `0`; `0x30A20E55` and `0x30A229B7` set `1`; `0x30A22E12` is the skip path, which tests for stamps above `0x140000` (`0x30A22D38`).
  **[O2013]** Rule `+0x74` again, setter `0xA55B7C` (shared by folding; 8 callers, six in the rules code). `0xF25C4A` sets every rule to `0`; `0xEF69C7` sets `1` once the server actions are built (in the server-rule builder `0xEF63E6`); `0xEF6C55` sets `1` if saving the server rule succeeded, else `0`; `0xEF6E11` and `0xEF70DE` set `1` (the second in the routine that rebuilds a rule from a server rule, `0xEF6E48`); `0xEF77F3` sets `0` on the skip path, which tests for stamps above `0x140000` (`0xEF7720`). These match Outlook 2010's six.
  **[O2016]** Rule `+0xB4`, setter `0x1408B8F10` (shared by folding), with six callers, all in the rules code, that match Outlook 2013's six: `0x1410635FC` sets every rule to `0` (in `0x141063580`, the counterpart of Outlook 2013's `0xF25BF1`); `0x141020180` sets it once the server actions are built (in the server-rule builder `0x14101F9DC`); `0x14102044B` sets `1` or `0` from the result of saving the server rule; `0x141021C6C` and `0x1410217A1` set it when a rule is rebuilt from a server rule; and `0x1410245FF` sets `0` on the skip path, which tests for stamps above `0x140000` (`0x14102456C`). **[O2019]** Outlook 2019 keeps ServerRule at `+0xAC` and writes it directly, in the same places: the reset of every rule (`0x1415C4142`), the server-rule builder (`0x14158056E`, `0x141580646`), after saving a server rule (`0x141584B3E`; `0x1415851DA` in the older routine), and rebuilding a rule from a server rule (`0x14158101C`, `0x1415813C2`). The rule copy routine also copies it (`0x141573538`). **[O2021]** Outlook 2021 writes it in the same places (for example `0x1415B28FA`, `0x1415B884F`, `0x1415B91E5`, `0x1415BC86D`; copy `0x14158E09C`). **[O2024]** Outlook 2024's builder, read-back, rebuild and copy routine have the same code as Outlook 2021's ([§14.1](#141-format), [§14.4](#144-exchange-server-rules)).
* **Flags.**
  * **[O98–2024]** Outlook 98 and later read and write it only for streams of version 970812 or later (Outlook 2016: `0x141019B16`; Outlook 2019: `0x141575D9C`), which is why Outlook 97 exports don't have it ([Rules §3.4](Rules.md#34-version-dependent-fields)).
  * **[O98]** **[O2000]** Outlook 98 and 2000 copy it to and from offset `0x18` of the rule's Exchange server rule (`PR_RULE_PROVIDER_DATA`). **[O2002]** From Outlook 2002 the provider data embeds the whole rule instead ([§4](#4-outlook-98)).
  * **[O98]** **[O2000]** Outlook 98 and 2000 clear it to `0` when the user edits a rule that has bit `0x1` or `0x2` set, so those bits **[Inferred]** mark errors that editing fixes. **[O2002]** Outlook 2002 still does (`0x34ABD8AB`, in a rules-dialog command handler for control `0x3025`). **[O2003–2024]** So do Outlook 2003 (`0x3061DA1C`), 2007 (`0x304E8DDB`), 2010 (`0x30A09494`), 2013 (`0xF140C9`), 2016 (`0x141049DD2`, after OK or control `0x3025`, `0x141049DA3`) and 2019 (`0x1415AAA0F`, control `0x3025` at `0x1415AA9D6`), in the handler for the same control. (An earlier note said no such code was found in Outlook 2003, where the only test of these bits would be the reader's. Outlook 2003 tests both bits at once, `test …, 0x3`, which the search missed.) Outlook 2003–2024 also forgive read errors in rules with these bits (Outlook 2016: `0x141019E08`) ([Rules §5.2](Rules.md#52-rule-flags)). The other bits mark rules that Outlook 2000 and later create themselves and find again by their flag.
* **ServerRuleId.** **[O2002]** When Outlook 2002 first saves a rule to the server it gives it the next number from a counter. The counter isn't stored anywhere: when Outlook reads the server's rules it sets it to the highest ID found in their provider data. It also stores the number at offset 4 of the rule's `PR_RULE_PROVIDER_DATA`, and uses it to match local rules with server rules. Importing a rules file clears it.
  * **[O2003–2007]** Outlook 2003 and 2007 give a rule with ServerRuleId `0` the next number from the counter when they build its server rule (Outlook 2003: `0x3062BC41`; Outlook 2007: `0x3099D35C`), and their import mode clears it (Outlook 2007: `0x307E59B7`; Outlook 2010: `0x303D2628`; [§7.3](#73-exchange-server-rules), [§7.7](#77-the-rules-message-and-cached-exchange-mode)). When they read the server's rules they reset the counter to `0` and raise it to the highest ID at offset 4 of the provider data, as Outlook 2002 does (Outlook 2003: `0x300C5DBB`, raised at `0x302AF8BE`; Outlook 2007: `0x308B3338`).
  * **[O2010]** Outlook 2010 uses ServerRuleId (rule `+0x68`) to match a deferred action message to its rule (`0x309E8720`). Its counter works like Outlook 2007's: a rule with ServerRuleId `0` gets the next number when its server rule is built (`0x30A2247A`), and reading the server's rules resets the counter to `0` (`0x3016B7D8`) and raises it to the highest ID at offset 4 of the provider data (`0x303D2CBA`).
  * **[O2013]** Outlook 2013 still matches deferred action messages by ServerRuleId (`0xEE0DB7`) and gives a rule the next number when its server rule is built (`0xEF69D0`). When it reads the server's rules (`0x59929E`) it resets the counter to `0` (`0x5992C7`) and raises it to the highest ID at offset 4 of the provider data (`0x7EDA81`), as Outlook 2010 does.
  * **[O2016]** So does Outlook 2016: it matches deferred action messages by ServerRuleId for rules from 1000000 to `0x140000` (`0x14100365E`), gives a rule the next number when its server rule is built (`0x141020198`–`0x1410201A1`, counter at `+0x124`), and when it reads the server's rules (`0x1401A01F0`) resets the counter to `0` (`0x1401A022B`) and raises it to the highest ID at offset 4 of the provider data (`0x14051D90A`).
  * **[O2019]** Outlook 2019 changes how numbers are given out. When it reads the server's rules (`0x140245754`), it sets the next number to `1` and records each ID it finds in a set of free ranges, so the numbers between used IDs stay free (`0x14157E390`). A new server rule gets the lowest free number, and only when none is free the next number after the highest (`0x141580271`–`0x1415802E4`). So the ID of a deleted rule is given to the next new rule. A rule whose ServerRuleId is `0` is matched to its server rule by `PR_RULE_SEQUENCE` instead (`0x141577FE5`–`0x141577FEF`), and loading in mode `2` or `8` clears ServerRuleId ([§12.4](#124-exchange-server-rules)). Outlook 2019 matches deferred action messages as Outlook 2016 does ([§12.5](#125-running-client-rules)).
  * **[O2021]** Outlook 2021 gives out numbers in the same way (allocator `0x1415B5370`), and adds a step that gives a server rule without a ServerRuleId a new one ([§13.4](#134-exchange-server-rules)).
  * **[O2024]** So does Outlook 2024, whose allocator is now inline in the server write (`0x14176E46E`–`0x14176E4E0`); there the new step no longer depends on a setting ([§14.4](#144-exchange-server-rules)).
* **DataSize.**
  * **[O2002]** It lets an older version keep rules it can't read. Outlook 2002 parses the elements only when the rule's version is 1000000. For a newer rule it stores the DataSize bytes unparsed and writes them back unchanged.
  * **[O2003]** Outlook 2003 does the same for rules newer than 1100000.
  * **[O2007]** Outlook 2007 does the same for rules newer than 1200000.
  * **[O2010–2024]** Outlook 2010–2024 do the same for rules newer than `0x140000` (Outlook 2010: `0x303D2631`; Outlook 2013: `0xEF09B9`; Outlook 2016: `0x141019BD1`; Outlook 2019: in `0x141575B24`). So Outlook 2013–2024 keep a rule stamped `0x150000` as bytes.
  * **No element list.** When DataSize is `0`, NumberOfElements and the elements are absent and the next rule follows at once. **[O2003]** Outlook 2003 writes the Download Options rule (Flags `0x40`, [Rules §5.2](Rules.md#52-rule-flags)) this way at version 1100000, and skips that rule's element list when reading it at that version. **[O2007–2024]** Outlook 2007–2024 do this only at exactly 1100000 (Outlook 2010: `0x3015EA39`; Outlook 2013: in `0xEF0770`; Outlook 2016: `0x141019DF9`; Outlook 2019: `0x1415760BC`); at later versions they write the rule's elements.

### 2.6 Rule flags and Outlook's own rules

Supports [Rules §5.2](Rules.md#52-rule-flags).

**Bits `0x01` and `0x02`.** **[O98–2010]** No version up to Outlook 2010 sets these bits (in Outlook 2010, the few writes of `1` to offset `0x70` found near the rules code are to other objects). Outlook 98 and 2000 never set them. They only clear all the flags when the user edits a rule with either bit set, and carry the bits unchanged to and from the server copy of the rule. So another writer sets them: **[Inferred]** a later Outlook or an Exchange client.

* **[O2003]** Outlook 2003 doesn't set them either, but tolerates bad rules that have them: if reading the elements of a rule with either bit set fails, it moves back to where the elements began and carries on instead of failing the load. It doesn't then skip DataSize bytes, so this only works when the rule is the last thing in the stream, as when Outlook reads one rule from a server rule's provider data (`0x30622D34`). In a rules stream the next rule would be read from the wrong place.
* **[O2007–2013]** Outlook 2007–2013 do the same (Outlook 2007: `0x308B2F95`; Outlook 2010: `0x303D274B`; Outlook 2013: `0xEF0B6D`).
* **[O2010–2016]** Outlook 2010–2016 still take Flags from a server rule in one case. When the last argument of the routine that rebuilds a rule from a server rule is `0`, it copies `PR_RULE_PROVIDER_DATA` from offset `0x18` on into the Flags value with `memcpy`, `cb` − `0x18` bytes into 4 bytes, and stores it in the rule (Outlook 2010: `0x30A22801`, stored at `0x30A22A57`; Outlook 2013: `0xEF6EF7`, stored at `0xEF7188`; Outlook 2016: `0x141021517`–`0x14102152B`, stored at `0x14102188A`). Offset `0x18` is where Outlook 98 and 2000 keep Flags in a server rule, so bits written there by those versions can come back. Provider data longer than `0x1C` bytes would overrun the 4-byte value.
* **[O2013]** Outlook 2013 itself doesn't set them: none of the 44 stores of `1`, `2`, `3` or `5` to `+0x70` anywhere in `OUTLOOK.EXE` is in or next to rules code (no rule vtable, rule method or rules trace tag nearby; for example `0xF00CB4`).
* **[O2016]** Neither does Outlook 2016. Of the 14 stores of `1`, `2`, `3` or `5` to `+0xB0` (Flags in Outlook 2016) in `OUTLOOK.EXE`, the only one in the rules code (`0x141035D36`) is to a wizard object, which holds the rule at `+0x30`.
* **[O2019]** Nor does Outlook 2019: none of the constant stores to `+0xA8` (Flags in Outlook 2019) is in the rules code. Its rebuild routine (`0x141580D28`) still copies Flags from offset `0x18` of a server rule's provider data, but copies at most 4 bytes (`0x141580DC3`–`0x141580DE7`, stored at `0x141581128`).
* **[O2021]** The same in Outlook 2021: its one constant store to `+0xA8` in the rules code (`0x1415693E0`) is to another object, and the rebuild routine (`0x1415B8F20`) caps the copy at `0x1415B8FC1`.
* **[O2024]** Outlook 2024's rebuild routine (`0x140989794`) has the same code, and none of its constant stores to `+0xA8` that set bit `0x1` or `0x2` is to a rule ([§14.8](#148-unchanged-from-outlook-2021)).
* **[O365]** Nor is any of Microsoft 365's ([§15.1](#151-format)).

**[O2000]** **[O2002]** Outlook 2000 and 2002 create some rules themselves and set their flags (Outlook 2003 and 2007 keep only the last, see below): three junk-mail rules from a built-in table, and the Download Options rule. They then look for them by flag, not by name, which is why a renamed rule is still recognised. Copying a rule in the Rules Wizard clears all flags on the copy:

When Outlook reads a rule back from the Exchange server, the rule's MAPI state maps onto elements: `ST_ENABLED` becomes Enabled, and `ST_EXIT_LEVEL` adds the action `0x0142` (stop processing more rules) **[O98–2002]**. Outlook 2000 copies Flags from offset `0x18` of `PR_RULE_PROVIDER_DATA` ([§4](#4-outlook-98)). From Outlook 2002 the rule, Flags included, comes back from the copy embedded in the provider data **[O2002–2003]** ([§6.3](#63-exchange-server-rules), [§7.3](#73-exchange-server-rules)).

**[O2003]** Outlook 2003 replaced these junk-mail rules with its Junk E-mail Filter. Every time it saves the rules, it first deletes each rule with Flags `0x08`, `0x10` or `0x20`, and each rule containing condition `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` ("containing adult content or from *Adult Content Senders*"). It still keeps the Download Options rule (`0x40`), but at version 1100000 it writes that rule with no element list (DataSize `0`, [Rules §5.1](Rules.md#51-ruleheader)).

* **[O2007]** Outlook 2007 deletes the same junk-mail rules on every save (`0x309CD433`) and keeps the Download Options rule, writing its elements at 1200000. It also creates one new rule of its own, which it finds by its elements rather than by a flag ([§8.2](#82-the-clear-categories-on-mail-rule)).
* **[O2010]** Outlook 2010's save loop (`0x3015DFE7`) deletes the same junk-mail rules (test `0x3015E020`), keeps the Download Options rule, and also deletes every rule whose name starts with `#NET` (`0x3015E09E`, which compares the first 4 characters with `#NET FOLDERS#` through `MSO.DLL` ordinal 5098). That includes the hidden rule of Outlook 98's and 2000's Net Folders, `#NET FOLDERS#` ([Rules §7.3](Rules.md#73-conditions), `0x00E7`). (An earlier note said it deletes only a rule named exactly `#NET FOLDERS#`.) Outlook 2007's loop (`0x309AD4CF`) has no such name test.
* **[O2013]** Outlook 2013 does the same inside its save routine (`0xEF155D`), with the same tests (`0xEF0580`; `0xEF0561`, which also compares 4 characters, through ordinal 491).
* **[O2016]** So does Outlook 2016 (`0x14101864C`): the junk-mail test is `0x14101A698` (Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`), and the name test compares 4 characters through `Mso30Win32Client.dll` ordinal 114 (`0x1410188B0`–`0x1410188BD`).

### 2.7 Elements

Supports [Rules §5.3](Rules.md#53-element) and [Rules §7](Rules.md#7-elements).

**NumberOfParameters.** Number of parameter structures that follow. **[O97]** **[O98]** Outlook 97 and 98 write `1` if the element has a parameter object and `0` if not, and read any non-zero value as "has a parameter"; Outlook 98's word parameter holds a single string. **[O2000–2024]** From Outlook 2000 on, Outlook **reads the field as a count** and reads that many parameters. It writes the number of parameters, except that at version 970812 exactly it writes at most `1` and only the first parameter ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp); Outlook 2007: `0x309AC3D9`; Outlook 2010: `0x3015EE4E`; Outlook 2013: `0xEF3781`; Outlook 2016: `0x14101CECE`; Outlook 2019: `0x14157973D`). Files that store several words as several parameters, as Outlook 2007 does even when exporting "for Outlook 98", therefore need Outlook 2000 or later **[Inferred]**.

**[O2000–2024]** An identifier that isn't in Outlook's tables makes the whole load fail, except `0x00EA` (older form of junk senders), which is read as `0x00EB` (Outlook 2007: `0x307E5C27`, failing with error `0x00380069` at `0x307E5C54`; Outlook 2010: `0x3015ED3D`, the same error at `0x303D2D70`; Outlook 2013: `0xEF3822`, the same error at `0xEF3850`; Outlook 2016: `0x14101CFC0`, the same error at `0x14101CFEC`; Outlook 2019: `0x141579830`, the same error at `0x141579860`). **[O2010–2024]** Outlook 2010–2024 no longer define `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), so a stream containing either now fails to load. **[O2013]** Outlook 2013 still defines the relevance elements `0x00ED` ("with a relevance *in a specific range*") and `0x0145` ("add *number* to relevance"), and Outlook 2016 does too **[O2016]**, but they read their parameters with the plain String class ([Rules §8.14](Rules.md#814-relevancerangeparameter)). A reader can't skip an unknown element on its own, because the parameter layout is unknown; in G2 it can skip the whole rule using DataSize.

**[O2003–2007]** Outlook 2003 and 2007 also drop some elements they know: those whose rule-set mask lacks bit `0x2` ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). **[O2010–2013]** Outlook 2010 and 2013 drop none: their element lists (Outlook 2010: `0x3015EA55`; Outlook 2013: `0xEEF119`) add every element they read. **[O2016]** Outlook 2016's definitions have no mask either ([§11.2](#112-definitions-and-parameters)).

**Versions defining each element.** The "Param" column refers to [Rules §8](Rules.md#8-parameters). "—" means the element has no parameters. "Client" marks elements that make a rule client-only ([Rules §7.8](Rules.md#78-element-names-and-server-support)). "Defined in" lists the versions whose element definition tables contain the element (Outlook 97: [§3.1](#31-element-definitions); later versions: the tables in §4, §5, §6.2, §7.2, §8.3, §9.2, §10.2 and §11.2). "—" means no table from Outlook 97 to 2016 has it. **[O97–2024]** Every version defines both, and every rule it writes starts with them ([Rules §5.4](Rules.md#54-element-order); Outlook 2019 adds `0x0190` and then `0x0064` to every new rule in `0x141573BCC`). Every exception has the same parameter layout as its condition, and is defined in exactly the same versions **[O97–2024]**.

**Notes on conditions** (from the specification's table, with the evidence):

* **`0x00D4` ("where my name is in the To box and it is a meeting").** Never created by the Rules Wizard; supported by Outlook 97's evaluator ([§3.4](#34-the-rule-evaluator)).
* **`0x00D5` ("where my name is not in the To box and it is a meeting").** As `0x00D4` ("where my name is in the To box and it is a meeting").
* **`0x00DA` ("sent to *people or public group* as Cc").** As `0x00D4` ("where my name is in the To box and it is a meeting"). **[Inferred]** parameter, from the evaluator reading the element's address list.
* **`0x00DB` ("sent to *people or public group*").** As `0x00DA` ("sent to *people or public group* as Cc"), but the same test as `0x00CC` ("sent to *people or public group*").
* **`0x00DC`.** **[O2003–2010]** Matches messages whose `PR_MESSAGE_CLASS` is `IPM.Note.Rules.OofTemplate.Microsoft`, ignoring case (`lstrcmpiA`), on the client and in the server form (Outlook 2007: `0x304E4BD8`, `0x30665A9E`; Outlook 2010: `0x309F8EE8`, `0x30A217B4`): the class of the Exchange Out of Office template, which Exchange's auto-replies carry. **[O2010]** The UI text becomes "which is an automatic reply". **[O2013]** Outlook 2013's client case is the same (`0xEDE78A`) and keeps the class name; its server form is the same too (`0xEF8932`: a content restriction on `PR_MESSAGE_CLASS`, `0x001A001E`, with flags `0x10000`). **[O2016]** Outlook 2016's client case is still its own (`0x140FFF718`), and it still has the class name (`0x141580110`). Its server form is the same too (`0x141022CD8`, called from the server condition builder at `0x1410209DD`: a content restriction on `PR_MESSAGE_CLASS`, `0x001A001E`, with flags `0x10000`, `0x141022D10`).
* **`0x00E4` ("uses the *form name* form").** **[O2016]** **[O2019]** Outlook 2016 and 2019 still test it on the client: the test (Outlook 2016: `0x141012CF0`; Outlook 2019: `0x14156F08C`, with the same trace tag and structure) compares the message class with each form's class. **[O2021]** So does Outlook 2021 (`0x141582E64`). **[O2024]** So does Outlook 2024 (`0x14173D338`). (This corrects an earlier note, which said the condition isn't functional in Outlook 2019. That note didn't come from the code; whether the forms it names are still usable is a separate question.)
* **`0x00E7`.** Only seen in the hidden `#NET FOLDERS#` rule created by Outlook 98/2000 Net Folders (`NetFolders/Outlook2000_NetFolders_Default.rwz`). Outlook 98 defines it with no parameter, the text "(none)" and empty masks, so the wizard never offers it **[O98]**. **[O2000]** It means "the subject begins with `#NET FOLDERS#`": Outlook 2000 turns it into a prefix content restriction on `PR_SUBJECT`. Net Folders' own messages carry that subject.
* **`0x00E8` ("with *specific words* in the message header").** Added in Outlook 98 **[O98]**.
* **`0x00E9` ("from senders on my *Exception List*").** Junk-mail feature of Outlook 98/2000. Parameter kind `0x18` **[O98]**. **[O98–2002]** Never matches when Outlook 98, 2000 or 2002 runs rules ([Rules §8.13](Rules.md#813-senderslistparameter)). **[O2003]** Removed in 2003, which still reads it but deletes rules that use it when it saves ([Rules §5.2](Rules.md#52-rule-flags)), and never matches it, or `0x00EA`–`0x00EC`, when running rules. **[O2007]** Outlook 2007 still deletes such rules when it saves. **[O2010–2016]** Outlook 2010–2016 still define it and delete such rules when they save, but its UI text is gone (the definition points to "(none)"); they read the parameter with the plain String class ([Rules §8.13](Rules.md#813-senderslistparameter)) and never match it (Outlook 2013: `0xEDE865`; Outlook 2016: `0x140FFF877`).
* **`0x00EA` (older form of junk senders).** Not in Outlook 98's or 2000's tables, but Outlook 2000 reads it as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") **[O2000]**. **[Inferred]** From pre-release Outlook 98 builds.
* **`0x00EB` ("suspected to be junk e-mail or from *Junk Senders*").** Added in Outlook 98, removed in 2003 (as `0x00E9`, and in Outlook 2010 and 2013 likewise). Parameter kind `0x1A` **[O98]**.
* **`0x00EC` ("containing adult content or from *Adult Content Senders*").** Added in Outlook 98, removed in 2003 (as `0x00E9`, and in Outlook 2010 and 2013 likewise). Parameter kind `0x1B` **[O98]**.
* **`0x00ED` ("with a relevance *in a specific range*").** Added in Outlook 2000 **[O2000]**. Hidden unless `HKCU\Software\Microsoft\Office\8.0\Outlook\Relevance` exists. **[O2002–2007]** Not traced. **[O2010]** Outlook 2010 RTM still has its own condition case for it (`0x30254FEF`), but its definition method `+0x18` refuses it ([§9](#9-outlook-2010)). **[O2013]** Outlook 2013 switches it off: it still defines it, but with parameter kind `0` and empty masks, so the wizard never offers it and its parameter is read with the plain String class ([Rules §8.14](Rules.md#814-relevancerangeparameter)). Its condition case only raises a debug assertion and fails (`0xEDE865`). **[O2016]** Outlook 2016 is the same (definition unchanged; case `0x140FFF877`, which calls the assertion helper `0x140254FE0` and then the default case).
* **`0x00EE` ("through the *specified* account").** Added in Outlook 2000 **[O2000]**. Offered only for incoming mail until Outlook 2002 allowed it on sent mail too **[O2002]**.
* **`0x00EF` ("on this computer only").** Added in Outlook 2002 (parameter kind `0x21`) **[O2002]**.
* **`0x00F0` ("sender is in *specified* Address Book").** Added in Outlook 2002 (kind `0x22`) **[O2002]**. Requires `0x00EF` ("on this computer only").
* **`0x00F1` ("which is a meeting invitation or update").** Added in Outlook 2003 **[O2003]**.
* **`0x00F3` ("which is an *Alert E-mail*").** Added in Outlook 2003 (parameter kind `0x26`) **[O2003]**. Created only from an Office alert source. **[O2007]** Still kind `0x26`. **[O2010–2024]** Parameter kind `0x25` in Outlook 2010–2024; Outlook 2010 renumbers the kinds above `0x23` ([§9.2](#92-definitions-and-parameters)).
* **`0x00F4` ("of the *specific* form type (InfoPath)").** Requires InfoPath. Added in Outlook 2007 (parameter kind `0x29`: Reserved, String, String8) **[O2007]**. **[O2010–2024]** Kind `0x28`. **[O2016]** Outlook 2016's wizard no longer hides it, or its exception `0x0218`, when InfoPath isn't available: the InfoPath test is gone from the definition methods ([§11.2](#112-definitions-and-parameters)). Its run-time test is gone too: the condition never matches and the exception never excludes a message ([§11.4](#114-running-client-rules)). **[O2019]** The same in Outlook 2019 ([§12.5](#125-running-client-rules)). **[O2021]** And in Outlook 2021 ([§13.5](#135-running-client-rules)). **[O2024]** And in Outlook 2024 ([§14.5](#145-running-client-rules)).
* **`0x00F5` ("from RSS feeds with *specified text* in the title").** Added in Outlook 2007 (parameter kind `0x2A`, the plain String class) **[O2007]**. Matches the feed's name exactly, ignoring case, not words in the item's title ([§8.5](#85-running-client-rules)). **[O2010–2024]** Kind `0x29`.
* **`0x00F6` ("assigned to any category").** Added in Outlook 2007 **[O2007]**.
* **`0x00F7` ("from any RSS feed").** Added in Outlook 2007 **[O2007]**. Its definition has parameter kind `0x2B`, whose class holds only Reserved, but the wizard creates the element without one, so it is written with NumberOfParameters `0` (as in the sample). Outlook reads a parameter if the count says there is one: readers SHOULD accept zero or one 4-byte Reserved parameter. Its exception `0x021B` ("except if from any RSS feed") is the same. **[O2010–2024]** Kind `0x2A`, the same class.

**Notes on actions:**

* **`0x012F` ("reply using *a specific template*").** Path to an `.oft` file.
* **`0x0131` ("flag message for *action in a number of days*").** Pre-2007 flag. **[O2007–2024]** Outlook 2007–2024 offer it only for rules on sent messages; `0x0151` ("flag message for *follow up at this time*") replaces it for received mail.
* **`0x0137` ("mark it as *importance*").** **[O2013]** Offered only when the store doesn't support a certain interface (definition method `+0x2C`, [§10.2](#102-definitions-and-parameters)), which **[Inferred]** only Exchange ActiveSync stores support. **[O2016]** Outlook 2016 makes the same test (definition method `+0x50`, `0x1410257D0`, [§11.2](#112-definitions-and-parameters)). **[O2019]** So does Outlook 2019 (method `+0x58`, `0x141586480`, [§12.3](#123-definitions-and-parameters)). **[O2021]** So does Outlook 2021 (`0x1415C8930`). **[O2024]** So does Outlook 2024 (`0x14177A148`, [§14.3](#143-definitions-and-parameters)).
* **`0x013A` ("notify me when it is read").** Sent-mail rules.
* **`0x013B` ("notify me when it is delivered").** Sent-mail rules.
* **`0x013C` ("Cc the message to *people or public group*").** Sent-mail rules.
* **`0x013E` ("defer delivery by *a number of* minutes").** Sent-mail rules.
* **`0x013F` ("perform *a custom action*").** Reported as removed in Outlook 2010. **[O2010]** Outlook 2010 RTM still defines it (with its UI text "perform %s" and "a custom action"), still has the "Select Custom Action" dialog (2309), and still runs it (`0x309E309B`, calling `0x309F926B`), so that removal, if any, came after the RTM build. **[O2013]** Outlook 2013 removes it in practice: it still defines it and reads and writes its parameter, but its definition method `+0x18` refuses it (`0xEF99F8`), its action case is the default one (no handler, `0xEDF4DB`), and "Select Custom Action" (2309) and the text "a custom action" are gone ([§10](#10-outlook-2013)). **[O2016]** Outlook 2016 is the same: "may this element be used" refuses it (`0x1410258E7`), the hide test hides it (`0x14102593C`), and its action case is the default one (`0x1410007D5`). **[O2019]** So does Outlook 2019 (`0x141586599`, `0x141586680`, `0x14155CCE3`). **[O2021]** So does Outlook 2021 (`0x1415C8800`, `0x1415C88F0`, `0x141562D47`). **[O2024]** So does Outlook 2024 (the same methods, `0x140AB1D50` and `0x14177A300`, and the default case `0x140B36E36`).
* **`0x0140` (hidden, no text).** **[O97]** Defined by Outlook 97 with no UI text, no parameter and every flag clear: a hidden or retired action.
* **`0x0141`.** Only seen in the hidden `#NET FOLDERS#` rule, with `0x00E7`. Defined by Outlook 98 as client-only, with empty masks **[O98]**. **[O2000]** It hands the message to Net Folders: Outlook 2000 moves it into a folder whose entry ID is kept in property `0x60010102`, schedules Net Folders to process it, and stops processing more rules. **[O2002]** Not traced. **[O2003–2007]** Outlook 2003 (`0x305FD012`) and 2007 (`0x30282105`) still stop processing more rules after it. **[O2010–2024]** Outlook 2010–2024 no longer do anything for it: the case only raises a debug assertion (Outlook 2010: `0x309E2D1D`, shared with `0x0143`; Outlook 2013: `0xEDF161`, shared with `0x0143` and `0x0145`; Outlook 2016: `0x14100032F`, shared with the same two; Outlook 2019: `0x14155C91B`, likewise). Outlook 2010–2024 also delete every rule whose name starts with `#NET`, including the `#NET FOLDERS#` rule, whenever they save ([Rules §5.2](Rules.md#52-rule-flags)), and remove any server rule whose name starts with `#NET` when they read the server's rules ([§9.3](#93-exchange-server-rules), [§10.3](#103-exchange-server-rules)).
* **`0x0142` ("stop processing more rules").** Added in Outlook 98 **[O98]**. When Outlook 98 imports an Exchange server rule that has `ST_EXIT_LEVEL` set, it adds this action. **[O2000]** **[O2002]** Outlook 2000 and 2002 do the same ([Rules §5.2](Rules.md#52-rule-flags)), and send this action to the server as `ST_EXIT_LEVEL` (Outlook 2000: `0x3A52534B`; [§6.3](#63-exchange-server-rules)).
* **`0x0143` ("do not search message for commercial or adult content").** Added in Outlook 98 with empty masks, so only the junk-mail feature creates it **[O98]**. Removed in 2003. **[O2000–2002]** Not traced. **[O2003–2007]** Outlook 2003 and 2007 still define it but do nothing for it ([§7.4](#74-running-client-rules); Outlook 2007: `0x304DCC68`). **[O2010–2024]** Outlook 2010–2024 still define it, without its UI text, and do nothing for it (Outlook 2016: `0x14100032F`; Outlook 2019: `0x14155C91B`).
* **`0x0144` ("redirect it to *people or public group*").** Added in Outlook 2000 **[O2000]**.
* **`0x0145` ("add *number* to relevance").** Added in Outlook 2000 **[O2000]**. Hidden; see `0x00ED` ("with a relevance *in a specific range*"). **[O2002–2010]** Not traced, apart from Outlook 2003's handler (message method `+0xD0`, [§7.4](#74-running-client-rules)) and Outlook 2010 RTM's definition method `+0x18`, which refuses it ([§9](#9-outlook-2010)). **[O2013]** Outlook 2013 switches it off as it does `0x00ED`: parameter kind `0`, empty masks, the parameter read with the plain String class, and an action case that only raises a debug assertion (`0xEDF161`). **[O2016]** Outlook 2016 is the same (case `0x14100032F`).
* **`0x0146` ("have server reply using *a specific message*").** Added in Outlook 2000 **[O2000]**.
* **`0x0147` ("forward it to *people or public group* as an attachment").** Added in Outlook 2000 **[O2000]**.
* **`0x0148` ("print it").** Added in Outlook 2000 **[O2000]**.
* **`0x0149` ("start *application*").** Added in Outlook 2000 **[O2000]**. Hidden in Outlook 2016+. **[O2019]** Outlook 2019 refuses it unless `EnableUnsafeClientMailRules` is set, as Outlook 2016's 2021 update does: the wizard leaves it out, and a rule that contains it gets RunError ([§12.3](#123-definitions-and-parameters)). Its action case is still there (`0x14155CBA8`). **[O2021]** The same in Outlook 2021 (case `0x141562C37`). **[O2024]** The same in Outlook 2024 (case `0x140B36D13`).
* **`0x014A` ("permanently delete it").** Added in Outlook 2000 **[O2000]**. Outlook also requires `0x0142` ("stop processing more rules").
* **`0x014B` ("run *a script*").** Added in Outlook 2002 (kind `0x23`) **[O2002]**. Hidden in Outlook 2016+. **[O2019]** Treated like `0x0149` in Outlook 2019; its action case is still there (`0x14155CBD2`). **[O2021]** The same in Outlook 2021 (case `0x141562C5D`). **[O2024]** The same in Outlook 2024 (case `0x140B36D3B`).
* **`0x014C` ("mark it as read").** Added in Outlook 2002 **[O2002]**.
* **`0x014D` ("have server reply using *a specific message*").** **[O2003]** A hidden twin of `0x0146` ("have server reply using *a specific message*") with the same text, defined by Outlook 2003 with parameter kind `0x24` (Reserved and one String), event mask `0x2` and no item types. Outlook 2003 discards it when loading ([Rules Wizard §1](RulesWizard.md#1-element-definitions)), so it never appears in a rule it saves. **[O2007]** Outlook 2007 still defines and discards it, and still runs it like "reply using a template". Never observed in a file. **[O2010–2024]** No longer defined, so a stream holding it fails to load, and its action case is the default one (no handler; Outlook 2016: `0x1410007D5`; Outlook 2019: `0x14155CCE3`).
* **`0x014E` ("notify me using a .NET notification").** **[O2003–2007]** Hidden, with no parameter and empty masks. Discarded when loading, as `0x014D` ("have server reply using *a specific message*"), and has no handler. Never observed in a file. **[O2010–2024]** No longer defined, as `0x014D`.
* **`0x014F` ("display a Desktop Alert").** Added in Outlook 2003 **[O2003]**.
* **`0x0150` ("flag message with *a colored flag*").** Added in Outlook 2003 (parameter kind `0x25`) **[O2003]**. Never observed in a file. **[O2007–2024]** Outlook 2007–2024 still read and run it but hide it: its event mask is empty, so the wizard no longer offers it. **[O2010–2024]** Kind `0x24`.
* **`0x0151` ("flag message for *follow up at this time*").** Added in Outlook 2007 (parameter kind `0x28`) **[O2007]**. **[O2010–2024]** Kind `0x27`.
* **`0x0152` ("clear message's categories").** Added in Outlook 2007 **[O2007]**.
* **`0x0153` ("apply retention policy: *retention policy*").** **[O2010]** Added in Outlook 2010 (parameter kind `0x2B`), and the only element that needs version `0x140000` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Offered only when retention policies are available (definition method `+0x2C`, `0x30A2C1D7`). It sets the message's `PR_POLICY_TAG` and `PR_RETENTION_PERIOD`, on the client and on the server ([§9.3](#93-exchange-server-rules), [§9.4](#94-running-client-rules)). **[O2013]** Outlook 2013 is the same (availability `0xEAF066`, client case `0xEDF4CC`, server form `0xEF9174`; [§10](#10-outlook-2013)). **[O2016]** So is Outlook 2016 (availability `0x140FBC7E0`, client case `0x1410007C7`, server form `0x141023936`; [§11](#11-outlook-2016)). **[O2019]** So is Outlook 2019 (availability `0x14150F1EC`, client case `0x14155CCD3`, server form `0x141582930`; [§12](#12-outlook-2019)). **[O2021]** So is Outlook 2021 (client case `0x141562D3A`, server form `0x1415BABD4`; [§13](#13-outlook-2021)). **[O2024]** So is Outlook 2024 (availability tested inline in `0x14177A320`, client case `0x140B36E26`; [§14](#14-outlook-2024)).

**Rule-set mask** ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).

**[O2003]** Each of Outlook 2003's element definitions has a mask of the kinds of rule set the element belongs to, and Outlook's own rules always use kind `2`. The mask isn't written to the file, but it decides which elements survive loading:

* After reading an element whose mask lacks bit `0x2`, Outlook discards it and doesn't add it to the rule. Only the hidden actions `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have such a mask (`1`). Nothing in `OUTLLIB.DLL` creates either of them: they appear only in the definition table, so Outlook 2003 can neither make nor keep them.
* The rule's mask also switches off one more check: the Rules Wizard offers only elements whose mask overlaps the rule's (`0x306053CE`), and in a rule set without bit `0x1`, Outlook treats `0x0136` (play a sound), `0x0149` (start application), `0x014B` (run a script), `0x00EE`/`0x0214` (account), `0x00F0`/`0x0215` (address book), and moving or copying to some folders, as tied to this computer, and links them to the condition "on this computer only" (`0x00EF`, check at `0x3061AB45`).

**[Inferred]** Bit `0x1` marks rules that run on the server: no element there depends on the computer, and `0x014D` ("have server reply using *a specific message*") is the only element whose event mask is `0x2`, the event bit that §3.1 suggests was meant for "after the server receives the message". Nothing in Outlook 2003 or 2007 supports this guess, though ([§7.9](#79-out-of-office-rules)).

**[O2007]** Outlook 2007 still drops these elements ([§8.1](#81-format)).

**[O2010]** Outlook 2010 removes the rule-set mask. Its definition records still have the field, but it is `0` in every record, the code that builds the definition objects (`0x3015B718`) no longer copies it, the element-list reader no longer takes a mask or drops elements, and the two elements with mask `1`, `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), are gone from the tables ([§9.2](#92-definitions-and-parameters)). Outlook 2010 also clears event bit `0x2` in every definition ([Rules §8.1](Rules.md#81-eventparameter)). So the whole mechanism this section describes is gone, and with it any use of bit `0x1`. **[O2013]** Outlook 2013's records are the same: the mask is `0` in every record, and the two elements are still gone ([§10.2](#102-definitions-and-parameters)). **[O2016]** So are Outlook 2016's.

**Exporting** ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

**[O2003]** Outlook 2003 decides with a table of the version each element needs; every other element fits any version:

* 1200000: `0x00F4`–`0x00F7`, `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories"), `0x0218`–`0x021B` **[O2007]**
* `0x140000`: `0x0153` ("apply retention policy: *retention policy*") **[O2010]** (table `0x30A2C032`, otherwise the same as Outlook 2007's: it still lists `0x00ED` at 980413, as `0xF3` − 6 at `0x30A2C055`, and `0x0144`–`0x014A`). **[O2013]** Outlook 2013's (`0xEF9B1C`) has the same entries except that it no longer lists the relevance elements `0x00ED` and `0x0145`: only `0x0144` and `0x0146`–`0x014A` need 980413 (`0xEF9B5F`–`0xEF9B70`), so the relevance elements fit any version. (An earlier note said Outlook 2013's table is the same as Outlook 2010's.) **[O2016]** Outlook 2016's (`0x141027978`) is the same as Outlook 2013's; sending every ID through it gives 980413 for `0x0144` and `0x0146`–`0x014A`, 1000000 for `0x00EE`–`0x00F0`, `0x014B`, `0x014C` and `0x0214`, 1100000 for `0x00F1`, `0x00F3`, `0x014F`, `0x0150` and `0x0216`, 1200000 for `0x00F4`–`0x00F7`, `0x0151`, `0x0152` and `0x0218`–`0x021B`, and `0x140000` for `0x0153`

The account condition (`0x00EE`, `0x0214`) came with Outlook 2000, but Outlook 2003 only exports it for Outlook 2002 and later. **[O2003–2024]** Export Rules offers four file types: "Rules Wizard rules (\*.rwz)" (the stamp at WriterVersion's index, [Rules §4](Rules.md#4-rulesheader)), and "Outlook 2002", "Outlook 2000" and "Outlook 98 Compatible Rules Wizard rules (\*.rwz)" (1000000, 980413 and 970812). **[O2010–2024]** Outlook 2010's, 2013's, 2016's and 2019's Export Rules (Outlook 2010: `0x30A08049`; Outlook 2013: `0xF11EFC`, cap at `0xF120F7`; Outlook 2016: `0x141049E74`, cap at `0x14104A051`; Outlook 2019: `0x1415AAAD0`, cap at `0x1415AAD02`) cap the first type at `0x140000`, so rules last upgraded by a newer Outlook (WriterVersion index 7, `0x150000`) are exported at `0x140000`. A WriterVersion with an unknown stamp still gives index 8 and stamp `0`, the G0s layout ([Rules §3.1](Rules.md#31-generations)). The file-type names are no longer in `OUTLLIBR.DLL`; the dialog takes them from Office's shared strings (`0x18006B`, `0x18006C`; Outlook 2013: `0xF1208E`).

### 2.8 RulesFooter

Supports [Rules §6](Rules.md#6-rulesfooter).

**Unknown.** MUST be `0` (all 291 footers). **[O97]** Loaded and saved unchanged; nothing else reads or writes it. **[O98]** Outlook 98 loads and saves it in the same routine (`0x6E454949`, app `+0x2C`); other uses were not looked for. **[O2000–2016]** Loaded and saved unchanged; nothing else reads or writes it. **[O2007–2010]** Outlook 2007 and 2010 keep it at `+0x38` of the rules object; apart from the loader and saver, only the code for new profiles (which leaves it `0`) and the copy routine use it ([Rules §4.2](Rules.md#42-unknown13)). **[O2013]** Outlook 2013's loader and saver handle it in the same place (`0xEF10EF`, `0xEF1986`), and the search described in [Rules §4.2](Rules.md#42-unknown13) found no other use. **[O2016]** Outlook 2016 keeps it at `+0x4C` (loader `0x1410185BF`, saver `0x141019166`, copy routine `0x141017777`), and the same kind of search found no other use. **[O2019]** Outlook 2019 keeps it as a byte (`+0x48`): it loads any non-zero value as `1` (`0x141574277`) and writes back `0` or `1` (`0x14157544D`). So a non-zero value other than `1` comes back as `1` ([§12.1](#121-format)). **[O2021]** The same in Outlook 2021. **[O2024]** The same in Outlook 2024 (`0x140B2CBCA`), where the same search found no other use ([§14.8](#148-unchanged-from-outlook-2021)). **[O365]** Microsoft 365 uses it nowhere else either ([§15.1](#151-format)).

**[O97]** Outlook 97's loader reads each footer field only if the stream's version is new enough: TemplateDirectory from 960723, Timestamp from 960820, and Unknown from 960925 ([Rules §3.3](Rules.md#33-version-stamps)). Every stream with a version stamp is newer than that, so all three are always present. **[O98–2016]** Every later version applies the same three checks ([Rules §3.4](Rules.md#34-version-dependent-fields)); G0s streams (version 0) are the one case where they matter, and Outlook 2003 reads them without the footer ([Rules §3.1](Rules.md#31-generations)).

* **[O97]** Outlook 97 reads at most 259 bytes into a 260-byte buffer, so writers MUST keep it under 260 characters.
* **[O2000–2024]** Outlook 2000 and later read at most 260 characters; if the length is larger, they don't skip the rest, and the following fields are read from the wrong place (Outlook 2003: `0x30619532`, Outlook 2007: `0x3078B9B6`, Outlook 2010: `0x303AAE4C`, Outlook 2013: `0xEF1442`, Outlook 2016: `0x1410184A5`, Outlook 2019: in `0x141573DD4`).

* **[O97]** When the Rules Wizard window saves, it supplies this timestamp; other saves write the stored value again. `RULESWIZ.DLL` has the message "Your client rules have been modified more recently than your Exchange Server rules", but no code uses it, so Outlook 97 never compares this timestamp.
* **[O98]** Outlook 98 is the first version to compare: when it reads the server rules it finds the newest provider-data timestamp and shows a conflict dialog when they disagree with this field ([§4.3](#43-client-and-server-rules-conflict)).
* **[O2002]** Outlook 2002 keeps it in memory as minutes since 1601-01-01 (OLE days × 1440 + 157255200). It uses `0x5AE980E0` for "none", and writes that value as a null OleDateTime. When it reads the server rules, it finds the newest timestamp in their provider data ([§4](#4-outlook-98)) and compares it with this field. If they differ, it asks: "The rules on this machine do not match the rules on your Exchange server. Only one set of rules can be kept. You will usually want to keep the rules on the server. Which rules do you want to keep?" (Client / Server).
* **[O2003–2007]** Outlook 2003 and 2007 keep the "none" value `0x5AE980E0` and the same prompt. The same pass that sets the ServerRuleId counter also finds the newest provider-data timestamp, in minutes, starting from "none" (Outlook 2003: `0x300C5DBB`; Outlook 2007: `0x308B3193`). The comparison is a method of the server-rules object (Outlook 2003: `0x300C5855`, vtable slot `+0x1C`; Outlook 2007: `0x309ABB3E`). It counts the local rules that can go to the server and compares this field with the newest server timestamp. Any difference counts, whichever side is newer. If neither side has anything, nothing happens. If the two differ (in one mode also when only the local side has rules), Outlook shows the prompt, but only on its main thread; elsewhere it gives up (`E_ABORT`). The prompt's buttons are Client (ID 1: keep the local rules and this timestamp), Server (ID 3: take the server's rules and timestamp) and Cancel (ID 2: give up). The comparison takes a flag word.
* **[O2003]** In Outlook 2003 the flag word is passed down from the function that finds or creates a store's rules object (`0x300C1890`, through `0x300C18B6`, `0x300C3C57` and `0x300C4936`). There, bit `0x8` skips the check and bit `0x2` marks the call from saving, which also clears bit `0x1` (`0x30619CFA`). Bit `0x1` makes an empty side prompt too, but no caller in Outlook 2003 sets it: every caller passes `0` or `4`. So in Outlook 2003 the prompt appears only when the server has rules and its newest timestamp differs from this field.
* **[O2007]** Outlook 2007 rewords the prompt: "The rules on this computer do not match the rules on Microsoft Exchange. …". Outlook 2007's callers have the same structure as Outlook 2003's: the save path clears bit `0x1` and sets `0x2` (`0x309EBF35`), and every literal flag value passed down (through `0x30A28A12`, `0x30A28A3F` and `0x309EBC50` to `0x309BB0C3`) is `0`, `4`, `0x10` or `0x1C`, none with bit `0x1`. A few callers pass computed values that weren't followed.
* **[O2007–2010]** Outlook 2007's and 2010's comparisons have the same branches as Outlook 2003's (Outlook 2010: `0x303AB45E`, main-thread check `0x303AB4B8`, prompt `0x303AB4FB`). Both also test bit `0x10` just before the prompt (Outlook 2007: `0x3078BB44`; Outlook 2010: `0x303AB4E2`); in Outlook 2010 it makes the comparison give up with `E_ABORT` instead of asking.
* **[O2010]** Outlook 2010 keeps the "none" value (`0x302E69EE`) and the reworded prompt (dialog 234). The comparison (`0x3016B6B2`) is slot `+0x20` of the server-rules object (vtable `0x30223CE4`). It is called from `0x3015C5BD`, which skips it when bit `0x8` is set (`0x3015C51E`). The save path clears bit `0x1` and sets `0x2` (`0x3015DE2E`). The load path passes its flags down from `0x3015A022` (through `0x3015A0F8`, `0x3015B9F0` and `0x3015BC2B`). Every caller of `0x3015A022` passes `0`, `4` or `0x1C`. The ones that pass a register pass one the function keeps at `0`. So no caller sets bit `0x1`. If the first load fails, `0x3015A022` tries again with bit `0x8` cleared (`0x3015C402`).
* **[O2013]** Outlook 2013 keeps the "none" value (`0x570FAC`), dialog 234 and the prompt's text. Its comparison (`0x5991AF`) is slot `+0x20` of the server-rules object (vtable `0x62D3E4`) and has the same branches as Outlook 2010's: bit `0x1` at `0x7ED86B`, the main-thread check at `0x7ED8C1` (`E_ABORT` elsewhere, with the same trace tag as Outlook 2010, `0x6F787077`, at `0x7ED8CF`), bit `0x10` at `0x7ED8EA`, then the prompt. It is called from `0x57154C`, which skips it when bit `0x8` is set (`0x571594`, call at `0x5715FE`). The save path clears bit `0x1` and sets `0x2` (`0xEF16A5`). The load path (`0x56F491`) retries with bit `0x8` cleared if the first load fails (`0x571524`), and every one of its 15 callers passes `0`, `4` or `0x1C` (the ones that pass a register pass one the function has set to `0`). So no caller sets bit `0x1`. The read pass is `0x59929E`; it starts the newest timestamp at "none" (`0x5992B7`) and raises it at `0x7EDA69`.
* **[O2016]** Outlook 2016's comparison (`0x1401A0060`) has the same branches: it matches the provider `RuleOrganizer` as a prefix, runs the read pass (`0x1401A01F0`), and in its cold part tests bit `0x1`, then the main-thread check (trace tag `0x6F787077`, `0x14051D6CC`), then bit `0x10` (`0x14051D6FD`), then shows the prompt (`0x141043B28`) and acts on the answers 1 and 3. The read pass starts the newest timestamp at "none" (`0x1401A0225`) and raises it at `0x14051D8F9`; the routine that loads a store's rules (`0x14019F0D8`) starts the rules' own timestamp at "none" (`0x14019F155`), as Outlook 2013's does (`0x570FAC`).
* **[O2019]** Outlook 2019's comparison (`0x1402455C0`) has the same branches (bit `0x1` at `0x14078EF44`, the main-thread check at `0x14078EE9F`, bit `0x10` at `0x14078EF9D`, the prompt `0x1415A3FE8`), and its read pass starts the newest timestamp at "none" (`0x140245626`). What Outlook does with the answer changed: when the server wins, it also loads its `ClientRules` message ([§12.2](#122-the-clientrules-message), [§12.4](#124-exchange-server-rules)).
* **[O2021]** Outlook 2021's comparison (`0x140369C60`) has the same code ([§13.4](#134-exchange-server-rules)), and because the `ClientRules` features are on by default there, loading that message is its default behaviour ([§13.2](#132-the-clientrules-message)).
* **[O2024]** Outlook 2024's comparison (`0x14031F830`) has the same branches ([§14.4](#144-exchange-server-rules)), and there the `ClientRules` features are always on ([§14.2](#142-the-clientrules-message)).

### 2.9 Parameters

Supports [Rules §8](Rules.md#8-parameters).

MFC class names in the headings below are matched to parameters by name only, from strings in Outlook's binaries **[Inferred]**.

Every parameter starts with a 4-byte **Reserved** field. It MUST be `0` (all 791 parameters observed).

* **[O97]** It is a field of the common parameter base class. The constructor sets it to `0`, the base `Serialize` writes it first, and the class has a virtual getter and setter for it. Nothing in Outlook 97 calls them, and no parameter class reads or writes the field directly: it is reserved.
* **[O98]** Outlook 98's base class (vtable `0x6E405FD0`) is the same: its `Serialize` (`0x6E454D4B`) writes the field first, and it still has the getter and setter (slots `0x8` and `0xC`). The getter's code is shared with other classes, so its callers can't be told apart.
* **[O2000]** **[O2002]** Every parameter of Outlook 2000 and 2002 reads and writes it in the same place ([§5](#5-outlook-2000), [§6.2](#62-definitions-and-parameters)); other uses were not looked for. Outlook 2000's base class (vtable `0x3A52E090`) still has the getter (slot `+0xC`, `0x3A484E7C`) and setter (slot `+0x10`, `0x3A45F350`), and so does Outlook 2002's base class (vtable `0x347B402C`) still has the getter (slot `+0xC`, `0x3462E6C8`) and setter (slot `+0x10`, `0x345FEE8F`), as Outlook 98's does; both are shared with other classes, so their callers can't be told apart.
* **[O2003–2013]** Outlook 2003's, 2007's, 2010's and 2013's base classes still set it to `0` and serialize it, but no longer have the getter and setter, and nothing else reads it (Outlook 2003: vtable `0x30124B70`, `Serialize` `0x3061626A`; Outlook 2010: vtable `0x30220B5C`, `Serialize` `0x3015EE9C`; Outlook 2013: vtable `0x62D248`, `Serialize` `0xEEEADF`). Outlook 2013's String class writes the field with the `u32` helper itself (`0xEEEAF2`) rather than through the base `Serialize`, which gives the same bytes.
* **[O2016]** Outlook 2016's base `Serialize` (`0x141015E60`) still writes it first with the `u32` helper (`0x14029B7F0`), and its String class (`0x141015F34`) again writes it itself before the String (`0x14101E91C`). The base class's vtable (`0x1416CB558`) has the same eight slots as Outlook 2013's (`0x62D248`), matched one for one: the destructor, `Serialize`, two stubs that return `0` and one that returns `1`, two crash stubs and a forwarder. None of them reads or writes the field, so Outlook 2016 has no getter or setter for it either.

**[O2010]** Outlook 2010 renumbers the parameter kinds above `0x23` but keeps each class: every kind maps to a class of the same object size as Outlook 2007's ([§9.2](#92-definitions-and-parameters)). Every class's serializer was checked field by field against the layouts below. Each one starts with the Reserved field (`0x3015EE9C`) and uses the same helpers for `u32` values (`0x3015E809`) and Strings (`0x3015E846`, UTF-16 from version 1000000).

**[O2013]** Outlook 2013 keeps Outlook 2010's kinds and classes (factory `0xEF9BFA`, jump table `0xEFA2B7`), and every class's serializer writes the same fields in the same order, with the helpers `0x4864A7` (`u32`) and `0xEF4E37` (String). Two exceptions: kind `0x1C` (add to relevance) now creates the plain String class, and the relevance elements' definitions now have kind `0`, which also creates the plain String class ([Rules §8.14](Rules.md#814-relevancerangeparameter), [Rules §8.24](Rules.md#824-relevanceparameter), [§10.2](#102-definitions-and-parameters)). **[O2016]** Outlook 2016's factory (`0x141025B7C`) sends every kind to the same group of cases as Outlook 2013's, so it has the same kinds, and every class's serializer writes the same fields in the same order, with the helpers `0x14029B7F0` (`u32`) and `0x14101E91C` (String). The classes were found from the factory's cases through their constructors and vtables, and each serializer's sequence of field writes and version checks was compared with Outlook 2013's ([§11.2](#112-definitions-and-parameters)).

**[Rules §8.1](Rules.md#81-eventparameter) EventParameter.**

**[O98–2024]** Every later version reads and writes this parameter the same way ([§4–12](#4-outlook-98)). What each bit means was traced only in Outlook 97. **[O98]** Outlook 98's resources still offer all three choices, including "after the server receives the message". **[O2003–2016]** Outlook 2003's, 2007's, 2010's, 2013's and 2016's offer only "after the message arrives" and "after I send the message" (Outlook 2010 and 2013 name their blank-rule templates "Apply rule on messages I receive" and "Apply rule on messages I send"). **[O2003–2010]** When a rule runs, `0x01` matches received messages and `0x04` sent ones, through the run mode ([§7.4](#74-running-client-rules); Outlook 2007: `0x303E73E6`; Outlook 2010: `0x30162959`). **[O2010]** Outlook 2010 clears event bit `0x2` from every element definition: masks that were `7` or `3` become `5` or `1`, and `0x014D` ("have server reply using *a specific message*"), the one element whose mask was only `0x2`, is gone ([§9.2](#92-definitions-and-parameters)). **[O2013]** Outlook 2013's masks are the same, except that `0x00ED` ("with a relevance *in a specific range*") and `0x0145` ("add *number* to relevance") have none at all ([§10.2](#102-definitions-and-parameters)). Its event test (`0xEEA58A`, mode at message `+0x164`) is the same: `0x01` matches in modes `0` and `4`, and `0x04` in mode `2`. **[O2016]** Outlook 2016's masks are the same as Outlook 2013's, and so is its event test (`0x14100E0C4`, mode at message `+0x190`, called from the case at `0x140FFFBF5`).

**[Rules §8.2](Rules.md#82-itemtypeparameter) ItemTypeParameter.**

**[O98–2024]** Every later version reads and writes this parameter the same way, and every sample uses `1`. **[O98–2002]** Their element definitions' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type ever uses. **[O2003–2024]** From Outlook 2003 every mask is `1` (or `0`), so "message" is the only item type left.

**[Rules §8.3](Rules.md#83-wordparameter) WordParameter.**

Outlook 97 and 98 allow only **one phrase per condition** **[O97]** **[O98]**:

* the prompt is "Specify a word or phrase to search for…", typed into a single text box (the "Parameter Text" dialog);
* the element reads at most one parameter;
* Outlook 97 matches the whole phrase as a substring of the subject or body, ignoring case.

**[O98]** Outlook 98 lowercases the text and the word (`CharLowerA`) and does a substring search through its string-function table (`0x6E76F7AC`), so it also ignores case and word boundaries.

Several words per condition, stored as several parameters, came with Outlook 2000 **[O2000]**.

**[O2002]** Outlook 2002 uses `MSO.DLL` ordinal 1353 with mode `1`, as Outlook 2003 does (`0x34AB2E5A`).

**[O2003]** Outlook 2003 matches if any parameter occurs anywhere in the text: a substring search with no word boundaries, through `MSO.DLL` ordinal 1353 with comparison mode `1`, which compares upper-cased characters, so it ignores case. An empty or missing subject or body never matches ([§7.8](#78-evaluating-conditions-on-the-client)). **[O2007–2010]** Outlook 2007 and 2010 are the same. Outlook 2007 uses ordinal 1353 with mode `1` (`0x304E4D6B`). Outlook 2010's test (`0x309F980B`) uses ordinal 9139 with mode `1` (`0x309F98D1`), which slides the word along the text and compares it at each position (`MSO.DLL` 14.0: `0x390F1B95`). Neither matches empty text (Outlook 2007: `0x304E4D24`; Outlook 2010: `0x309F988E`). For "subject or body" (`0x00CF`) Outlook 2010 tests the subject first, then the body (`0x30254E68`). **[O2013]** Outlook 2013's cases for the word conditions are the same (`0xEDE68F`–`0xEDE6D5`), and so is the test (`0xEE9972`, with the same trace tags as Outlook 2010's at `0xEE99C0` and `0xEE99EE`). It calls `MSO.DLL` ordinal 3761 with mode `1` (`0xEE9A39`), which slides the word along the text as Outlook 2010's ordinal 9139 does (`MSO.DLL` 15.0: `0x10074362`). **[O2016]** Outlook 2016's word cases are in the same groups as Outlook 2013's, and its test (`0x141014750`) calls `Mso30Win32Client.dll` ordinal 43 with mode `1` (`0x141014889`). That export (`0x180032CCC`) measures both strings and fails when the word is longer than the text.

**[Rules §8.4](Rules.md#84-addressparameter) AddressParameter.**

This is a serialized MAPI `ADRLIST` **[O97]**. For each `ADRENTRY`, Outlook 97 writes `ulReserved1` and `cValues`, copies the property array into one block (MAPI `ScCopyProps`), relocates its pointers to offsets from 0 (`ScRelocProps`), and writes the block's size and bytes. The uninitialised bytes inside `SPropValue`s are copied as they were in memory.

**[O98]** Outlook 98 copies each entry's properties with `ScDupPropset` and relocates them with `ScRelocProps` (`0x6E778891`, `0x6E7788AA`; reading relocates at `0x6E778A1E`), loading both from MAPI by name. It has no conversion step, since every format it writes is ANSI.

**[O2000]** Outlook 2000 writes an entry with no values as BlockSize `0` and no block, and an empty address list as NumberOfEntries `0`. When showing the rule, it lists at most 10 names, and takes each name from a `PT_STRING8` PR_DISPLAY_NAME.

**[O2002]** Outlook 2002 copies each entry's properties with `ScDupPropset` and relocates them with `ScRelocProps`, giving the same layout as Outlook 97. When writing a format older than 1000000 it first converts the properties with `HrConvertSPropValues`, **[Inferred]** to ANSI, so that older versions can read them. **[O2003–2010]** Outlook 2003 (`0x305FAAD9`, through function pointers it loads by name), Outlook 2007 (`0x307E5DF4`, MAPI ordinals 174 and 172) and Outlook 2010 (`0x309E0DC5`, `OLMAPI32.DLL` ordinals 174 and 172, and `HrConvertSPropValues` below 1000000 at `0x309E0EB9`) do the same. **[O2013]** Outlook 2013's serializer (`0xEFB573`) writes the same fields; it makes the same MAPI calls (`OLMAPI32.DLL` ordinals 174 and 172, and `HrConvertSPropValues` below 1000000, check at `0xEFB650`). **[O2016]** So does Outlook 2016's (`0x141028340`): `HrConvertSPropValues` below 1000000 (check at `0x141028467`, call at `0x1410284AA`), then `OLMAPI32.DLL` ordinals 174 (`0x1410284D9`) and 172 (`0x141028506`).

**[Rules §8.5](Rules.md#85-flaggedforactionparameter) FlaggedForActionParameter.**

Used by `0x00D0` ("flagged for *action*") and `0x01FC` ("except if it is flagged for *action*"). **[O97]** This is the same class as FlagParameter ([Rules §8.21](Rules.md#821-flagparameter)), with IsCondition set.

**[O98–2007]** Every later version reads and writes this layout the same way. **[O2003]** Outlook 2003's parameter factory still sets IsCondition for the conditions (kind `0x11`, `0x306329E7`) and leaves it `0` for the action (kind `0x0C`). Outlook 98's and 2000's factories set it the same way: the case for kind `0x11` calls the setter with `1` and the case for kind `0x0C` doesn't (Outlook 98: factory `0x6E406788`, cases `0x6E4AD640` and `0x6E4AD621`, setter `0x6E77E63E` at `+0x118`; Outlook 2000: cases `0x3A875187` and `0x3A875168`, setter `0x3A8825DC` at `+0x10C`); Outlook 2002's factory (`0x34ACC25D`) does the same as Outlook 2003's: its case for kind `0x11` (`0x34ACC40C`) calls the IsCondition setter (`0x34AC8AE7`, `+0x18`) with `1`, and its case for kind `0x0C` (`0x34ACC3ED`) doesn't. **[O2007]** Outlook 2007's factory (`0x309AC257`) does the same as Outlook 2003's: its case for kind `0x11` (`0x308B2CAB`) calls the IsCondition setter (`0x30289CBB`, `+0x18`) with `1`, and its case for kind `0x0C` (`0x3070D089`) doesn't. **[O2010]** Outlook 2010 does the same: the factory's case for kind `0x11` sets IsCondition (`+0x18`) to `1` (`0x30255CBC`, setter `0x300A4611`), and the constructor leaves it `0` for kind `0x0C` (`0x30A29A7A`). **[O2013]** Outlook 2013 does the same: the case for kind `0x11` calls the setter with `1` (`0xEF9F54`). **[O2016]** So does Outlook 2016: both cases build the same class (`0x14102D6C0`), and only the case for kind `0x11` then calls the setter with `1` (`0x141025F92`, setter `0x140ED4960`).

**[Rules §8.6](Rules.md#86-importanceparameter) ImportanceParameter.**

**[O2003]** Outlook 2003 gives the action `0x0137` ("mark it as *importance*") its own parameter kind, `0x27`: the same class as the conditions' kind `0x06`, created with an in-memory flag set. The flag isn't written, so the layout is unchanged.

**[O2007]** Outlook 2007 also gives `0x0137` ("mark it as *importance*") kind `0x27` (its definition record), and its parameter factory still has that kind ([§8.3](#83-definitions-and-parameters)).

**[O2010]** Outlook 2010 renumbers it to `0x26`, still a class of the same size as kind `0x06`'s ([§9.2](#92-definitions-and-parameters)).

**[O2013]** Outlook 2013 keeps kind `0x26`, which shares kind `0x06`'s code with a flag (`0xEF9E69`). New: it offers the action only when the store doesn't support the interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}`, which **[Inferred]** only Exchange ActiveSync stores support ([§10.2](#102-definitions-and-parameters)). **[O2016]** Outlook 2016 is the same: kind `0x26` builds kind `0x06`'s class (vtable `0x1416CD350`), and the availability test is still there ([§11.2](#112-definitions-and-parameters)).

**[Rules §8.9](Rules.md#89-formparameter) FormParameter.**

* **NumberOfProperties.** Number of DocumentProperty records that follow. **[O97]** Written by MFC `CArray::Serialize` with `CArchive::WriteCount` (`u16`, or `0xFFFF` + `u32`), which is why it is narrower than NumberOfClasses.
* **Unknown1.** **[Unknown]** Always `1`. **[O97–2010]** Every constructor sets it to `1` (Outlook 98: the four from `0x6E789D93`; Outlook 2007: three; Outlook 2010: four, at `0x309EDD05`, `0x309EDD90`, `0x309EDE06` and `0x309EE113`). **[O97]** **[O98]** **[O2000]** **[O2003]** Nothing but serializing and copying uses it (Outlook 98's copy routine: `0x6E78A2EC`): the matching code never reads it, and the Document or Form Properties dialog never changes it. **[O2007]** Outlook 2007's matcher (`0x303AD79E` and its helpers) doesn't read `+0x34` either; its serializer (`0x304E1021`) and copy routine (`0x304E0B9D`) use it, and the other uses in its dialog code were not attributed. **[O2010]** In Outlook 2010 (object `+0x34`) only the constructors, the serializer (`0x309EE5A0`) and the copy routine (`0x309EE018`) use it. In Outlook 2002 only the constructors (for example `0x34AA9F10`), the copy routine (`0x34AA9F9D`) and the serializer (`0x34AAA467`) use it; the matcher (`0x34AB31E8`) doesn't read it. **[O2013]** Outlook 2013's four constructors still set it to `1` (`0xEE31BA`, `0xEE322E`, `0xEE32A1`, `0xEE354C`); apart from them, only the serializer (`0xEE3915`) and the copy routine (`0xEE3C53`) use it. The matcher and the Document Properties dialog don't read `+0x34`. **[O2016]** In Outlook 2016 the field is at `+0x40`, the fifth of the seven `u32` fields the item's serializer (`0x141006944`) writes in Outlook 2013's order. The constructors still set it to `1` (`0x141005DCE`, `0x1410064D5`, `0x14100658A`). Other uses weren't searched for.
* **MatchIfMissing.** **[O98–2016]** `1`: if the message lacks this property, test the next property instead; any other value: a missing property fails the condition. Only present when the stream's version is 970102 or later: every format except G0s, which is version 0 **[O2003]**. G0 streams count as 970102. Always `0` in the samples, none of which uses a document property. See [Rules §8.9.1](Rules.md#891-matchifmissing).

**[O2002]** When writing a format older than 1000000, Outlook 2002 changes a `PT_UNICODE` type in PropTag to `PT_STRING8`. When loading, it maps Field back to a property ID in the current store by name, so the stored ID only matters if the name isn't found.

* **[O2003–2010]** Outlook 2003 (`0x3060766B`), 2007 (`0x306556B5`) and 2010 (`0x309EE4DB`, which checks for `PT_UNICODE`, `0x1F`) make the same type change when writing below 1000000. When loading, they look Field up, ignoring case (`_wcsicmp`), in a table of the 26 Office document properties' menu texts (Outlook 2003: `0x306077C8`; Outlook 2007: `0x304E11B0`; Outlook 2010: `0x30220E80`, used at `0x309EE2B7`). Outlook 2010's table is identical to Outlook 2007's. On a match they use the property's internal name ([Rules §8.9.2](Rules.md#892-office-document-properties)), and otherwise Field itself. They then call `GetIDsFromNames` with `MAPI_CREATE` on the default store's Inbox for that name in `PS_PUBLIC_STRINGS`, and replace PropTag's ID with the result, keeping its type (Outlook 2003: `0x30607627`; Outlook 2007: `0x304E0F53`; Outlook 2010: `0x309EE46A`). With `MAPI_CREATE` the name always gets an ID, so the stored ID is always replaced when the lookup succeeds.
* **[O2013]** Outlook 2013's serializer has the same trace tags at the same places (`0xEE3886`–`0xEE38BD` for the type change, `0xEE37F1`–`0xEE3840` for the lookup); its name table (`0xEE3A28`, used at `0xEE35BE` and `0xEE3647`) is identical to Outlook 2010's.
* **[O2016]** Outlook 2016's item serializer (`0x141006944`) has the same trace tags. It makes the `PT_UNICODE` change below 1000000 (`0x141006CC4`, `0x141006CC9`) and writes MatchIfMissing (`+0x54`) from 970102 (`0x141006EBA`).

* **[O97]** Non-zero: a message without this property counts as a match; `0`: it does not. Every constructor sets it to `0`, and the dialog has no control for it, so Outlook 97 never creates a non-zero value. Its matcher does honour one.
* **[O98–2007]** Every matcher from Outlook 98 on tests the properties in order and needs all of them to match. MatchIfMissing changes that for the property and the one after it: if the message has the property, Outlook tests it and **skips the next property**; if the message doesn't have it, Outlook ignores it and tests the next property instead. So a pair means "test the property under its first name, or under its other name if the first is missing". A missing property without MatchIfMissing fails the condition. The matchers test for MatchIfMissing equal to `1`, not just non-zero, so any other value behaves like `0` (Outlook 98: `0x6E76FF44`; Outlook 2000: `0x3A877F18`; Outlook 2002: `0x34AB38D9`; Outlook 2003: matcher `0x30612940`, test at `0x30612C79`; Outlook 2007: `0x303AD79E`). The pair behaviour therefore dates from Outlook 98, although only Outlook 2003 and later create pairs.
* **[O2000]** Outlook 2000 never sets it either. Its Document Properties dialog keeps a non-zero value when it saves the list again, and adds a copy of that property with the tag of the property's other name (for example `Subject` and `Document Subject`) and MatchIfMissing `0`.
* **[O2003–2007]** Outlook 2003 and 2007 do set MatchIfMissing (Outlook 2007's constructor for Office document properties, [§8.8](#88-unchanged-from-outlook-2003)). When the user picks one of the Office document properties listed in [Rules §8.9.2](Rules.md#892-office-document-properties) from the dialog's menu, the new property gets MatchIfMissing `1` (`0x30607080`, called from `0x3060A64A`), and saving the list adds the copy under the other name with MatchIfMissing `0` (`0x30607FA4`). Fields of a form get `0`.
  * **[O2010]** Outlook 2010 does the same, and still reads and writes MatchIfMissing under the same version check ([Rules §3.4](Rules.md#34-version-dependent-fields)). The property object keeps MatchIfMissing at `+0x48`. Its dialog loads each of the 26 Office document properties under both names (`0x309F04BA`): the internal name, shown with its menu text (string resources 31200–31225), and the display name, with an empty label. It gets IDs for all 52 names with `GetIDsFromNames` and `MAPI_CREATE` (`0x309F0625`). Choosing a property from the menu (command IDs from 4000, `0x309F1725`) creates it with MatchIfMissing `1` (`0x309EDDAE`), which also records its place in the table (`+0x4C`). Fields of a form (command IDs from 5000, `0x309F1690`) and names typed in (`0x309F1A0A`) get `0` (`0x309EDD38`). When the list is saved (`0x309EF172`), each property with MatchIfMissing set is followed by a copy under its other name with MatchIfMissing `0` (`0x309EE73C`).
  * **[O2013]** Outlook 2013 has the same constructors ([Rules §8.9](Rules.md#89-formparameter)) and the same list-saving code (`0xEE3479`). Its dialog does the same: choosing a property from the menu (command IDs from 4000, `0xF08F27`) creates it with MatchIfMissing `1` and its place in the table (`0xEE31D6`), and fields of a form (command IDs from 5000, `0xF08E8B`) get `0` (`0xEE3162`). It gets IDs for all 52 names with `GetIDsFromNames` and `MAPI_CREATE` (`0xF098A8`), and a name typed in (`0xF09DC6`) gets MatchIfMissing `0` (`0xF09DDC`, constructor `0xEE3162`), as in Outlook 2010.
  * **[O2016]** Outlook 2016's dialog functions have the same trace tags as these (`0x14103DD48`, `0x14103DDD4`, `0x14103AEF4`, `0x14103ACC8`); their reachable code has the same trace tags in the same order and the same constants, apart from structure sizes and offsets.
  * **[O2019]** Outlook 2019's (`0x14159DB20`, `0x14159ACEC`) have the same trace tags and constants as Outlook 2016's.
  * **[O2021]** So do Outlook 2021's (`0x141574000`, `0x141571560`).
  * **[O2024]** So do Outlook 2024's (`0x141735870`, `0x1417330C0`).

The table is at `0x306095B0`. The first property of a pair has the internal name's tag, and Field holds the menu text (string IDs `0x79E0`–`0x79F9`, which differ slightly from the display names, for example `Creation Time` and `Last Author`).

**[O2007]** Outlook 2007's constructor for Office document properties still sets MatchIfMissing `1` ([§8.8](#88-unchanged-from-outlook-2003)); its table of the 26 properties used when loading (`0x304E11B0`) is identical to Outlook 2003's (`0x306077C8`). Its dialog menu works as Outlook 2010's ([Rules §8.9.1](Rules.md#891-matchifmissing)): choosing a property from the menu (command IDs from 4000, `0x30655591`) creates it with MatchIfMissing `1` and its place in the table (`0x306555F2`), and fields of a form (command IDs from 5000, `0x30655483`) get `0` (`0x304E0D65`). **[O2010]** Outlook 2010's table (`0x30220E80`) is identical to Outlook 2007's. Its dialog offers each property from the menu by its internal name, with the text from string resources 31200–31225, and also loads the display names ([Rules §8.9.1](Rules.md#891-matchifmissing)). **[O2013]** Outlook 2013's table (`0xEE3A28`) is identical to Outlook 2010's, and string resources 31200–31225 are unchanged. **[O2016]** Outlook 2016's string resources 31200–31225 are unchanged too.

**[O2003]** How Outlook 2003 compares each type (`0x30612940`):

**[O2007–2010]** Outlook 2007's matcher (`0x303AD79E`, [Rules §8.9.1](Rules.md#891-matchifmissing)) and Outlook 2010's (`0x309FB4AE`) compare the same way where checked: "contains" uses `wcsstr` (Outlook 2007: `0x3065A1F4`; Outlook 2010: `0x309FB61C`), and integers are compared with NumberValue1 for `PT_I2` and NumberValue2 for `PT_LONG` as signed numbers (Outlook 2007: `0x3065A1C8`, `0x3065A212`; Outlook 2010: `0x309FB7B8`, `0x309FB75F`). **[O2007]** Outlook 2007's matcher handles the same property types as Outlook 2010's: its switch (`0x303AD658`) has cases for `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_UNICODE`, `PT_SYSTIME` and `PT_MV_UNICODE`, and its string comparison uses `_wcsicmp` for "is exactly" and `wcsstr` for the others (`0x30284A9B`, `0x30284ABA`). The branches inside were not compared one by one. **[O2010]** Outlook 2010's other branches are as in Outlook 2003. Its matcher handles `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_UNICODE`, `PT_SYSTIME` and `PT_MV_UNICODE`, and reads MatchIfMissing from each property (`0x309FB51C`):

* StringMatch `0` is "contains" and `2` "does not contain" (`wcsstr`), and `1` is "is exactly" (`_wcsicmp`) (`0x309FB6C4`).
* A `PT_MV_UNICODE` value is joined with `;` (`0x309FB5A7`) and then compared in the same way.
* BoolMatch `0` matches a non-zero value and `1` zero (`0x309FB735`).
* DateMatch `0` matches dates before DateValue and `1` dates after it (`0x309FB680`).
* `PT_ERROR`, a property the message doesn't have, records that it is missing (`0x309FB753`) for MatchIfMissing ([Rules §8.9.1](Rules.md#891-matchifmissing)).

**[O2013]** Outlook 2013's matcher reads MatchIfMissing in the same place (`0xEE9B75`); its branches were not compared one by one. **[O2016]** Outlook 2016's matcher (`0x141012804`) has the same trace tags and constants (apart from its stack frame), and reads MatchIfMissing at `0x1410128AA`. **[O2019]** So does Outlook 2019's (`0x14156EB5C`, MatchIfMissing at `0x14156EB7B` and `0x14156EBFA`). Its only new constants come from a helper that Outlook 2016 calls and Outlook 2019 inlines (`0x14002956C`, which turns a `FILETIME` into minutes). **[O2021]** So does Outlook 2021's (`0x141582960`), which calls that helper again. **[O2024]** So does Outlook 2024's (`0x14173CE48`).

**[Rules §8.13](Rules.md#813-senderslistparameter) SendersListParameter.**

**[O98]** Outlook 98's junk filter is a hidden rule that Outlook builds in memory (`0x6E408934`) rather than saving: one "perform a custom action" element (`0x013F`) whose location is `4.0;<Office path>\outlas.dll;1;00000101001100` and whose name is `AntiSpam`. `OUTLAS.DLL` (an Exchange client extension exporting `ScanMessage` and `HrGetAntiSpamList`) turns its built-in keyword lists into MAPI restrictions (`0x6E241F22` onwards): `SUBJECT` tests `PR_NORMALIZED_SUBJECT`, `BODY` `PR_BODY`, `HEADER` `PR_TRANSPORT_MESSAGE_HEADERS` and `FROM` `PR_SENDER_EMAIL_ADDRESS`, grouped with `BEGIN_AND`/`BEGIN_OR` tokens, one list for junk and one for adult content. The file `filters.txt` on the CD describes the same lists in prose. The sender lists are the files `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt`, edited through `OUTLAS.DLL`'s dialogs.

**[O98–2002]** The client test doesn't read the parameter. For `0x00EA` (older form of junk senders) and `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") it checks that the message's property `0x1083` (`PT_LONG`, one of the properties Outlook fetches for every message it runs rules on) is `1`, and for `0x00EC` ("containing adult content or from *Adult Content Senders*") that it is `2` (Outlook 98: `0x6E76FD4E`; Outlook 2002: `0x34AB3521`, tag array `0x34BA2988`). `0x00E9` ("from senders on my *Exception List*") never matches. Outlook reads property `0x1083` from the message with `GetProps`, using the same static list as the other properties (Outlook 98: `0x6E4083F2`, list `0x6E84CE10`), so it is a property stored on the message. No code in `OUTLLIB.DLL` or `OUTLAS.DLL` writes it: its tag appears only in that list. What sets it was not found in these binaries.

**[O2003–2024]** All four never match ([§7.8](#78-evaluating-conditions-on-the-client); Outlook 2010: the shared case `0x30254FDC`, which only raises a debug assertion; Outlook 2013: the same case, `0xEDE865`, which `0x00ED` now shares; Outlook 2016: `0x140FFF877`; Outlook 2019: `0x14155BF0C`).

**[O2010–2024]** Outlook 2010–2024 no longer have a class for kinds `0x18`–`0x1B`: the factory raises a debug assertion and creates the plain String class (Outlook 2010: `0x30255F80`; Outlook 2013: `0xEFA24A`; Outlook 2016: `0x141026256`, then `0x141026330`; Outlook 2019: `0x14158727A`), which reads the same single string. Their UI texts and the list names (`Exception List`, `Junk Senders`, `Adult Content Senders`) are gone from the resources.

**[Rules §8.14](Rules.md#814-relevancerangeparameter) RelevanceRangeParameter.**

**[O2013]** Outlook 2013's definition of `0x00ED` ("with a relevance *in a specific range*") has parameter kind `0` instead of `0x14`. Its factory sends kind `0` to the default case, the plain String class (`0xEFA255`), so it reads and writes a `0x00ED` parameter as Reserved and one String, not this layout. Kind `0x14` still has its own class (`0xEFE8DA`), which nothing uses ([§10.2](#102-definitions-and-parameters)). **[O2016]** Outlook 2016 is the same: kind `0` takes the default case (`0x141026339`), and kind `0x14` still has its own class (serializer `0x14102D5E8`: Reserved and two `u32`s), which nothing uses.

**[Rules §8.15](Rules.md#815-accountparameter) AccountParameter.**

* **AccountName.** String: ANSI in the Outlook 2000 format **[O2000]**, UTF-16 in G2.

**[O2002–2007]** AccountName is a String like any other: UTF-16 from version 1000000, ANSI below ([§6.1](#61-format)). **[O2003]** The account test (`0x30612234`) reads the message's account from the named properties `0x8580` (account name) and `0x8581` (account stamp) in `PSETID_Common` (`{00062008-0000-0000-C000-000000000046}`), looks the account up through Outlook's account manager, and compares the account's property `0x00030003` with the number the AccountParameter gives (`0x30612384`). So accounts are matched by ID, not by name. Not traced in Outlook 2000, 2002 or 2007. **[O2010]** Outlook 2010's test (`0x309FAE3C`) also matches by ID: it gets the account's property `0x00030003` (`0x309FAF97`) and compares it with the AccountParameter's number (`0x309FAFA9`). **[O2013]** Outlook 2013's test (`0xEE9696`) is the same. **[O2016]** So is Outlook 2016's (`0x14100EB68`: property `0x00030003` at `0x14100ED8D`, compared at `0x14100EDA5`).

**[Rules §8.16](Rules.md#816-profilestampparameter) ProfileStampParameter.**

* **Stamp.** GUID identifying the machine that "this machine" refers to. Files exported from the same machine carry the same GUID. **[O2002]** When Outlook 2002 uploads such a rule to Exchange, it appends this GUID to the rule's `PR_RULE_PROVIDER` as 32 uppercase hex digits. A deferred action from that rule is then handled only on the machine whose ID matches (see [§6](#6-outlook-2002)). **[O2003]** The Outlook 2003 Exchange store provider uses this computer's ID to pick out its rules in Cached Exchange Mode ([§7.7](#77-the-rules-message-and-cached-exchange-mode)).

**[O2007]** Outlook 2007's test (`0x302C4746`) compares the GUID with this computer's ID (`0x30A79CA8`), as Outlook 2003 does, and it still exports `HrGetRulesMachineID`. When it builds a server rule, it makes the provider name as Outlook 2010 does: `RuleOrganizer`, then `2` if the version is 1000000 or later (`0x3099DC41`, `0x3065CEE8`), then the rule's GUID as 32 hex digits (`0x3099DC54` onwards).

* **[O2010]** Outlook 2010 no longer exports `HrGetRulesMachineID` (its only rules export is `HrImportRules`), but its test (`0x30254D10`) still compares the GUID with this computer's ID, which it works out once and keeps at `0x30D0C378` (`0x301491C4`). When it builds a server rule (`0x30A053FE`), the provider name is `RuleOrganizer`, then `2` if the version is 1000000 or later (`0x30A054E1`), then the rule's own GUID as 32 hex digits (`0x30A05495`, through the same conversion `0x3014925C` that makes this computer's ID string at `0x30D360EC`). The rules list marks a rule whose GUID isn't this computer's (`0x30A04229`, used at `0x30A0CA74` and `0x30A02164`).
* **[O2013]** Outlook 2013 exports no rules functions at all. Its condition case is the same (`0xEDE554`), and it builds the provider name the same way (`0xEF2D81`; `2` from 1000000 at `0xEF2E5E`; the GUID at `0xEF2E1E`).
* **[O2016]** Outlook 2016 exports no rules functions either. Its condition case is in the same group (`0x140FFFA62`), and it builds the provider name the same way (`0x14101AD90`: `2` from 1000000 at `0x14101AF37`–`0x14101AF4F`, then the GUID as 32 hex digits through `0x140181790`).

**[Rules §8.17](Rules.md#817-addressbookparameter) AddressBookParameter.**

* **Name.** String **[O2002]**: UTF-16 in G2, ANSI if written in an older format.

**[O2003–2007]** Read and written as in Outlook 2002 ([§7.1](#71-format), [§8.1](#81-format)). **[O2003]** The address book test (`0x30613410`) takes the sender's address (`PR_SENDER_EMAIL_ADDRESS`), opens the chosen container and looks for an entry with that `PR_EMAIL_ADDRESS` and `PR_ADDRTYPE`. Not traced in Outlook 2002 or 2007. **[O2010]** Outlook 2010's test (`0x309FCF13`) does the same with the Unicode properties: `PR_SENDER_EMAIL_ADDRESS_W` (`0x0C1F001F`), `PR_EMAIL_ADDRESS_W` and `PR_ADDRTYPE_W`. **[O2013]** Outlook 2013's test (`0xEEA320`) is the same, with the same three properties. **[O2016]** So is Outlook 2016's (`0x141011CE0`: `0x0C1F001F` at `0x141011D90`, `0x3003001F`, `0x3002001F`).

**[Rules §8.18](Rules.md#818-alertparameter) AlertParameter.**

* **Name.** String **[O2003]**: UTF-16 in every format that can hold `0x00F3` ("which is an *Alert E-mail*"), which needs version 1100000. The alert's name, a U+0001 character, and the text that identifies messages from the alert.

**[O2003]** Outlook 2003 splits Name at the last U+0001 (`MsoWzIndexRight`). It shows the part before it as the alert's name (`0x30633648`), and looks for the part after it in the message's transport headers (`0x306336A5`, [§7](#7-outlook-2003)). In the sample (`Conditions/AlertCondition`) the second part is a GUID: `Alert from "Home" about "Documents (All Changes)"` U+0001 `{1D7EAA7A-B10A-485D-A8E9-5B3D611597E1}`. **[O2007–2010]** Outlook 2007 and 2010 are the same. Outlook 2007 splits with `MsoWzIndexRight` (`0x304F5AB9`, `0x304F5B42`) and searches `PR_TRANSPORT_MESSAGE_HEADERS` with `MsoWzStrStr` (`0x304E4C28`). Outlook 2010's test (`0x309F9759`) gets the part after the last U+0001 with `wcsrchr` (parameter method `+0x10`, `0x30A2CDEF`) and searches `PR_TRANSPORT_MESSAGE_HEADERS_W` for it with `wcsstr` (`0x3042A5F8`), which is case-sensitive. **[O2013]** Outlook 2013's test (`0xEEA4F7`, called from the case at `0xEDE60A`) is the same. The parameter (kind `0x25`, vtable `0x62D4B8`, the String class's serializer) finds the last U+0001 with `wcsrchr` (method `+0x10`, `0xEFF990`), and the headers are searched with `wcsstr` (`0x9B2BC8`). **[O2016]** Outlook 2016 is the same: its test reads `PR_TRANSPORT_MESSAGE_HEADERS_W` (`0x14100EAF7`) and searches it with `wcsstr` (`0x14100EB3A`), and the parameter finds the last U+0001 with `wcsrchr` (`0x141029DA8`).

**[Rules §8.19](Rules.md#819-folderparameter) FolderParameter.**

* **SecondaryStore.** Added in version 970718 **[O98–2024]** (Outlook 2010: `0x309ECB43`, which sets it to `0` when loading an older stream; Outlook 2013: `0xEFD2B8`, check at `0xEFD324`; Outlook 2016: `0x14102A53C`, check at `0x14102A632`; Outlook 2019: `0x14158AC20`, check at `0x14158ACAB`), so it is absent in Outlook 97's formats (G0 and version stamp 970102) and in G0s (version 0) **[O2003]**. **[Unknown]** Always `1` observed.

**[Rules §8.20](Rules.md#820-pathparameter--messageparameter) PathParameter / MessageParameter.**

`CLaunchFileParameter`, `CMessageParameter` and `CTemplateParameter`. Used by `0x012F` (template path), `0x0130` (alert message text), `0x0136` (sound file) and `0x0149` (application path). Outlook 2003's hidden action `0x014D` ("have server reply using *a specific message*") uses the same layout **[O2003]**.

**[O2007]** Outlook 2007 still defines `0x014D` ("have server reply using *a specific message*") and runs it like "reply using a template" ([§8.5](#85-running-client-rules)); its definition record gives it parameter kind `0x24`, as in Outlook 2003. **[O2010–2024]** Outlook 2010–2024 no longer define `0x014D`, and their kind `0x24` is the coloured-flag class ([Rules §8.29](Rules.md#829-flagcolorparameter)).

**[Rules §8.21](Rules.md#821-flagparameter) FlagParameter.**

**[O98–2007]** Every later version reads and writes this layout the same way. **[O2007–2024]** Outlook 2007–2024 offer `0x0131` ("flag message for *action in a number of days*") only for rules on sent messages ([Rules §7.4](Rules.md#74-actions)). **[O2010–2024]** The serializer for kinds `0x0C` and `0x11` (Outlook 2010: `0x30A299CC`; Outlook 2013: `0xEFEBFE`; Outlook 2016: `0x14102D97C`; Outlook 2019: `0x14158D7B0`) writes Days, Action and IsCondition in that order.

**[Rules §8.23](Rules.md#823-customactionparameter) CustomActionParameter.**

**[O2013]** Outlook 2013 still reads and writes this layout (kind `0x16`, serializer `0xEFC5B8`), but no longer runs the action ([Rules §7.4](Rules.md#74-actions)). **[O2016]** So does Outlook 2016 (serializer `0x1410295E4`), and it doesn't run the action either (default case `0x1410007D5`).

**[Rules §8.24](Rules.md#824-relevanceparameter) RelevanceParameter.**

**[O2013]** Outlook 2013 has no class for this layout. Kind `0x1C` and the kind `0` that its definition of `0x0145` ("add *number* to relevance") now has both create the plain String class (`0xEFA255`), so a `0x0145` parameter is read and written as Reserved and one String ([Rules §8.14](Rules.md#814-relevancerangeparameter)). **[O2016]** Outlook 2016 is the same (default case `0x141026339`).

**[Rules §8.25](Rules.md#825-serverreplyparameter) ServerReplyParameter.**

* **Name.** String: ANSI in the Outlook 2000 format **[O2000]**, UTF-16 in G2.

**[O2002–2007]** Name is a String like any other: UTF-16 from version 1000000, ANSI below ([§6.1](#61-format)). The server reply action is in the server-rule tables ([§6.3](#63-exchange-server-rules), [§7.3](#73-exchange-server-rules)); its client handler is the reply-with-template handler in Outlook 2000 (`0x3A874036`), 2002 (`0x34AA0B0B`), 2003 ([§7.4](#74-running-client-rules)) and 2007. Outlook 2007's action switch (`0x302F1676`, table `0x302F167D`) sends `0x012F`, `0x0146` and `0x014D` to one case (`0x30282195`). That case calls message method `+0xBC` (`0x304E5D9A`), which uses the same trace tags as Outlook 2010's reply-with-template handler `0x309FE4BC` (`0x6F747767`, `0x6F747768`, `0x6F74776B`). On failure the case logs `0x6F6B7262`, as Outlook 2010's case does. **[O2010–2024]** Outlook 2010–2024 run `0x0146` ("have server reply using *a specific message*") with the reply-with-template handler again (Outlook 2010: `0x309E2E0D`; Outlook 2013: `0xEDF25B`; Outlook 2016: `0x14100048A`; Outlook 2019: `0x14155CA27`; shared with `0x012F`) and still send it to the server ([§9.3](#93-exchange-server-rules), [§10.3](#103-exchange-server-rules), [§11.3](#113-exchange-server-rules)).

**[Rules §8.26](Rules.md#826-scriptparameter) ScriptParameter.**

* **Name.** String **[O2002]**: UTF-16 in G2, ANSI if written in an older format. **[O2003]** The full name of the VBA procedure to run, such as `Project1.CustomMailMessageRule`. This is the string Outlook passes to VBA and shows in the rule.
* **Function.** String, like Name. **[O2003]** A second string from the same macro-list entry. Outlook stores and copies it but doesn't use it to run the script. Observed equal to Name.

**[O2002]** Read and written as described above. The script action (`0x34AA0CDE`) opens the message as an Outlook item (`0x34AA07A0`), gets the text through parameter method `+0x18` (`0x34AB13C0`), which returns Name (`+0x14`, the first String the serializer `0x34AB1381` writes), runs it through VBA (`0x348A4C76`), and on failure reports error `0x1E025C` quoting it, as Outlook 2003 does. **[O2003]** Read and written as in Outlook 2002 ([§7.1](#71-format)). The name is not split between the two strings. The parameter object (kind `0x23`, vtable `0x30125330`) holds Name at `+0x14` and Function at `+0x8`, and serializes them in that order (`0x3060FB69`).
* **Running it.** The script action (`0x305FCE68`) gets the text through the element (`0x3061EB3E`, parameter method `+0x10` = `0x3060023A`), which returns Name only, and calls VBA with it (`0x303F11A7`). If that fails, the error (`0x1E025C`) quotes Name.
* **Choosing it.** The "select script" dialog (`0x3060FEB0`) lists the procedures from a list Outlook reads from its VBA project (`0x303F14E6`). Each entry has two strings of up to 255 characters, and choosing one (`0x3060FD1B`) copies the first into Name and the second into Function. The current choice is found by comparing Name. With no procedures, both strings are cleared (`0x3060FB55`).

**[O2007]** Read and written as in Outlook 2002 ([§8.1](#81-format)). The script action (`0x303A9FA0`) opens the message as an Outlook item (message method `+0xB4`), gets the text through the element (`0x30650F3F`, parameter method `+0x10`) and runs it; on failure it reports error `0x1E025C`, as Outlook 2003 does.

**[O2010]** Kind `0x23`, vtable `0x302214D0`. Name is at `+0x14` and Function at `+0x8`, serialized in that order (`0x309F8704`). The script action (`0x309E2FC7`, through `0x309FC331`) gets the text through the element (`0x30A0A819`) and parameter method `+0x10` (`0x309FF958`), which returns Name, and reports error `0x1E025C` on failure. So Outlook 2003 to 2010 all run Name.

**[O2013]** Outlook 2013 is the same: kind `0x23` (vtable `0x62D618`), serialized in the same order (`0xEFDF2B`), and the script case (`0xEDF3E4`) reports error `0x1E025C` (`0xEDF42C`). **[O2016]** So is Outlook 2016: serializer `0x14102C16C`, script case `0x1410006E0`, error `0x1E025C` at `0x14100072A`.

**[Rules §8.27](Rules.md#827-flagforfollowupparameter) FlagForFollowUpParameter.**

**[O2007–2010]** What the action does (Outlook 2007: `0x304E5750`; Outlook 2010: `0x309FC6B4`):

  * Values `1`–`6` look up a start and due date rule in a table (Outlook 2007: `0x30B64330`; Outlook 2010: `0x30DDFE88`, read at `0x309CA328`; indexed by FollowUp), so `5` and `6` are also valid, though the samples use only `1`–`4`. **[Inferred]** `5` and `6` are this month and next month, from their table entries.

**[O2010]** Kind `0x27`. The action's case (`0x309E2ECB`) calls `0x309FC6B4`, described above. It has the same branches: complete (`0x309FC83B`), no date (`0x309FC930`) and the dated values.

**[O2013]** Kind `0x27` (serializer `0xEFF2E8`). The action's case (`0xEDF30B`) calls `0xEEBB92`, which has the same branches as Outlook 2010's: complete (`0xEEBD15`), no date (`0xEEBE06`) and the dated values. **[O2016]** Kind `0x27` again (serializer `0x14102E410`). The action's case (`0x1410005C3`) calls `0x141012220`, which has all 13 of `0xEEBB92`'s trace tags in the same order and the same branches: "complete" (`10`, `0x141012494`), "no date" (`7`, `0x141012621`) and the dated values. It sets the same property slots in the same order: Outlook 2016 still calls setters for most of them, but writes slots `0x38`, `0x40`, `0x42`, `0x43` and `0x45` straight into the property array (slot × `0x18`, for example `0x141012363` and `0x141012600`), where Outlook 2013 calls a setter. The values are the same: on "complete" slot `0x25` = `1`, `0x3F` = `2` and `0x41` = `1`; otherwise `0x25` = `2` and `0x33` = `6`.

**[Rules §8.28](Rules.md#828-retentionpolicyparameter) RetentionPolicyParameter.**

**[O2010]** Kind `0x2B` (class vtable `0x30A0147C`, object size `0x28`), new in Outlook 2010. Its serializer (`0x30A01374`) writes Reserved, the 16-byte GUID and then Name as a String (so String8 below version 1000000, though `0x0153` itself needs `0x140000`). In memory the object also holds a retention period (`+0x24`), which isn't written: Outlook fills it in from the policy. The action sets the message's `PR_POLICY_TAG` (`0x30190102`) to PolicyId and `PR_RETENTION_PERIOD` (`0x301A0003`) to that period (`0x309FA596`). Its server form is two `OP_TAG` actions for the same two properties (`0x30A1F746`). The UI text is "apply retention policy: %s", with the placeholder "retention policy".

**[O2013]** The same: kind `0x2B` (vtable `0xEFB378`), serializer `0xEFE288`, action case `0xEDF4CC`, server form `0xEF9174`, and the same UI text. **[O2016]** The same again: kind `0x2B` (vtable `0x1416CD108`), serializer `0x14102C5E4`, action case `0x1410007C7`, server form `0x141023936`, and the same UI text.

**[Rules §8.29](Rules.md#829-flagcolorparameter) FlagColorParameter.**

* **Color.** **[O2003]** The flag colour, chosen from a list of six colours, `1`–`6`: a `PR_FLAG_ICON` value (`1` = purple … `6` = red), which the action writes to the message ([§7.4](#74-running-client-rules)). Outlook 2003 shows the colour's name, or nothing for `0`; a colour of `0` removes the colour. **[O2007]** Outlook 2007's follow-up action writes `6` for its red flag, which confirms the numbering ([Rules §8.27](Rules.md#827-flagforfollowupparameter)). **[O2010–2024]** Kind `0x24` in Outlook 2010–2024 (class size `0xC` in the 32-bit builds; Outlook 2013's serializer: `0xEFC33D`; Outlook 2016's: `0x141029350`; Outlook 2019's: `0x141589DE0`).

### 2.10 Versions and compatibility

Supports [Rules §9](Rules.md#9-versions-and-compatibility).

**Version words** ([Rules §9.1](Rules.md#91-version-words)).

* **[O2002]** When loading, Outlook 2002 raises the index until its table entry is at least the low 24 bits. It raises both parts when it upgrades the rules, and uses the stamp at that index as the default format for "Export Rules".
* **[O2003]** Outlook 2003 does the same. A stamp it doesn't know, such as Outlook 2010's `0x140000`, gets index 7, whose table entry is `0`, so its default export then writes a G0s stream ([Rules §3.1](Rules.md#31-generations)). A new profile starts with `0x0010C8E0` (index 0) until the index is next set.
* **[O2007]** Outlook 2007's table has `0x140000` at index 6, so it knows Outlook 2010's stamp ([Rules §3.3](Rules.md#33-version-stamps)). Otherwise it handles the word as Outlook 2003 does: the loader (`0x3078B761`) recomputes the index when the table entry is below the low 24 bits, the index is the position of an exact match or the table's length, 7, for an unknown stamp (`0x309BB31C`), and the entry at index 7 is `0`. Its getter for the stamp at the index is `0x304DDCF4`, and "Upgrade Now" raises WriterVersion and every rule (`0x304EC800`).
* **[O2007–2024]** When the rules are below 1000000 and there are rules, Outlook asks before going on (message `0x390030`) and on Yes raises them to its own stamp: Outlook 2007 to 1200000 (`0x304EC7D3`), Outlook 2010 to `0x140000` (`0x30A19FA4`), and Outlook 2013 and 2016 also to `0x140000` (Outlook 2013: `0xF24A81`; Outlook 2016: `0x14106205E`, in `0x141061FE0`, which also fails with `MAPI_E_USER_CANCEL` on Cancel and raises the version without asking when there are no rules). In Outlook 2010, Cancel fails with `MAPI_E_USER_CANCEL`, and with no rules the version is raised without asking (`0x30A19FD6`); Outlook 2007 handles them the same way (`0x304EC764`): Cancel fails with `MAPI_E_USER_CANCEL` (`0x304EC758`), and with no rules it raises the version without asking (`0x30287D06`). One difference: when Outlook 2007 counts the rules, it doesn't count a first rule whose name starts with `#NET` (`0x304DC1F9`, comparing through `MSO.DLL` ordinal 639 at `0x3099DF4B`), so a profile holding only the Net Folders rule is raised without asking. Outlook 2010 counts every rule. Outlook 2007 calls the prompt in four places. Three match Outlook 2010's by their trace tags: next to the Create Rule code (`0x304DBA89`; Outlook 2010: `0x309DF763`), the folder pass of Run Rules Now (`0x304DD27C`; Outlook 2010: `0x309E4707`), and the Rules and Alerts code that loads a store's rules (`0x304E8655`; Outlook 2010: `0x30A073F3`). The fourth (`0x3066846B`, reached from `0x3079CF7E` through `0x3028A116` and `0x304F53F2`) has no counterpart in Outlook 2010, whose code has none of its trace tags; what it is for was not traced. Outlook 2010 calls it (`0x30A19FA4`) after loading the rules in three places: the folder pass of Run Rules Now (`0x309E452B`, used as a callback at `0x309E48A7`), the Rules and Alerts code that loads a store's rules (`0x30A07380`, called at `0x30A09EFD`), and code next to the Create Rule dialog (`0x309DF763`; the dialog, 3002, is created at `0x309DFA12`).
* **[O2010]** Outlook 2010 handles the word the same way. Its loader recomputes the index when the table entry is below the low 24 bits (`0x302E6770`), the index is the position of an exact match or the table's length, now 8, for an unknown stamp (`0x3015D6D2`), and the entry at index 8 is `0`. The getter for the stamp at the index is `0x30A03F05`. The upgrade routine (`0x30A04993`) raises WriterVersion and every rule to the stamp it is given; "Upgrade Now" passes `0x140000`, and the button is enabled only while WriterVersion is below `0x140000` (`0x30A00761`). The Options dialog's advice now reads "unless you also use Outlook 2002 or earlier".
* **[O2013]** Outlook 2013 does the same. Its loader recomputes the index at `0xEF11F2`, an unknown stamp still gets index 8 (`0x570F50`), "Upgrade Now" still passes `0x140000` (`0xF0EDC1`) and is enabled only below it (`0xF0ED7B`), and the Options dialog (2322) is unchanged. So Outlook 2013 never raises rules to `0x150000`.
* **[O2016]** Outlook 2016 does the same. Its loader recomputes the index at `0x141018162`, an unknown stamp still gets index 8 (`0x14019F0C4`), and the routine that **[Inferred]** is "Upgrade Now" passes `0x140000` (`0x141043571`). It never raises rules to `0x150000` either. Outlook 2010–2016 start a new profile's WriterVersion at index 0 (Outlook 2016: `0x14019F095`), as Outlook 2003 does, and the loader raises it to 6 the next time it reads the rules ([§11.1](#111-format)). **[O2019]** Outlook 2019 does the same: the loader recomputes the index at `0x141573F02`–`0x141573F24`, the upgrade routine has `0x140000` built in (`0x141576E84`), and new profiles start at index 0 (`0x140343AC1`) ([§12.1](#121-format)). **[O2021]** So does Outlook 2021 (upgrade routine `0x141591568`, new profiles `0x1402D156C`). **[O2024]** So does Outlook 2024 (upgrade routine `0x14174823C`, new-profile constructor `0x140487C40`).

**Outlook 2000's save version** ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).

**[O2000]** Outlook 2000 keeps a "save version" with its rules and writes that stamp, not its own:

**[O2002–2016]** Outlook 2002 and later replace the save version with WriterVersion ([Rules §9.1](Rules.md#91-version-words)) and each rule's own VersionStamp ([Rules §5.1](Rules.md#51-ruleheader)). They keep the per-element version check: a rule is left out of an export to a version that can't hold its elements ([Rules §9.4](Rules.md#94-exporting-to-older-formats)), and an export at exactly 970812 writes at most one parameter per element ([Rules §5.3](Rules.md#53-element); Outlook 2010: `0x3015EE4E`; Outlook 2013: `0xEF3781`; Outlook 2016: `0x14101CECE`).

### 2.11 How Outlook uses rules

Supports [Running rules](Running.md), [Exchange server rules](ServerRules.md), [Outlook's copy of the rules](Storage.md), [The Rules Wizard](RulesWizard.md) and [Importing from Outlook Express](Import.md). The evidence for these is in the sections for each version, where it was traced: Outlook 97 [§3.3](#33-server-rules)–[§3.4](#34-the-rule-evaluator), Outlook 98 [§4.1](#41-server-forms-of-elements)–[§4.4](#44-running-client-rules), Outlook 2000 [§5](#5-outlook-2000), Outlook 2002 [§6.3](#63-exchange-server-rules)–[§6.6](#66-outlook-express-rule-import), Outlook 2003 [§7.3](#73-exchange-server-rules)–[§7.9](#79-out-of-office-rules), Outlook 2007 [§8.4](#84-exchange-server-rules)–[§8.7](#87-rules-and-alerts-dialogs), Outlook 2010 [§9.3](#93-exchange-server-rules)–[§9.6](#96-rules-and-alerts-dialogs) and Outlook 2013 [§10.3](#103-exchange-server-rules)–[§10.6](#106-rules-and-alerts-dialogs).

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

### 3.1 Element definitions

Outlook 97 builds one definition object per element. Its fields are:

* `+0x08`: a group letter: `C` for conditions, `A` actions, `X` exceptions, `E` for `0x0190` ("apply this rule *after the message arrives*"), `I` for `0x0064` ("for each *message*").
* `+0x0C`: the parameter kind.
* `+0x18`: two packed 16-bit values ("Pair").
* `+0x1C`: the client-only flag. It matches the client-only column of [Rules §7.8](Rules.md#78-element-names-and-server-support) for every Outlook 97 element.
* `+0x20`, `+0x24`: two more flags. Outlook 97 sets them in its constructors and copy constructor, but no code reads them: every read of those offsets in `RULESWIZ.DLL` belongs to another class **[O97]**. No reader was found in Outlook 98 or 2000 either. They have no effect on the file format. In Outlook 2000's tables, `+0x24` is `0` for `0x00E3`–`0x00ED`, `0x013E`–`0x0143`, the exceptions `0x020F`–`0x0213` and the exception `0x020A` ("except if it has an attachment"), and `1` for every other element, including the ones Outlook 2000 added.
* `+0x28`: the string ID of the UI text, for example "with %s in the subject". Two more strings come from it: text + `0x3E8` is the placeholder shown underlined until a value is chosen ("specific words"), and text + `0x7D0` is the prompt in the edit dialog ("Specify a word or phrase to search for in the subject:").

The definition class is `CRuleComponent` (runtime class `0x10084F00`, size `0x30`). For `0x0064` ("for each *message*") the placeholder is "message" and the prompt is "Select a message type:".

Pair is a pair of masks that decide where the wizard offers an element **[O97]**:

* The first value is the **item types** the element applies to, matched against the rule's `0x0064` ("for each *message*") ItemTypes ([Rules §8.2](Rules.md#82-itemtypeparameter)).
* The second value is the **events** it can be used with, matched against the rule's `0x0190` ("apply this rule *after the message arrives*") flags ([Rules §8.1](Rules.md#81-eventparameter)): `0x1` = arrives, `0x4` = sent.

The rule's own mask is built from those two elements. An element is offered, and a rule is consistent, only if both of its values overlap the rule's. For example, "notify me when it is read" and "Cc the message to" have events `4`, so they're only offered for rules on sent messages. Bit `0x2` of either value is never set in the rule's mask by Outlook 97. In the item-type value it would be an item type Outlook 97 never defines. In the event value, the rule's events are copied as `0x1` → `0x1` and `0x4` → `0x4`, and the third event ("after the server receives", `0x8`) is never mapped. **[Inferred]** Bit `0x2` was meant for that third event.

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

| Kind | Used by | Layout after Reserved |
|---|---|---|
| `0x01`, `0x02`, `0x10` | address elements | ADRLIST, MatchAny, IsCc ([Rules §8.4](Rules.md#84-addressparameter)) |
| `0x04` | folders | [Rules §8.19](Rules.md#819-folderparameter) |
| `0x05`, `0x08`, `0x09`, `0x0A`, `0x0D` | path, category, words, message, sound | one CString |
| `0x06` / `0x07` | importance / sensitivity | `u32` |
| `0x0C`, `0x11` | flag action / flagged-for condition | Days, Action, IsCondition ([Rules §8.21](Rules.md#821-flagparameter)) |
| `0x0E` | `0x0064` ("for each *message*") | ItemTypes, default `1` |
| `0x0F` | `0x0190` ("apply this rule *after the message arrives*") | event Flags |
| `0x12`, `0x14`, `0x15`, `0x16`, `0x17` | defer, size, time, custom action, form type | [Rules §8](Rules.md#8-parameters) |
| `0x13` | form properties | CString, `CArray` of 112-byte document-property objects, then the message-class list |

### 3.3 Server rules

A rule can run on the Exchange server only if all three of these hold **[O97]**:

* it has at least one action;
* none of its elements is client-only (`+0x1C`); and
* it doesn't run "after I send the message" (event flag `0x4`).

Otherwise Outlook warns that the rule "is a client-only rule, and will process only when Outlook is running".

### 3.4 The rule evaluator

The client-side evaluator (`0x100122CF`) switches on the element ID and runs one test against the message. Message-class tests: "is a meeting" means `IPM.Appointment` or `IPM.Schedule.Meeting.Request`; "is a task" means `IPM.Task` or `IPM.TaskRequest`. "Sent directly to me" reads `PR_MESSAGE_TO_ME`, and "my name in the Cc box" reads `PR_MESSAGE_CC_ME`.

The evaluator also handles IDs that aren't in the definition table, so the wizard can't create them:

| ID | Exception | Test |
|---|---|---|
| `0x00D4` | `0x0200` ("except where my name is in the To box and it is a meeting") | my name is in the To box **and** it is a meeting |
| `0x00D5` | `0x0201` ("except where my name is not in the To box and it is a meeting") | my name is **not** in the To box **and** it is a meeting |
| `0x00DA` | `0x0206` ("except if sent to *people or public group* as Cc") | sent to the element's addresses as Cc recipients: the recipient test with `PR_RECIPIENT_TYPE` = 2 (`MAPI_CC`) |
| `0x00DB` | `0x0207` ("except if sent to *people or public group*") | sent to the element's addresses: the same recipient test as "sent to" (`0x00CC`), with type 1 (`MAPI_TO`) |

None of these IDs is in Outlook 97's definition table, so Outlook 97 can't load a file that contains them. Readers SHOULD still accept them.

### 3.5 Saving and exporting

| Operation | Code | Layout written |
|---|---|---|
| Save to the profile | `0x1003E031` | VersionStamp `970102`; the eight header fields of [Rules §4](Rules.md#4-rulesheader) from the application's settings; `WriteCount` + each rule; then the footer (template directory length and bytes, timestamp, Unknown). |
| Export Rules | `0x10039E30` | `WriteCount` + each rule (G0). |
| Load from the profile | `0x1000C713` | Rejects versions below 960706 or above 970102. |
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

* **Conditions** (switch `0x6E777180`) **and exceptions** (`0x6E77727D`). The elements with no server form are the same as in Outlook 2002 ([§6.3](#63-exchange-server-rules)): `0x00D1`, `0x00D7` ("assigned to *category* category"), `0x00DA` ("sent to *people or public group* as Cc"), `0x00DB` ("sent to *people or public group*"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and everything from `0x00E9` ("from senders on my *Exception List*") on, and their exceptions. `0x00D6` and `0x00D8` share the handler of "from" (`0x00CB`), and `0x00D9` that of "words in the body" (`0x00CE`), as they still do in Outlook 2003 ([§7.3](#73-exchange-server-rules)). The address conditions (`0x00CB`, `0x00CC`, `0x00D6`, `0x00D8`, `0x00DB`) and the forward actions set a flag of their own.
* **Client-only parts.** Conditions `0x00D7` ("assigned to *category* category"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and `0x00E9`–`0x00EC` (exceptions `0x0203`, `0x020B`, `0x0211`), and actions `0x012F` ("reply using *a specific template*"), `0x0130` ("display *a specific message* in the New Item Alert window"), `0x0132` ("clear the Message flag"), `0x0133` ("assign it to the *category* category"), `0x0136` ("play *a sound*"), `0x013A` ("notify me when it is read"), `0x013B` ("notify me when it is delivered"), `0x013F` ("perform *a custom action*"), `0x0141` (Net Folders) and `0x0143` ("do not search message for commercial or adult content"), mark the rule as needing the client. Such a rule gets one more action, the deferred action that hands it back to Outlook, as in Outlook 2002. A rule with no server action is marked the same way.
* **Actions** (from `0x6E7771CB`): move to folder (`0x012C`, and the undefined `0x0134`) becomes a move; "delete it" (`0x012D`) a move to Deleted Items that also stops processing; forward (`0x012E`, and the undefined `0x0135`) a forward; copy (`0x0139`) a copy; and "stop processing more rules" (`0x0142`) sets `ST_EXIT_LEVEL`. No other action gets a server action. While building, Outlook asks each element whether it can run on the server (element method `+0x18`, from the definition's client-only flag). It skips a client-only element and marks the rule as needing the client (`0x6E776EF5`). After the loop, a rule that needs the client gets its whole action list replaced by a single deferred action (`0x6E776F16`): its server actions are dropped and Outlook runs the rule itself when the deferred action arrives. Outlook 2002 instead keeps the server actions alongside the deferred action ([§6.3](#63-exchange-server-rules)). A rule with no condition gets a restriction that matches every message: `PR_MESSAGE_CLASS` exists.

### 4.2 Exchange server rules

* **Options dialog** (2322). Outlook 97's "Update server" section (Manually, Automatically, Update Now), Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules" ([Rules §4](Rules.md#4-rulesheader)).
* **Inbox Assistant conversion** (dialog 2323). "Rules Wizard has detected active Inbox Assistant rules located on the Microsoft Exchange Server. Would you like to convert these to Rules Wizard rules?" with Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead". Converted rules are deleted from the server, and rules that can't be converted are reported one by one: too complex, type not supported, form conditions, reply templates, or a limitation of the import (strings 59530–59534).
  * The reason codes (`0x6E7782B5`) are `2` too complex, `3` type not supported, `4` form conditions, `5` reply template (set when a server reply's template can't be imported, `0x6E78242A`) and anything else a limitation of the import. The condition converter (`0x6E781DD0`, recursive over the restriction) produces the others: code `2` for a recipient subrestriction on a property other than `PR_SENDER_NAME` or `PR_DISPLAY_NAME` (`0x6E781DC9`), code `3` for a restriction with more than one negated (`RES_NOT`) part (`0x6E781E45`), and code `4` for a test of `PR_MESSAGE_CLASS`, which is how forms are expressed (`0x6E781D2D`). `RES_COMPAREPROPS`, `RES_SIZE` and `RES_EXIST` are skipped.
  * Actions are converted by MAPI action type (`0x6E78210A`, switch `0x6E7821C8`): `OP_MOVE` and `OP_COPY` to move or copy, `OP_REPLY` to a reply, `OP_DEFER_ACTION` to an alert or sound, `OP_FORWARD` to forward, `OP_TAG` to a tag action, `OP_DELETE` to "delete it" (`0x012D`). `OP_OOF_REPLY`, `OP_BOUNCE` and any unknown type become `0x013D`, an action no definition table has, so Outlook 98 can't run them ([§4.4](#44-running-client-rules)). `OP_DELEGATE` adds no element.
* **Server space.** When the server has no room, Outlook deactivates the rules that failed to upload (string 59536).

### 4.3 Client and server rules conflict

When Outlook 98 reads the server's rules (`0x6E77A1A7`) it notes whether any local rule could go to the server, and finds the newest timestamp in the server rules' provider data (`0x6E777A7A`).

* If neither side has rules, nothing happens. If both do and the stored footer Timestamp ([Rules §6](Rules.md#6-rulesfooter)) equals the server's newest, nothing happens either.
* Otherwise it shows dialog 234: "Rules created in this profile conflict with rules on the Microsoft Exchange Server. Only one set of rules can be saved. Which rules do you want to save?" with Client (ID 1), Server (ID 3) and Cancel (ID 2). Outlook 2002 has the same buttons with new wording.
* **Client** keeps the local rules to be uploaded. **Server** takes the server's timestamp and deletes the local rules that would go to the server (`0x6E77A309`). If the chosen side has no rules, Outlook first asks "There are no rules in your current selection. Do you wish to proceed?" and shows the dialog again on No.

The message "Your client rules have been modified more recently than your Exchange Server rules" (string 59286) is still in the resources and still unused, as in Outlook 97.

### 4.4 Running client rules

* **Conditions** (`0x6E408E86`). Each condition calls a method of the message being processed, as in Outlook 2002 and 2003 ([§7.8](#78-evaluating-conditions-on-the-client)); the switch for `0x00C9`–`0x00EC` is at `0x6E408EF3`. `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` have no test, `0x00E9` ("from senders on my *Exception List*") never matches, and `0x00EA`–`0x00EC` use the junk-mail test ([Rules §8.13](Rules.md#813-senderslistparameter)). Document properties are matched with MatchIfMissing pairs ([Rules §8.9.1](Rules.md#891-matchifmissing)).
* **Actions** (`0x6E408F3B`, switch `0x6E408FE2` for `0x012C`–`0x0142`). Each action is a method of the message being processed; copy (`0x0139`) uses the same method as move, "play a sound" (`0x0136`) has its own handler, and "stop processing more rules" (`0x0142`) is handled by the loop. `0x0134`, `0x0135`, `0x013D` and `0x0140` (hidden, no text) have no handler, as in Outlook 2003 ([§7.4](#74-running-client-rules)). After each action Outlook stores its result in RunError and sets Enabled ([Rules §5.1](Rules.md#51-ruleheader)).
* **Reading foreign server rules back.** The restriction reader (around `0x6E781000`) recognises the same properties as Outlook 2003's ([§7.3](#73-exchange-server-rules)), except `PR_NEWSGROUP_NAME`.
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
* **Server forms** (condition switch `0x3A525315`). The conditions with no server form are the same as in Outlook 98 and 2002: `0x00D1`, `0x00D7` ("assigned to *category* category"), `0x00DA` ("sent to *people or public group* as Cc"), `0x00DB` ("sent to *people or public group*"), `0x00DD`, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and everything from `0x00E9` ("from senders on my *Exception List*") on ([§4.1](#41-server-forms-of-elements)). `0x00D6` and `0x00D8` share the handler of "from" (`0x00CB`); `0x00D9` now has its own. The actions with a server form are those of Outlook 2002's table ([§6.3](#63-exchange-server-rules)): move (`0x012C`, and `0x0134`), copy, delete, forward (`0x012E`, and `0x0135`), redirect (`0x0144`), forward as attachment (`0x0147`), have server reply (`0x0146`) and stop processing (`0x0142`).
* **Client conditions** (`0x3A873784`). The same design and tests as Outlook 98's and 2002's ([§4.4](#44-running-client-rules)), plus relevance (`0x00ED`).
* **Client and server rules conflict** (`0x3A884321`). The same check as Outlook 98's ([§4.3](#43-client-and-server-rules-conflict)): the newest server timestamp (`0x3A87EF19`) against the footer Timestamp, then dialog 234 (`0x3A88F2D7`).
## 6. Outlook 2002

The CD image (`OFFICE10.mdf`, an English Outlook 2002 from April 2001) stores raw 2448-byte sectors with 2048 data bytes at offset 16. `OFFICE1.CAB` holds `OUTLLIB.DLL` (version of 7 March 2001), which contains the code, and `OUTLLIBR.DLL`, which holds the resources. Addresses below are in `OUTLLIB.DLL`.

### 6.1 Format

* **Header** (load `0x34AB9841`, save `0x34AB9CC9`). Same field order as before, plus WriterVersion and the ExtraData block ([Rules §4](Rules.md#4-rulesheader)). Unknown1, ServerRulesOutOfDate and ServerUpdateMode are read and discarded and written as `0`. Unknown2, Unknown3, ClearCategoriesRuleCreated, the two Inbox Assistant settings, ExtraData and the footer's Unknown are only loaded, saved and copied (`0x34AB9F95`). New profiles get Unknown2, Unknown3 and ClearCategoriesRuleCreated = `0`, both Inbox Assistant settings = `1` and stamp 1000000 (constructor `0x3463EA33`).
* **Version words** (table at `0x347B6890`: 970102, 970812, 980413, 1000000, 1100000, 1200000, 1300000). Both WriterVersion and each rule's VersionStamp hold a stamp in bits 0–23 and a table index in bits 24–31. `0x34AB9648` reads the stamp at a word's index, `0x34AB960D` and `0x34AB871F` set the index from a stamp, and `0x34ABA443` upgrades the rules and copies the result into every rule. "Export Rules" (`0x34ABE0D0`) offers three file types: "Rules Wizard rules (\*.rwz)" writes the stamp at WriterVersion's index, "Outlook 2000 Compatible Rules Wizard rules" writes 980413, and "Outlook 98 Compatible Rules Wizard rules" writes 970812.
* **Rule** (`0x34AB8768`). VersionStamp, Name, Enabled, RunError, ServerRule, Flags (from 970812), ServerRuleId and DataSize (from 1000000), then the elements. The rule's contents use the older of the stream's version and the rule's own ([Rules §5.1](Rules.md#51-ruleheader)). Rules newer than 1000000 are kept as unparsed bytes. Load and save of Outlook's own copy pass mode 0; in that mode the rule's VersionStamp and ServerRuleId are read and written whatever the version. Import (mode 2) clears ServerRuleId, and export (mode 4) leaves out rules that the target version can't hold.
* **Element list** (`0x34ABA4B6`) and **element** (`0x34ABF690`). Unchanged from Outlook 2000, including writing at most one parameter at version 970812 and reading `0x00EA` (older form of junk senders) as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"). An unknown identifier fails the load.
* **Strings** (`0x34AC3468`). UTF-16 from 1000000, ANSI below. Every String in this document uses it, including the address book and script names.

### 6.2 Definitions and parameters

* **Definition tables** (44-byte records): item type `0x34665280`, conditions `0x346652B0` (31), actions `0x34665808` (32, with `0x0130` and `0x0133` listed twice), exceptions `0x34665D88` (25), event `0x346661D8`. The records gain a field at `+0x20`, set only for `0x0144` (redirect) and `0x0146` (server reply). **[Unknown]** its meaning: the definition class has a getter for it (vtable slot 2), but no caller was found. The two older flags (record `+0x18` and `+0x24`) still have no reader. New elements: `0x00EF` ("on this computer only"), `0x00F0` ("sender is in *specified* Address Book"), `0x014B` ("run *a script*"), `0x014C` ("mark it as read") and `0x0215` ("except if sender is in *specified* Address Book").
* **Parameter factory** (jump table `0x34ACC6C8`, kinds 1–`0x23`). New kinds: `0x21` "on this computer only" (Reserved, GUID), `0x22` address book (Reserved, entry ID, String) and `0x23` script (Reserved, String, String). Every other kind keeps its layout.
* **Built-in rules** (junk-mail table entries at `0x346F005C` and `0x346F0088`). Unchanged from Outlook 2000: Flags `0x08` (Junk Senders, `0x00EB`), `0x10` (Adult Content Senders, `0x00EC`), `0x20` (Exception List, `0x00E9` and `0x0143`) and `0x40` (Download Options). No code sets Flags bits `0x1` or `0x2`.

### 6.3 Exchange server rules

* **Server rules** (upload `0x34AC6B1C`, provider data built at `0x34ABAFD0`, server rules read at `0x34ABAF64`). The provider data's layout is unchanged, but offset 0 now holds the embedded rule's own version stamp and offset 4 the rule's ServerRuleId ([§4](#4-outlook-98)). `PR_RULE_ID` is sent when known. While reading the server's rules, Outlook sets its ServerRuleId counter to the highest ID it finds.
* **Footer Timestamp** (date helper `0x34ACD3D2`, check `0x3464018C`, server rules read at `0x346402E9`). See [Rules §6](Rules.md#6-rulesfooter). The conflict dialog is resource `0xEA` ("Rules Wizard", buttons Client / Server).

Server rules are built at `0x34AC6B1C`. Each condition becomes a MAPI restriction and each server action a MAPI action.

* **Restriction.** Exceptions use the restriction of their matching condition (the condition's identifier + 300, or the pairs in [Rules §7.5](Rules.md#75-exceptions)), wrapped in `RES_NOT`. The rule's restriction is `RES_AND` of every condition and negated exception; a rule with just one becomes that restriction alone.
* **Client part.** An element whose definition is client-only is left out of the server rule. The rule then starts with an `OP_DEFER_ACTION` action whose data is the one byte `"1"`, and the whole rule is embedded in its provider data ([§4](#4-outlook-98)). When the rule fires, Exchange delivers a deferred action message (class `IPC.Microsoft Exchange 4.0.Deferred Action`). Outlook matches it to the rule by `PR_RULE_PROVIDER` and runs the client-only parts from the embedded copy. Failures arrive as `IPC.Microsoft Exchange 4.0.Deferred Error` messages and are listed in "Rules in Error".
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

* **Client rules.** Before running client rules on a message, Outlook 2002 fetches the message body only if a rule needs it: word conditions on the body (`0x00CE`, `0x00CF` and their exceptions) or the junk-mail conditions (`0x00E9`–`0x00EC`). The matching code (`0x34AA0050`) dispatches each condition to a method of the message being processed, exactly as Outlook 2003 does ([§7.8](#78-evaluating-conditions-on-the-client)); Outlook 2003's methods are the same ones one vtable slot further on. A test returns `0` for a match. The differences: Outlook 2002 tests `0x00EA`–`0x00EC` with a junk-mail method (vtable `+0xD8`), which Outlook 2003 replaced with "never matches". In both, `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9`, `0x00DD` and `0x00E9` ("from senders on my *Exception List*") go to the default branch, which counts as no match.
* **Remote mail.** The "Filter Messages" dialog (1910), "Download only header for items larger than…", doesn't create a Rules Wizard rule; only "Download Options" (1129) does, with Flags `0x40`.

### 6.5 Rules Wizard UI

Resources in `OUTLLIBR.DLL`.

* Main dialog 2300: "Apply changes to this folder", the ordered rule list with Move Up / Move Down, the rule description with underlined values to edit, and New, Copy, Modify, Rename, Delete, Run Now and Options. Copy (dialog 2999, "Copy rule to...") copies a rule to another folder's rules.
* Wizard pages 2301 (template or blank rule), 2303 (conditions), 2304 (actions), 2305 (exceptions) and 2306 (name, "Run this rule on messages already in the current folder", "Turn on this rule", "Create this rule on all accounts").
* One dialog per parameter, each matching the parameter's fields in [Rules §8](Rules.md#8-parameters): "Search Text" 2331 (a list of words, one parameter per entry), "Flagged Message" 2307, "Flag Message" 2316 (flag and "by" days), "Importance" 2312, "Sensitivity" 2314, "Message Size" 2315 (at least / at most, KB), "Date Received" 2318 (after / before), "Document or Form Properties" 2311 (field, condition, value), "Notification Message" 2313, "Deferred Delivery" 2310 (minutes), "Select Custom Action" 2309 (action and "Action value"), "Relevance" 2332, "Account" 2333, and "Edit Exception List" 23001 for the junk-mail lists.
* "Rules in Error" 2326: a list of the client rules that failed while running ([Rules §5.1](Rules.md#51-ruleheader)). "Run Rules Now" 2330 runs chosen rules on a folder, optionally with subfolders.
* Options dialog 2322 (`0x34AB6DDC`): "Import and export" with Export Rules and Import Rules buttons, and "Rules upgrade" with Upgrade Now ([Rules §3.3](Rules.md#33-version-stamps)).
* Download Options dialog 1129 builds the Flags `0x40` rule. Dialog 2215, "Offline rules turned on", offers "Turn off big item rule" and "Move big items back to Inbox".
* Each element's text comes from its definition record: text, placeholder (text + `0x3E8`) and prompt (text + `0x7D0`), as in Outlook 97. Outlook 2002's English wording matches [Rules §7](Rules.md#7-elements), with "people or distribution list" for *people or public group*.
* The resources still contain Outlook 97's "Rules Wizard rule set (\*.rst)" file type and its "Your client rules have been modified more recently than your Exchange Server rules" message, but no code that loads them was found.
### 6.6 Outlook Express rule import

How Outlook 2002 imports Outlook Express rules, and how each code maps to an element, is in [Import](Import.md). In Outlook 2002, `OUTLLIB.DLL`'s `HrImportRules` export builds the table of callbacks it passes to `IMPMAIL.DLL`'s `ImportRules` at `0x34AA2E96`. For Outlook Express 5, Outlook 2003's `IMPMAIL.DLL` creates Outlook Express's rules manager (CLSID `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`) at `0x356BD08E`.

## 7. Outlook 2003

The DVD image (`en_microsoft_office_2003_dvd.iso`, Office 2003 Professional, August 2003) is a plain ISO 9660 image. `L2561403.CAB` holds `OUTLLIB.DLL` (9 August 2003), which contains the code, and `OUTLLIBR.DLL` (English resources). Both were extracted with `cabextract` and disassembled with `objdump`. Addresses below are in `OUTLLIB.DLL` (image base `0x30040000`).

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

* **Definition tables** (48-byte records, built by `0x300C1A98` and `0x300C2DED`): item type `0x300C1B08` (1), conditions `0x300C1B38` (33), actions `0x300C2168` (34), exceptions `0x300C27C8` (26), event `0x300C2CA8` (1). Each record is ID, group, kind, order, string ID, item-type and event masks, the `+0x20` flag, client-only, Outlook 2002's field, the `+0x24` flag, UI text ID, and a new rule-set mask. The `+0x24` flag is no longer copied into the definition objects. The `+0x20` flag is `0` only for `0x00F3` ("which is an *Alert E-mail*"), and Outlook reads it only when building that element's description. Outlook 2002's field is still set only for `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"), and its getter (vtable slot 3 of the definition class, `0x30126BB0`) still has no caller that was found. The rule-set mask is `3` for most elements, `2` for some (for example the client-only ones, the body word conditions `0x00CE` and `0x00CF`, and Cc `0x013C`), and `1` for `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"). Every rule Outlook 2003 makes or loads has mask `2` (stored at rule `+0x7C`; set at `0x305F86EC`, `0x3062A8F8`, and passed as `2` by every caller of the rule serializer). The only code that refers to `0x014D` or `0x014E` is their definition records.
* **New elements:** conditions `0x00F1` ("which is a meeting invitation or update") and `0x00F3` ("which is an Alert E-mail"), exception `0x0216`, and actions `0x014D` (a hidden "have server reply using"), `0x014E` ("notify me using a .NET notification", hidden), `0x014F` ("display a Desktop Alert") and `0x0150` ("flag message with a colored flag"). None of them is in Outlook 2002's definition tables, whose last IDs are `0x00F0` ("sender is in *specified* Address Book"), `0x014C` ("mark it as read") and `0x0215` ("except if sender is in *specified* Address Book"), so Outlook 2002 can't load them. Because they all need version 1100000 (or, for `0x014D` and `0x014E`, are never written), Outlook 2002 meets them only inside rules stamped 1100000, which it keeps unparsed ([Rules §5.1](Rules.md#51-ruleheader)).
* **Parameter factory** (`0x30632768`, jump table `0x30632C7A`, kinds 1–`0x27`). New kinds: `0x24` (`0x014D`: the default class, Reserved and a String), `0x25` (`0x0150`: Reserved and a `u32`, [Rules §8.29](Rules.md#829-flagcolorparameter)), `0x26` (`0x00F3`: Reserved and a String, [Rules §8.18](Rules.md#818-alertparameter)) and `0x27` (`0x0137`: the importance class, [Rules §8.6](Rules.md#86-importanceparameter)). Every other kind keeps its layout.
* **Rule-set mask** ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). The Rules Wizard lists only elements whose mask overlaps its own (`0x306053CE`). Outlook's own rules always use `2`; no code makes a rule set with bit `0x1`, and nothing creates `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification"). For rule sets without bit `0x1`, `0x3061AB45` marks the computer-specific elements (sound, application, script, account, address book), which are tied to "on this computer only" (`0x00EF`, `0x3061EC0B`).
* **Document properties on load** (`0x30607459`). Field is mapped to a named property in the current store and PropTag's ID replaced ([Rules §8.9](Rules.md#89-formparameter)).
* **Document Properties dialog.** Its menu lists the 26 Office document properties ([Rules §8.9](Rules.md#89-formparameter), table `0x306095B0`) as commands 4000 and up, and form fields as commands 5000 and up. A document property is created with MatchIfMissing `1`, and its copy under the property's other name with `0`.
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

**Run modes in other versions.** **[O97–2002]** Not traced.

* **[O2003]** As described below.
* **[O2007–2010]** Outlook 2007 and 2010 have the same event test (Outlook 2007: `0x303E73E6`, mode at message `+0x16C`; Outlook 2010: `0x30162959`, mode at message `+0x168`) and the same mode test in the move/copy path (Outlook 2007: `0x302F223E`; Outlook 2010: `0x309FD69B`). Outlook 2010's run (`0x30161E24`) copies the context's mode into the message before the rules loop, and its deferred-action path passes mode `0` or `4` ([§9.4](#94-running-client-rules)); Outlook 2007's run (`0x303E6DC9`) is called at `0x303421E9`, in a split-off block whose trace tags match the cold part of Outlook 2010's run entry (`0x303D1766`), and its deferred-action path (`0x304DCD0F`) is called at `0x302C66C5` with mode `0` or `4`, from bit `0x2` of the message object's flags at `+0x48` (`0x302C66B6`). That block belongs to the run entry `0x30342202`, which has four callers, each of which first builds a context with its mode (`0x3065469F`, mode as the second argument): `0` or `4` for deferred action messages (`0x302C67A3`, context at `0x302C6794`; its trace tags match Outlook 2010's `0x309E888F`), `4` for the folder run (`0x303B265C`, `push 4` at `0x303B2644`; its trace tags match Outlook 2010's `0x30A1C24F`), `2` (`0x30654673`, `push 2` at `0x30654664`), which **[Inferred]** is the sent-message trigger, and a fourth (`0x30568D0A`) whose mode comes from a register that wasn't resolved, **[Inferred]** the `0` of new mail. So Outlook 2007 has the same four triggers as Outlook 2010.
* **[O2010]** Outlook 2010's run is reached through `0x3016063F`. Four triggers call it after building a context with their mode (`0x301605AC`): mode `0` (`0x30159E4E`), mode `2` for a sent message (`0x303D1DEB`), mode `0` or `4` for deferred action messages (`0x309E888F`; `4` when bit `0x2` of the message object's flags at `+0x30` is set, `0x309E887C`), and mode `4` for messages already in a folder (`0x30A1C24F`, 500 rows at a time). That folder run starts at `0x30A1C985`. It goes through the folder and its subfolders (`0x30A1C7AC`, which calls itself for each subfolder). It has four callers, among them code next to the Run Rules Now dialog (`0x30A0264D`; dialog 2330 at `0x30A02005`) and code next to the Rules Wizard's last page (`0x309EC646`; dialog 2306 at `0x309EBEE7`). **[Inferred]** These are Run Rules Now and "Run this rule now on messages already in the current folder".
* **[O2013]** Outlook 2013's run (`0xEDDEFD`) is reached through `0xEDF6C1`, after the context is built (`0xEDF5AD`; an earlier note named `0x561DF7`, another constructor whose first instructions match Outlook 2010's builder). Its deferred-action path is `0xEDE1A9`, and its folder run `0xF25BFD` (500 rows at a time, `0xF25F91`). Its event test is `0xEEA58A`, with the mode at message `+0x164` ([Rules §8.1](Rules.md#81-eventparameter)). Its four triggers pass the same modes as Outlook 2010's: `0` (`0x8699C5`), `2` for a sent message (`0x7FE3EB`), `0` or `4` for deferred action messages (`0xEE1073`, `4` when bit `0x2` of the flags at `+0x30` is set, `0xEE1055`), and `4` for the folder run (`0xF2632E`).
* **[O2016]** Outlook 2016's run (`0x141000BE0`) is reached through `0x141000FD8`. Its deferred-action path retests the client-only elements in `0x141000980` ([§11.4](#114-running-client-rules)), its folder run has the same trace tags as Outlook 2013's (`0x141063580`, `0x141063AC0`), and its event test is `0x14100E0C4`, with the mode at message `+0x190`. Its four triggers build the run's context through `0x140FFEE8C`, the counterpart of `0xEDF5AD`, and pass the same modes as Outlook 2013's: `0` for new mail (`0x140649C54`), `2` for a sent message (`0x1405374C3`), `0` or `4` for deferred action messages (`0x1410037B7`–`0x1410037BF`: bit `0x2` of the flags at `+0x4C`, doubled), and `4` for the folder run (`0x141063FBE`).

**How a run works.** **[O2003]** Every trigger first builds a run context (`0x305FC972`) and then calls the run (`0x305FD62E`), which goes through the rules in list order (`0x305FD3EA`). The context's mode (`+0x18`) depends on the trigger: Cached Exchange Mode passes `4` (`0x30625584`), one caller passes `2` (`0x30300BDE`), and the others `0` (`0x30300B17`, `0x306016D1`). The run copies the mode into the rule-evaluation object (`+0x13C`, at `0x305FD424` and in the deferred path `0x305FD2D1`). The mode says which kind of message is being processed. The event test (`0x30610131`) matches a rule whose `0x0190` ("apply this rule *after the message arrives*") flags have "arrives" (`0x1`) only in modes `0` and `4`, and "sent" (`0x4`) only in modes `2` and `4`. So `0` is a received message, `2` a sent one, and `4` (Cached Exchange Mode) runs both kinds of rule. In mode `2` the run first saves the message (`SaveChanges(KEEP_OPEN_READWRITE)`, `0x305FD677`). The move/copy helper (`0x30613960`) checks the message's store (`PR_MDB_PROVIDER`, `0x30237D10`) and may read named property `0x8578` (`0x30611642`), but only in modes `0` and `4`.

**[O2003]** For each rule:

1. The run stops if it was aborted or a rule stopped processing.
2. Rules Outlook can't run are skipped: rules newer than 1100000, which are kept unparsed, and rules with internal state bit `0x20` or `0x40` set (rule method `+0x8`, `0x30617F09`; these bits are in memory, not in the file's Flags).
3. A rule that can run entirely on the server is normally left to it. Rule method `+0x18` (`0x3061849F`) says whether it can: the rule has an action, doesn't run on sent mail (event bit `0x4`), and every element can run on the server, as in Outlook 97 ([§3.3](#33-server-rules)). Such a rule is skipped when a global state bit (`0x2`, read by `0x3009596E`) is set; **[Inferred]** that bit means Outlook is connected to the server. **[O2010–2016]** In Outlook 2010–2016 the bit comes from the MAPI offline state: the helper gets an object through `HrCreateOfflineObj`, calls its method `+0x14` (`IMAPIOffline::GetCurrentState`; `+0x28` in the 64-bit Outlook 2016) and keeps the low two bits (Outlook 2010: `0x300793D1`; Outlook 2013: `0x448C31`, thunk `0x436A16`; Outlook 2016: `0x1400596D0`, `& 3` at `0x140059723`, tested by `0x1400596AC`). Bit `0x2` there is `MAPIOFFLINE_STATE_ONLINE`, so in these versions it does mean that Outlook is online. When the bit is clear, the rule runs on the client only if it moves or copies the message (`0x0139` or `0x012C`, checked at `0x306186BC`).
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
| `0x0144` redirect | own code (`0x305FD02E`) | |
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
| `0x0134`, `0x0135`, `0x013D`, `0x0140` (hidden, no text), `0x014E` ("notify me using a .NET notification") | none (`0x305FD01B`) | No handler. Outlook asks the element (element method `+0x18`) and, if it answers false, reports an error for the rule (message `0x32004F`). |

**[O98–2000]** Outlook 98 and 2000 don't have the move-or-copy check for server-capable rules (step 3) in this form. **[O2002–2007]** Outlook 2002 (`0x34AB9540`), 2003 (`0x306186BC`) and 2007 (`0x304E77C2`) have it. **[O2010]** Outlook 2010 has it too (`0x30A03E7A`, called from the run at `0x303D1583`). **[O2013]** So does Outlook 2013 (`0xEEF96F`). The run first asks whether the rule can run on the server (`0x30A041CF`) and reads the global state bit (`0x3008C948`; Outlook 2013: `0x477A05`), which is the online bit of the MAPI offline state (step 3). **[O2016]** So does Outlook 2016 (`0x141016800`, testing `0x012C` and `0x0139`). Its run makes the same three calls in the same order: whether the rule can run on the server (`0x14101A730`, called at `0x141000CFA`), the online bit (`0x14012D1A0`, which asks `0x1400596AC` for bit `0x2`, called at `0x141000D03`), and the move-or-copy check (called at `0x141000D15`).

The action switch for client rules is at `0x305FCA9E`. Each action calls a method of the object that runs the rule. Compared with Outlook 2002:

* `0x014F` (display a Desktop Alert) and `0x0150` (flag with a colour) have their own handlers. The actions are methods of the message being processed (vtable `0x301253E8`), which collects property changes in a fixed property list (`0x30712D0C`) and saves them together.
  * **Flag with a colour** (`0x306131C4`): sets `PR_FLAG_ICON` to the colour and `PR_FLAG_STATUS` to `2` (flagged). If the message has no flag text (named property, list index `0x24`), it sets the default flag text from Office's resources. Colour `0` instead marks the colour for removal, as "clear the Message flag" does. This confirms that [Rules §8.29](Rules.md#829-flagcolorparameter)'s Color is a `PR_FLAG_ICON` value.
  * **Display a Desktop Alert** (`0x3061198E`): shows Outlook's New Mail Desktop Alert for the message (`0x3026F08D`). When Outlook shows it for new mail, it first checks the "Display a New Mail Desktop Alert" option; the rule shows it whatever that option says.
* `0x014D` runs the same handler as "reply using a template" (`0x012F`) and "have server reply" (`0x0146`).
* `0x014E` has no handler: like `0x0134`, `0x0135`, `0x013D` and `0x0140` (hidden, no text), it goes to the default case, which reports an error for the rule.
* **Run errors** (`0x305FD1F2`). After each action Outlook sets the rule's RunError to whether the action failed (setter `0x30335DAB`). When one fails, it also turns the rule off and adds it to the "Rules in Error" list (`0x306237DC`) ([Rules §5.1](Rules.md#51-ruleheader)).

### 7.5 Import

`HrImportRules` (`0x305FF920`) maps the Outlook Express element codes exactly as Outlook 2002 does ([§6.6](#66-outlook-express-rule-import)): conditions 0–9 at `0x305FF29E`, actions 1, 2, 3, 7, 9, 10 and 100 at `0x305FF483`. `IMPMAIL.DLL` (23 July 2003) still reads `Software\Microsoft\Outlook Express\5.0`. The completion message now points to "Tools | Rules and Alerts".

### 7.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2002's:

* The Rules Wizard becomes **Rules and Alerts** on the Tools menu. Dialog 2300 is now "E-mail Rules", and a new page 2302, "Manage Alerts", lists Office alerts (2334 "New Alert", with an alert source or web site address; 2335 "Alert Properties", with Alert Source, Alert Description, Modify Alert and View Item). These alerts are what create condition `0x00F3` ("which is an *Alert E-mail*").
* New dialog 2336, "Select Flag Color" ("Flag message using this color"), for `0x0150` ([Rules §8.29](Rules.md#829-flagcolorparameter)).
* Renamed: 2313 "Notification Message" → "Alert Message", for `0x0130` ("display *a specific message* in the New Item Alert window"); 2321 "New Messages of Interest" → "New Item Alerts".
* Removed: 1910 "Filter Messages" and 2323.
* The wizard's template strings come in two groups, "Stay Organized" and "Stay Up to Date", plus blank rules "Check messages when they arrive" and "Check messages after sending". New among them are "Flag messages from someone with a colored flag" and "Send an alert to my mobile device when I get messages from someone"; the others include moving messages from someone, with specific words in the subject or sent to a distribution list, deleting a conversation, showing mail in the New Item Alert window, playing a sound, and assigning categories.
* The old junk-mail lists remain as `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt` strings, next to the new Junk E-mail Filter's options.
* The Options dialog keeps Outlook 2002's "Rules upgrade" section and "Upgrade Now" button.

### 7.7 The rules message and Cached Exchange Mode

**Finding the rules message** (`0x300C3E70`). Outlook opens the folder's associated contents table, keeps the rows whose `PR_MESSAGE_CLASS` is `IPM.RuleOrganizer`, sorts them by `PR_LAST_MODIFICATION_TIME`, newest first, and uses the first. So if a store holds several rules messages, the most recently modified wins. It reads the rules from that message's `PR_RW_RULES_STREAM` in its own-copy mode, which reads and writes every rule's VersionStamp and ServerRuleId whatever the version ([Rules §5.1](Rules.md#51-ruleheader)).

**Creating it** (`0x302AF31F`). If there is no rules message and Outlook needs one, it creates an associated message with subject `Outlook Rules Organizer` and writes the stream to `PR_RW_RULES_STREAM`.

**Migrating older rules** (`0x300C4294`). When a store has no rules message, and a per-store "already migrated" setting is still clear, Outlook 2003 looks for older rules to import:

1. It reads the profile name (`PR_PROFILE_NAME`) from the profile section and opens `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`, the file Outlook 2000 and earlier keep ([Rules §1.2](Rules.md#12-where-rules-are-stored)).
2. If it can't get the profile name, it opens `PR_RW_RULES_STREAM` on the profile section itself instead.

It loads what it found in import mode, which clears every ServerRuleId, and raises the stream's stamp to at least 1100000 (`0x302AF4A3`). It then sets the "migrated" setting and marks the rules to be saved into the store's rules message.

**[O2007]** Outlook 2007 still migrates. Its routine that loads a store's rules (`0x309EBC50`) looks for the rules message (`0x309BB031`). When that fails with `MAPI_E_NOT_FOUND` and field `+0x18` of the rules object is `0`, it calls the migration (`0x309BB332`). The migration opens the profile section (`IMAPISession::OpenProfileSection`, `0x309BB3C2`) and builds the file name from `PR_PROFILE_NAME` (`0x3D12001E`) and `.RWZ` (`0x309BB463`, string at `0x309BB55C`). It then opens the file with `OpenStreamOnFile` (`0x309BB40C`). **[O2010–2016]** Outlook 2010–2016 no longer migrate. Their routines that load a store's rules (Outlook 2010: `0x3015BC2B`; Outlook 2013: `0x570F68`; Outlook 2016: `0x14019F0D8`) have the same shape as Outlook 2007's. They clear the same fields, get the same two entry IDs, and look for the rules message (Outlook 2010: `0x3015BDA7`; Outlook 2013: `0x5710C0`; Outlook 2016: `0x14019F348`). All three use the trace tag `0x6F756F61` when that search fails (Outlook 2016: `0x14019F314`). But on `MAPI_E_NOT_FOUND`, when field `+0x1C` is `0` (the field one place after Outlook 2007's `+0x18`), they skip the header load and go straight on to the step that follows it (Outlook 2010: `0x3015BCEF` → `0x3015BD20`, calling `0x3015C4D8`; Outlook 2013: `0x57102C` → `0x571047`, calling `0x57154C`; Outlook 2016: `0x14019F21C` → `0x14019F24B`, calling `0x14019F7D0`). Nothing else is called on that path. **[Inferred]** So the store starts with no rules. None of them has the migration's trace tag `0x6F757577`. Outlook 2013 and 2016 have no `.RWZ` string at all. Outlook 2010 has `.RWZ` only in a list of file extensions, with `.FAV`, `.xml` and `.sharing.xml.obi` (`0x305D4314`–`0x305D4338`). That list is used by `0x305D3E5C`, which takes two names and copies files with `CopyFileA` (`0x305D423E`). **[Inferred]** It copies the files named after one profile to a second profile name. It doesn't load rules.

**Cached Exchange Mode.** `HrTriggerCachedExchangeRules` (exported, `0x30623A77`) is new in Outlook 2003. It takes a structure whose first field must be `1`. It queues a job on Outlook's main thread and waits for it (`0x306239C0`). The job opens the default store's Inbox (`GetReceiveFolder`) and runs the client rules on newly arrived items (`0x306021E4`). The caller is the Exchange store provider, `EMSMDB32.DLL` (Office 2003, version 11.0.5604). It finds the loaded `outllib.dll`, looks up `HrTriggerCachedExchangeRules` and calls it (`0x35C020ED`). It also loads `HrGetRulesMachineID` to get this computer's 33-character ID, and uses it to restrict the server's rules table to three providers (`0x35C04E98`): Outlook's own rules (`RuleOrganizer`), the Out of Office Assistant's (`MSFT:TDX OOF Rules`) and the Inbox Assistant's (`MSFT:TDX Rules`). For each provider it matches the plain name as a prefix, or the name (`RuleOrganizer2` for Outlook's rules) followed by the computer ID exactly. The rules themselves are stored and read exactly as in online mode.

* **[O2007]** Outlook 2007 no longer exports it, but still exports `HrGetRulesMachineID`.
* **[O2010]** Outlook 2010 exports neither. Outlook 2007 already works as Outlook 2010 does below: it has `HrCleanupDAM` (`0x304DF1B7`, named by the same debug messages), which reads property `0x0E2E0003` (`0x304DF104`) and sets bit `0x2` of the deferred action message's flags (`0x304DF161`), and that bit gives mode `4` when the deferred actions run (`0x302C66B6`). No separate Cached Exchange Mode trigger was found ([§7.4](#74-running-client-rules)).
* **[O2010]** Outlook 2010 has no separate trigger that runs rules with mode `4` for Cached Exchange Mode. Its mode-`4` runs are the folder run used by Run Rules Now ([§7.4](#74-running-client-rules)) and deferred action messages whose flag bit `0x2` is set. That bit is set by `HrCleanupDAM` (`0x309E912B`, named by its own debug messages). It opens the message that a deferred action message refers to (`PR_DAM_ORIGINAL_ENTRYID`). If the message can't be found, it deletes the deferred action message. Otherwise it reads the message's property `0x0E2E0003`. When bit `0x1` of that property is clear, it sets bit `0x2` (`0x309E923B`), runs the deferred actions (`0x309E8AB2`) and clears the bit again. When bit `0x1` is set, it skips the message, which its debug message calls a "stale hidden message".
* **[O2013]** Outlook 2013 exports neither function either, and has the same `HrCleanupDAM` (`0xEDF97C`) and folder run ([§10.4](#104-running-client-rules)).
* **[O2016]** So does Outlook 2016 (`HrCleanupDAM`: `0x141001D74`; [§11.4](#114-running-client-rules)).

**Saving.** Each store has its own rules object, and Outlook saves every rules object marked as changed (`0x30623B37`, which calls `0x30619C51` for each).

### 7.8 Evaluating conditions on the client

`0x305FC9F6` tests a rule's conditions and exceptions in order and stops at the first that fails, so they are combined with AND. `0x305FC012` tests one element by calling a method of the message being processed (vtable `0x301253E8`). Exceptions are tested as their condition with the result inverted.

The test for each element is in [Running §3](Running.md#3-condition-tests). `0x00C9` (sent only to me) has its own test, `0x306123D5`, and `0x00EF` (on this computer only) compares the parameter's GUID with this computer's ID at `0x30701BD0`.

Every other condition has its own method; the switch is at `0x305FC057` (IDs `0x0064`–`0x00EF`), with the later IDs and the exceptions tested by comparisons after it.

### 7.9 Out of Office rules

Out of Office rules are server rules whose `PR_RULE_PROVIDER` is `MSFT:TDX OOF Rules`. They are created by Exchange's Out of Office Assistant, not by the code that reads and writes this format:

* **Outlook 2003.** `OUTLLIB.DLL` has no Out of Office Assistant: neither it nor `OUTLLIBR.DLL` has its dialogs. Outlook only recognises the provider name:
  * on deferred action messages (`0x30601BF8`), where a provider of `MSFT:TDX OOF Rules` or `MSFT:TDX Rules` marks the message as coming from an Exchange assistant's rule rather than one of Outlook's;
  * through `EMSMDB32.DLL`'s cached-mode query ([§7.7](#77-the-rules-message-and-cached-exchange-mode)).
* **Outlook 2007.** `OUTLOOK.EXE` has an "Out of Office Assistant" dialog, but it is Exchange 2007's: on or off, a time range, and the reply text. It has no rule editor. Its only use of the provider name is the same deferred-action test (`0x303AA6F7`).
* **Outlook 2010.** Its Out of Office dialog is "Automatic Replies" (3662), which has a "Rules..." button (control `0x1100`). `OUTLOOK.EXE` has no rule editor for it. The Exchange assistants' dialogs are in `MAPIR.DLL`, the resources for Office 2010's MAPI: an older "Automatic Replies" dialog with a rule list (15110), "Inbox Assistant" (15109) and two "Edit Rule" dialogs (15105, 15106). Their conditions are From, Sent To, Sent directly to me, Copied (Cc) to me, Subject and Message body. Their actions include Alert, Delete, Move, Copy, Forward, Reply with template and Return to Sender. The provider names `MSFT:TDX OOF Rules` and `MSFT:TDX Rules` are in `OLMAPI32.DLL` (14.0.4760, `0x4092714C`, `0x4092713C`). **[Inferred]** The "Rules..." button opens that editor, which keeps its rules on the server under those providers rather than in this format. `OUTLOOK.EXE` still uses the provider names only in the deferred-action test (`0x309E74A5`).
* **Outlook 2013.** Its "Automatic Replies" dialog (3662) is unchanged, and `OUTLOOK.EXE` still has the provider names `MSFT:TDX OOF Rules` and `MSFT:TDX Rules`. Its `MAPIR.DLL` still has the same four Exchange assistant dialogs: "Automatic Replies" (15110), "Inbox Assistant" (15109) and two "Edit Rule" dialogs (15105, 15106), with the same conditions and actions. The provider names are in `OLMAPI32.DLL` too, and `OUTLOOK.EXE` uses them only in the deferred-action test (`0xEDFBD0`, names at `0xEDFC32` and `0xEDFC55`, next to `RuleOrganizer` at `0xEDFC0E`). **[Inferred]** So, as in Outlook 2010, the "Rules..." button opens that editor, which keeps its rules on the server rather than in this format.
* **Rule elements.** No code in Outlook 2003 or 2007 creates an element with ID `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification"), or a rule with rule-set mask `1`. Outlook 2010 and 2013 no longer define those elements or the mask ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).

So the guess that mask bit `0x1` marks Out of Office or other server-only rules ([Rules Wizard §1](RulesWizard.md#1-element-definitions)) is not supported by anything in Outlook 2003 or 2007. If those elements were meant for Out of Office rules, the code that would use them was never shipped in these versions.
## 8. Outlook 2007

The DVD image (`en_office_ultimate_2007_DVD_X12-22244.iso`) is a plain ISO 9660 image. Outlook 2007 moved the code that was in `OUTLLIB.DLL` into `OUTLOOK.EXE` (27 October 2006, in `Ultimater.WW/UltrWW.cab`); the English resources are `OUTLLIBR.DLL` in `Outlook.en-us/OutlkLR.cab`. Addresses below are in `OUTLOOK.EXE` (image base `0x30000000`).

Outlook 2007 reads and writes the same layout as Outlook 2003. [§8.1](#81-format)–[§8.7](#87-rules-and-alerts-dialogs) describe the differences, and [§8.8](#88-unchanged-from-outlook-2003) what was checked and found unchanged.

### 8.1 Format

* **Version table** (`0x309BB564`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, then `0`. Index 6 is Outlook 2010's stamp rather than Outlook 2002's 1300000.
* **Header** (load `0x3078B710`, save `0x309AD4E2`). Same fields and handling as before: Unknown1, ServerRulesOutOfDate and ServerUpdateMode are discarded and written as `0`; Unknown2, Unknown3, the Inbox Assistant settings, ExtraData and the footer's Unknown are kept. A stamp above 1200000 is read as 1200000. New profiles (constructor `0x309BAFBC`) get stamp 1200000 and Unknown1–3 and ClearCategoriesRuleCreated = `0`.
* **Rule** (`0x309ACE2A`). Same fields. The name is split at the first tab (`0x308B2E88`). Import mode clears ServerRuleId (`0x307E59B7`). New rules start at version 1000000 rather than 970812 (constructor `0x309AC7DD`). Rules above 1200000 are kept unparsed. The Download Options rule (Flags `0x40`) is stored without elements only at exactly 1100000. Errors in rules with Flags `0x1`/`0x2` are tolerated as in Outlook 2003.
* **Element list** (`0x307E5A75`). Tags are read as before (`0x307E5ADA`), and an empty slot is written as the null tag (`0x3070D3A8`). An unknown identifier fails the load (`0x307E5C54`); `0x00EA` (older form of junk senders) is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"). At 970812 at most one parameter is written (`0x309AC3D9`). Elements whose rule-set mask lacks bit `0x2` are still dropped (`0x307E5BA0`); `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") still have mask `1`. The rule-list serializer passes mask `2` (`0x309ACDCE`), as Outlook 2003's callers do; no use of bit `0x1` was found.
* **Version needed** (`0x3032BED9`). As in Outlook 2003, plus 1200000 for `0x00F4`–`0x00F7`, `0x0151` ("flag message for *follow up at this time*"), `0x0152` ("clear message's categories") and `0x0218`–`0x021B` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

### 8.2 The "Clear categories on mail" rule

At `0x309AD2C2`, Outlook 2007 reads the registry value `AcceptCategories` and checks header ClearCategoriesRuleCreated bit `0x1` ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)):

* If `AcceptCategories` is `0` (the default) and the bit is clear, Outlook adds a rule named "Clear categories on mail (recommended)" (string `0x7539`). The rule has "assigned to any category" (`0x00F6`) and "clear message's categories" (`0x0152`) and VersionStamp 1200000. Outlook then sets the bit. It doesn't add the rule if WriterVersion is below 1000000, if a rule with exactly those elements already exists, or if a store property (`0x66570014`, an 8-byte value) has a top word of `8` or more, which **[Inferred]** marks a server of Exchange 2007 or later.
* If the bit is already set, Outlook only raises an existing rule of that shape to VersionStamp 1200000.
* If `AcceptCategories` is non-zero and the bit is set, Outlook marks the rule deleted and clears the bit.

So a user who deletes the rule doesn't get it back, because the bit stays set. Outlook finds the rule by its elements (`0x309AD253`: `0x0064`, `0x00F6` and `0x0152`), not by name or Flags.

### 8.3 Definitions and parameters

* **Definition tables** (48-byte records from `0x309AA560`): item type (1), conditions (37), actions (36), exceptions (30), event (1). New elements: conditions `0x00F4`–`0x00F7`, actions `0x0151` ("flag message for *follow up at this time*") and `0x0152` ("clear message's categories"), exceptions `0x0218`–`0x021B`. Changed: `0x0131` (flag for action in days) has event mask `0x4`, so it is offered only for sent mail; `0x0150` (coloured flag) has an empty event mask and is no longer offered.
* **Parameter factory** (`0x309AC233`, jump table `0x309AC16B`, kinds 1–`0x2B`). New kinds: `0x28` follow-up flag (`0x0151`: Reserved, `u32`, String, [Rules §8.27](Rules.md#827-flagforfollowupparameter)), `0x29` InfoPath form type (`0x00F4`: Reserved, String, String8, [Rules §8.12](Rules.md#812-formtypeparameter)), `0x2A` RSS title words (`0x00F5`: the plain String class) and `0x2B` (`0x00F7`: Reserved only).

### 8.4 Exchange server rules

The condition switch is at `0x3099D6CF`. New server forms:

* `0x00F6` and `0x021A` (any category): `RES_EXIST` on the `Keywords` named property in `PS_PUBLIC_STRINGS` (`PT_MV_UNICODE`).
* `0x00F5`, `0x00F7`, `0x0219` and `0x021B` (RSS): a placeholder that never matches on the server, `PR_MESSAGE_CLASS` equal to the empty string. RSS items only arrive on the client.
* "Assigned to category" (`0x00D7`) still has no server form.
* `0x0152` (clear categories) has a server form: an `OP_TAG` action on the `Keywords` named property in `PS_PUBLIC_STRINGS` with an empty value (action switch `0x3099D097`, building at `0x3099CFCF`). The server actions are then `0x012C` ("move it to the *specified* folder"), `0x012D` ("delete it"), `0x012E` ("forward it to *people or public group*"), `0x0134` (as move), `0x0135` (as forward), `0x0139` ("move a copy to the *specified* folder"), `0x0142` ("stop processing more rules"), `0x0144` ("redirect it to *people or public group*"), `0x0146` ("have server reply using *a specific message*"), `0x0147` ("forward it to *people or public group* as an attachment") and `0x0152` ("clear message's categories").

### 8.5 Running client rules

The client condition switch is at `0x302C459F` (IDs `0x0064`–`0x00F4`, later IDs by comparisons after it) and the action switch at `0x302F1676` (`0x012C`–`0x0152`). The tests and actions are methods of the message being processed (vtable `0x30197F1C`, with its property list at `0x30AB409C`). `0x0146` and `0x014D` (both "have server reply using *a specific message*") still run like "reply using a template" (`0x30282195`, [§2.9](#29-parameters)), and `0x014E` ("notify me using a .NET notification") still has no handler. The new elements:

* `0x00F4` InfoPath form type: the message class against each parameter's message class.
* `0x00F5` RSS feed name: the message class starts with `IPM.Post.Rss`, an RSS setting is on, and the feed's subscription name (the PostRss named property `0x8906`) equals one of the parameter's strings (`_wcsicmp`, so whole name, ignoring case). Despite the UI text, this is the feed's name, not the item's title.
* `0x00F6` any category: the message's `Keywords` has at least one value.
* `0x00F7` any RSS feed: the message class starts with `IPM.Post.Rss` and the RSS setting is on.
* `0x0151` flag for follow-up: [Rules §8.27](Rules.md#827-flagforfollowupparameter).
* `0x0152` clear categories: removes the message's `Keywords`.
* Word conditions (`0x304E4C8F`), the Alert E-mail condition (`0x304E4C38`) and document properties (`0x303AD79E`) are tested as in Outlook 2003 ([Rules §8.3](Rules.md#83-wordparameter), [Rules §8.18](Rules.md#818-alertparameter), [Rules §8.9.1](Rules.md#891-matchifmissing)).
* Run errors (`0x30569244`) are handled as in Outlook 2003 ([Rules §5.1](Rules.md#51-ruleheader)).
* Rule-set mask bit `0x1`: no use was found in the rules code, but not every caller could be checked.
* Run modes and the event test match Outlook 2003's ([§7.4](#74-running-client-rules)).
* **Deferred actions** (`0x304DCD32`). As in Outlook 2003, Outlook retests only the client-only conditions and exceptions other than `0x00EF` ("on this computer only"), but it now also retests the RSS conditions `0x00F5` ("from RSS feeds with *specified text* in the title") and `0x00F7` ("from any RSS feed") and their exceptions `0x0219` ("except if from RSS feeds with *specified text* in the title") and `0x021B` ("except if from any RSS feed").
* **Scripts** (`0x303A9FA0`): run as in Outlook 2003 ([Rules §8.26](Rules.md#826-scriptparameter)).
* `0x0141` (Net Folders) and `0x0142` ("stop processing more rules") still set the stop flag (`0x30282105`).

### 8.6 Import

`HrImportRules` (`0x304DDDF6`) maps the import codes to the same elements as Outlook 2002 and 2003 ([§6.6](#66-outlook-express-rule-import)). The Import and Export Wizard now offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail". `IMPMAIL.DLL` (26 October 2006) no longer contains the Outlook Express 5 registry key, and the "Outlook Express rule #*n*" naming string is gone from the resources; instead it creates the same Outlook Express rules-manager COM object as Outlook 2003's `IMPMAIL.DLL` (CLSID `{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`, at `0x38630799` through the wrapper `0x386384BB`) and the identity manager (`{A9AE6C90-1D1B-11D2-B21A-00C04FA357FA}`). **[Inferred]** Outlook Express 6 and Windows Mail provide that object, which is how their rules are read. `IMPMAIL.DLL` exports `ImportRules` and names `outlook.exe` and `HrImportRules`; **[Inferred]** it calls `HrImportRules` back to build the Outlook rules. `OUTLOOK.EXE` itself has no `ImportRules` string.

### 8.7 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2003's:

* The main window (2300) adds a "Rule List" and an "Enable rules on all RSS Feeds" checkbox. That is the RSS setting the conditions `0x00F5` ("from RSS feeds with *specified text* in the title") and `0x00F7` ("from any RSS feed") check.
* A new "Flag Message" dialog (2337, "Flag to:" and "For:") edits the follow-up action `0x0151` ("flag message for *follow up at this time*").
* "Document or Form Properties" (2311) gains an "Add to List" button.
* The junk-mail list editors are gone ("Edit Junk Senders" 23000, "Edit Exception List" 23001, and the sender dialog 23002), matching the removal of the old junk-mail conditions.

### 8.8 Unchanged from Outlook 2003

These were checked and are the same as in Outlook 2003:

* **Document properties:** the serializer (`0x304E106F`) and the three constructors (`0x30655378`, `0x30655572`, `0x3065563F`) are the same. Unknown1 is always `1`, and the constructor used for Office document properties sets MatchIfMissing to `1` ([Rules §8.9](Rules.md#89-formparameter)).
* **Definition records:** the definition objects (`0x309ABA90`) still don't copy the record's `+0x24` flag.
* **Junk-mail rules:** they are still deleted on save (`0x309CD433`, called from the save loop at `0x309AD4D5`).
* **Old rules files:** the `.RWZ` migration path is kept (`0x309BB4E3`, in `0x309BB463`; called from `0x309EBC50` through `0x309BB332`, [§7.7](#77-the-rules-message-and-cached-exchange-mode)).
* **Rule Flags `0x1`/`0x2`:** no code sets them; the writes found at those offsets are on message objects, not rules.
## 9. Outlook 2010

The ISO (`Microsoft Office 2010 Pro Plus SP2.ISO`) holds 32-bit and 64-bit Office. These findings come from the 32-bit build: `OUTLOOK.EXE` 14.0.4760.1000 (RTM, 23 March 2010) from `ProPlus.WW/ProPsWW2.cab`, `IMPMAIL.DLL` from `ProPlus.WW/ProPsWW.cab`, and the English resources `OUTLLIBR.DLL` from `Outlook.en-us/OutlkLR.cab`. As in Outlook 2007, the rules code is in `OUTLOOK.EXE` (image base `0x30000000`). The ISO's `Updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 14.0.7261.5000 (17 September 2020), and `IMPMAIL.DLL` 14.0.7248.5000. Compared with RTM, that `OUTLOOK.EXE` has the same version table (`0x30117C90`), the same 104 element definitions (`0x3011D440`) and the same code constants for stamp `0x140000` and action `0x0153` ("apply retention policy: *retention policy*"). Its `IMPMAIL.DLL` still has no `ImportRules` export and no Outlook Express rules CLSID, so Outlook Express import is still unavailable ([§9.5](#95-import)). Its condition switch's index table is identical to RTM's (RTM `0x302553F6`, update `0x309B6488`), and its action switch (`0x309B6A7C`) sends the same actions to the same shared handlers as RTM's. Its parameter factory (`0x30A026F6`, table `0x30A02DCB`) maps every kind to the same class. Every parameter serializer has the same instructions as RTM's, apart from where its code is laid out, except the retention policy's (`0x309D67B0`). That one writes the same fields, but when loading it also looks the policy up by its GUID (`0x30962FFD`) and keeps a value from it at `+0x24` in memory. The functions cited in this appendix were also compared, ignoring addresses and code layout. Most are unchanged, including the header saver, the rules loader, the definition-table builders, the save loop, the element list, the run, the event test, the move-or-copy check and the server-rules read pass. These differ:

* **Unsafe actions** (new). The update reads the registry value `EnableUnsafeClientMailRules` under Outlook's `Security` key, once, through `MSO.DLL` ordinal 4861 (descriptor `0x3015BB6C`, cached at `0x30DB7ED0`). RTM has no such value. The definition method `+0x18` (update `0x30A022F9`, RTM `0x30A2C1AB`) says whether an element may be used; with a non-zero argument it also refuses the elements whose Outlook 2002 definition field is set (slot `+0x14`; only `0x0144` and `0x0146`, [the open questions](#appendix-open-questions), question 9). (An earlier version of this note said that the argument makes it require the element to run on the server.) In both builds it refuses relevance (`0x00ED`, `0x0145`). The update also refuses "perform a custom action" (`0x013F`), "start application" (`0x0149`) and "run a script" (`0x014B`) unless that value is non-zero.
* **Rule serializer** (RTM `0x3015E5D4`, update `0x309DA5B0`). The update asks rule method `+0x20` (`0x309D954B`, unchanged from RTM's `0x30A03DE2`) whether every element passes definition method `+0x18` with argument `0`. When saving, a rule that fails is written with RunError `1` (`0x309DA741`). When loading, a rule that fails gets its RunError state bit set through rule method `+0x54` (`0x309DAAD9`; RTM's `+0x50`, [Rules §5.1](Rules.md#51-ruleheader)). The fields written are unchanged. RTM's `0x303D274B` is part of the same serializer and shows the same change. The update's rule vtable (`0x30117CD8`) has one more slot than RTM's (`0x309D9579`, at `+0x24`), so every later slot moves up by 4.
* **Condition switch** (update `0x309B5CF2`). It has the same cases. The extra calls are case code, such as "on this computer only", that RTM keeps in a separate block reached through the jump table and the update places inline.

The rest of the patched code was not traced.

Outlook 2010 reads and writes the same layout as Outlook 2007; stamp `0x140000` adds no fields. [§9.1](#91-format)–[§9.6](#96-rules-and-alerts-dialogs) describe the differences, and [§9.7](#97-unchanged-from-outlook-2007) what was checked and found unchanged.

### 9.1 Format

* **Version table** (`0x302219C4`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`. An unknown stamp now gets index 8 (`0x3015D6D2`), whose entry is `0` ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0x302E66CD`, save `0x3015E14E`, copy `0x30A04CD2`). Same fields and handling as Outlook 2007. A first u32 with a top-four bit set is G0, read as 970102; a stamp above `0x140000` is read as `0x140000`. New profiles (constructor `0x3015BB87`) get stamp `0x140000` and WriterVersion `0x00140000`: the constructor sets the index from stamp `0` (`0x3015BBF3`, called with `0` at `0x3015BBC9`), which gives index 0. The loader raises it to 6 when the rules are next read (`0x302E6770`). (This corrects an earlier reading, which gave index 6.) Unknown2, Unknown3 and the footer's Unknown are used only by the loader, saver, copy routine and new profiles ([Rules §4.2](Rules.md#42-unknown13)); ExtraData only by the loader and saver.
* **Rule** (`0x3015E5D4`, rule vtable `0x302219F8`, object size `0x84`). Same fields in the same order: VersionStamp `+0x60`, Name, Enabled (state bit `0x8` at `+0x64`), RunError (state bit `0x10`, new), ServerRule `+0x74`, Flags `+0x70` (from 970812), ServerRuleId `+0x68` and DataSize (from 1000000). Because RunError is now a bit, Outlook 2010 writes it back as `0` or `1` ([Rules §5.1](Rules.md#51-ruleheader)). Rules above `0x140000` are kept unparsed (`0x303D2631`), the Download Options rule (Flags `0x40`) has no element list only at exactly 1100000, and errors in rules with Flags `0x1`/`0x2` are tolerated (`0x303D274B`). New rules start at 1000000 (`0x3015D5F7`).
* **Element list** (`0x3015EA55`) and **element** (`0x3015ED0A`). Same tags and identifiers; `0x00EA` (older form of junk senders) is read as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), and an unknown identifier fails the load with error `0x00380069`. New: no element is dropped for its rule-set mask, because the mask is gone ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). At 970812 at most one parameter is written (`0x3015EE4E`).
* **Version needed** (`0x30A2C032`). As in Outlook 2007, plus `0x140000` for `0x0153` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).
* **Saving** (`0x3015DFE7`). Deletes the old junk-mail rules as before (`0x3015E020`), and now also every rule whose name starts with `#NET`, such as `#NET FOLDERS#` (`0x3015E09E`, a 4-character compare; [Rules §5.2](Rules.md#52-rule-flags), [§2.6](#26-rule-flags-and-outlooks-own-rules)).
* **Export** (`0x30A08049`). Four file types as before, with the first capped at `0x140000` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). When the rule list has been changed in the dialog (bit `0x1` at `+0x15F0` of the dialog object, set when a rule is edited or changes state, `0x30A07E8A` and `0x30A09B53`, and cleared when the list is reloaded, `0x30A0A078`), Outlook first checks that every element with a parameter has a complete description (rule method `+0x2C`, `0x30A04136`, which skips kinds `0x21` and `0x2A`), and otherwise stops with message `0x380030`. Outlook 2007 has the same check: its Export Rules (`0x304E87D0`) tests bit `0x1` at `+0x15B4` (`0x304E882C`), asks every rule through rule method `+0x2C` (`0x304E884A`) and otherwise stops with message `0x380030` (`0x30285E12`); the bit is cleared at `0x306589AA`.
* **Upgrades** to `0x140000` ([Rules §9.1](Rules.md#91-version-words)).
* **Migrating older rules** (removed). When a store has no rules message, Outlook 2010 no longer looks for a `<profile name>.RWZ` file. It starts with an empty rule list (`0x3015BC2B`, [§7.7](#77-the-rules-message-and-cached-exchange-mode)).

### 9.2 Definitions and parameters

* **Definition tables** (48-byte records from `0x3015A398`, built by `0x3015A303` through `0x3015B718`): item type (1), conditions (37), actions (35), exceptions (30), event (1). Compared with Outlook 2007:
  * **New:** action `0x0153`, "apply retention policy: %s" (kind `0x2B`, string `0xD00`).
  * **Removed:** `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification").
  * **Event masks:** bit `0x2` is cleared in every record (`7` → `5`, `3` → `1`) ([Rules §8.1](Rules.md#81-eventparameter)).
  * **Rule-set mask** (record `+0x2C`): `0` in every record, and no longer copied into the definition objects (class vtable `0x30224374`, object size `0x34`) ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
  * **The `+0x24` flag** changes for 41 elements: for example it becomes `0` for `0x00C9` ("sent only to me"), `0x00CA` ("where my name is not in the To box"), `0x012F` ("reply using *a specific template*"), `0x0131`–`0x0133` and most client-only actions, and `1` for `0x00E3` ("where my name is in the To or Cc box"), `0x013F` ("perform *a custom action*"), `0x0142` ("stop processing more rules"), `0x020A` ("except if it has an attachment") and `0x020F` ("except where my name is in the To or Cc box"). As before, the definition objects don't copy it, so it still has no effect.
  * **UI text:** `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), `0x00EC` ("containing adult content or from *Adult Content Senders*") and `0x0143` ("do not search message for commercial or adult content") now point to "(none)" (`0x797E`).
  * Group, order, string ID, client-only flag and Outlook 2002's field are unchanged.
* **Definition methods** (vtable `0x30224374`): slot `+0x2C` (`0x30A2C1D7`) says whether an element is available, which matters only for `0x0153` (retention policies must be available); slots `+0x8` and `+0xC` still pick out InfoPath (`0x00F4`, `0x0218`) and "any RSS feed" (`0x00F7`, `0x021B`).
* **Parameter factory** (`0x3015DB20`, jump table `0x30255FD7`, kinds 1–`0x2B`). Kinds 1–`0x23` are unchanged. Outlook 2007's kind `0x24` (`0x014D`'s) is gone, and its kinds `0x25`–`0x2B` move down by one: `0x24` coloured flag, `0x25` Alert E-mail, `0x26` importance action, `0x27` follow-up flag, `0x28` InfoPath form type, `0x29` RSS title words and `0x2A` any RSS feed. The new `0x2B` is the retention policy ([Rules §8.28](Rules.md#828-retentionpolicyparameter)). Kinds `0x18`–`0x1B` (the junk-mail sender lists) now create the plain String class after a debug assertion ([Rules §8.13](Rules.md#813-senderslistparameter)). The kind isn't written to the file, so the renumbering doesn't change the format.
* **Folder parameter** (kind 4): the object grows from `0x28` to `0x30` bytes, but the serializer (`0x309ECB43`) writes the same fields ([Rules §8.19](Rules.md#819-folderparameter)).
* **Document properties** ([Rules §8.9](Rules.md#89-formparameter)): four constructors set Unknown1 to `1`; only the serializer and copy routine use it.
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
* **Condition switch** (`0x30162789`, table for `0x0064`–`0x00F4` at `0x30162A73`; later IDs and the exceptions are handled by comparisons and smaller tables after it, such as `0x302550DF` and `0x302551D3`). The same elements as Outlook 2007. `0x00E7` (Net Folders) and `0x00E9`–`0x00EC` share a case that raises a debug assertion and fails.
* **Deferred actions** (`0x309E337E`). As Outlook 2007, including the RSS conditions ([§8.5](#85-running-client-rules)). The mode passed is `0` or `4`.
* **Action switch** (`0x309E2B8A`, `0x012C`–`0x0153`). Changes from Outlook 2007:
  * `0x0153` (`0x309E30B5`) sets the retention properties ([Rules §8.28](Rules.md#828-retentionpolicyparameter)).
  * `0x0141` (Net Folders) no longer stops processing; it shares `0x0143` ("do not search message for commercial or adult content")'s case, which only raises a debug assertion (`0x309E2D1D`).
  * `0x014D` goes to the default case (no handler), with `0x0134`, `0x0135`, `0x013D`, `0x0140` (hidden, no text) and `0x014E` (`0x309E30C4`, error `0x380043`).
  * `0x013F` (custom action) still runs (`0x309E309B`).
  * `0x0142` sets the stop flag (`+0x10`, `0x309E2D44`), and "delete it" also marks the message as deleted (`+0x18`) and stops.
* **Run errors** (`0x309E322E`). After each action Outlook sets RunError through rule method `+0x50` and, on failure, turns the rule off (`+0xC`) and adds it to "Rules in Error", posting that to the main thread when needed.
* **Scripts** run Name, as in Outlook 2003 and 2007 ([Rules §8.26](Rules.md#826-scriptparameter)).

### 9.5 Import

* `HrImportRules` (exported, `0x309E5E40`) now gets an `ImportRules` function from `IMPMAIL.DLL` itself (`0x309E5D9A`): it loads the DLL through Office's component ID `0x170018`, which is `IMPMAIL.DLL` (the same ID is used next to the message "Failed loading impmail.dll!", `0x30383E0C`), and calls `GetProcAddress` for `ImportRules`, failing with `CO_E_ERRORINDLL` (`0x800401F9`) if it is missing.
* Outlook 2010's `IMPMAIL.DLL` (14.0.4760.1000) no longer exports `ImportRules` and no longer contains the Outlook Express rules-manager CLSID (`{626BAFE0-E5D6-11D1-B1DD-006097D503D9}`); it still has the identity manager's CLSID and still names `outlook.exe` and `HrImportRules`. **[Inferred]** So the RTM build can't import Outlook Express or Windows Mail rules, even though the Import and Export Wizard still offers "Outlook Express 4.x, 5.x, 6.x or Windows Mail" and the resources keep the rule-naming string "Outlook Express or Windows Mail rule #". The dialog "Importing Inbox Rules" (2325) and the message "%1 rules imported. Go to Tools | Rules and Alerts…" are gone.
* `HrImportRules` still passes `ImportRules` a table of 16 callbacks (built at `0x309E5D21`), and they map the import codes exactly as in Outlook 2002 ([§6.6](#66-outlook-express-rule-import)): conditions 0–9 at `0x309E57F4` and actions 1, 2, 3, 7, 9, 10 and 100 at `0x309E592E`. Around the call it loads the rules (`0x3015A022`) and saves them afterwards (`0x3015DDBD`). **[Inferred]** With `ImportRules` missing from `IMPMAIL.DLL`, this mapping code is never reached.

### 9.6 Rules and Alerts dialogs

Resources in `OUTLLIBR.DLL`, compared with Outlook 2007's:

* **Main window (2300):** the RSS checkbox becomes "Enable rules on all messages downloaded from RSS Feeds", and the window gains the hidden-rules note ([§9.3](#93-exchange-server-rules)).
* **Options (2322):** "We recommend that you upgrade your rules for better performance, unless you also use Outlook 2002 or earlier".
* **Run Rules Now (2330):** adds Select All and Unselect All.
* **New Item Alerts (2321)** becomes "New Mail Alerts".
* **Retention policies:** new dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361), used outside the Rules Wizard; the rule's parameter text is "retention policy".
* **Wording:** "people or distribution list" becomes "people or public group", the Out of Office condition becomes "which is an automatic reply", and "on this machine only" becomes "on this computer only". The blank-rule templates become "Apply rule on messages I receive" and "Apply rule on messages I send", and the template "Delete a conversation" is gone.
* **Removed:** the junk-mail texts ("from senders on my %s", "suspected to be junk e-mail or from %s", "containing adult content or from %s", "Do not search message for commercial or adult content" and the three list names), and the string table entry "Rules Wizard" (`0xE000`). The dialogs are still titled "Rules Wizard", and "Select Custom Action" (2309) is still there.
* **Export file types:** no longer in `OUTLLIBR.DLL` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

### 9.7 Unchanged from Outlook 2007

These were checked and are the same as in Outlook 2007:

* **Header fields and footer** ([Rules §4](Rules.md#4-rulesheader), [Rules §6](Rules.md#6-rulesfooter)), including the 260-character limit on TemplateDirectory (`0x303AAE4C`) and the "none" timestamp `0x5AE980E0`.
* **The Clear categories rule** (`0x3015D25F`, [§8.2](#82-the-clear-categories-on-mail-rule)).
* **Name split at the first tab** (`0x3015E65F`) and **import mode clearing ServerRuleId** (`0x303D2628`).
* **Version-dependent fields** ([Rules §3.4](Rules.md#34-version-dependent-fields)): footer, document properties, folder SecondaryStore and rule Flags.
* **The "upgrade" prompt for rules below 1000000** ([Rules §9.1](Rules.md#91-version-words)).
* **Out of Office condition** `0x00DC` ("which is an automatic reply") on the client and the server.
* **Condition tests:** words in the subject and body ([Rules §8.3](Rules.md#83-wordparameter)), document properties, including the load-time name lookup ([Rules §8.9](Rules.md#89-formparameter)), this computer ([Rules §8.16](Rules.md#816-profilestampparameter)) and Alert E-mail ([Rules §8.18](Rules.md#818-alertparameter)). Outlook 2010 now calls `wcsstr` and `wcsrchr` directly for the alert test.
* **Follow-up action** ([Rules §8.27](Rules.md#827-flagforfollowupparameter)).
* **The timestamp comparison** with the server's rules ([Rules §6](Rules.md#6-rulesfooter)).
* **The move-or-copy check** for server-capable rules ([§7.4](#74-running-client-rules)).
* **Import code mapping** ([§9.5](#95-import)).
## 10. Outlook 2013

The ISO (`Office_2013_32bit.iso`) holds 32-bit Office 2013 Professional Plus. These findings come from `OUTLOOK.EXE` 15.0.4420.1017 (RTM, 1 October 2012) from `ProPlus.WW/propsww2.cab`, `OLMAPI32.DLL` from the same cab, and the English resources `OUTLLIBR.DLL` from `outlook.en-us/outlklr.cab`. The rules code is still in `OUTLOOK.EXE`, but its image base is now `0x400000` (Outlook 2007 and 2010: `0x30000000`), so no address can be compared with an earlier one. Functions were matched to Outlook 2010's by their constants, strings and imports, by the ULS trace tags they pass to Office's logging (the same values as in Outlook 2010, for example `0x6F756F65` in the header loader), and by comparing the instructions reachable through all branches. The vtables now sit in `.text`.

The ISO's `updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 15.0.4517.1509 (20 July 2013). Compared with RTM, it has the same version table (`0x8BA290`) and the same 104 element definitions. The 28 rules functions compared, among them the header loader and saver, the rule serializer, the element list and element, the definition builders, the parameter factory, the run, the action loop, the deferred actions, the server-rule builder and the server-rules read, have the same instructions, ignoring addresses and code layout. The condition switch, action switch and parameter factory map every case to the same handlers. The rest of the update was not compared. Neither build has the `EnableUnsafeClientMailRules` value; it came with later updates, as in Outlook 2010 ([§9](#9-outlook-2010)).

Outlook 2013 reads and writes the same layout as Outlook 2010. It still writes stamp `0x140000`: nothing in its code uses `0x150000` except the version table. [§10.1](#101-format)–[§10.6](#106-rules-and-alerts-dialogs) describe the differences, and [§10.7](#107-unchanged-from-outlook-2010) what was checked and found unchanged.

### 10.1 Format

* **Version table** (`0x8AFA78`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010. No new stamp. The index lookup (`0x570F50`, loop at `0x7ED112`) gives an unknown stamp index 8, whose entry is `0` ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0xEF10EF`, save `0xEF1986`, copy `0xEF1D89`). Same fields and handling as Outlook 2010. A first u32 with a top-four bit set is G0, read as 970102 (`0xEF1147`); a stamp above `0x140000` is read as `0x140000` (`0xEF119F`). New profiles (constructor `0x570EE1`) get stamp `0x140000` and WriterVersion `0x00140000`: the constructor sets the index from stamp `0` (`0x570F38`), which gives index 0, and the loader raises it to 6 when the rules are next read (`0xEF11F2`). (This corrects an earlier reading, which gave index 6.) So **Outlook 2013 writes `0x140000`, not `0x150000`**. The saver writes ExtraDataSize `0` when it holds no bytes (`0xEF1B23`).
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
  * **Relevance is switched off.** Condition `0x00ED` ("with a relevance *in a specific range*") and action `0x0145` ("add *number* to relevance") now have parameter kind `0` and empty item-type and event masks (Outlook 2010: kinds `0x14` and `0x1C`, masks `0x10001` and `0x50001`). So the wizard can't offer them, and a parameter of either is created by the factory's default case: the plain String class, not the layouts in [Rules §8.14](Rules.md#814-relevancerangeparameter) and [Rules §8.24](Rules.md#824-relevanceparameter).
* **Definition methods** (class vtable `0x62D408`; the constructor `0x570BE4` keeps the kind at `+0xC`):
  * **Slot `+0x18`** (`0xEF99F8`) says whether an element may be used. It now refuses only "perform a custom action" (`0x013F`); Outlook 2010 RTM's refused relevance (`0x00ED`, `0x0145`). With a non-zero argument both also refuse `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"), the elements whose Outlook 2002 field is set (slot `+0x14`, `0x45578E`); the wizard passes a non-zero argument when the store has no Exchange server rules ([the open questions](#appendix-open-questions), question 9).
  * **Slot `+0x4`** (`0xEF9986`) is the wizard's "hide this element" test ([the open questions](#appendix-open-questions), question 8). Outlook 2013 adds `0x013F` ("perform *a custom action*") to it.
  * **Slot `+0x2C`** (`0xEF9AF7`) says whether an element is available. As in Outlook 2010 it checks `0x0153` (retention policies, `0xEAF066`). New: it also checks "mark it as *importance*" (`0x0137`). Outlook opens the store (`IMAPISession::OpenMsgStore` with flags `0xB9`, `0xEFB41E`) and offers the action only when the store does **not** support the interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (test `0x442754`, used by 18 callers). The same interface ID is in Outlook 2013's `OLMAPI32.DLL`, where a small helper queries a store for it (`0x101D4B90`). That helper belongs to an object `OLMAPI32.DLL` creates from its class-factory table (`0x10085B48`) for the class `{4BA7E6C0-9E16-4701-9DCE-1BD606080420}` (create function `0x101D499C`). Neither ID is documented anywhere public, and the only name in the surrounding code is `HrCreateOsmSyncShareTask`. Of all the executables in the ISO's two main cabs, only `OUTLOOK.EXE`, `OLMAPI32.DLL` and `PSTPRX32.DLL` (the "Proxy Store Provider", 15.0.4420.1017) contain this ID, and only `PSTPRX32.DLL` implements it: a QueryInterface (`0x1006819E`, vtable `0x100063FC`) returns it, next to `{1291AD2F-…}` and the proxy-store ID `{29F3AB18-554D-11D0-A97C-00A0C911F50A}` (Microsoft documents the `IProxyStoreObject` IDs as `0x29F3AB10` plus a number). That object is built (`0x10067F52`, called at `0x10068BF4` and `0x10068FFB`) in the part of `PSTPRX32.DLL` that holds its Exchange ActiveSync code, between the exports `HrEasSetOriginatingServerId` and `HrEasCreateSendMailTask`, and away from `HrConfigureIMAPStore`; every other code use of the ID is in that part too, apart from one near `MSProviderInit` (`0x10015EE7`). **[Inferred]** So the stores that support it are Exchange ActiveSync stores, such as an Outlook.com account added in Outlook 2013, and Outlook 2013 doesn't offer "mark it as importance" for them.
* **Parameter factory** (`0xEF9BFA`, jump table `0xEFA2B7`, kinds 1–`0x2B`). The same kinds as Outlook 2010, and every class's serializer writes the same fields in the same order. Changes:
  * Kind `0x1C` (add to relevance) no longer has a class: it goes to the default case, which creates the plain String class (`0xEFA255`, constructor `0xEEEC3A`), without the debug assertion that kinds `0x18`–`0x1B` still raise (`0xEFA24A`).
  * Kind `0x14` (relevance range) keeps its class (`0xEFE8DA`), but no definition uses it now.
  * The String class's serializer (`0xEEEAF2`) writes Reserved itself with the `u32` helper instead of calling the base `Serialize` (`0xEEEADF`); the bytes are the same.
* **Base parameter class:** vtable `0x62D248`, `Serialize` `0xEEEADF`; the helpers are `0x4864A7` (`u32`) and `0xEF4E37` (String). Still no getter or setter for Reserved ([Rules §8](Rules.md#8-parameters)).
* **Folder parameter** (kind 4, vtable `0x8AFAD0`, object size `0x30`): serializer `0xEFD2B8`, the same fields ([Rules §8.19](Rules.md#819-folderparameter)).
* **Document properties** ([Rules §8.9](Rules.md#89-formparameter)): four constructors still set Unknown1 (`+0x34`) to `1` (`0xEE31BA`, `0xEE322E`, `0xEE32A1`, `0xEE354C`); the copy routine copies it (`0xEE3C53`).
* **Retention policy** (kind `0x2B`, vtable `0xEFB378`): serializer `0xEFE288`, the same fields ([Rules §8.28](Rules.md#828-retentionpolicyparameter)).

### 10.3 Exchange server rules

* **Actions** (builder `0xEF63E6`, switch at `0xEF6736`): the same twelve as Outlook 2010: `0x012C` ("move it to the *specified* folder"), `0x012D` ("delete it"), `0x012E` ("forward it to *people or public group*"), `0x0134`, `0x0135`, `0x0139` ("move a copy to the *specified* folder"), `0x0142` ("stop processing more rules"), `0x0144` ("redirect it to *people or public group*"), `0x0146` ("have server reply using *a specific message*"), `0x0147` ("forward it to *people or public group* as an attachment"), `0x0152` ("clear message's categories") and `0x0153` ("apply retention policy: *retention policy*"). The retention action still builds two `OP_TAG` actions for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0xEF9174`).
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
* **Scripts** run Name; the error string is still `0x1E025C` (`0xEDF42C`) ([Rules §8.26](Rules.md#826-scriptparameter)).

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

This is the first 64-bit build studied. `OUTLOOK.EXE` is an x64 image based at `0x140000000`, so no address can be compared with an earlier one. Functions were matched to Outlook 2013's by the ULS trace tags they pass to Office's logging, which are the same values as in Outlook 2013 (for example `0x6F756F65` in the header loader), and by their constants and strings. The `.pdata` section gives every function's exact bounds, including the cold parts that the compiler moves away from the rest of a function. Objects are laid out differently, because pointers are 8 bytes: for example, WriterVersion is at `+0x6C` of the rules object (Outlook 2013: `+0x4C`), and vtable slots are 8 bytes apart. Several `switch` statements that Outlook 2013 compiled as jump tables are now trees of comparisons. Each switch below was compared by sending every ID through both versions' code and checking that the IDs fall into the same groups. `MSO.DLL` is now split: `OUTLOOK.EXE` also imports `Mso20Win32Client.dll`, `Mso30Win32Client.dll`, `mso40uiWin32Client.dll` and `Mso99LWin32Client.dll`, all delay-loaded.

The ISO's `updates/outlook-x-none.msp` carries a full later `OUTLOOK.EXE`, 16.0.5149.1000 (22 March 2021), with `OLMAPI32.DLL` and `OUTLLIBR.DLL` from the same month. [§11.7](#117-the-2021-update) describes it.

Outlook 2016 reads and writes the same layout as Outlook 2013. It still writes stamp `0x140000`: no code in either build uses `0x150000`, only the version table holds it. [§11.1](#111-format)–[§11.6](#116-rules-and-alerts-dialogs) describe RTM, [§11.7](#117-the-2021-update) the update, and [§11.8](#118-unchanged-from-outlook-2013) what was checked and found unchanged.

### 11.1 Format

* **Version table** (`0x1417E0860`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010 and 2013. No new stamp. The index lookup (`0x14019F0C4`, loop at `0x14051CA4E`) gives `0` for stamp `0`, the position of an exact match, or index 8, whose entry is `0`, for an unknown stamp ([Rules §9.1](Rules.md#91-version-words)).
* **Header** (load `0x141017FE8`, save `0x141018C20`, called from the save routine `0x14101864C`; copy `0x1410176B8`). Same fields and handling as Outlook 2013. The loader reads, in order: the stamp; WriterVersion from 1000000 (`+0x6C`); Unknown1, which it discards (`0x141018197`); Unknown2 and Unknown3 (`+0x40`, `+0x44`); ClearCategoriesRuleCreated (`+0x34`); the two server settings, which it discards (`0x141018267`, `0x14101829B`); the two Inbox Assistant fields (`+0x38`, `+0x3C`); ExtraData from 1000000 (`+0x78`); the rules (`0x14101A028`); and the footer: TemplateDirectory from 960723 (`0x14101842F`, at most 260 characters, `0x1410184A5`), Timestamp from 960820 (`+0x48`, `0x141018581`) and Unknown from 960925 (`+0x4C`, `0x1410185B7`). The saver writes Unknown1 and both server settings as `0` (`0x141018CE9`, `0x141018DC3`, `0x141018DF8`) and ExtraDataSize `0` when there are no bytes (`0x141018EB7`). The copy routine copies every field, ExtraData included (`0x141017825`). A first u32 with a top-four bit set is G0, read as 970102 (`0x141018092`, `0x1410180D4`); a stamp above `0x140000` is read as `0x140000` (`0x14101810E`). When the table entry at WriterVersion's index is below the stamp, the loader recomputes the index (`0x141018162`–`0x141018189`).
* **New profiles** (constructor `0x14019F024`) get ClearCategoriesRuleCreated `0` (`0x14019F097`), both Inbox Assistant fields `1` (`0x14019F089`, `0x14019F08C`), Unknown2 and Unknown3 `0` (the allocators zero the object, `0x14001C4A8`), stamp `0x140000` (`+0x68`) and WriterVersion `0x00140000` (`+0x6C`): the constructor sets WriterVersion's index from stamp `0`, which gives index 0 (`0x14019F095`). So a new profile starts at index 0, as in Outlook 2003, until the loader recomputes the index to 6 on the next load. Outlook 2010 and 2013 do the same, which corrects what this document said before ([§9.1](#91-format), [§10.1](#101-format)).
* **Rule** (`0x14101980C`, slot `+0xA0` of the rule vtable `0x1416CB7A0`). Same fields in the same order: Enabled and RunError are state bits `0x8` and `0x10` at `+0x9C`, and VersionStamp is at `+0x98`. New rules start at 1000000 with state `9` (`0x1410160C9`). Rules above `0x140000` are kept unparsed (`0x141019BD1`). The Download Options rule has no element list only at exactly 1100000 (`0x141019DF9`). Errors in rules with Flags `0x1`/`0x2` are tolerated (`0x141019E08`). The serializer splits the name at the first tab (`0x141019951`), writes Flags from 970812 (`0x141019B16`), and writes VersionStamp and ServerRuleId from 1000000 or in mode `0` (`0x14101985F`, `0x141019B58`); mode bit `0x4` writes the target version (`0x141019868`), and mode `2` clears ServerRuleId (`0x141019B96`). The mailbox copy is loaded in mode `0` (`0x14051CAD2`), Import Rules uses mode `2` (`0x14104A4B5`) and Export Rules mode `4` (`0x14104A1AB`).
* **Elements** (`0x14101CE40`) and the **element list** (`0x1410191E8`): at 970812 at most one parameter (`0x14101CECE`); `0x00EA` is read as `0x00EB` (`0x14101CFC0`); any other unknown ID fails with `0x00380069` (`0x14101CFEC`); the list writes `0xFFFF` and the class name for the first element, `0x8001` for the others (`0x1410193B5`), and the null tag for an empty slot (`0x1410192C1`).
* **Saving** (`0x14101864C`). The save loop deletes a rule when its state bit `0x2` is set, when the junk-mail test (`0x14101A698`) matches (Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`), or when its name starts with `#NET` (`0x1410188B0`–`0x1410188BD`: the first 4 characters of `#NET FOLDERS#`, through `Mso30Win32Client.dll` ordinal 114). Outlook 2013's loop is the same (`0xEF16F7`–`0xEF171D`), and so, for the name, is Outlook 2010's (`0x3015E09E`), which corrects the earlier reading that they delete only a rule named exactly `#NET FOLDERS#` ([§2.6](#26-rule-flags-and-outlooks-own-rules)). Another routine (`0x141017EA8`, five callers) makes the same 4-character test (`0x141017EDB`).
* **Export** (`0x141049E74`). Four file types, as before: 970812, 980413, 1000000, and the stamp at WriterVersion's index, capped at `0x140000` (`0x14104A051`).
* **Upgrades.** A routine (`0x141043548`) passes `0x140000` to the upgrade routine (`0x14101AB0C`, call at `0x141043576`) and then saves. A test next to it (`0x1410434F4`) calls `0x1410435F0` with `0` once WriterVersion is `0x140000` or above (`0x141043527`). **[Inferred]** These are "Upgrade Now" and the test that disables it, as in Outlook 2013; they weren't matched by trace tags. The prompt for rules below 1000000 (`0x141061FE0`, message `0x390030`) works as in Outlook 2013. With rules, it asks; Yes raises them to `0x140000` (`0x14106205E`), and Cancel fails with `MAPI_E_USER_CANCEL` (`0x80040113`, `0x14106207A`). With no rules, it raises them without asking. It has three callers, as in Outlook 2010 and 2013.
* **No migration of older rules** and **no "Clear categories" rule**: `OUTLOOK.EXE` has neither the `.RWZ` name nor the registry value `AcceptCategories`. The routine that loads a store's rules (`0x14019F0D8`) skips the header load when there is no rules message (`0x14019F21C`) and goes straight on (`0x14019F261`) ([§7.7](#77-the-rules-message-and-cached-exchange-mode), [§10.1](#101-format)).

### 11.2 Definitions and parameters

* **Definition tables.** The records are still 48 bytes. The item type record is at `0x1416CBA68`, the conditions start at `0x1416CBAA0`, and the event record is at `0x1416CCDC0`. Between the separate tables there are 8 bytes of padding. The 104 definitions are the same as Outlook 2013's: the same IDs in the same order, with the same groups, kinds, orders, string IDs, masks and flags.
* **Definition methods** (class vtable `0x1416CCDF0`). The vtable has **one slot fewer** than Outlook 2013's. Outlook 2013's slot `+0x8` (`0xEF99C6`), which returned true for the InfoPath elements (`0x00F4`, `0x0218`), has no counterpart; the "any RSS feed" test (`0x00F7`, `0x021B`; Outlook 2013: `+0xC`) now follows the hide test directly (`+0x10`, `0x141025914`). The others match Outlook 2013's one for one:
  * **Hide test** (`+0x8`, `0x141025930`; Outlook 2013: `+0x4`). It returns true when the definition's flag (`+0x20`) is clear, or for "perform a custom action" (`0x013F`). Outlook 2013's version also returned true for the InfoPath elements when InfoPath wasn't available (`0x4F6B4F`); Outlook 2016's no longer checks InfoPath ([the open questions](#appendix-open-questions), question 8).
  * **May this element be used** (`+0x28`, `0x1410258E0`; Outlook 2013: `+0x18`). As in Outlook 2013: it refuses `0x013F`, and with a non-zero argument also the elements whose Outlook 2002 field is set (getter at `+0x20`, `0x14017BB70`, call at `0x1410258F7`).
  * `+0x30` (`0x14102597C`): the "permanently delete it" (`0x014A`) check, which asks with message `0x380052` (`0x1410259AE`).
  * **Available** (`+0x50`, `0x141025950`; Outlook 2013: `+0x2C`). It still checks only "mark it as *importance*" (`0x0137`, `0x1410257D0`) and the retention policy (`0x0153`, `0x140FBC7E0`). For `0x0137`, Outlook opens the store with flags `0xB9` (`0x141025835`) and offers the action only when the store doesn't support `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (test `0x1400685F8`, which queries for it at `0x14006863A`).
  * **Version needed** (`+0x58`, `0x141027978`). The same table as Outlook 2013's, which, unlike Outlook 2010's, no longer lists the relevance elements `0x00ED` and `0x0145` ([§2.7](#27-elements)).
* **The wizard's element list** (`0x1410385B8`) asks "may this element be used" (`0x14103863E`) and then the hide test (`0x141038689`), as in Outlook 2013 ([the open questions](#appendix-open-questions), question 8).
* **Parameter factory** (`0x141025B7C`). Now a tree of comparisons on the kind at `+0x10` of the definition (Outlook 2013: a jump table on `+0xC`). The kinds fall into the same groups as in Outlook 2013: kinds 1–`0x2B` each have their own case, apart from kinds `0`, `3`, `0xB`, `0xD`, `0x1C` and `0x29`, which take the default case (`0x141026339`), and kinds `0x18`–`0x1B`, which share one case (`0x141026256`) that raises the debug assertion and then creates the plain String class (`0x141026330`). No new kind.
* **Parameter classes.** Each kind's class was found from its factory case through the constructor and vtable, and its serializer (slot `+0x8`) compared with Outlook 2013's: every class writes the same fields in the same order, with the same version checks. The base class's `Serialize` (`0x141015E60`) writes Reserved with the `u32` helper (`0x14029B7F0`); the String class (`0x141015F34`) writes Reserved and then the String (`0x14101E91C`). The folder class (`0x14102A53C`) writes SecondaryStore from 970718 (`0x14102A632`). Kind `0x11`'s case calls the IsCondition setter with `1` (`0x141025F92`); kind `0x0C`'s doesn't.
* **Document properties.** The list serializer (`0x141028340`) makes the same MAPI calls below 1000000 (`HrConvertSPropValues` at `0x1410284AA`, `OLMAPI32.DLL` ordinals 174 and 172 at `0x1410284D9` and `0x141028506`). The item serializer (`0x141006944`) writes the same fields: Unknown1 is now at `+0x40` and MatchIfMissing at `+0x54`, written from 970102 (`0x141006EBA`), and `PT_UNICODE` is still changed below 1000000 (`0x141006CC4`). The constructors still set Unknown1 to `1` (`0x141005DCE`, `0x1410064D5`, `0x14100658A`).

### 11.3 Exchange server rules

* **Actions** (switch at `0x14101FD78`): the same twelve as Outlook 2013, in the same groups: `0x012C` ("move it to the *specified* folder") with `0x0134`, `0x012D` ("delete it"), `0x012E` ("forward it to *people or public group*") with `0x0135`, `0x0139` ("move a copy to the *specified* folder"), `0x0142` ("stop processing more rules"), `0x0144` ("redirect it to *people or public group*"), `0x0146` ("have server reply using *a specific message*"), `0x0147` ("forward it to *people or public group* as an attachment"), `0x0152` ("clear message's categories") and `0x0153` ("apply retention policy: *retention policy*"). The retention action still builds two `OP_TAG` actions, for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0x141023936`, `0x14102394C`).
* **Reading server rules back** (`0x1410071DC`). An `OP_TAG` on `PR_POLICY_TAG` still becomes `0x0153` (`0x14100758F`, `0x1410075BC`), with the rule raised to `0x140000` (`0x141007617`). The Keywords tag still becomes `0x0152`, with the rule raised to 1200000 (`0x14100756F`).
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

* **Condition switch** (from `0x140FFF537`). A tree of comparisons instead of Outlook 2013's jump table. Every ID from `0x0064` to `0x021F` falls into the same group as in Outlook 2013: 68 groups, including the shared case of `0x00E7` and `0x00E9`–`0x00ED` (`0x140FFF877`), which only calls the debug assertion helper (`0x140254FE0`) and then takes the default case. The InfoPath elements keep their own cases (`0x00F4`: `0x140FFFA0A`; `0x0218`: `0x140FFFEFD`), but the form test both cases call (`0x14001DA48`) is now a stub that always returns `1`. Outlook 2013's called a real test (`0xEE9508`, from its case at `0xEDE5BF`), which compares the message class with each parameter's. So in Outlook 2016 RTM "of the *specific* form type" never matches, and its exception never excludes a message. (This corrects the earlier note here, which compared only the groups.) Outlook 2019 folds the two cases into the default case and the case of `0x0064` ([§12.5](#125-running-client-rules)).
* **Action switch** (`0x141000112`, `0x012C`–`0x0153`, table `0x1410008E0`). The same groups as Outlook 2013. `0x012F`, `0x0146` share one case (`0x14100048A`), as do `0x0141`, `0x0143` and `0x0145` (`0x14100032F`). `0x0134`, `0x0135`, `0x013D`, `0x013F`, `0x0140`, `0x014D` and `0x014E` take the default case (`0x1410007D5`), so "perform a custom action" still doesn't run. "Start *application*" (`0x0149`, `0x1410006AB`) and "run *a script*" (`0x014B`, `0x1410006E0`) still have their own cases.
* `HrCleanupDAM` (`0x141001D74`, named by its debug messages) is unchanged. It reads `0x0E2E0003` (`0x141001E62`). When bit `0x1` is clear, it sets bit `0x2` (`0x141001ED8`), runs the deferred actions (`0x141002BB8`) and clears the bit again.
* **The run** (`0x141000BE0`, reached through `0x141000FD8`) asks whether the rule can run on the server (`0x14101A730`), reads the online bit of the MAPI offline state (`0x14012D1A0`, through `0x1400596AC` and `0x1400596D0`), and makes the move-or-copy check (`0x141016800`), in that order. The action loop sets RunError after each action through rule method `+0x90` (`0x140FFF1BA`, method `0x14101A8A8`).
* **Event test** (`0x14100E0C4`): the run mode is at message `+0x190`; event bit `0x1` matches modes `0` and `4`, bit `0x4` modes `2` and `4`.
* **Triggers.** The run entry (`0x141000FD8`) has four callers, as in Outlook 2013, and each builds the run's context (`0x140FFEE8C`) with the same mode: new mail `0` (`0x140649C54`), a sent message `2` (`0x1405374C3`), deferred action messages `0` or `4` (`0x1410037B7`–`0x1410037BF`) and the folder run `4` (`0x141063FBE`).
* **Deferred actions.** The retest (`0x141000980`, called after the ServerRuleId match) retests the client-only conditions and exceptions other than `0x00EF`, and the RSS ones `0x00F5`, `0x00F7`, `0x0219` and `0x021B`. The Run Rules Now folder run has the same trace tags as Outlook 2013's (`0x141063580`, `0x141063AC0`).
* **Condition tests.** Words (`0x141014750`, `Mso30Win32Client.dll` ordinal 43 with mode `1`); account (`0x14100EB68`, by the account's property `0x00030003`); address book (`0x141011CE0`, with `PR_SENDER_EMAIL_ADDRESS_W`, `PR_EMAIL_ADDRESS_W` and `PR_ADDRTYPE_W`); Alert E-mail (`PR_TRANSPORT_MESSAGE_HEADERS_W` searched with `wcsstr`, `0x14100EB3A`).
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
* **Unsafe actions** (new). The update reads the registry value `EnableUnsafeClientMailRules` under Outlook's `Security` key (descriptor `0x1417F4148`, kept at `0x141E6F468`). It reads it once and caches the result (`0x141045603`, cache at `0x141E8EEC4`). RTM has no such value. The definition method "may this element be used" (`0x1410455C4`) now refuses "start *application*" (`0x0149`) and "run *a script*" (`0x014B`) unless the value is non-zero, as well as "perform a custom action" (`0x013F`) as before. Outlook 2010's later updates did the same ([§9](#9-outlook-2010), [Running §6](Running.md#6-unsafe-actions)).
  * **In the wizard**, the element list (`0x141058C50`) asks this method first (`0x141058CD6`) and leaves out an element it refuses, even when the rule already contains it. So the wizard no longer offers either action.
  * **In the rule serializer** (`0x14103939C`), rule method `+0x30` (`0x141036450`) checks every element of the rule with "may this element be used" and argument `0`. When saving, a rule that fails is written with RunError `1` (`0x141039647`). When loading, a rule that fails gets its RunError bit set (`0x141039BB8`, through the new rule method `+0x98`, `0x14103A490`). The rule vtable (`0x141710F00`) has one more slot than RTM's, for that setter. The serializer writes the same fields.
  * **A new definition method** (`+0x30`, `0x141045678`) returns true for exactly `0x013F`, `0x0149` and `0x014B`, which it picks out with the bit mask `0x1401`. The definition vtable (`0x141712560`) has one more slot than RTM's for it. Its callers were not traced in the update. In Outlook 2019 the method (`0x141586690`) is called by a routine that finds a rule's unsafe elements (`0x141572978`, [§12.3](#123-definitions-and-parameters)).
* The rest of the update was not compared.

### 11.8 Unchanged from Outlook 2013

These were checked and are the same as in Outlook 2013:

* **Format:** the G0 test, the cap at `0x140000`, the header's fields and the version checks on the footer, the rule fields and their state bits, the serializer modes, rules kept unparsed above `0x140000`, the Download Options rule, the element reader, the save loop and Export Rules' four types ([§11.1](#111-format)).
* **Element definitions**, the **parameter kinds and classes**, the **availability** tests for `0x0137` and `0x0153`, and the version-needed table ([§11.2](#112-definitions-and-parameters)).
* **Server rules:** the actions, the read-back of `0x0152` and `0x0153`, the removal of `#NET` rules, the provider name, ServerRule and ServerRuleId, the timestamp comparison, the Flags copied from provider data, and the Exchange assistants ([§11.3](#113-exchange-server-rules)).
* **Running rules:** the condition and action groups, the run's checks, RunError after each action, the event test, deferred actions, `HrCleanupDAM` and the condition tests ([§11.4](#114-running-client-rules)).
* **The dialogs** and element texts ([§11.6](#116-rules-and-alerts-dialogs)).

Also checked: the four triggers and their modes, the server form of `0x00DC`, the parameter base class's vtable (no getter or setter for Reserved), and the follow-up action, the document-property dialog and the matcher, each compared with Outlook 2013's by their reachable code (trace tags, constants and branches).

## 12. Outlook 2019

The ISO (`Microsoft.Office-x64.v2019.iso`) is not a Microsoft image either. It is a repack of 64-bit Office 2019 with an "activator", which was not run. Nothing from it was run. Office 2019 installs through Click-to-Run, so the files are not in cabinets. They are stored in `Office/Data/16.0.12026.20320/stream.x64.*.dat`, and the platform manifests (`Stream.Platform*.man.xml`) list each file's pieces as `<Range>` entries. Each entry gives the piece's offset and length in the file and in the stream, and the SHA-256 of the stored bytes. Each file was rebuilt from its ranges, inflating the ones stored with zlib. Every range's hash and the hash of the whole file matched the manifest, and every file carries a valid Microsoft Authenticode signature. The findings come from `OUTLOOK.EXE` 16.0.12026.20320 (4 October 2019), `OLMAPI32.DLL`, and the English resources `OUTLLIBR.DLL` and `MAPIR.DLL`. The license names in the stream mention `Outlook2019R` (retail).

`OUTLOOK.EXE` is again an x64 image based at `0x140000000`, but every address differs from Outlook 2016's. Functions were matched to Outlook 2016's in the same way as before: by their ULS trace tags, which are the same as Outlook 2016's, by their constants and strings, and by comparing the code reachable from them. Each switch was compared by sending every ID through both versions' code. Virtual calls now go through Control Flow Guard: the code loads the slot (`mov rax, [rax + slot]`) and calls a guard routine (`call [0x141BA98A8]`). `MSO.DLL` is split differently again. The delay imports are `MSO.dll`, `Mso98Win32Client.dll`, `mso40uiWin32Client.dll`, `Mso30Win32Client.dll` and `Mso20Win32Client.dll`, and the ordinals have changed: the 4-character compare is now `Mso30Win32Client.dll` ordinal 1357 (Outlook 2016: 114).

Outlook 2019 reads and writes the same layout as Outlook 2016. It still writes stamp `0x140000`, and no code uses `0x150000`. What changed: the header's Inbox Assistant fields and the footer's Unknown are now kept as `0` or `1` ([§12.1](#121-format)); a second hidden message, `IPM.RuleOrganizer.ClientRules`, read and written in a new serializer mode `8`, behind two feature flags ([§12.2](#122-the-clientrules-message)); new ServerRuleIds fill gaps first, and a rule without one is matched to its server rule by `PR_RULE_SEQUENCE` ([§12.4](#124-exchange-server-rules)). The unsafe-action checks of Outlook 2016's 2021 update are already here ([§12.3](#123-definitions-and-parameters)). [§12.8](#128-unchanged-from-outlook-2016) lists what was checked and found unchanged.

### 12.1 Format

* **Version table** (`0x141E9A4C0`): 970102, 970812, 980413, 1000000, 1100000, 1200000, `0x140000`, `0x150000`, then `0`, as in Outlook 2010–2016. No code uses `0x150000`. The only `0x160000` constants (`0x140427C50`, `0x14113718A`) are in code that has nothing to do with rules.
* **Header** (load `0x141573DD4`, trace tag `0x6F756F65` at `0x141573E4A`; save `0x141574EF8`; copy `0x141573618`). The loader reads the same fields in the same order as Outlook 2016's. A first u32 with a top-four bit set is G0, read as 970102 (`0x141573E61`); a stamp above `0x140000` is read as `0x140000`. WriterVersion is at `+0x74`, and the loader recomputes its index when needed (`0x141573F02`–`0x141573F24`). It discards Unknown1 and the two server settings, and keeps Unknown2 (`+0x3C`), Unknown3 (`+0x40`), ClearCategoriesRuleCreated (`+0x34`), ExtraData from 1000000 (`+0x80`) and the footer Timestamp (`+0x44`, `0x14157422A`). It reads TemplateDirectory only up to 260 characters (`0x104`). Two things changed:
  * **The Inbox Assistant fields are now bytes** (`+0x38`, `+0x39`). The loader stores `1` for any non-zero value and `0` otherwise (`0x14157401A`, `0x141574047`), and the saver writes them back as `0` or `1` (`0x1415751B3`, `0x1415751EB`). Outlook 2016 kept them as 32-bit fields and wrote back what it read.
  * **The footer's Unknown is now a byte** (`+0x48`). The loader stores `1` for any non-zero value (`0x141574277`) and the saver writes `0` or `1` (`0x14157544D`).
  * The saver still writes Unknown1 and both server settings as `0`. The copy routine copies every header and footer field, ExtraData included (`0x141573764`).
  * A search of the rules code for functions that use `+0x3C`, `+0x40` or `+0x48` together with WriterVersion (`+0x74`) found only the loader, the saver, the copy routine and the constructor. So Outlook 2019 also only preserves Unknown2 and Unknown3, and the footer's Unknown, apart from making it `0` or `1`.
* **New rules** get `0x0190` ("apply this rule *after the message arrives*") and then `0x0064` ("for each *message*") first, each with value `1` (`0x141573BCC`: `0x141573BED`, `0x141573C3D`; the same 12 callers as the rule constructor).
* **New profiles** (constructor `0x140343A30`) get stamp `0x140000` (`+0x70`), WriterVersion index 0 (the index of stamp `0`, `0x140343AC1`), both Inbox Assistant fields `1` (one 16-bit store of `0x101`, `0x140343A6B`), and `0` for everything else (the object is zeroed when allocated).
* **Rule** (`0x141575B24`). The same fields in the same order. The state is at `+0x94` (Enabled `0x8`, RunError `0x10`) and VersionStamp at `+0x90`. New rules start at 1000000 with state `9` (`0x141571D91`, `0x141571DC6`). The serializer splits the name at the first tab (`wcschr`, `0x141575C15`), writes ServerRule (`+0xAC`, `0x141575D76`), writes Flags (`+0xA8`) from 970812 (`0x141575D9C`), and writes ServerRuleId (`+0x98`) from 1000000 or in mode `0`. Rules above `0x140000` are kept unparsed. The Download Options rule has no element list only at exactly 1100000 (`0x1415760BC`). Errors in rules with Flags `0x1`/`0x2` are tolerated (`0x1415760CE`). **New:** loading in mode `2` or mode `8` clears ServerRuleId and sets the rule's server sequence (`+0x9C`, [§12.4](#124-exchange-server-rules)) to −1 (`0x141575DFC`–`0x141575E09`). Outlook 2016 cleared ServerRuleId in mode `2` only.
* **Rule list** (`0x141576340`). In modes `0` and `8`, it writes every rule except those with state bit `0x20` or `0x40` (`0x1415763C7`), as Outlook 2016 does (`0x14101A0A3`). In other modes it gives each rule the target stamp for the length of the write and leaves out the rules that can't be written at it. When loading in mode `8`, it keeps only the rules that the test `0x141572A4C` rejects (`0x14157662E`, [§12.2](#122-the-clientrules-message)).
* **Elements** (`0x141579690`): at 970812 at most one parameter (`0x14157973D`); `0x00EA` is read as `0x00EB` (`0x141579830`); any other unknown ID fails with `0x00380069` (`0x141579860`). The element list (`0x1415754C0`) writes `0xFFFF` and the class name for the first element (`0x1415755F1`), `0x8001` for the others (`0x14157572C`), and the null tag for an empty slot (`0x14157555D`).
* **Saving** (`0x1415742B8`). The save loop deletes a rule when its state bit `0x2` is set (`0x1415744E4`), when the junk-mail test (`0x1415769E8`: Flags `& 0x38`, or condition `0x00E9`, `0x00EB` or `0x00EC`) matches, or when its name starts with `#NET` (`0x141574509`–`0x141574514`, through `Mso30Win32Client.dll` ordinal 1357).
* **Modes.** The store's rules are loaded in mode `0` (`0x1407CFC45`) and saved in mode `0` (`0x14157467C`). Import Rules loads in mode `2` (`0x1415AB17A`, after `OpenStreamOnFileW`) and Export Rules saves in mode `4` (`0x1415AAE6B`). **New:** the `ClientRules` message is saved in mode `8` (`0x141574A8D`) ([§12.2](#122-the-clientrules-message)).
* **Export** (`0x1415AAAD0`). Four file types, as before: 970812, 980413, 1000000, and the stamp at WriterVersion's index, capped at `0x140000` (`0x1415AAD02`). It has the same five trace tags as Outlook 2016's and the same messages, including the one for an incomplete description (`0x38003F`, `0x1415AAB60`) and `0x380030` (`0x1415AACBF`). Where Outlook 2016 calls its `#NET` name test and a debug assertion (`0x14101A668`), Outlook 2019 inlines the test and calls the assertion through `Mso20Win32Client.dll` ordinal 154 (`0x1415AABC0`–`0x1415AABCF`).
* **Upgrades.** The upgrade routine (`0x141576E84`) has `0x140000` built in. A routine calls it (`0x1415A3A90`), and a test next to it checks whether WriterVersion is `0x140000` or above (`0x1415A3A74`). **[Inferred]** These are "Upgrade Now" and the test that disables it, as in Outlook 2016. The prompt for rules below 1000000 (`0x1415C2AB8`, message `0x390030` at `0x1415C2B04`) works as before: Yes (`6`) raises the rules, and Cancel fails with `MAPI_E_USER_CANCEL` (`0x80040113`). It has three callers.
* **No migration of older rules** and **no "Clear categories" rule**: `OUTLOOK.EXE` has neither the `.RWZ` name nor `AcceptCategories`.

### 12.2 The ClientRules message

Outlook 2019 knows a second rules message class, `IPM.RuleOrganizer.ClientRules` (`0x141B7DF68`), next to `IPM.RuleOrganizer` (`0x141B7DF88`). The routine that searches a store for its rules message (`0x1402B3050`) looks for the `ClientRules` class instead when bit `0x20` of its flags is set (`0x1402B30D1`, `cmove` at `0x1402B30E3`). The message is read and written with the same stream format, in serializer mode `8`. Everything about it depends on two feature flags, `0x45` and `0x46`, which Outlook asks through `OLMAPI32.DLL`'s `FIsFeatureEnabled` (`0x18007ED50`, which takes IDs up to `0x2AF`).

**The feature flags.** `OLMAPI32.DLL` keeps one 32-byte record per feature ID in a static table at `0x180637FB0` (`0x2B0` records, `0x5600` bytes). A record holds a flags word (`+0`), an optional callback (`+0x8`), the feature's name as a UTF-16 string (`+0x10`) and a second ID (`+0x18`, `0xFFFFFFFF` for none). The feature object's constructor (`0x1800F5FB8`) points at this table and copies each record's flags word into a cache (`0x1800F6094`–`0x1800F60BA`). The lookup (`0x18007EE80`) returns a cached answer if it has one. Otherwise it asks Office's settings for the feature by name (`0x180083D4C`, through `Mso20Win32Client.dll` ordinal 2477, the same getter `OUTLOOK.EXE` uses for `EnableUnsafeClientMailRules`). The setting's default comes from bit `0x1` of the flags word: the descriptor's default method (`0x180131F40`) returns `flags & 1`, and a feature without a name gets `flags & 1` directly. The two records Outlook uses are:

| ID | Record | Name | Flags | Default |
|---|---|---|---|---|
| `0x45` | `0x180638850` | `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` | `1` | on |
| `0x46` | `0x180638870` | `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` | `0` | off |

Neither record has a callback or a second ID. So, unless Office's settings say otherwise, Outlook 2019 runs with `0x45` on and `0x46` off: it writes rules to the server through the new routine below, but it doesn't use the `ClientRules` message. Where Office's settings come from (the registry, or configuration Office downloads) wasn't traced.

**Which rules go where.** A test (`0x141572A4C`) says whether a rule belongs on the server. It returns true when the rule's stamp is above `0x140000` (`0x141572A5E`), when its event (`0x0190`) has bit `0x1`, "after the message arrives" (`0x141572A65`), or when the rule can run on the server (`0x141576A80`, the same test as Outlook 2016's `0x14101A730`). So it returns false only for a rule that doesn't apply to received messages and can't run on the server, in practice a rule on sent messages.

**Writing to the server** (method `+0x30` of the server-rules object, `0x1415833E0`).

* With feature `0x45` off, Outlook calls the routine it used before (`0x141584D30`).
* With `0x45` on, it walks the rules itself (`0x141583EF3`). A rule that fails the test above is not sent to the server (`0x141583F05`). A rule with state bit `0x2` is skipped. A disabled rule (state bit `0x8` clear) is skipped too, unless both features are on: then it is sent to the server like the others, and the method reports bit `0x40` to its caller (`0x141583FD6`). Outlook 2016's routine (`0x1410243C0`) picks the same rules: enabled ones that pass the same test (`0x14102454B`–`0x141024571`). So with only `0x45` on, the same rules go to the server as before; how the new routine sends them (it passes `1` or `2` to `0x14157F34C`) wasn't traced further.
* With both features on, the method also reports bit `0x20` (`0x1415834B3`).

**Saving** (`0x1415742B8`). The save routine first calls the comparison routine `0x1402B3F38` ([§12.4](#124-exchange-server-rules)), which passes on the bits above (`0x14157448A`).

* **Bit `0x40`:** instead of writing the `IPM.RuleOrganizer` message, Outlook deletes it (`0x141574550`). The routine it calls (`0x141573980`) finds the rules messages, collects their `PR_ENTRYID` (`0x0FFF0102`), and calls `IMAPIFolder::DeleteMessages` (vtable slot `+0xA8`, `0x141573A6A`).
* **Bit `0x20`** (`0x14157496B`): Outlook opens or creates the `ClientRules` message (`0x1402B2EDC`, flags with `0x20` added at `0x141574982`), writes the rules to a virtual stream (`CreateVirtualStream`, `0x141574A1E`) with the header saver in mode `8` (`0x141574A8D`), and copies the stream to the message. Mode `8` writes every rule, as mode `0` does.

**Loading.**

* The routine that loads a store's rules (`0x1402B2BB0`) first looks for `IPM.RuleOrganizer`. If that fails with `MAPI_E_NOT_FOUND` and both features are on, it looks again for `ClientRules` (`0x1402B2E04`–`0x1402B2E81`).
* The `ClientRules` loader (`0x141576B18`) opens the message with flags `0x21` and loads it in the mode its caller asks for.
* When the server wins the timestamp comparison, Outlook deletes its rules, loads `ClientRules` in mode `8`, and then reads the server's rules ([§12.4](#124-exchange-server-rules)). Mode `8` keeps only the rules that fail the test above, and clears their ServerRuleIds.
* When the local side wins and Outlook has no rules, it loads `ClientRules` in mode `0` (`0x1407D0587`).

**[Inferred]** With both features on (not the default), the server's rules table holds every rule that applies to received messages, enabled or not, and the `ClientRules` message holds a full copy from which Outlook takes back only the rules the server can't hold. Once a disabled rule has gone to the server, Outlook no longer needs the `IPM.RuleOrganizer` message and deletes it. The routine that creates a rules message (`0x1402B2EDC`, cold part `0x1407CFCB0`) sets `PR_MESSAGE_CLASS` to either class (`0x1407CFCF3`–`0x1407CFD04`) and `PR_SUBJECT` to `Outlook Rules Organizer` (`0x141E9A6A0`, `0x1407CFD13`), so both messages have that subject.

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
* **Parameter classes.** For each kind, the class's `Serialize` (vtable slot `+0x8`) was found through its factory case, and the fields it writes were compared with Outlook 2016's. Every class writes the same fields in the same order: the `u32` helper is now `0x1404104E0` and the String helper `0x14157B3C4`, and the base class's `Serialize` is inlined, so each class writes Reserved itself. The only version checks are the folder class's SecondaryStore from 970718 (`0x14158AC20`) and the document properties' 1000000. The retention-policy class (`0x14158C7E0`) and the routine it calls to look a policy up by its GUID (`0x141511A10`) have the same shape as Outlook 2016's (`0x14102C5E4`, `0x140FBF6D8`).
* **Document properties.** The list serializer (`0x141588E70`) makes the same calls below 1000000 (`0x141589025`: `HrConvertSPropValues` at `0x141589068`, `OLMAPI32.DLL` ordinals 174 and 172 at `0x141589097` and `0x1415890C4`). The item serializer (`0x141562990`, vtable `0x141E06E00`) has the same 21 trace tags as Outlook 2016's, keeps Unknown1 at `+0x40` and MatchIfMissing at `+0x54`, writes MatchIfMissing from 970102 (`0x141562E13`), and still changes `PT_UNICODE` below 1000000 (`0x141562CF5`). The constructors still set Unknown1 to `1` (`0x14156205B`, `0x1415625F8`, `0x14156269A`).

### 12.4 Exchange server rules

* **Actions** (switch at `0x14157FF94`, in the server-rule builder `0x14157FC10`): the same twelve actions in the same eleven groups as Outlook 2016. The retention action still builds two `OP_TAG` actions, for `PR_POLICY_TAG` and `PR_RETENTION_PERIOD` (`0x141582930`, `0x14158294E`).
* **Reading server rules back** (`0x14156314C`). An `OP_TAG` on `PR_POLICY_TAG` still becomes `0x0153` (`0x14156355F`, `0x1415635BD`), with the rule raised to `0x140000` (`0x141563623`), and the Keywords tag `0x0152` (`0x141563513`), with the rule raised to 1200000 (`0x14156353F`). One branch is gone. Outlook 2016's routine had a fifth argument that, when set, turned any `OP_TAG` straight into `0x0131` ("flag message for *action in a number of days*", `0x141007385`–`0x1410073AD`). Outlook 2019's routine has no such branch and never creates `0x0131`: an `OP_TAG` goes straight to the tag tests (`0x141563312`). In Outlook 2016 that branch is dead code. The argument comes from the rebuild routine (`0x141021414`, its sixth argument), which gets it from the fourth argument of the server-rules method `+0x30` (`0x141021CE8`, passed on at `0x141021F32`). That method's only caller is the routine for "the server wins" (`0x141016620`), which passes `0` (`0x141016663`); the other routines that create a server-rules object (`0x141047B90`, `0x141047FE4`) don't call it. So no version since at least Outlook 2016 turns an `OP_TAG` into `0x0131`, and removing the branch changes nothing.
* **Rebuilding a rule from a server rule** (`0x141580D28`). It takes ServerRuleId from offset 4 of the provider data (`0x141580E94`), Enabled from bit `0x1` of `PR_RULE_STATE` (`0x141581007`–`0x141581015`), sets ServerRule to `1` (`0x14158101C`), and adds "stop processing more rules" for `ST_EXIT_LEVEL` (`0x10`, `0x141581023`), as Outlook 2016 does. Two things changed:
  * When the provider data has no ServerRuleId, it keeps the server rule's `PR_RULE_SEQUENCE` (`0x66760003`) in the rule's sequence field (`+0x9C`, `0x141580EAC`–`0x141580EB8`); otherwise that field is −1.
  * It still copies Flags from offset `0x18` of the provider data (stored at `0x141581128`), but now copies at most 4 bytes (`0x141580DC3`–`0x141580DE7`). Outlook 2016 copied `cb` − `0x18` bytes into a 4-byte variable (`0x14102151C`), however long the provider data was.
* **Matching local rules with server rules** (`0x141577E80`): by ServerRuleId at offset 4 of the provider data (`0x141577FCA`), or, for a rule whose ServerRuleId is `0`, by `PR_RULE_SEQUENCE` against the sequence field (`0x141577FE5`–`0x141577FEF`). After Outlook saves such a rule to the server, it stores the sequence the server gave it (`0x1415848A2`). The sequence field is never written to the file.
* **ServerRuleId** (allocator at `+0x128` of the rules object: next number at `+0x130`, set of free ranges at `+0x138`). The read pass (`0x140245754`, cold part `0x14078F000`) starts the newest timestamp at "none" (`0x140245626`), sets the next number to `1` (`0x140245635`), empties the free set (`0x140245640`), removes the `#NET` rules (`0x1415778F8`), and records every ID it finds (`0x14157E390`), splitting the free ranges so that the numbers between used IDs stay free. The builder (`0x14157FC10`) gives a new rule the lowest free number first (`0x141580271`–`0x1415802AB`), and otherwise the next number, which it then increases (`0x1415802E4`). If the result is `0`, it sets the rule's sequence field to −1 (`0x1415802F7`). Outlook 2016 always took the next number after the highest ID, so gaps left by deleted rules were never reused.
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
* **The run** (`0x14155D0A8`, reached through `0x14155D420`) has the same six trace tags in the same order as Outlook 2016's. One message ID that it formats with the rule's name changed, from `0x370058` to `0x37005C` (`0x14155D20B`). It makes the same three checks in the same order: whether the rule can run on the server (`0x141576A80`, `0x14155D1BE`), the online bit (`0x2`) of the MAPI offline state (`0x140112DC0`, through `HrCreateOfflineObj`; test at `0x14155D1D0`), and whether the rule moves or copies the message (`0x1415728B0`, `0x012C` or `0x0139`). It then skips disabled rules (`0x14155D1EA`).
* **RunError.** After the action loop (`0x14155C604`) returns, `0x14155B7B0` sets RunError when the result isn't `0` and clears it otherwise, and turns the rule off on failure (`0x14155B80E`–`0x14155B82E`). Outlook 2016 does the same through rule methods (`0x140FFF1BA`).
* **Triggers.** The run entry (`0x14155D420`) has four callers. Each builds the run's context (`0x14155B210`) with the same mode as before: new mail `0` (`0x14071BB3E`), a sent message `2` (`0x14050FBC3`), deferred action messages `0` or `4` (`0x14155F966`–`0x14155F96F`), and the folder run `4` (`0x1415C4AA3`).
* **Event test** (`0x14156A5C0`): the same code, with the run mode at message `+0x190`.
* **Deferred actions.** The retest (`0x14155CEAC`) has the same trace tags and still exempts `0x00EF`, `0x00F5`, `0x00F7`, `0x0219` and `0x021B`. `HrCleanupDAM` (`0x14155E098`) has the same four trace tags. The routine that handles a deferred action message (`0x14155F5AC`) rebuilds the rule from the message's provider data (`0x14155F79B`) and goes on only for rules from 1000000 to `0x140000` (`0x14155F7A8`–`0x14155F7BC`), as Outlook 2016 does (`0x14100365E`). After the retest, if the rebuilt rule ended up disabled (`0x14155F927`), Outlook looks for the first enabled local rule with the same ServerRuleId (`0x141573AD0`, compare at `0x141573AEB`), turns it off, sets its RunError and saves the rules, as Outlook 2016 does (`0x141017B30`). This lookup uses only ServerRuleId, not the server sequence ([§12.4](#124-exchange-server-rules)).
* **Condition tests.** Words (`0x141570780`, now `Mso30Win32Client.dll` ordinal 538 with mode `1`, `0x1415708B8`); account (`0x14156B034`) and address book (`0x14156E144`), with the same trace tags; Alert E-mail (`0x14156AF88`: `PR_TRANSPORT_MESSAGE_HEADERS_W`, `0x007D001F`, searched with `wcsstr`). The form test for `0x00E4` ("uses the *form name* form", `0x14156F08C`) has the same trace tag and structure as Outlook 2016's (`0x141012CF0`): it compares the message class (`+0xF8`) with each form's class. The document-property matcher (`0x14156EB5C`) has the same trace tags and reads MatchIfMissing in the same place; its new constants come from a helper Outlook 2016 calls and Outlook 2019 inlines.
* **Follow-up action** (`0x14156E680`): the same 13 trace tags as Outlook 2016's, and the same property slots and values. Only one error path moved to the function's cold part.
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

Outlook 2021 reads and writes the same format as Outlook 2019, and nearly all of its rules code is the same. What changed: **the `ClientRules` behaviour is now on by default** ([§13.2](#132-the-clientrules-message)); the server write gained two steps for rules whose server copy has no ServerRuleId and for rules that are being removed ([§13.4](#134-exchange-server-rules)); and Outlook logs more diagnostic events.

### 13.1 Format

* **Version table** (`0x141F33CA0`): the same eight stamps, then `0`. No code uses `0x150000`.
* **Unchanged code.** These have the same trace tags, constants and branches as Outlook 2019's: the header loader (`0x14158E8F0`, tag `0x6F756F65` at `0x14158E95C`; so the G0 test, the cap at `0x140000`, the Inbox Assistant bytes and the footer's Unknown kept as `0`/`1`, and the footer's version checks are all unchanged), the saver (`0x14158F60C`), the rule serializer (`0x141590224`), the element reader (`0x14159A3E0`), the rule list (`0x141590A10`, with the mode-`8` filter), the element list writer (`0x14158FBC0`), the copy routine (`0x14158E17C`), Export Rules (`0x141596E90`, cap at `0x141597093`), the upgrade routine (`0x141591568`) and the below-1000000 prompt (`0x1415AFC2C`, message `0x390030` at `0x1415AFC78`, three callers).
* **New profiles** (constructor `0x1402D14EC`): both Inbox Assistant bytes `1` (`0x1402D1543`), stamp `0x140000` (`0x1402D1552`), WriterVersion index from stamp `0` (`0x1402D156C`), everything else `0`.
* **New rules** start at 1000000 with state `9` (`0x14158C9F9`) and get `0x0190` and then `0x0064` first (`0x14158E710`, `0x14158E731`).
* **Saving** (`0x14158EDC0`). The same loop: state bit `0x2` (`0x14158EFC7`), the junk-mail test (now its own function, `0x1415910EC`), and the `#NET` test (also its own function, `0x1415910C4`, still `Mso30Win32Client.dll` ordinal 1357). Bit `0x40` deletes the `IPM.RuleOrganizer` message (`0x14158E4F8`, `0x14158F00C`); the normal save is mode `0` (`0x14158F0F8`); bit `0x20` (`0x14158F297`) saves the `ClientRules` message in mode `8` (`0x14158F35F`).
* **Other uses of the header fields.** A search of the rules code for functions that use `+0x3C`, `+0x40` or `+0x48` together with WriterVersion (`+0x74`) found only the loader, the saver, the copy routine and the constructor. The other hits are UI code or pointer fields of other objects.
* `OUTLOOK.EXE` still has neither `.RWZ` nor `AcceptCategories`.

### 13.2 The ClientRules message

The mechanism is the one in [§12.2](#122-the-clientrules-message), with new feature IDs and new defaults.

* **Feature IDs.** Outlook 2021 asks `FIsFeatureEnabled` for `0x4E` and `0x4F`. A small helper (`0x1415BDDE0`) returns true only when both are on; it has seven callers, in the store load (`0x1407B22BA`) and the server write (`0x1415BB79B`, `0x1415BB7AF`, `0x1415BBC69`, `0x1415BC2DF`) among them. The server write also asks `0x4E` alone (`0x1415BB761`).
* **Their names and defaults.** In Outlook 2021's `OLMAPI32.DLL`, `FIsFeatureEnabled` (`0x1800937D0`) takes IDs up to `0x35F`. The feature table is at `0x180613F80` (set by the constructor `0x1800EC5A4`, at `0x1800EC5D2`). The lookup (`0x180093890`) builds a setting descriptor (vtable `0x18060EA60`) whose default method (`0x1801371E0`) returns `flags & 1`, and asks Office's settings through `Mso20Win32Client.dll` ordinal 2477 (`0x180093B31`).

  | ID | Record | Name | Flags | Default |
  |---|---|---|---|---|
  | `0x4E` | `0x180614940` | `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` | `1` | on |
  | `0x4F` | `0x180614960` | `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` | `1` | **on** |

  In Outlook 2019, ReliableUpdate was off by default. So **unless Office's settings say otherwise, Outlook 2021 uses the `ClientRules` message**: it sends disabled rules to the server too, deletes the `IPM.RuleOrganizer` message once one has gone, saves all its rules to `IPM.RuleOrganizer.ClientRules`, and loads that message when a store has no `IPM.RuleOrganizer` message.
* **Store load** (`0x1402D15DC`, cold part `0x1407B226C`). When the search for the rules message fails with `MAPI_E_NOT_FOUND` (`0x1407B22CE`), flag `0x20` isn't set yet (`0x1407B22D9`) and the helper returns true, it searches again with `0x20` added (`0x1407B231C`, through `0x1402D2524`). The rules-message search (`0x1402D1FC8`) and the routine that creates the message (`0x1402D2524`, `PR_MESSAGE_CLASS` from either class at `0x1407B2AF7`) are the same as Outlook 2019's.
* **The comparison's caller** (`0x1402D2378`) and the "server wins" routine (`0x14158D030`) are the same as Outlook 2019's.

### 13.3 Definitions and parameters

* **Definitions.** The 104 records are byte-identical to Outlook 2019's (tables from `0x141BC7C30`).
* **Definition methods** (vtable `0x141BC7BB8`, the same 15 slots as Outlook 2019's). Every method has the same code as Outlook 2019's: the hide test (`0x1415C88F0`), "any RSS feed" (`0x1415C88D0`), "may this element be used" (`0x1415C8800`), the unsafe-elements method (`0x1415C8910`, mask `0x1401` at `0x1415C891D`), the `0x014A` check (`0x1415C8960`), "available" (`0x1415C8930`) and "version needed" (`0x1415CA1B0`, which gives every ID the same value as Outlook 2019's). Only the method that loads an element's text (`+0x48`, `0x1415C96E0`) adds `0x7D0` to the string ID, a change in how resources are numbered.
* **The wizard's element list** (`0x14156B4A0`) asks "may this element be used" first (`0x14156B531`), passing the wizard's flag for a store without Exchange server rules (`+0x10C4`, set by the wizard's constructor `0x1415B1664` at `0x1415B1815` from the state test at `0x14155A113`, `0x141596CFB` or `0x14159829B`), then whether the rule contains the element (`0x14158D794`), whether it is available (`0x141590ED0`), and the hide test (`0x14156B57D`).
* **Parameter factory** (`0x1415C8AB8`, kind at `+0x10`, tree from `0x1415C8AD9`): the same 36 groups as Outlook 2019's. Every parameter class writes the same fields in the same order (`u32` helper `0x1404F4E60`, String class `0x141588B50`), and the folder class still checks 970718. Kind `0x1F` uses the String class (vtable `0x141DD4C80`), as in Outlook 2019.
* **Document properties:** the list serializer (`0x14155EFA0`) and the item serializer (`0x14156F500`) have the same trace tags and constants as Outlook 2019's.

### 13.4 Exchange server rules

* **Unchanged:** the server action switch (in the builder `0x1415B7EFC`, from `0x1415B8261`: the same eleven groups; the retention action's `OP_TAG`s at `0x1415BABD4` and `0x1415BABEE`), the read-back (`0x14157549C`: `0x0152` at `0x141575791` with 1200000 at `0x1415757BD`, `0x0153` at `0x1415757FB` with `0x140000` at `0x14157585C`; still no `0x0131`), the rebuild from a server rule (`0x1415B8F20`: Flags copied from offset `0x18` with the 4-byte cap at `0x1415B8FC1`, `PR_RULE_STATE` at `0x1415B8FF2`, the server sequence at `0x1415B9071`–`0x1415B907D`, ServerRule `1` at `0x1415B91E5`), the match (`0x1415924B0`), the provider data (`0x141591A5C`, `2` from 1000000 at `0x141591B8A`, the `#NET` assertion with tag `0x64336538` at `0x141591D03`), the read pass (`0x140369E14`), the timestamp comparison (`0x140369C60`; main-thread tag `0x6F787077` at `0x1407FFA65`, `E_ABORT` tag `0x35356567` at `0x1407FFB69`), the wizard's tests of state `0x10` (`0x14158B123`, `0x141595CE6`, `0x1415989C9`, `0x1415992AE`), Flags cleared on edit (control `0x3025` at `0x141596DB3`, clear at `0x141596DDD`), `ExchangeMailboxRules14` (`0x141594C6B`; still no `…15` or `…16`), and the TDX provider names (`0x141565EC8`, `0x141565EF0`).
* **ServerRuleId allocation** is now a function of its own (`0x1415B5370`): the lowest free number from the set of free ranges, otherwise the next number, which it then increases (`0x1415B53D3`). The builder calls it (`0x1415B851C`) and stores the result (`0x1415B852D`), setting the server sequence to −1 when it is `0` (`0x1415B8525`). That is the same rule as Outlook 2019's.
* **The server write** (`0x1415BB720`; Outlook 2019: `0x1415833E0`). The same frame: with `0x4E` off it calls the older routine (`0x1415BCA24`, `0x1415BB786`); with both features on it reports bit `0x20` (`0x1415BB7B8`); its loop skips a rule that fails the "belongs on the server" test (`0x14158D6D0`, the same code as Outlook 2019's `0x141572A4C`), and reports bit `0x40` for a disabled rule sent to the server (`0x1415BBC7F`). Two steps are new:
  * **Giving a server rule its missing ServerRuleId** (`0x1415BBE5F`–`0x1415BBF07`). When a rule matches a server rule whose provider data has ServerRuleId `0` at offset 4 (`0x1415BBE5C`), an Office setting is on (number `0x39728D`, read once through `0x140110788` and cached; `0x1415BDCFC`), and bit `0x2` of the state word Outlook passed in is set (`0x1415BBE6C`), Outlook takes a new number from the allocator (`0x1415BBEC9`), stores it as the rule's ServerRuleId (`0x1415BBED9`), builds the rule's provider data again (`0x141591FDC`) and sets bit `0x1` of the rule's state (`0x1415BBF07`). **[Inferred]** This repairs server rules that Outlook 2019 matched only by `PR_RULE_SEQUENCE`, so that they are matched by ServerRuleId again. A failure is logged with tag `0x23698388`.
  * **Rules being removed** (`0x1415BC04F`). A deleted rule (state bit `0x2`), or a disabled one when the two features aren't both on, used to be skipped. Now Outlook looks for its server rule (`0x1415BC066`); if there is one, it clears the rule's ServerRuleId and sets its server sequence to −1 (`0x1415BC090`–`0x1415BC097`), and builds the provider data again (`0x1415BC0A5`). A failure is logged with tag `0x23698389`.
  * Both steps log the rule's index, ServerRuleId and provider data as a diagnostic event (`0x141591880`: event `0x4FB6`, written only when a logging flag is set).
* **The server form of `0x00DC`** still uses the class name `IPM.Note.Rules.OofTemplate.Microsoft` (`0x141D06910`, referenced at `0x1415B7D17` in the builder's code).

### 13.5 Running client rules

* **Switches:** the condition switch (from `0x141561E08`, ID in `ecx`, `r14 = 1`) puts every ID into the same 66 groups as Outlook 2019's, InfoPath folded included; the action switch (`0x141562843`) the same 30 groups. "Start *application*" (`0x141562C37`) and "run *a script*" (`0x141562C5D`, handler `0x1415859CC`, the same code as Outlook 2019's; error `0x1E025C` at `0x141562C93`) keep their cases; `0x013F` and the other unhandled actions take the default case (`0x141562D47`).
* **The run entry** (`0x1415633C0`) has four callers, each building the context (`0x14156166C`) with the same mode: new mail `0` (`0x14156B3BE`), a sent message `2` (`0x1407B2889`), deferred action messages `0` or `4` (`0x1415677B2`–`0x1415677BB`), the folder run `4` (`0x1415B31E8`). Its test for an Exchange mailbox (`PR_MDB_PROVIDER`, `0x34140102`, equal to `pbExchangeProviderPrimaryUserGuid` `{C0A19454-7F29-1B10-A587-08002B2A2517}`, or an address type of `EX`; `0x14156352D`) is now inline; Outlook 2019 made the same test through `0x140330C10`.
* **The run** (`0x14156309C`) makes the same checks in the same order, with the same message ID (`0x37005C`, `0x1415631EF`). RunError is set as before (`0x141561AFC`).
* **New: action logging.** The action loop (`0x1415626E0`) logs a diagnostic event (`0x4FB9`) with the action's ID before running it (`0x14156274B`–`0x141562789`), when the same logging flag is set.
* **Unchanged:** the event test (`0x14157EADC`), the retest (`0x141562EDC`), the deferred-action handler (`0x141567490`) and its ServerRuleId match, `HrCleanupDAM` (`0x141566174`), the words test (`0x1415843E0`), the address book test (`0x141581FA0`), Alert E-mail (`0x14157F434`, `0x007D001F` at `0x14157F485`), the `0x00E4` form test (`0x141582E64`), the follow-up action (`0x14158249C`) and the document-property matcher (`0x141582960`, which calls the `FILETIME` helper again instead of inlining it).
* **The account test** (`0x14157F4F0`) still compares the account's property `0x00030003` (`0x14157F5F5`). Its lookup of the message's account gained a fallback (`0x14020DE54`, error tag `0x23650760`).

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

The files come from Microsoft's Click-to-Run CDN, as for Outlook 2021 ([§13](#13-outlook-2021)). Office LTSC 2024's channel (PerpetualVL2024, `7983bac0-e531-40cf-be00-fd24fe66619c`) names its current build in `Office/Data/v64.cab`: **16.0.17932.21140**. Its manifests are binary, in the format described in §13, and only the byte ranges of the four files were downloaded (about 24 MB of the streams' 3.2 GB). Every range's hash and every file's Authenticode signature checked out, and nothing was run. The files are `OUTLOOK.EXE`, `OLMAPI32.DLL` and `OUTLLIBR.DLL` 16.0.17932.21140 (built 7 November 2026) and `MAPIR.DLL` 16.0.17126.20014; `OUTLOOK.EXE` is again based at `0x140000000`.

Outlook 2024's code is arranged differently from Outlook 2021's: many small helpers are inlined and some functions are split, so several functions are larger or smaller than before. Functions were matched by their trace tags and compared by their reachable code and constants; where a 2021 function had become part of a larger one, the larger one was compared. The behaviour is the same as Outlook 2021's, with two exceptions: **the `ClientRules` features can no longer be turned off** ([§14.2](#142-the-clientrules-message)), and **the ServerRuleId repair no longer depends on an Office setting** ([§14.4](#144-exchange-server-rules)).

### 14.1 Format

* **Version table** (`0x142016258`): the same eight stamps, then `0`.
* **Header loader** (`0x140B2C6F0`). It now inlines the helper that reads each `u32` (hence its extra trace tags and the read errors `0x800300FD` and `0x80070057`), but reads the same fields with the same checks: the Inbox Assistant bytes kept as `0`/`1` (`0x140B2CAD4`, `0x140B2CB29`), the footer's Unknown as a byte (`0x140B2CBCA`), the footer's version checks (960723, 960820, 960925), TemplateDirectory capped at `0x104` characters (`0x140B2D154`) and ExtraData at `+0x80`.
* **The same code as Outlook 2021's:** the saver (`0x141747528`), the copy routine (`0x1417463A8`), the rule serializer (`0x14098A3E4`), the element list writer (`0x14098BEC0`), the rule list (`0x140989F78`), the save routine (`0x1417469A8`), Export Rules (`0x14174CE90`), the upgrade routine (`0x14174823C`, which has `0x140000` built in), the below-1000000 prompt (`0x141764CE0`, three callers, message `0x390030` at `0x141764D2C`) and the new-profile constructor (`0x140487C40`: both Inbox Assistant bytes `1` at `0x140487C80`). The element reader (`0x14098B790`) inlines more of its callees but makes the same checks: `0x00EA` read as `0x00EB` (`0x14098B819`), at most one parameter at 970812 (`0x14098BB81`), error `0x00380069` (`0x14098BBC8`). New rules start at state `9` (`0x14098B0BF`) and get `0x0190` and `0x0064` first (`0x14098A320`).
* `OUTLOOK.EXE` still has neither `.RWZ` nor `AcceptCategories`.

### 14.2 The ClientRules message

* **Feature IDs.** Outlook 2024 asks for `0x1000003E` and `0x1000003F`; a helper (`0x140B78230`) returns true when both are on. It has seven callers, among them the store load's retry with `ClientRules` (`0x1403D935E`, in `0x1403D9030`) and the server write. The server write also asks `0x1000003E` alone (`0x14176DE2A`).
* **Always on.** Outlook 2024's `OLMAPI32.DLL` no longer contains the names `RulesWizard.BatchedUpdate` and `RulesWizard.ReliableUpdate`. Its `FIsFeatureEnabled` (`0x180071D40`, then `0x180071DE0`) first looks the ID up in a table of four ranges (`0x18063BEC0`); an ID inside a range gets the answer of that range's own gate (`0x180071E92`–`0x180071F85`). `0x1000003E` and `0x1000003F` are in the range `0x10000000`–`0x100000BB`, whose gate is `0x28393C19`, and the gate routine (`0x180075580`) returns true for that gate at once (`0x18007559D`, `0x180075665`). So both features are always on in Outlook 2024, and Office's settings can no longer turn them off. **[Inferred]** The features were finished and the switch removed; Office keeps such features on through a gate that is always true.
* **The rest is unchanged:** the store load (`0x1403D9030`: on `MAPI_E_NOT_FOUND` at `0x1403D9372`, and flag `0x20` not set, it retries with `0x20` added at `0x1403D940C`), the rules-message search (`0x1403D9910`), the routine that creates the message (`0x1403D94C4`), the comparison's caller (`0x1403D9C0C`), "server wins" (`0x140B77F98`), and the save routine's bits `0x40` and `0x20`.

### 14.3 Definitions and parameters

* **Definitions.** The 104 records are byte-identical to Outlook 2021's (tables from `0x141FAA450` to `0x141FAB7A0`).
* **Definition methods** (vtable `0x141DC6A38`). The same as Outlook 2021's: the hide test (`0x14177A300`), "any RSS feed" (`0x14177A2E0`), "may this element be used" (`0x140AB1D50`), the unsafe-elements method (`0x140AD76C0`), the `0x014A` check (`0x14177A3C0`) and "version needed" (`0x14177ADC0`, the same value for every ID). "Available" (`0x14177A320`) is arranged differently but makes the same two tests: for `0x0137` it calls `0x14177A148`, which opens the store with flags `0xB9` and asks for `{1291AD20-0F92-4833-BF72-A0F763DDB434}` (through `0x1401B9970`, GUID used at `0x1401B9A46`); for `0x0153` it now inlines the retention-policy test (method `+0xB0`, bits `0x6`), which Outlook 2021 called (`0x1414E256C`).
* **Parameter factory** (`0x14098D03C`, tree from `0x14098D05F`): the same 36 groups. Every parameter class writes the same fields in the same order; several now inline their helpers. The retention-policy class (`0x141742460`) still writes Reserved, the 16-byte GUID and Name, and its policy lookup (`0x1416B5FE0`) is the same as Outlook 2021's.
* **Document properties** (list `0x140A10D90`, item `0x141731280`, dialog functions `0x141735870` and `0x1417330C0`), the **wizard's element list** (`0x14172E514`) and its tests of state `0x10` (`0x141744303`, `0x14174BD6F`, `0x14174E555`, `0x14174ED3C`) are the same.

### 14.4 Exchange server rules

* **The same as Outlook 2021:** the builder (`0x14176AFD0`), the read-back (`0x140988910`), the rebuild from a server rule (`0x140989794`), the match (`0x140A71CDC`), the provider data (`0x141748760`), Flags cleared on edit (control `0x3025` at `0x14174CDB3` and `0x14174DED8`), `ExchangeMailboxRules14` and the TDX names (`0x14211E918`, `0x14211C568`, `0x14211C580`), and the class name used by the server form of `0x00DC` (`0x141D1D850`).
* **Timestamp comparison** (`0x14031F830`, which now calls the read pass `0x140278B18`/`0x140278CE4` instead of containing it). The same branches: it counts the enabled rules that could go to the server (inlining the test Outlook 2019 called, `0x14031F89F`, `0x14031F921`), checks for the main thread (trace tag `0x6F787077`, `0x14031F9C4`), shows the prompt (`0x1417429A8`) and turns answer 1 into result `4` and answer 3 into result `2`.
* **The server write** (`0x14176DDE0`). The same frame and loop as Outlook 2021's (bit `0x20` at `0x14176DE79`, bit `0x40` at `0x14176E341`, the step for rules being removed with tag `0x23698389` at `0x14176E6AD`, the diagnostic event `0x4FB6` at `0x141748574`). One change: **the ServerRuleId repair no longer checks a setting.** It runs whenever bit `0x2` of the state word is set (`0x14176E40A`) and the matched server rule has no ServerRuleId (`0x14176E415`). Only a call that records the setting's use remains (`0x14090DA50`, with the setting number `0x39728D` and the name `Rules conflict server bug fix`, `0x142110AB8`). Outlook 2021 passes the same number and name to the same kind of call right after its check (`0x1415BBE7E`, name at `0x141F34408`), which names that setting. The allocator's code is now inline here (`0x14176E46E`–`0x14176E4E0`): the lowest free number first, otherwise the next number. The rule's state bit `0x1` is still set (`0x14176E510`).

### 14.5 Running client rules

* **Switches:** the condition switch (from `0x14098E032`, ID in `ecx`, `r14 = 1`) and the action switch (`0x140B36857`) put every ID into the same groups as Outlook 2021's (66 and 30). "Start *application*" (`0x140B36D13`), "run *a script*" (`0x140B36D3B`, handler `0x14173F0A8`, the same as Outlook 2021's; error `0x1E025C` at `0x140B36D71`) and `0x0153` (`0x140B36E26`) keep their cases; the unhandled actions take the default case (`0x140B36E36`).
* **Triggers.** The run entry (`0x14098EBD0`) has four callers with the same modes: a sent message `2` (`0x14069F460`), the folder run `4` (`0x14092DD7A`), new mail `0` (`0x14098B490`), and deferred action messages `0` or `4` (`0x140AF1AA8`–`0x140AF1AB1`).
* **The run** (`0x14098DBDC`) makes the same checks; it inlines the "newer than `0x140000`, or state bit `0x20`/`0x40`" test (`0x14098DD5F`). The message ID it formats with the rule's name is now `0x370062` (`0x14098DD08`; Outlook 2021: `0x37005C`), a change in how resources are numbered.
* **The action loop** (`0x140B367B0`) moved its diagnostic event `0x4FB9` into a small function (`0x140B36F68`, called at `0x140B3680E`).
* **The same as Outlook 2021:** the event test (`0x14098CF90`, mode at message `+0x190`), RunError (`0x140B366CC`), the retest (`0x141728D4C`), the deferred-action handler (`0x140AF1680`), `HrCleanupDAM` (`0x140A27B88`), and the tests for words (`0x140AE3764`), accounts (`0x14173AA98`), the address book (`0x14173C4B0`), Alert E-mail (`0x007D001F` at `0x14173AA2D`) and `0x00E4` (`0x14173D338`), the matcher (`0x14173CE48`) and the follow-up action (`0x14173C984`).

### 14.6 Import

`OUTLOOK.EXE` has 78 exports, none about rules, and no `ImportRules` or `impmail` string.

### 14.7 Rules and Alerts dialogs

Every rules dialog in `OUTLLIBR.DLL` (234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000) and `MAPIR.DLL`'s 15105, 15106, 15109 and 15110 are byte-identical to Outlook 2021's. The element texts are all there, and there is still no "Update server" or Inbox Assistant option.

### 14.8 Unchanged from Outlook 2021

Everything in [§13](#13-outlook-2021) was checked again and is the same in Outlook 2024, apart from the feature IDs and their removed switch ([§14.2](#142-the-clientrules-message)) and the ServerRuleId repair running without its setting ([§14.4](#144-exchange-server-rules)). The two searches were repeated afterwards, at the same time as Microsoft 365's ([§15.1](#151-format)):

* **Other uses of the header fields.** In 104 functions of `OUTLOOK.EXE`, one register is used both with WriterVersion (`+0x74`) and with `+0x3C`, `+0x40` or `+0x48`. Most use `+0x38` or `+0x48` as 4- or 8-byte values, or `+0x40` as a byte, where the rules object has a byte, a byte and a 4-byte value, so they work on other objects. Five use these fields with the rules object's sizes and at least two of its other fields. Three of them are the saver, the copy routine and the constructor. (The loader reads the fields by address.) The other two are layout code (`0x1418E7060`, which adds `+0x40` to `+0x30` and multiplies by a row height) and a property getter (`0x14192A21C`, which returns fields by property ID). They are the same kinds of code as Outlook 2021's (`0x141755AC0`, `0x1417C57EC`). So Outlook 2024 uses Unknown2, Unknown3 and the footer's Unknown nowhere else.
* **Flags.** A rule (constructor `0x14098B070`) has no vtable; its `+0x8C` and `+0x9C` start at `-1` and its state at `9`. `OUTLOOK.EXE` makes 35 constant stores to `+0xA8` of an object (not the stack) with bit `0x1` or `0x2`. 14 of them are in functions that also use that object's `+0x90`, `+0x94` or `+0xAC`. None of those 14 is to a rule. They set MAPI property tags (for example `0x7FF8001F`), fill a numbering table (`0x1405C0ACF`), or set up an object that holds a `VARIANT` (`0x14192A7EC`). One is dialog state (`0x141A281EC`) and one another object's constructor (`0x1408E857A`). Two belong to objects whose `+0x90` is a pointer (`0x140158F4D`, `0x140968A77`). The store Outlook 2021 already set aside (`0x1415693E0`) is `0x14172CDA5` here.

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

**The manifest format changed again.** In this build `stream.x64.x-none.man.dat` and `stream.x64.en-us.man.dat` are empty. Each cabinet instead holds a `stream.x64.*.db` that starts with `C2RxUnityDB`, a short header and the build string, then `OMR\0` and a zlib stream. The zlib stream holds a SQL text dump of a SQLite database. Its main tables are `Directories` and `Paths` (file names), `Files` (each file's whole-file hash), `Blocks` (a file's pieces, each with its offset and size in the file) and `BlockSource` (each block's offset and size in the stream). `Hashes` and `Digests` hold SHA-256 values in base64. A block's digest is that of its stored (zlib) bytes. The dump was parsed as text, not run as SQL, and only the four files' blocks were downloaded (about 26 MB of the streams' 3.4 GB).

Microsoft 365 was compared with Outlook 2024 ([§14](#14-outlook-2024)) in the same way as before: functions were matched by their trace tags, then compared by their code, constants and calls. Where the code was rearranged, the behaviour was compared step by step. The behaviour is the same as Outlook 2024's wherever it was checked. The one change found is that the `ClientRules` feature IDs are numbered differently ([§15.2](#152-the-clientrules-message)). [§15.8](#158-not-traced) lists what wasn't checked.

### 15.1 Format

* **Version table** (`0x142228E38`): the same eight stamps, then `0`.
* **Header loader** (`0x140983AF0`): the same trace tags and constants as Outlook 2024's.
* **Saver** (`0x1409853C0`). The same fields in the same order: WriterVersion (`+0x74`), Unknown2 and Unknown3 (`+0x3C`, `+0x40`), `+0x34`, the two Inbox Assistant bytes (`+0x38`, `+0x39`), ExtraData, TemplateDirectory (`+0x44`) and the footer's Unknown (`+0x48`). It writes through two routines, `0x14059DC50` and `0x140599B50`, which match Outlook 2024's two (`0x1405B5820`, `0x1405B0D50`). They write the same bytes and differ only in the error codes they return.
* **Element reader** (`0x140B97D10`). The same checks: `0x00EA` read as `0x00EB` (`0x140B97DA7`), 970812 (`0x140B980EB`) and error `0x00380069` (`0x140B980A2`).
* **Rule list** (`0x140B969E4`). It sets each rule's stamp as Outlook 2024's does: the index from the version table (`0x1402F45F4`, the same routine as Outlook 2024's `0x14031EB9C`) in the top byte, over the version, which is at least 970102.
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
* **Timestamp comparison** (`0x14015FD30`, read pass `0x140160320`/`0x1401604E0`): the same constants and calls. The conflict prompt (`0x141B59AB8`, dialog 234) is the same.
* **The server write** (`0x14097C690`). The same steps: bit `0x20` (`0x14097C749`), bit `0x40` (`0x14097CCF4`) and the step for rules being removed (tag `0x23698389`). The ServerRuleId repair still doesn't check a setting: it runs when bit `0x2` of the state word is set (`0x14097CF27`) and the server rule has no ServerRuleId (`0x14097CF32`). The record of the setting's use remains (`0x140BB1390`, setting `0x39728D`, name `Rules conflict server bug fix` at `0x14236A400`).
  * The allocator is a function again (`0x140F21990`). It gives out the lowest free number first, otherwise the next number. A routine (`0x140EB1EE0`) stores the result, and a `0` there still sets `+0x9C` to `-1`.
  * The repair's two early exits now log trace tags (`0x2369838A`, `0x23698388`) before going on to the next rule, where Outlook 2024 went on silently.
* **Deferred actions** (`0x14097EB60`). They still match only rules from version 1000000 to `0x140000`; the test is now inline (`0x14097EE0A`). The retest (`0x14097F388`) inlines the "newer than `0x140000`, or state bit `0x20`/`0x40`" test (`0x14097F3E5`, `0x14097F3F0`).

### 15.5 Running client rules

* **Switches.** The condition switch (from `0x140B0209B`, ID in `r8d`) puts every ID into the same 66 groups. The action switch (`0x140B91833`) uses the same 30 groups.
  * The cases: "start *application*" `0x140B91C8A`; "run *a script*" `0x140B91CB0`, with handler `0x14155A4C0`, the same as Outlook 2024's, and error `0x1E025C` at `0x140B91CE6`; `0x0153` `0x140B91EA1`. The unhandled actions take the default case (`0x140B91EB1`).
* **Triggers.** The run entry (`0x140B9ADFC`) has four callers with the same modes: a sent message `2` (`0x1406900D8`), the folder run `4` (`0x1408ECFA9`), new mail `0` (`0x140B9942D`), and deferred action messages `0` or `4` (`0x14097F063`–`0x14097F06C`).
* **The event test** (`0x140B99848`) is the same: it reads the message's mode at `+0x190`.
* **The same trace tags and constants as Outlook 2024's:** the run entry (`0x140B9ADFC`), the action loop (`0x140B9178C`), RunError (`0x140B916CC`), `HrCleanupDAM` (`0x140B03028`), and the tests for words (`0x140DC2CC0`), accounts (`0x141B55CB8`), the address book (`0x141B56118`) and `0x00E4` (`0x141431318`). So are the follow-up action (`0x1413728E4`) and the small routine that logs `0x4FB9` (`0x140B91F74`, byte-identical). The run (`0x140B017E0`) has the same constants, apart from one trace tag fewer and the out-of-memory code `0x8007000E`. The matcher (`0x141B5642C`) now has the conversion from `FILETIME` to minutes inline: its only new constants are that conversion's.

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

## Appendix. Open questions

The specification's the open questions summarises these questions. This is the full record of each, with what was searched.

1. RulesHeader Unknown1–3 and the footer's Unknown. Outlook 97–2016 only preserve them (Outlook 2002 and later discard Unknown1); Outlook 2013 was searched as Outlook 2007 and 2010 were ([Rules §4.2](Rules.md#42-unknown13)). Outlook 2007's loader (`0x3078B710`) keeps Unknown2 and Unknown3 at `+0x2C` and `+0x30` of the rules object, and Outlook 2010's loader (`0x302E66CD`) at the same offsets. A search of the other code of both versions found only the constructor and the copy routine besides the loader and saver ([Rules §4.2](Rules.md#42-unknown13)). Outlook 2013 keeps them at the same offsets and loads, saves and copies them in the same way ([Rules §4.2](Rules.md#42-unknown13)). Outlook 2016 keeps them at `+0x40`, `+0x44` and `+0x4C`, and a search of its rules code found only the loader, saver and copy routine using them ([§2.4](#24-rulesheader)). Outlook 2019 doesn't write them either: it still discards Unknown1 and keeps Unknown2 and Unknown3 (`+0x3C`, `+0x40`), and it writes the footer's Unknown as `1` only when it read a non-zero value there ([§12.1](#121-format)). Neither does Outlook 2021, whose rules code uses them nowhere else ([§13.1](#131-format)), nor Outlook 2024 or Microsoft 365, whose code also uses them nowhere else ([§14.8](#148-unchanged-from-outlook-2021), [§15.1](#151-format)). What wrote the `1`s reported in the mailbox copy is still unknown; a version after the Microsoft 365 build studied is now the most likely source.
2. What later versions put in the header's ExtraData. Outlook 2002–2021 only preserve it, and Outlook 2010–2021 write none of their own ([Rules §4.6](Rules.md#46-extradata)). From Outlook 2003 the routine that copies the header copies it too ([§2.4](#24-rulesheader)).
3. Whether versions after Outlook 2013 give the parameter Reserved field a meaning. Outlook 2007's, 2010's and 2013's base parameter classes still only set it to `0` and serialize it. (Outlook 2003 writes MatchIfMissing `1` for document properties, [Rules §8.9](Rules.md#89-formparameter).)
4. Whether `PidTagRwRulesStream` differs from an exported `.rwz` in versions after Outlook 2003. In Outlook 2003 both are written by the same code with the same layout; only the mode differs (Outlook's own copy keeps rule VersionStamps and ServerRuleIds, [§7.7](#77-the-rules-message-and-cached-exchange-mode)). **Answered for Outlook 2010 and 2013.** Their rule serializers take a mode (Outlook 2013: `0xEF0770`). The rules in the mailbox are loaded and saved in mode `0` (Outlook 2010: `0x3015BD11`, `0x3015DEAE`; Outlook 2013: `0x7ED170`, `0xEF1785`), which writes every rule's VersionStamp and ServerRuleId whatever the version, as Outlook 2003's own-copy mode does. Export Rules uses mode `4` (Outlook 2010: `0x30A081DE`; Outlook 2013: `0xF12230`): it writes those two fields only from 1000000, and writes the target version as each rule's VersionStamp (Outlook 2013: `0xEF079C`). Import uses mode `2` (Outlook 2010: `0x30A09957`; Outlook 2013: `0xF12456`), which reads them only from 1000000 and clears ServerRuleId (Outlook 2013: `0xEF0988`). So at the same G2 version the two differ only in the rules' VersionStamps: the mailbox copy keeps each rule's own stamp (1000000 for a new rule until it is upgraded), and an export writes the target stamp. **[Inferred]** That is why every sample, all of them exports, has rule stamps equal to the header's. Outlook 2016 uses the same modes: the mailbox copy is loaded in mode `0` (`0x14051CAD2`), Import Rules uses mode `2` (`0x14104A4B5`) and Export Rules mode `4` (`0x14104A1AB`). So does Outlook 2019 (`0x1407CFC45`, `0x1415AB17A`, `0x1415AAE6B`), which adds mode `8` for its `ClientRules` message: it writes like mode `0` and, when loading, clears ServerRuleIds and keeps only the rules the server can't hold ([§12.2](#122-the-clientrules-message)).
5. DocumentProperty Unknown1: always `1`, and never read by Outlook 97–2003. Outlook 2007's three constructors still set it to `1`, and Outlook 2010's four do, with only the serializer and copy routine using it ([Rules §8.9](Rules.md#89-formparameter)). Outlook 2013's four constructors still set it to `1`, and only its serializer and copy routine use it. Outlook 2016's constructors still set it to `1` (`+0x40`, [§2.9](#29-parameters)); other uses weren't searched for. Neither were they in Outlook 2019, whose constructors also set it to `1` ([§12.3](#123-definitions-and-parameters)), nor in Outlook 2021, whose item serializer is the same ([§13.3](#133-definitions-and-parameters)).
6. Whether stamp 0x150000 changes the layout. Stamp `0x140000` doesn't: Outlook 2010 reads and writes it with the Outlook 2002 layout ([§9.1](#91-format)). Outlook 2013 doesn't write `0x150000` at all: it still writes `0x140000`, reads a stream stamped `0x150000` with the Outlook 2002 layout, and keeps a rule stamped `0x150000` unparsed ([§10.1](#101-format)). Outlook 2016 does the same in RTM and in the 2021 update; neither has code that uses `0x150000` ([§11.1](#111-format), [§11.7](#117-the-2021-update)). So does Outlook 2019 ([§12.1](#121-format)), Outlook 2021 ([§13.1](#131-format)) and Outlook 2024 ([§14.1](#141-format)). So no version studied gives `0x150000` a layout, and readers can treat it as G2.
7. Rule Flags bits `0x1`/`0x2`. Outlook 97–2024 and Microsoft 365 never set them (in Outlook 2013–2024 and in Microsoft 365 the whole `OUTLOOK.EXE` was searched); Outlook 2010–2024 can still take them from offset `0x18` of an Outlook 98 or 2000 server rule's provider data ([Rules §5.2](Rules.md#52-rule-flags)); Outlook 2003–2024 forgive errors in single rules that have them, and every version from 98 to 2024 clears all the flags when the user edits such a rule ([Rules §5.1](Rules.md#51-ruleheader), [Rules §5.2](Rules.md#52-rule-flags)). That supports the guess that they mark errors, but nothing studied writes them.
8. The meaning of the definition flags at `+0x20` and `+0x24` (§3.1). Outlook 97–2003 never read `+0x24`; Outlook 2003 reads `+0x20` only to build the description of `0x00F3` ("which is an *Alert E-mail*"), the one element where it is `0` (getter at vtable slot `0x4` of the definition class `0x30126BB0`, called at `0x30621993`). A search of every virtual call made on a definition reached through an element or the ID lookup (`0x306335E1`) found no other reader in Outlook 2002 or 2003. Outlook 2010 and 2013 copy `+0x20` into the definition object (`+0x1C`; Outlook 2013: `0x570C2B`) and read it in definition slot `+0x4` (Outlook 2010: `0x30A2C259`; Outlook 2013: `0xEF9986`). That method returns true when the flag is clear, which is only `0x00F3`'s case, and for the InfoPath elements (`0x00F4`, `0x0218`) when InfoPath isn't available; Outlook 2013's also returns true for `0x013F` ("perform *a custom action*"). So `+0x20` means "the wizard may offer this element", and slot `+0x4` says when it may not. Its callers are the wizard's element lists (Outlook 2010: `0x309E50EC`, `0x309EBA06`; Outlook 2013: in `0xEFFAF4`, `0xF04FFE` and `0xF064E6`, for example `0xF0658A`). For each definition, a list first asks slot `+0x18` whether the element may be used, and then leaves the element out if slot `+0x4` returns true, unless the rule already contains it. (A first search, for virtual calls on a definition reached from an element or the ID lookup, found none of these; they iterate the tables through `0xEFAE0B`.) **[O2016]** Outlook 2016's hide test (`0x141025930`) still returns true when the flag is clear and for `0x013F`, but no longer checks InfoPath, and its element list (`0x1410385B8`) asks "may this element be used" and then the hide test in the same way ([§11.2](#112-definitions-and-parameters)). **[O2019]** Outlook 2019's hide test (`0x141586670`) is the same as Outlook 2016's, and its element list (`0x141597B78`) asks the same two methods in the same order ([§12.3](#123-definitions-and-parameters)).
9. The meaning of the field Outlook 2002 added to its definition records ([§6.2](#62-definitions-and-parameters)). The same search found no caller of its getter (Outlook 2003: definition object `+0x24`, vtable slot `0xC`, `0x30632403`) in Outlook 2002 or 2003, so neither version uses it. Outlook 2010 and 2013 still set it only for `0x0144` ("redirect it to *people or public group*") and `0x0146` ("have server reply using *a specific message*"); its getter is slot `0x14` of the definition class (`0x3010E2DC`, which is shared with other classes by folding; Outlook 2013: `0x45578E`). In Outlook 2010 and 2013 the getter's caller is slot `+0x18`, the "may this element be used" check (Outlook 2010: `0x30A2C1AB`; Outlook 2013: `0xEF99F8`, call at `0xEF9A0C`): with a non-zero argument it refuses the elements whose field is set. The wizard's element lists pass a flag of the wizard object (`+0x914`, set when the wizard is created, Outlook 2013: `0xF25103`). The flag is "the rules object's state word (`+0x5C`) is `0x10`" (Outlook 2013: `0xF03D79`, `0xF13CBB`, `0xF14005`; rule method `+0x20` gets the same test at `0xF10203`). Outlook sets `0x10` when opening the Inbox's server rules table (`PR_RULES_TABLE` as `IExchangeModifyTable`, Outlook 2013: `0x5718FA`) fails with `E_NOINTERFACE`, that is, when the store has no Exchange server rules (Outlook 2010: `0x3015C592`, set at `0x3015CF2E`; Outlook 2013: `0x5715D3`, set at `0x571D4C`). The same state also skips the comparison with the server's rules (Outlook 2013: `0x5715A1`). So the wizard hides redirect and server reply in a store without server rules, such as a PST. **[Inferred]** The field therefore marks the actions that only the Exchange server can carry out. In Outlook 2010 the record's `+0x24` flag changes for 41 elements, but the definition objects still don't copy it ([§9.2](#92-definitions-and-parameters)). Outlook 2013's records have the same values, and its definition constructor (`0x570BE4`) doesn't copy it either. Outlook 2016 and 2019 pass the same flag: every routine that creates the wizard passes "the rules object's state is `0x10`" (Outlook 2016: wizard constructor `0x141062234`, flag at `+0xF7C`, callers testing the state at `0x141030794`, `0x141049CC8` and `0x14104AFC5`; Outlook 2019: constructor `0x1415C2D50`, flag at `+0x1094`, tests at `0x14159033A`, `0x1415AA905` and `0x1415ABDE5`), and the element lists pass that flag to "may this element be used" (Outlook 2016: `0x141038635`; Outlook 2019: `0x141597C0D`). So they also hide redirect and server reply in a store without server rules.
10. The meaning of bit `0x1` of the rule-set mask Outlook 2003 added ([Rules Wizard §1](RulesWizard.md#1-element-definitions)). Outlook 2003 and 2007 never use it, and the Out of Office rules don't explain it ([§7.9](#79-out-of-office-rules)). Only `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have it, and nothing creates them. Outlook 2010 removes the mask, `0x014D` and `0x014E` altogether, so it can't answer the question either. Neither can Outlook 2013, 2016, 2019, 2021 or 2024, whose records are the same ([Rules Wizard §1](RulesWizard.md#1-element-definitions)).
