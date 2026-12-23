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
| Forms | variable | String. The forms' display names, separated by `;`. Outlook 97 puts a space after each `;`. |
| NumberOfProperties | 2 (or 6) | Number of DocumentProperty records that follow, as a Count ([Rules §2.1](../Rules.md#21-count)). It is narrower than NumberOfClasses because Outlook 97 writes it as an MFC count. |
| Properties | variable | DocumentProperty records. |
| NumberOfClasses | 4 | Number of message classes that follow, as a `u32`. |
| Classes | variable | Message classes, for example `IPM.Appointment`. Each is a String8, ANSI in every generation. |

**DocumentProperty**

| Field | Size | Description |
|---|---|---|
| Field | variable | String. The property's display name, for example `Author`. Outlook limits it to 32 characters. |
| PropTag | 4 | The property's tag, for example `0x81A2001F` or `0x8308001F`. The IDs in the samples are those of named properties, `0x8000` or more. Each store gives them its own IDs, so Field identifies the property and the ID means nothing in another store. |
| StringMatch | 4 | `0` = contains, `1` = is exactly, `2` = does not contain. |
| StringValue | variable | String. The text to compare with. |
| NumberMatch | 4 | `0` = equals, `1` = not equal to, `2` = at most, `3` = at least, `4` = more than, `5` = less than. |
| NumberValue1 | 4 | `i32`. Compared with 16-bit (`PT_I2`) properties. |
| NumberValue2 | 4 | `i32`. Compared with 32-bit (`PT_LONG`) properties. |
| BoolMatch | 4 | `0` = yes / true, `1` = no / false. |
| Unknown1 | 4 | **[Unknown]** Always `1` in the samples. Outlook 97–2019 write `1` in every record they create, including those made in the Document or Form Properties dialog, and no version reads it. So Outlook's behaviour can't show what it means ([Appendix A](../Rules.md#appendix-a-open-questions)). |
| DateMatch | 4 | `0` = before, `1` = after. |
| DateValue | 12 | OleDateTime. Defaults to the current time. |
| MatchIfMissing | 4 | What to do when the message lacks the property. With `1`, Outlook tests the next property instead. With any other value, the condition fails ([MatchIfMissing](#matchifmissing)). The field is present only when the stream's version is 970102 or later, which is every format except G0s (version 0). G0 streams count as 970102. |

**Which match field applies.** The type in PropTag decides. Strings use StringMatch, booleans BoolMatch and dates (`PT_SYSTIME`) DateMatch. Integers use NumberMatch, with NumberValue1 for `PT_I2` and NumberValue2 for `PT_LONG`. The unused fields are written as zero or null. How Outlook compares the values is in [Document properties](#document-properties).

**The type in PropTag.** When writing a format older than 1000000, Outlook 2002–2024 and Microsoft 365 change a `PT_UNICODE` type in PropTag to `PT_STRING8`.

**Property IDs are remapped when loading.**

* Outlook 2002 maps Field back to a property ID in the current store by name, so the stored ID only matters if the name isn't found.
* Outlook 2003 and later look Field up, ignoring case, in a table of the 26 Office document properties' menu texts ([Office document properties](#office-document-properties)). On a match they use the property's internal name, and otherwise Field itself.
  * They then call `GetIDsFromNames` with `MAPI_CREATE` on the default store's Inbox for that name in `PS_PUBLIC_STRINGS`, and replace PropTag's ID with the result, keeping its type. With `MAPI_CREATE` the name always gets an ID, so the stored ID is always replaced when the lookup succeeds.
  * This was read from the code of Outlook 2003–2013, and the code of Outlook 2016–2024 does the same ([Decompilation §2.9](../Decompilation.md#29-parameters)). When Outlook 2003 and later loaded the samples, the IDs changed ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions)).

## MatchIfMissing

Outlook 97–2024 and Microsoft 365 test the properties in order and need all of them to match. MatchIfMissing `1` changes that for the property and the one after it:

* if the message has the property, Outlook tests it and **skips the next property**;
* if the message doesn't have it, Outlook ignores it and tests the next property instead.

So a pair means "test the property under its first name, or under its other name if the first is missing". A missing property without MatchIfMissing fails the condition. Outlook tests for the value `1` and not for any non-zero value, so any other value behaves like `0`.

In the samples, MatchIfMissing is `1` only in the first record of the pairs Outlook 97 made, and `0` in every other record. Pairs under two names are made only by Outlook 2003 and later, since Outlook 97's pairs repeat one name:

* **Outlook 97**'s dialog has no control for it. For an Office document property picked from the menu, Outlook 97 writes two records. The first has MatchIfMissing `1`, and the second is a copy with `0` and the same Field and values. Only the first property of the list gets a copy with its own PropTag. A later one's copy has another property's tag ([Outlook bugs §19](../OutlookBugs.md#19-outlook-97-gives-a-document-propertys-copy-another-propertys-tag)). A pair with the same PropTag behaves like one record with `0`, because when the property is missing, the second record fails the condition. A form's own field gets one record, with `0` ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).
* **Outlook 98** wrote one record with MatchIfMissing `0`, and no copy, for Author chosen under Document fields in the Document or Form Properties dialog ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). Importing Outlook 97's pairs kept both records of each ([Rules Wizard §12.3](../RulesWizard.md#123-export-import-and-options)).
* **Outlook 2000–2024 and Microsoft 365** write a pair for a property whose MatchIfMissing is set. When the list is saved, a copy follows it under the property's other name ([Office document properties](#office-document-properties)), with MatchIfMissing `0`. Outlook 2000 never sets the field itself. Outlook 2003 and later set it when the user picks an Office document property from the dialog's menu. This was read from the code ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). Outlook 2003's and 2007's samples have only single records with `0`.

**Streams older than the field.** Outlook 97 keeps any value it reads. It also keeps the version of a stream too old to have the field. Its own copy stamped 970101 is saved again at 970101, without the field, and Export Rules writes those records without it too. Outlook 97 imports that export in the same run, but refuses it in a new profile, which reads an export as 970102 ([Outlook bugs §23](../OutlookBugs.md#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses)). A reader can read such an export as 970101 when it doesn't read as 970102.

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

Outlook 97's menu has the same 26 properties in this order, with these menu texts, under "Document fields". When its dialog opens, it asks the Inbox for the IDs of all 52 names in `PS_PUBLIC_STRINGS`. It asks for the 26 internal names first, in the menu's order, then the 26 display names. A record's PropTag has the internal name's ID with an ANSI type: `PT_STRING8` for the text properties, Keywords included, `PT_LONG` for the counts and `PT_SYSTIME` for the dates.

## Forms' fields

Outlook 97's dialog also offers the fields of forms the user chooses with "Forms..." in its menu, which opens the forms registry's "Select Forms" dialog. Each chosen form adds its display name to Forms and its message class to Classes, and its fields to the menu. A field's record has PropTag with the ID of the field's name in `PS_PUBLIC_STRINGS` and the field's own type, and MatchIfMissing `0` ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)):

* Only fields of these types are offered: `PT_I2`, `PT_LONG`, `PT_BOOLEAN`, `PT_STRING8`, `PT_UNICODE`, `PT_SYSTIME`, `PT_MV_LONG` and `PT_MV_STRING8`. Floating-point, currency, `PT_I8`, `PT_CLSID` and binary fields are left out.
* Each type offers its own tests:
  * text fields "contains", "is (exactly)" and "doesn't contain";
  * numbers the six NumberMatch tests, with `PT_I2` in NumberValue1 and `PT_LONG` in NumberValue2;
  * booleans "Yes" and "No";
  * dates "before" and "after", stored at midnight.
* In Outlook 97 and 98, a `PT_MV_LONG` field offers no test, and its record has StringMatch `-1`. A `PT_UNICODE` field's record has an empty StringValue, whatever was typed ([Outlook bugs §8](../OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields)).

## Document properties

A document property condition compares each property of the message with the values in its DocumentProperty record. Which match field applies to each type is [above](#layout).

Outlook 97 and Outlook 2003 compare these types in the same way:

* Integers: `PT_I2` properties are compared with NumberValue1 and `PT_LONG` properties with NumberValue2, as signed numbers.
* Booleans: BoolMatch `0` matches a non-zero value and `1` matches zero.
* Dates (`PT_SYSTIME`): DateMatch `0` matches dates before DateValue and `1` dates after it.

In both, "contains" and "does not contain" are case-sensitive, and "is exactly" ignores case. The text they compare differs:

* Outlook 97 compares ANSI strings (`PT_STRING8`). It first joins a multi-valued string (`PT_MV_STRING8`) with `|`. There is no `|` before a value while the text so far is empty, so `a`, empty, `b` gives `a||b`, and empty, `Hello` gives `Hello`. A property of any other type, `PT_UNICODE` for example, matches whatever its value, if the message has it.
* Outlook 2003 compares `PT_UNICODE` strings, with `wcsstr` for "contains" and "does not contain" and `_wcsicmp` for "is exactly". It first joins a multi-valued string (`PT_MV_UNICODE`, for example Keywords) with `;`.

Outlook 2007 and 2010 compare the same way as Outlook 2003. Both handle `PT_I2`, `PT_LONG`, `PT_ERROR`, `PT_BOOLEAN`, `PT_UNICODE`, `PT_SYSTIME` and `PT_MV_UNICODE`. Outlook gets a `PT_ERROR` value for a property the message doesn't have, and uses it for MatchIfMissing (Outlook 2010). Every test in Outlook 2007's and 2013's code was compared with Outlook 2010's, and they are the same:

* NumberMatch's six tests on signed numbers;
* the three string tests (a `PT_MV_UNICODE` value joined with `;` first);
* BoolMatch;
* DateMatch;
* a missing property with MatchIfMissing.

Rules that test strings, integers, booleans, dates and missing properties were run on messages in Outlook 2002–2024 and Microsoft 365, and gave the same results in each ([`0x00DF`](../Elements/0x00DF.md#run-on-messages)).

## Versions

The layout is the same in every version. Its Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), and its String8 is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00DF`](../Elements/0x00DF.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00DF`](../Elements/0x00DF.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16, and ANSI for the String8 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16, and ANSI for the String8 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16, and ANSI for the String8 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00DF`](../Elements/0x00DF.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16, and ANSI for the String8 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16, and ANSI for the String8 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Document or Form Properties dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Document or Form Properties dialog (2311) fills it in ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Its fields and tests are in [Office document properties](#office-document-properties) and [Forms' fields](#forms-fields). |
| Outlook 98 | Ran it | Choosing Author under Document fields, with "contains" and Kim, gave one DocumentProperty record, with MatchIfMissing `0`, where Outlook 97 writes two. The rule's description shows the placeholder "selected properties" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | The dialog took a value for `Author`, stored as one record with MatchIfMissing `0`, as in Outlook 98 ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). Read from the code: it never sets MatchIfMissing. Saving the list adds a copy of a property that has it set, under the property's other name, with MatchIfMissing `0` ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |
| Outlook 2002 | Read the code | The Document or Form Properties dialog (2311) takes a field, a condition and a value ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | An Office document property picked from the menu gets MatchIfMissing `1`, and a form's field gets `0`. Saving the list adds a copy under the property's other name with MatchIfMissing `0` ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |
| Outlook 2007 | Read the code | Like Outlook 2003, but the dialog gains an "Add to List" button ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)) and records each property's place in the table ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |
| Outlook 2010–2013 | Read the code | Like Outlook 2007, but names the user types in get MatchIfMissing `0`, and the dialog gets the IDs of all 52 names with `GetIDsFromNames` ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |
| Outlook 2016–Microsoft 365 | Read the code | No change from Outlook 2013 ([Rules Wizard §2](../RulesWizard.md#2-filling-in-parameters)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.6](../Decompilation.md#36-checked-by-running-it), [§7.2](../Decompilation.md#72-definitions-and-parameters), [§8.8](../Decompilation.md#88-unchanged-from-outlook-2003), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§9.7](../Decompilation.md#97-unchanged-from-outlook-2007), [§10.2](../Decompilation.md#102-definitions-and-parameters), [Appendix](../Decompilation.md#appendix-open-questions).
