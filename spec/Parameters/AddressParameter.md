# AddressParameter

AddressParameter holds a list of recipients, MatchAny and IsCc.

| | |
|---|---|
| Used by | [`0x00CB`](../Elements/0x00CB.md) ("from *people or public group*"), [`0x00CC`](../Elements/0x00CC.md) ("sent to *people or public group*"), [`0x012E`](../Elements/0x012E.md) ("forward it to *people or public group*"), [`0x013C`](../Elements/0x013C.md) ("Cc the message to *people or public group*"), [`0x0144`](../Elements/0x0144.md) ("redirect it to *people or public group*"), [`0x0147`](../Elements/0x0147.md) ("forward it to *people or public group* as an attachment"), `0x01F7` ("except if from *people or public group*") and `0x01F8` ("except if sent to *people or public group*") |
| Fields after Reserved | address list, MatchAny, IsCc |
| In this library | `AddressParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

This is a serialized MAPI `ADRLIST`: a count, then each `ADRENTRY` with its properties copied into one block whose pointers are turned into offsets ([Versions](#versions) says how each version makes the block).

**[Inferred]** [`0x00DA`](../Elements/0x00DA.md) ("sent to *people or public group* as Cc") and [`0x00DB`](../Elements/0x00DB.md) ("sent to *people or public group*"), which no definition table has, also carry one. No version reads or writes the bytes after these IDs. Outlook 97's rule evaluator and server-rule builder would read their parameter as an address list.

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| NumberOfEntries | 4 | `ADRLIST.cEntries`. |
| Entries | variable | NumberOfEntries × AdrEntry. |
| MatchAny | 4 | How the names are combined in the rule text: non-zero = " or ", `0` = " and ". Outlook 97 sets `1` for the conditions and exceptions (`0x00CB`, `0x00CC`, `0x01F7`, `0x01F8`) and `0` for the actions. All samples agree: 14 conditions with `1`, 11 actions with `0`. It changes only the text: in Outlook 2002–2024 and Microsoft 365, conditions `0x00CB` and `0x00CC` and their exceptions match when any one of the addresses does, with either value ([Decompilation §18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). |
| IsCc | 4 | Set to `1` only for the "Cc the message to" action (`0x013C`); `0` otherwise. Outlook 97 never reads it: the Cc action always sets `PR_RECIPIENT_TYPE` to `MAPI_CC` itself. |

**AdrEntry**

| Field | Size | Description |
|---|---|---|
| Reserved1 | 4 | `ADRENTRY.ulReserved1`. Values vary and are often uninitialised memory; some are property tags such as `PR_ENTRYID` (`0x0FFF0102`). Readers MUST ignore it. Writers SHOULD write `0`. |
| NumberOfValues | 4 | `ADRENTRY.cValues`. |
| BlockSize | 4 | Size in bytes of the block that follows: the PropValue array plus the data area. |
| PropValues | 16 × NumberOfValues | SPropValue records. |
| Data | variable | Strings and binary values referenced by offsets. Offsets are measured from the first byte of PropValues. The values follow one another in property order, with no padding between them, which is how MAPI packs a property block on x86: a 55-byte entry ID is followed directly by the next string. |

**SPropValue (16 bytes)**

| Field | Size | Description |
|---|---|---|
| PropTag | 4 | A property tag: the type in the low 16 bits and the ID in the high 16 bits ([MS-OXCDATA](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxcdata) §2.9). |
| AlignPad | 4 | `dwAlignPad`. Uninitialised memory. Readers MUST ignore it; writers SHOULD preserve it when rewriting a file. In a forward recipient's `PT_ERROR` and `PT_LONG` properties, Outlook 97 wrote `0` on Windows NT 4.0 and `0x6C119648` on Windows 95, with the same rule. |
| Value | 8 | `union _PV`. Its encoding depends on the property type (below). |

| Type | Value encoding |
|---|---|
| `PT_LONG` (`0x0003`), `PT_ERROR` (`0x000A`) | `u32` in bytes 0–3. Bytes 4–7 are uninitialised. |
| `PT_BOOLEAN` (`0x000B`) | `u16` in bytes 0–1, as in MAPI's `union _PV`; the rest is uninitialised. No sample has one. Outlook 2002 and 2003, run on a file with one, kept all eight bytes as they were. |
| `PT_UNICODE` (`0x001F`) | Bytes 0–3: offset to a NUL-terminated UTF-16 string in Data. |
| `PT_STRING8` (`0x001E`) | Bytes 0–3: offset to a NUL-terminated ANSI string in Data. |
| `PT_BINARY` (`0x0102`) | Bytes 0–3: `cb`. Bytes 4–7: offset to `cb` bytes in Data. |
| Others | Never observed. Readers SHOULD reject them. MAPI's property helpers take no other type but `PT_I2`, `PT_R4`, `PT_DOUBLE`, `PT_CURRENCY`, `PT_APPTIME`, `PT_OBJECT`, `PT_I8`, `PT_SYSTIME`, `PT_CLSID` and the multi-valued forms of the numeric, string, time, `PT_CLSID` and binary types: they refuse `PT_UNSPECIFIED` and `PT_NULL` too. Outlook 97 loads an entry with a type they refuse with no message, but can't save it ([Outlook bugs §17](../OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)). |

Observed property tags:

| Tag | Name | Notes |
|---|---|---|
| `0x0C150003` | PR_RECIPIENT_TYPE | `1` = MAPI_TO |
| `0x0FFE0003` | PR_OBJECT_TYPE | |
| `0x0FFF0102` | PR_ENTRYID | |
| `0x300B0102` | PR_SEARCH_KEY | |
| `0x3001001E/1F` | PR_DISPLAY_NAME | |
| `0x3002001E/1F` | PR_ADDRTYPE | |
| `0x3003001E/1F` | PR_EMAIL_ADDRESS | |
| `0x39000003` | PR_DISPLAY_TYPE | |
| `0x39FE000A` | PR_SMTP_ADDRESS | Stored as `PT_ERROR` `MAPI_E_NOT_FOUND` (`0x8004010F`) when unresolved. |
| `0x3A13001F`, `0x3D010102`, … | PR_ORIGINAL_DISPLAY_NAME, PR_AB_PROVIDERS and others | Copied from the address book entry. |

Even G2 files may use `PT_STRING8` properties. The property types are independent of the format generation.

Outlook 97 and 98 don't check the offsets or lengths. A string or binary that runs past the end of the block makes them read whatever memory follows, and save those bytes in its place ([Outlook bugs §16](../OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)). Readers SHOULD reject a value that doesn't lie inside its block.

An entry with NumberOfValues `0` is allowed. Outlook 97 loads it and writes it back. When it uploads the rule to an Exchange server, it builds the server's restriction from the other entries alone, so a list whose first entry is empty uploads the same restriction as the list without it ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)).

## Versions

The layout is the same in every version. Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Every version makes the block the same way: it copies the entry's properties into one block and turns the block's pointers into offsets from 0. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format, so the table stops changing there.

| Versions | Checked | Format it writes | Strings | How it writes the list |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Copies each entry's properties into one block with MAPI's `ScCopyProps`, and turns the pointers into offsets with `ScRelocProps`. The uninitialised bytes inside each `SPropValue` are copied as they were in memory. Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). `Outlook98_From.rwz` and the other Outlook 98 samples. Copies the properties with `ScDupPropset` and turns the pointers into offsets with `ScRelocProps`. It has no conversion step, since every format it writes is ANSI. |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). Like Outlook 98, but, read from the code, an entry with no values is written as BlockSize `0` with no block, and an empty list as NumberOfEntries `0` ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | Like Outlook 98, but when writing a format older than 1000000 it first converts the properties with `HrConvertSPropValues`, so that their types become `PT_STRING8` and their strings ANSI. Its own save function did this for the formats of Outlook 98 and 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Sample | G2, 1100000 | UTF-16 | No change from Outlook 2002. `Outlook2003All.rwz` ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003. `Outlook2007_From_Default.rwz` and Outlook 2007's other exports. |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | The fields are the same as Outlook 2007's ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). Outlook 2010 copies each list it reads with `HrConvertADRLIST`, which sets the unused bytes of each property to `0`: AlignPad, bytes 4–7 of a `PT_LONG`, and the last 4 bytes of a string's entry. The AlignPad of an ANSI string (`PT_STRING8`) keeps the value it had in the file ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). |
| Outlook 2013–2016 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | The fields are the same as Outlook 2010's, and the same bytes are cleared ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions)). |
| Outlook 2019 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | The fields are the same as Outlook 2010's. The AlignPad of an ANSI string is written as `0` too ([Decompilation §12.9](../Decompilation.md#129-running-its-load-and-save-functions)). |
| Outlook 2021 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | The fields are the same as Outlook 2010's, and the bytes written are the same as Outlook 2019's ([Decompilation §13.9](../Decompilation.md#139-running-its-load-and-save-functions)). |
| Outlook 2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills the list in from the address book, and shows the names in the rule's description.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Keeps the recipients exactly as the address book gives them: every property of each, in the address book's order, with none added or dropped. A recipient with only a display name keeps only that. Picked in MAPI's own address book, an Outlook Address Book entry kept eight properties, in this order: `PR_RECIPIENT_TYPE` (`MAPI_TO`), `PR_DISPLAY_NAME` ("Bob Example (E-mail)"), `PR_ENTRYID` (the Outlook Address Book's, 63 bytes), `PR_ADDRTYPE` (`SMTP`), `PR_SEARCH_KEY` (`SMTP:BOB@EXAMPLE.COM`), `PR_EMAIL_ADDRESS`, `PR_OBJECT_TYPE` (`MAPI_MAILUSER`) and `PR_DISPLAY_TYPE` (`DT_MAILUSER`) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Picked in the CD's Exchange client's Global Address List (`EMSABP32.DLL`), an entry kept seven properties, in this order: `PR_RECIPIENT_TYPE` (`MAPI_TO`), `PR_DISPLAY_NAME`, `PR_ENTRYID` (EMSABP32's, with the entry's DN), `PR_ADDRTYPE` (`EX`), `PR_SEARCH_KEY` (`EX:` and the DN in capitals), `PR_OBJECT_TYPE` (`MAPI_MAILUSER`) and `PR_DISPLAY_TYPE` (`DT_MAILUSER`). It had no `PR_EMAIL_ADDRESS`. **[Inferred]** The directory's answers came from a server model, not Exchange. |
| Outlook 98 | Ran it | The address book gave a name from the Outlook Address Book, and the wizard kept the recipient as the address book gave it, with the display name "Alice Example (E-mail)" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). After a rule's action had used the recipients on a message, the next save wrote them as that left them. After "forward it to" ran, the export had the same eight properties with `PR_SEARCH_KEY` moved first. After "Cc the message to" (`0x013C`) ran on a sent message, the export had fourteen properties in another order: `PR_RECIPIENT_TYPE` was `MAPI_CC`, and `PR_TRANSMITABLE_DISPLAY_NAME`, `PR_SMTP_ADDRESS` and `PR_SEND_INTERNET_ENCODING` were added, with `PR_SEND_RICH_INFO`, `PR_7BIT_DISPLAY_NAME` and `PR_USER_CERTIFICATE` as `PT_ERROR` `MAPI_E_NOT_FOUND`. The own copy, written at the window's OK before the rule ran, had the recipient as the address book gave it ([Decompilation §4.6](../Decompilation.md#46-running-rules-and-the-exchange-server)). |
| Outlook 2000 | Ran it | The address book gave a name from the Outlook Address Book, "Alice Example (E-mail)" ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: it shows at most 10 names in the rule's description, taking each from a `PT_STRING8` `PR_DISPLAY_NAME` (`0x3001001E`). After "Cc the message to" (`0x013C`) ran on a sent message, the next export had the recipient's `PR_RECIPIENT_TYPE` as `MAPI_CC`, as in Outlook 98. The own copy, written before the rule ran, had `MAPI_TO` ([Decompilation §5.3](../Decompilation.md#53-running-rules-and-the-exchange-server)). |
| Outlook 2002 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen is a personal distribution list, Outlook asks whether to use its members instead. OK puts the members in its place, and Cancel clears the list. It asks once for each use of the dialog. The rule's description shows at most 10 names, from `PR_DISPLAY_NAME` (`0x3001001F`) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen is a personal distribution list, Outlook asks whether to use its members instead. OK puts the members in its place, and any other answer clears the list. It asks once for each use of the dialog. The rule's description shows at most 10 names, from `PR_DISPLAY_NAME` (`0x3001001F`), followed by "[...]" when there are more ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen is a personal distribution list, Outlook asks whether to use its members instead. OK puts the members in its place, and any other answer clears the list. It asks once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The address book opens with one box, "From" for a condition or exception on the sender and "To" for the others. When a name chosen for the sender is a public group of the Exchange address book, Outlook says that a 'from' condition applies to messages from any member, recommends a 'sent to' condition, and asks "Do you want to remove public groups from this condition?" Yes leaves the groups out. When a name chosen is a contact group, Outlook asks "Would you like to use the individual members of '*name*' instead?" Yes puts the members in its place, and any other answer clears the list. Each question comes once for each use of the dialog. The rule's description shows at most 10 names, followed by "[...]" when there are more. Adding or changing the people for "forward it to", "redirect it to" or "forward it as an attachment" is refused under the condition described for `0x012E` ([Forward](../Elements/0x012E.md#in-the-rules-wizard)) ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it).
