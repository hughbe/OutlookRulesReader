# AddressParameter

AddressParameter holds a list of recipients and two flags, MatchAny and IsCc.

| | |
|---|---|
| Used by | [`0x00CB`](../Elements/0x00CB.md) ("from *people or public group*"), [`0x00CC`](../Elements/0x00CC.md) ("sent to *people or public group*") and their exceptions `0x01F7` ("except if from *people or public group*") and `0x01F8` ("except if sent to *people or public group*") |
| | [`0x012E`](../Elements/0x012E.md) ("forward it to *people or public group*"), [`0x013C`](../Elements/0x013C.md) ("Cc the message to *people or public group*"), [`0x0144`](../Elements/0x0144.md) ("redirect it to *people or public group*") and [`0x0147`](../Elements/0x0147.md) ("forward it to *people or public group* as an attachment") |
| Fields after Reserved | address list, MatchAny, IsCc |
| In this library | `AddressParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

This is a serialized MAPI `ADRLIST`: a count, then each `ADRENTRY`. Each entry's properties are copied into one block, and the block's pointers are turned into offsets ([Versions](#versions) says how each version makes the block).

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| NumberOfEntries | 4 | `ADRLIST.cEntries`. |
| Entries | variable | NumberOfEntries × [AdrEntry](#adrentry). |
| MatchAny | 4 | How the rule's text joins the names. Non-zero gives " or ", and `0` gives " and ". |
| IsCc | 4 | `1` for the action "Cc the message to *people or public group*" (`0x013C`), and `0` otherwise. |

**MatchAny** changes only the text. In every version, the conditions `0x00CB` and `0x00CC` and their exceptions match when any one of the addresses does, with either value ([Decompilation §18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365), [§22.29](../Decompilation.md#2229-conditions-and-actions-in-outlook-97-and-98)).

Outlook 97 sets MatchAny to `1` for the conditions and exceptions (`0x00CB`, `0x00CC`, `0x01F7`, `0x01F8`) and to `0` for the actions, and the samples from every version agree.

**IsCc** makes no difference when a rule runs, in any version. The Cc action always sets `PR_RECIPIENT_TYPE` (`0x0C150003`) to `MAPI_CC` itself.

**[Inferred]** Two elements that no definition table has also carry an address list: [`0x00DA`](../Elements/0x00DA.md) ("sent to *people or public group* as Cc") and [`0x00DB`](../Elements/0x00DB.md) ("sent to *people or public group*"). No version reads or writes the bytes after these IDs. Outlook 97's rule evaluator and server-rule builder would read their parameter as an address list.

### AdrEntry

| Field | Size | Description |
|---|---|---|
| Reserved1 | 4 | `ADRENTRY.ulReserved1`. Readers MUST ignore it, and writers SHOULD write `0`. |
| NumberOfValues | 4 | `ADRENTRY.cValues`. |
| BlockSize | 4 | Size in bytes of the block that follows: the PropValue array plus the data area. |
| PropValues | 16 × NumberOfValues | [SPropValue](#spropvalue) records. |
| Data | variable | The strings and binary values that the records point to. Offsets are measured from the first byte of PropValues. |

* **Reserved1** varies and is often uninitialised memory. Some values are property tags such as `PR_ENTRYID` (`0x0FFF0102`).
* **Data** holds the values in property order, with no padding between them, which is how MAPI packs a property block on x86. A 55-byte entry ID is followed directly by the next string.
* **An entry with no properties** (NumberOfValues `0`) is allowed. BlockSize is `0` and there is no block. Every version loads it and writes it back, except that Outlook 98 can't save a list that starts with one ([Outlook bugs §17](../OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)).
* **An empty list**, whose NumberOfEntries is `0`, is also loaded and written back by every version ([Decompilation §22.114](../Decompilation.md#22114-what-a-save-keeps-and-the-dialogs-of-the-values)).
* **The Download Options dialog** of Outlook 2000 and 2002 writes entries with no properties at the end of its list ([Storage §2.4](../Storage.md#24-the-download-options-rule)).

When Outlook 97 uploads a rule to an Exchange server, it leaves out entries with no properties. A list whose first entry is empty uploads the same restriction as the list without it ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)).

### SPropValue

Each record is 16 bytes.

| Field | Size | Description |
|---|---|---|
| PropTag | 4 | A property tag: the type in the low 16 bits and the ID in the high 16 bits ([MS-OXCDATA](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxcdata) §2.9). |
| AlignPad | 4 | `dwAlignPad`. Uninitialised memory. Readers MUST ignore it, and writers SHOULD preserve it when rewriting a file. |
| Value | 8 | `union _PV`. Its encoding depends on the property type (next table). |

| Type | Value encoding |
|---|---|
| `PT_LONG` (`0x0003`), `PT_ERROR` (`0x000A`) | `u32` in bytes 0–3. Bytes 4–7 are uninitialised. |
| `PT_BOOLEAN` (`0x000B`) | `u16` in bytes 0–1, as in MAPI's `union _PV`. The rest is uninitialised. |
| `PT_UNICODE` (`0x001F`) | Bytes 0–3: offset to a NUL-terminated UTF-16 string in Data. |
| `PT_STRING8` (`0x001E`) | Bytes 0–3: offset to a NUL-terminated ANSI string in Data. |
| `PT_BINARY` (`0x0102`) | Bytes 0–3: `cb`. Bytes 4–7: offset to `cb` bytes in Data. |
| Others | Never observed. Readers SHOULD reject them. |

**AlignPad** can differ between computers. In a forward recipient's `PT_ERROR` and `PT_LONG` properties, Outlook 97 wrote `0` on Windows NT 4.0 and `0x6C119648` on Windows 95, with the same rule.

**`PT_BOOLEAN`** is in seven samples from Outlook 97 and 98, for `PR_SEND_RICH_INFO` (`0x3A40000B`) and in four of them also `PR_RESPONSIBILITY` (`0x0E0F000B`). The rest of the value is `0` in them. Outlook 2000–2007 keep all eight bytes as they are, and Outlook 2010 and later set the unused ones to `0` ([Decompilation §22.21](../Decompilation.md#2221-files-made-for-one-question)).

**Other types** that MAPI's property helpers take are `PT_I2`, `PT_R4`, `PT_DOUBLE`, `PT_CURRENCY`, `PT_APPTIME`, `PT_OBJECT`, `PT_I8`, `PT_SYSTIME`, `PT_CLSID` and the multi-valued forms of the numeric, string, time, `PT_CLSID` and binary types. They refuse every other type, `PT_UNSPECIFIED` and `PT_NULL` included.

Outlook 97 loads an entry with a type they refuse and shows no message, but can't save it ([Outlook bugs §17](../OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)).

The property types don't depend on the format, so a G2 file can have `PT_STRING8` properties.

### Property tags in the samples

| Tag | Name | Notes |
|---|---|---|
| `0x0C150003` | `PR_RECIPIENT_TYPE` | `1` is `MAPI_TO` and `2` is `MAPI_CC`. |
| `0x0FFE0003` | `PR_OBJECT_TYPE` | |
| `0x0FFF0102` | `PR_ENTRYID` | |
| `0x300B0102` | `PR_SEARCH_KEY` | |
| `0x3001001E`, `0x3001001F` | `PR_DISPLAY_NAME` | |
| `0x3002001E`, `0x3002001F` | `PR_ADDRTYPE` | |
| `0x3003001E`, `0x3003001F` | `PR_EMAIL_ADDRESS` | |
| `0x39000003` | `PR_DISPLAY_TYPE` | |
| `0x39FE001E`, `0x39FE000A` | `PR_SMTP_ADDRESS` | Stored as `PT_ERROR` `MAPI_E_NOT_FOUND` (`0x8004010F`) when unresolved. |
| `0x3A13001F`, `0x3D010102`, … | `PR_ORIGINAL_DISPLAY_NAME`, `PR_AB_PROVIDERS` and others | Copied from the address book entry. |

### Properties that the conditions need

Outlook writes `PR_RECIPIENT_TYPE` and `PR_SEARCH_KEY` for every person. Rules without one of them were run in every version, with "from *people or public group*" (`0x00CB`) and "sent to *people or public group*" (`0x00CC`):

| Left out | Outlook 97 | Outlook 98–Microsoft 365 |
|---|---|---|
| `PR_RECIPIENT_TYPE` (`0x0C150003`) | The condition never matches | The same messages match |
| `PR_SEARCH_KEY` (`0x300B0102`) | The same messages match | The same messages match |

So a program that writes a file for Outlook 97 MUST include `PR_RECIPIENT_TYPE`. "Cc the message to *people or public group*" ([`0x013C`](../Elements/0x013C.md#running)) needs it in every version.

### Values outside the block

Readers SHOULD reject a value that doesn't lie inside its block. Outlook doesn't always do so ([Outlook bugs §16](../OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)):

* **Outlook 97–2016** compare no offset or length with the size of the block. They read whatever memory the value points at, and save those bytes in its place. Outlook 2002–2016 crash when there is no memory there ([Outlook bugs §92](../OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block)).
* **Outlook 2019–2024 and Microsoft 365** load a value that lies a little outside the block. They refuse a binary value far outside it, and crash on most strings there.

## Versions

Every version has this layout. Each copies an entry's properties into one block and turns the block's pointers into offsets from `0`. The versions differ only in how they write strings and unused bytes.

Strings are ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row. The samples are listed on the elements' pages, such as [`0x00CB`](../Elements/0x00CB.md#samples).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Copies the properties with MAPI's `ScCopyProps`, and turns the pointers into offsets with `ScRelocProps`. The uninitialised bytes inside each `SPropValue` are copied as they were in memory. |
| Outlook 98–2000 | Ran it | Like Outlook 97, but copies the properties with `ScDupPropset`. Every format these versions write is ANSI, so they convert nothing. |
| Outlook 2002–2007 | Ran it | Like Outlook 98, but when writing a format older than 1000000 it first converts the properties with `HrConvertSPropValues`. Their types become `PT_STRING8` and their strings ANSI. |
| Outlook 2010–2016 | Ran it | Writes the same fields as Outlook 2007, and sets the unused bytes of each property to `0`, except the AlignPad of an ANSI string. |
| Outlook 2019–Microsoft 365 | Ran it | Like Outlook 2010, but also writes the AlignPad of an ANSI string as `0`. |

**Unused bytes.** Outlook 2010 and later clear them because they copy each list they read with `HrConvertADRLIST` ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The bytes are AlignPad, bytes 4–7 of a `PT_LONG`, and the last 4 bytes of a string's entry. In Outlook 2010–2016 the AlignPad of a `PT_STRING8` keeps the value it had in the file.

**Older formats.** Outlook 2002's own save function converted the properties for the formats of Outlook 98 and 2000 ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions)).

## In the Rules Wizard

The wizard fills the list in from the address book, and shows the names in the rule's description. Clicking the names opens MAPI's address book, titled "Rule Address", with the rule's people in its one box. The box is "From" for "from *people or public group*" (`0x00CB`) and its exception (`0x01F7`), and "To" for the other elements.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Ran it | Keeps every property that the address book gives for each person, in the address book's order. The text above the box says what to choose, such as "Specify the address of the sender:". |
| Outlook 2000 | Ran it | Like Outlook 98. The rule's description shows at most 10 names. |
| Outlook 2002 | Ran it | Like Outlook 2000. It also looks up a name that has no address ([below](#names-without-an-address)). |
| Outlook 2003 | Ran it | Like Outlook 2002, and adds `PR_SMTP_ADDRESS` as missing when the address book doesn't give it. Conditions have no text above the box. When there are more than 10 names, the description shows "[...]" after the tenth. |
| Outlook 2007 | Ran it | Like Outlook 2003, but no element has a text above the box. |
| Outlook 2010–2024 | Ran it | Like Outlook 2007, with other questions about groups ([below](#questions-about-groups)). |
| Microsoft 365 | Ran it | Like Outlook 2024. Read from the code: it has a feature that can refuse to add or change the people of the actions `0x012E`, `0x0144` and `0x0147`. [`0x012E`](../Elements/0x012E.md#in-the-rules-wizard) says when. |

"Missing" means that the value has the property with the type `PT_ERROR` and the value `MAPI_E_NOT_FOUND` (`0x8004010F`).

**MatchAny and IsCc.** Every version writes MatchAny as `1` for conditions and exceptions, and as `0` for actions. IsCc is `1` for "Cc the message to" (`0x013C`), and `0` for the rest.

**Cancel** in the address book keeps the value. But Outlook asks for the properties it always writes before the address book opens. So a person in a file that lacks one has it afterwards, even after Cancel:

* `PR_SEARCH_KEY` is worked out from the entry ID;
* `PR_RECIPIENT_TYPE` is added as missing, and from Outlook 2003 `PR_SMTP_ADDRESS` too.

### Questions about groups

Every version asks before it keeps a group of the user's own. The question names the group, and "Friends" stands for its name here:

| Versions | The user chooses | Question | Answers |
|---|---|---|---|
| Outlook 97–2007 | A personal distribution list | "'Friends' is a personal distribution list that may not be used with this feature. Would you like to use the individual members of 'Friends' instead?" It is in a dialog titled "Add Personal Distribution List". | OK, Cancel |
| Outlook 2010–2024 and Microsoft 365 | A contact group | "'Friends' is a contact group that may not be used with this feature. Would you like to use the individual members of 'Friends' instead?" | Yes, No |

* **OK or Yes** puts the members in the group's place. Outlook 2002 puts them in reverse order.
* **Cancel or No** leaves the value unset. It also drops the other people chosen with the group.
* **Several groups** give one question, which names the first. The answer is for all of them.

Outlook 97 and 98 know such a group by its `PR_DISPLAY_TYPE`, `DT_PRIVATE_DISTLIST` (5). Outlook 2000 and later go by the address type, `MAPIPDL`.

**Public groups.** These are the distribution lists of the Exchange address book. Every version keeps one like a person, but Outlook 2010 and later first ask about it when it is chosen for the sender (`0x00CB` or `0x01F7`):

> To filter messages you receive as a member of a public group, we recommend using a 'sent to' condition.
> A 'from' condition will apply the rule to all messages received from any member of the public group.
>
> Do you want to remove public groups from this condition?

Yes leaves out every public group and keeps the other people. No keeps them all.

### Names without an address

The address book normally gives an address with every name. If it gives only a name:

| Versions | What Outlook does |
|---|---|
| Outlook 97–2000 | Keeps the name and its `PR_RECIPIENT_TYPE`, and nothing else |
| Outlook 2002–2010 | Has MAPI look the name up, which opens MAPI's "Check Names" dialog. After Cancel, it keeps the same as Outlook 2000 |
| Outlook 2013–2024 and Microsoft 365 | Like Outlook 2010, but adds `PR_ENTRYID`, `PR_ADDRTYPE`, `PR_SEARCH_KEY` and `PR_SMTP_ADDRESS` as missing |

### What the address book gives

Outlook 97 kept these properties, in this order, for an entry picked in each address book:

| Property | Outlook Address Book | Global Address List |
|---|---|---|
| `PR_RECIPIENT_TYPE` | `MAPI_TO` | `MAPI_TO` |
| `PR_DISPLAY_NAME` | "Bob Example (E-mail)" | Kept |
| `PR_ENTRYID` | The Outlook Address Book's, 63 bytes | `EMSABP32.DLL`'s, with the entry's DN |
| `PR_ADDRTYPE` | `SMTP` | `EX` |
| `PR_SEARCH_KEY` | `SMTP:BOB@EXAMPLE.COM` | `EX:` and the DN in capitals |
| `PR_EMAIL_ADDRESS` | Kept | Not there |
| `PR_OBJECT_TYPE` | `MAPI_MAILUSER` | `MAPI_MAILUSER` |
| `PR_DISPLAY_TYPE` | `DT_MAILUSER` | `DT_MAILUSER` |

The first was picked in MAPI's own address book ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)), and the second in the Global Address List of the Exchange client on Outlook 97's CD. **[Inferred]** The directory's answers came from a server model, not Exchange.

### After a rule has run

Some actions change the recipients that the rule holds in memory, and the next save or export writes them as they are then. This is what a run leaves of them:

| Action | Outlook 97–2000 | Outlook 2002–Microsoft 365 |
|---|---|---|
| "forward it to" (`0x012E`) | `PR_SEARCH_KEY` moves to the start (run in Outlook 97 and 98) | Not run |
| "Cc the message to" (`0x013C`) on a sent message | `PR_RECIPIENT_TYPE` becomes `MAPI_CC`, and `PR_SEARCH_KEY` moves to the start | `PR_RECIPIENT_TYPE` becomes `MAPI_CC` |

The address book can add properties too. For a recipient from the Outlook Address Book, the Cc action in Outlook 98 left fourteen properties:

* `PR_TRANSMITABLE_DISPLAY_NAME`, `PR_SMTP_ADDRESS` and `PR_SEND_INTERNET_ENCODING` were added.
* `PR_SEND_RICH_INFO`, `PR_7BIT_DISPLAY_NAME` and `PR_USER_CERTIFICATE` were added as `PT_ERROR` `MAPI_E_NOT_FOUND`.

A copy of the rules that was saved before the run still has the recipient as the address book gave it, with `MAPI_TO`. See Decompilation [§4.6](../Decompilation.md#46-running-rules-and-the-exchange-server), [§5.3](../Decompilation.md#53-running-rules-and-the-exchange-server) and [§22.115](../Decompilation.md#22115-recipients-after-a-run-and-values-with-a-mailbox).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes), [§3.6](../Decompilation.md#36-checked-by-running-it).
