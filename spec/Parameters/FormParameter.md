# FormParameter

FormParameter holds the names and message classes of forms, and the document properties to test.

| | |
|---|---|
| Used by | [`0x00DF`](../Elements/0x00DF.md) ("with *selected properties* of documents or forms") and `0x020B` ("except with *selected properties* of documents or forms") |
| Fields after Reserved | String, document properties, message classes |
| In this library | `FormParameter` |

## Contents

* [Layout](#layout)
* [MatchIfMissing](#matchifmissing)
* [Office document properties](#office-document-properties)
* [Forms' fields](#forms-fields)
* [Document properties](#document-properties)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Forms | variable | String. The forms' display names, separated by `;`. Outlook puts a space after each `;`. |
| NumberOfProperties | 2 (or 6) | Number of DocumentProperty records that follow, as a Count ([Rules §2.1](../Rules.md#21-count)). It is narrower than NumberOfClasses because Outlook 97 writes it as an MFC count. |
| Properties | variable | [DocumentProperty](#documentproperty) records. |
| NumberOfClasses | 4 | Number of message classes that follow, as a `u32`. |
| Classes | variable | Message classes, for example `IPM.Appointment`. Each is a String8, ANSI in every generation. |

### DocumentProperty

| Field | Size | Description |
|---|---|---|
| Field | variable | String. The property's display name, for example `Author`. |
| PropTag | 4 | The property's tag, for example `0x81A2001F` or `0x8308001F`. |
| StringMatch | 4 | `0` = contains, `1` = is exactly, `2` = does not contain. |
| StringValue | variable | String. The text to compare with. |
| NumberMatch | 4 | `0` = equals, `1` = not equal to, `2` = at most, `3` = at least, `4` = more than, `5` = less than. |
| NumberValue1 | 4 | `i32`. Compared with 16-bit (`PT_I2`) properties. |
| NumberValue2 | 4 | `i32`. Compared with 32-bit (`PT_LONG`) properties. |
| BoolMatch | 4 | `0` = yes / true, `1` = no / false. |
| Unknown1 | 4 | **[Unknown]** Always `1` in the samples. |
| DateMatch | 4 | `0` = before, `1` = after. |
| DateValue | 12 | OleDateTime. Defaults to the current time. |
| MatchIfMissing | 4 | What to do when the message lacks the property. With `1`, Outlook tests the next property instead. With any other value, the condition fails ([MatchIfMissing](#matchifmissing)). |

**Which fields apply.** The type in PropTag decides. The unused fields are written as zero or null. [Document properties](#document-properties) says how Outlook compares the values.

| Type | Match field | Value field |
|---|---|---|
| Strings | StringMatch | StringValue |
| `PT_I2` | NumberMatch | NumberValue1 |
| `PT_LONG` | NumberMatch | NumberValue2 |
| Booleans | BoolMatch | — |
| Dates (`PT_SYSTIME`) | DateMatch | DateValue |

**Field.** Outlook 98 and 2000 keep only the first 255 characters when they load a rule. The other versions keep them all ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)).

**MatchIfMissing** is present only when the stream's version is 970102 or later, which is every format except G0s (version 0). G0 streams count as 970102.

**Unknown1.** Every version writes `1` in the records it creates in the Document or Form Properties dialog ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)). With `0`, `2` and larger numbers, every version matched the same messages ([Decompilation §22.114](../Decompilation.md#22114-what-a-save-keeps-and-the-dialogs-of-the-values)). So Outlook's behaviour can't show what it means ([Appendix A](../Rules.md#appendix-a-open-questions)).

### PropTag

The IDs in the samples are those of named properties, `0x8000` or more. Each store gives them its own IDs, so Field identifies the property and the ID means nothing in another store.

**Writing.** When writing a format older than 1000000, Outlook 2002–2024 and Microsoft 365 change a `PT_UNICODE` type in PropTag to `PT_STRING8`.

**Loading.** Every version except Outlook 97 finds the ID again from Field, and keeps PropTag's type:

| Version | The name it looks up in `PS_PUBLIC_STRINGS` |
|---|---|
| Outlook 97 | None. It keeps the file's ID |
| Outlook 98 | Field, exactly as it is written |
| Outlook 2000–2024 and Microsoft 365 | The internal name, if Field is the menu text of one of the 26 [Office document properties](#office-document-properties) in any case. Otherwise Field |

From Outlook 2003 on, the lookup is `GetIDsFromNames` with `MAPI_CREATE` on the default store's Inbox. The name always gets an ID that way, so the stored ID is replaced whenever the lookup succeeds.

In Outlook 98, a property whose menu text isn't its internal name is lost this way. The rule tests a property that no message has ([Decompilation §22.76](../Decompilation.md#2276-the-tags-of-a-saved-pair)).

**Evidence.** [Decompilation §2.9](../Decompilation.md#29-parameters), [§7.10](../Decompilation.md#710-running-its-load-and-save-functions) and [§11.9](../Decompilation.md#119-running-its-load-and-save-functions).

## MatchIfMissing

Outlook 97–2024 and Microsoft 365 test the properties in order and need all of them to match. MatchIfMissing `1` changes that for the property and the one after it:

* if the message has the property, Outlook tests it and **skips the next property**;
* if the message doesn't have it, Outlook ignores it and tests the next property instead.

So a pair means "test the property under its first name, or under its other name if the first is missing". A missing property without MatchIfMissing fails the condition.

Any value but `1` behaves like `0`. This was run in every version, with the values `0`, `1`, `2`, `0x100` and `0xFFFFFFFF` ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)).

In the samples, MatchIfMissing is `1` only in the first record of the pairs Outlook 97 made, and `0` in every other record.

### What the dialog writes

| Versions | A property picked from the dialog's menu | A saved pair, opened in the dialog and saved with OK |
|---|---|---|
| Outlook 97 | Two records, a pair | Still a pair, but the copy can have another property's tag |
| Outlook 98–2024 and Microsoft 365 | One record, with MatchIfMissing `0` | The same as in Outlook 97 |

**Outlook 97**'s dialog has no control for the field. For an Office document property picked from the menu, the first record has MatchIfMissing `1`. The second is a copy with `0` and the same Field and values. A form's own field gets one record, with `0` ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

Only the first property of the list gets a copy with its own PropTag. A later one's copy has another property's tag ([Outlook bugs §19](../OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag)). A pair with the same PropTag behaves like one record with `0`, because when the property is missing, the second record fails the condition.

**Outlook 98–2024 and Microsoft 365** never make a pair of their own. The dialog's "Add to List" was run in Outlook 2002 and later, and gave a record with `0` ([Decompilation §22.5](../Decompilation.md#225-pairs-of-document-properties)). Their samples also have only single records with `0`.

**Outlook 97's pairs in a later version** stay as they are when the rules are imported or loaded ([Rules Wizard §12.3](../RulesWizard.md#123-export-import-and-options)). The dialog shows one entry for each pair. OK writes the pair again, and takes the copy's tag from the entry's place in the list, so the copy can test another property ([Outlook bugs §19](../OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag)).

### Streams older than the field

Outlook 97 keeps any value it reads. A stream stamped 970101 is too old to have the field. After loading one, Outlook 97 does the following:

* **OK in the Rules Wizard window** saves its own copy at 970101 again, without the field.
* **Export Rules** writes the records without the field.
* **Every other save** writes its own copy at 970102, with the field set to `0`.

Outlook 97 imports that export in the same run, but refuses it in a new profile, which reads an export as 970102 ([Outlook bugs §23](../OutlookBugs.md#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses)). A reader can read such an export as 970101 when it doesn't read as 970102.

## Office document properties

The document properties Outlook 2003 and later offer are named properties in `PS_PUBLIC_STRINGS` (`{00020329-0000-0000-C000-000000000046}`). Each has two names, Office's internal name and a display name, and MatchIfMissing links the two:

| Internal name | Display name | Type |
|---|---|---|
| `Author` | `Author` | `PT_UNICODE` |
| `ByteCount` | `Bytes` | `PT_LONG` |
| `Category` | `Category` | `PT_UNICODE` |
| `CharCount` | `Characters` | `PT_LONG` |
| `Comments` | `Comments` | `PT_UNICODE` |
| `Company` | `Company` | `PT_UNICODE` |
| `CreateDtmRo` | `Created` | `PT_SYSTIME` |
| `Subject` | `Document Subject` | `PT_UNICODE` |
| `EditTime` | `Edit Time` | `PT_UNICODE` |
| `HiddenCount` | `Hidden Slides` | `PT_LONG` |
| `Keywords` | `Keywords` | `PT_MV_UNICODE` |
| `LastAuthor` | `Last Saved By` | `PT_UNICODE` |
| `LastSaveDtm` | `Modified` | `PT_SYSTIME` |
| `LineCount` | `Lines` | `PT_LONG` |
| `Manager` | `Manager` | `PT_UNICODE` |
| `MMClipCount` | `Multimedia Clips` | `PT_LONG` |
| `NoteCount` | `Notes` | `PT_LONG` |
| `PageCount` | `Pages` | `PT_LONG` |
| `ParCount` | `Paragraphs` | `PT_LONG` |
| `PresFormat` | `Presentation Format` | `PT_UNICODE` |
| `LastPrinted` | `Printed` | `PT_SYSTIME` |
| `RevNumber` | `Revision Number` | `PT_UNICODE` |
| `SlideCount` | `Slides` | `PT_LONG` |
| `Template` | `Template` | `PT_UNICODE` |
| `Title` | `Title` | `PT_UNICODE` |
| `WordCount` | `Words` | `PT_LONG` |

The first property of a pair has the internal name's tag, and Field holds the menu text. The menu texts differ slightly from the display names, for example `Creation Time` and `Last Author`. Outlook 2007's, 2010's and 2013's tables are identical to Outlook 2003's.

**Outlook 97** has the same 26 properties in this order, with these menu texts, under "Document fields" in its menu. When its dialog opens, it asks the Inbox for the IDs of all 52 names in `PS_PUBLIC_STRINGS`. It asks for the 26 internal names first, in the menu's order, then the 26 display names.

A record's PropTag has the internal name's ID with an ANSI type:

* `PT_STRING8` for the text properties, Keywords included;
* `PT_LONG` for the counts;
* `PT_SYSTIME` for the dates.

## Forms' fields

Outlook 97's dialog also offers the fields of forms. "Forms..." in its menu opens the forms registry's "Select Forms" dialog. Each form chosen there adds its display name to Forms, its message class to Classes and its fields to the menu.

A field's record has PropTag with the ID of the field's name in `PS_PUBLIC_STRINGS` and the field's own type, and MatchIfMissing `0` ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

Only fields of these types are offered: `PT_I2`, `PT_LONG`, `PT_BOOLEAN`, `PT_STRING8`, `PT_UNICODE`, `PT_SYSTIME`, `PT_MV_LONG` and `PT_MV_STRING8`. Floating-point, currency, `PT_I8`, `PT_CLSID` and binary fields are left out. Each type offers its own tests:

| Fields | Tests |
|---|---|
| Text | "contains", "is (exactly)" and "doesn't contain" |
| Numbers | The six NumberMatch tests, with `PT_I2` in NumberValue1 and `PT_LONG` in NumberValue2 |
| Booleans | "Yes" and "No" |
| Dates | "before" and "after", stored at midnight |

Two types can't be tested as the user expects:

* A **`PT_MV_LONG`** field offers no test in any version, and its record has StringMatch `-1` ([Outlook bugs §8](../OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields)).
* A **`PT_UNICODE`** field's record has an empty StringValue in Outlook 97, 98 and 2000, whatever was typed. Later versions keep the text.

## Document properties

A document property condition compares each property of the message with the values in its DocumentProperty record. [Layout](#documentproperty) says which fields apply to each type.

Every version compares the types in the same way:

* **Integers** are compared as signed numbers.
* **Booleans:** BoolMatch `0` matches a non-zero value and `1` matches zero.
* **Dates:** DateMatch `0` matches dates before DateValue and `1` dates after it.
* **Strings:** "contains" and "does not contain" are case-sensitive, and "is exactly" ignores case.
* **Any other type** matches whatever its value, if the message has the property.
* **A missing property** fails every test, including "does not contain" and "not equal to", unless [MatchIfMissing](#matchifmissing) is `1`.

**The type of the text.** Outlook 97, 98 and 2000 compare ANSI strings (`PT_STRING8`). Outlook 2002 and later compare `PT_UNICODE` strings.

**A property with several texts**, such as Keywords, is joined into one text before the comparison:

| Version | Type | Separator | Home and Work become |
|---|---|---|---|
| Outlook 97 | `PT_MV_STRING8` | `\|` | `Home\|Work` |
| Outlook 98–2000 | `PT_MV_STRING8` | `;` | `Home;Work` |
| Outlook 2002–2024 and Microsoft 365 | `PT_MV_UNICODE` | `;` | `Home;Work` |

There is no separator before a value while the joined text is still empty. With `;`, the values `a`, empty and `b` give `a;;b`, and empty and `Hello` give `Hello`.

**An empty StringValue.** "Contains" matches every message that has the property, and "does not contain" matches none. Outlook 2002 and 2003 differ when the message's text is empty as well: there "contains" doesn't match, and "does not contain" does.

**Run on messages.** Each comparison was run in every version ([Decompilation §22.112](../Decompilation.md#22112-comparing-document-properties)). A larger set of rules was run in Outlook 2002–2024 and Microsoft 365, with the same results ([`0x00DF`](../Elements/0x00DF.md#run-on-messages)).

## Versions

Every version has this layout. Its Strings are ANSI before version 1000000 and UTF-16 from it, and its String8 is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00DF`](../Elements/0x00DF.md#samples).

## In the Rules Wizard

The wizard fills it in from the Document or Form Properties dialog (2311), which takes a field, a condition and a value. Outlook 97 writes two records for an Office document property, and the later versions one ([MatchIfMissing](#matchifmissing)).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The dialog offers the 26 [Office document properties](#office-document-properties) and the fields of forms the user chooses ([Forms' fields](#forms-fields)). |
| Outlook 98 | Ran it | Choosing Author under Document fields, with "contains" and a value, gave one DocumentProperty record with MatchIfMissing `0`. The rule's description shows the placeholder "selected properties" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000–2007 | Ran it | Adds one record with MatchIfMissing `0`, as Outlook 98 does. A saved pair stays a pair, with the copy's tag taken from its place in the list. |
| Outlook 2010–Microsoft 365 | Ran it | Like Outlook 2007. Read from the code: the dialog gets the IDs of all 52 names with `GetIDsFromNames`. |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.6](../Decompilation.md#36-checked-by-running-it), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§8.8](../Decompilation.md#88-unchanged-from-outlook-2003), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007), [§10.2](../Decompilation.md#102-definitions-and-parameters), [Appendix](../Decompilation.md#appendix-open-questions).
