# Bugs in Outlook's rules

This document lists mistakes in how Outlook reads, writes, converts or runs rules: places where Outlook does something its own design doesn't intend, or loses what a rule says. Each entry says which versions have it, what happens, and where the evidence is. A reader or writer of rules files may need to allow for them.

As elsewhere in this specification, **[Inferred]** marks a conclusion that wasn't seen directly. The evidence, with addresses, is in the [decompilation notes](Decompilation.md).

## Contents

* [4. Outlook 2002–2024 write an empty slot that Outlook 2010 can't read](#4-outlook-20022024-write-an-empty-slot-that-outlook-2010-cant-read)
* [5. Outlook 2016 compares the date span in UTC](#5-outlook-2016-compares-the-date-span-in-utc)
* [6. Outlook 97's size exception misses the bounds](#6-outlook-97s-size-exception-misses-the-bounds)
* [7. Outlook 97 forwards a message twice](#7-outlook-97-forwards-a-message-twice)
* [8. Outlook 97 can't test some form fields](#8-outlook-97-cant-test-some-form-fields)
* [9. Outlook 97 loses a custom action's export number](#9-outlook-97-loses-a-custom-actions-export-number)
* [10. Outlook 97 crashes on a recipient with no address type](#10-outlook-97-crashes-on-a-recipient-with-no-address-type)
* [12. Outlook 97's Modify reads an event choice it never set](#12-outlook-97s-modify-reads-an-event-choice-it-never-set)
* [13. Outlook 97 can't convert the Inbox Assistant's own rules](#13-outlook-97-cant-convert-the-inbox-assistants-own-rules)
* [15. Outlook 97 asks about the conflict again after Client](#15-outlook-97-asks-about-the-conflict-again-after-client)
* [16. Outlook 97 reads an address value from outside its block](#16-outlook-97-reads-an-address-value-from-outside-its-block)
* [17. Outlook 97 can't save an address list with a property type MAPI refuses](#17-outlook-97-cant-save-an-address-list-with-a-property-type-mapi-refuses)
* [18. Outlook 97 reads past the end of a rules file](#18-outlook-97-reads-past-the-end-of-a-rules-file)
* [19. Outlook 97 gives a document property's copy another property's tag](#19-outlook-97-gives-a-document-propertys-copy-another-propertys-tag)
* [20. Outlook 97 saves a number it refuses](#20-outlook-97-saves-a-number-it-refuses)
* [21. Outlook 97 loses an unfinished criterion it offers to finish](#21-outlook-97-loses-an-unfinished-criterion-it-offers-to-finish)
* [22. Outlook 97 crashes modifying a rule with no event](#22-outlook-97-crashes-modifying-a-rule-with-no-event)
* [23. Outlook 97 exports rules loaded at 970101 that a new profile refuses](#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses)
* [24. Outlook 97 crashes uploading a converted person test with no people](#24-outlook-97-crashes-uploading-a-converted-person-test-with-no-people)

## 4. Outlook 2002–2024 write an empty slot that Outlook 2010 can't read

**Versions.** Written by Outlook 2002–2024; refused when reading by Outlook 2010.

**What happens.** When Outlook writes a rule whose element list has an empty slot, it writes the null object tag `0x0000` with nothing after it. Outlook 2010 doesn't accept that tag when it reads, so it can't load what it wrote. No sample contains one.

**Evidence.** [Rules §2.5](Rules.md#25-object-tag).

## 5. Outlook 2016 compares the date span in UTC

**Versions.** Outlook 2016 before its update 16.0.5149.1000. The update fixes it when an Office update switch is on, and Outlook 2019–2024 fix it unless an Office setting turns the fix off.

**What happens.** "Received *in a specific date span*" (`0x00E1`) compares the message's received time, as stored in UTC, with dates the user entered in local time. **[Inferred]** The span is off by the time zone's offset.

**Evidence.** [`0x00E1`](Elements/0x00E1.md#running).

## 6. Outlook 97's size exception misses the bounds

**Versions.** Outlook 97, on the Exchange server. Later versions weren't checked.

**What happens.** On the server, "with a size *in a specific range*" (`0x00E0`) becomes "`PR_MESSAGE_SIZE` at least the minimum and at most the maximum". Its exception, `0x020C` ("except if it has a size *in a specific range*"), should be the opposite. Instead Outlook 97 uploads it as the opposite of "more than the minimum and less than the maximum". So a message whose size is exactly the minimum or the maximum matches the condition, but the exception doesn't exclude it. On the client, an exception is its condition's test inverted ([Running §3](Running.md#3-condition-tests)), so the same rule can treat such a message differently on the server and on the client.

**Checked.** This was seen by running Outlook 97's own code.

**Evidence.** [`0x00E0`](Elements/0x00E0.md#on-the-exchange-server), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 7. Outlook 97 forwards a message twice

**Versions.** Outlook 97. Later versions match a deferred action message to its rule ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)); whether they avoid this wasn't checked.

**What happens.** Outlook 97 gives the Exchange server its rules: a rule the server can run by itself, such as "forward it to", goes up with its own actions, and a rule with client-only parts goes up with a deferred action that hands the message back ([Server rules §2](ServerRules.md#2-uploading-rules)). When a message matches both kinds, the server forwards it, and hands it back for the other rule. Outlook 97 then runs its rules on the message again.

* It leaves out the forward rule when the rules file marks it as uploaded (ServerRule `1`, [Rules §5.1](Rules.md#51-ruleheader)) and the message is in an Exchange mailbox (or was received at an `EX` address).
* When the forward rule's ServerRule is `0` but the server has the rule, the forward runs again, and a second copy is sent.

**Checked.** Ran it end to end with the CD's Exchange client:

* Outlook 97 uploaded `Outlook97_Forward.rwz`'s rule with `OP_FORWARD`, and `Outlook97_AssignToCategory.rwz`'s with `OP_DEFER_ACTION`, and set both rules' ServerRule.
* Mail then arrived while Outlook wasn't running, on a server that runs `OP_FORWARD` as MS-OXORULE describes. The server forwarded it once.
* With that rules file, Outlook set the category and submitted nothing, so one forward went out. With the samples' own file (ServerRule `0`), Outlook also submitted a forward, from the mailbox's owner, and two went out.
* Mail that arrived while Outlook was running gave the same: one forward with the rules file Outlook wrote, two with the samples' own file.

**Evidence.** [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 8. Outlook 97 can't test some form fields

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), Outlook 97 offers a form's fields of several types, but two of them can't be tested:

* A multi-valued number field (`PT_MV_LONG`) offers no test to choose. Added to the list, its record has StringMatch `-1` and no value.
* For a Unicode text field (`PT_UNICODE`), the dialog takes the text, but the record has an empty StringValue.

**Checked.** This was seen by running Outlook 97's own code, with a form whose fields had these types. It was seen again in real Outlook 97 on Windows Messaging's own MAPI, making the corpus case `Property_FormTypes`: the Unicode field's "draft" was saved as an empty StringValue, and the multi-valued number field, offered with an empty Condition list, saved "3" as 0.

**For a reader or writer.** A DocumentProperty record from Outlook 97 can have StringMatch `-1`, outside the values in [FormParameter](Parameters/FormParameter.md#layout).

**Evidence.** [FormParameter: Forms' fields](Parameters/FormParameter.md#forms-fields), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 9. Outlook 97 loses a custom action's export number

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** A custom action's Location is `4.0;`*path*`;`*number*, where *number* picks the DLL's export ([0x013F](Elements/0x013F.md#the-custom-action-interface)).

1. To load the action, Outlook 97 writes a NUL over the second `;`, in Location itself rather than in a copy. This happens when the user clicks Change in the "Select Custom Action" dialog, and each time the rule runs.
2. The next save writes Location with the NUL in it.
3. When the rules are read again, Location ends at the NUL, so Outlook 97 looks for export `1`.
4. If the action's export has another number, it isn't found, and the action is skipped without a message.

**Checked.** This was seen by running Outlook 97 with Microsoft's AdContac sample, whose action is export `1`.

* Chosen and changed in the Rules Wizard, the action was saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`, NUL, `1` ([0x013F](Elements/0x013F.md#microsofts-adcontac-sample)).
* With a rule whose Location named export `2` as Select Custom Action copies it, `4.0;`*path*`;2`, mail arriving made Outlook ask AdContac for export `2`. AdContac has no export `2`, so the action was skipped without a message.
* With the same rule saved as Outlook 97 saves it, `4.0;`*path*, NUL, `2`, Outlook asked for export `1`, and AdContac's action ran.

The repository's Outlook 97 sample shows it: in `Actions/PerformCustomActionAction/Outlook97_PerformCustomAction.rwz`, Location ends `autoread.dll`, NUL, `1`. That action is export `1`, so it still loads.

**For a reader or writer.** A Location from Outlook 97 can contain a NUL. The part after it is the export number that was lost.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 10. Outlook 97 crashes on a recipient with no address type

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** "Sent to *people or public group*" (`0x00CC`) compares each recipient's `PR_ADDRTYPE` with `CCMAIL` ([0x00CC](Elements/0x00CC.md#running)). It doesn't check that the recipient has an address type. When neither the recipient table nor the address book gives one, Outlook 97 reads the error value MAPI returns in its place as the address of a string, and the access violation ends Outlook 97. This happened even when an earlier recipient had already matched.

**Checked.** This was seen by running Outlook 97's own code, with a message whose recipient had a search key and a recipient type but no address type. It was also run inside Outlook 97 on the CD's Exchange client. A message delivered while Outlook ran, with a recipient that had only a display name and `MAPI_TO`, with or without a search key, ended Outlook 97. It did so too when the recipient before it was one the condition matched, and when the recipient had the one-off EntryID a MIME reader gives such an address (MS-OXCMAIL 2.2.3.1.1), with an empty address type and address. The message stayed in the Inbox.

The access violation needs the error value not to be a readable address, as on Windows NT 4.0, where this was run. Windows 95 wasn't checked.

**Which messages.** A recipient without an address type is allowed: a recipient row's address type can be "no type" (MS-OXCDATA 2.8.3.1), and a MIME reader sets no address type for an Internet address with no address part (MS-OXCMAIL 2.2.3.1.1).

**For a reader or writer.** Nothing in the rules file causes this.

**Evidence.** [Decompilation §3.4](Decompilation.md#34-the-rule-evaluator).

## 12. Outlook 97's Modify reads an event choice it never set

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Modify opens the wizard on a rule and ticks "received" or "sent" on its start page from the flags of `0x0190` ("apply this rule *after the message arrives*"): `0x1` ticks "received", and otherwise `0x4` ticks "sent" ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). With neither bit, such as flags `0` or `8`, Outlook doesn't set the choice, so it is whatever was left in memory.

* If that ticks a button, Next and Finish save that event.
* If it ticks neither, the conditions page offers nothing. Next or Finish asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". After Yes, the description shows the placeholder "after arrival", and Finish refuses the rule because a value isn't set.

**Checked.** This was seen by running Outlook 97 on a rule with flags `0`, and with flags `8`, with the choice set just before Outlook read it: `0` or `1` ticked "received" or "sent", and Finish saved `1` or `4`; `7` ticked neither. The code that never sets the choice was read. The choice is kept on the stack, so without that it holds what earlier code left there, which wasn't seen on Windows.

**For a reader or writer.** Write `0x0190` with `0x1` or `0x4` set. A rule with neither bit can't be relied on to open the same way twice.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 13. Outlook 97 can't convert the Inbox Assistant's own rules

**Versions.** Outlook 97. Later versions weren't run on these rules.

**What happens.** When the user agrees to convert the Inbox Assistant's rules, Outlook 97 reads each rule's `PR_RULE_PROVIDER_DATA` without checking that the rule has it. The Inbox Assistant doesn't write it ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)), and the server keeps provider data only when a client sets it (MS-OXORULE). For a rule property with no value, the server gives either a default value or an error, as its implementation chooses (MS-OXORULE 3.1.4.1).

* When the server gives an error, Outlook takes the error code in place of the data's size, and asks for that much memory (`0x8004010F` bytes, more than a program can have). That fails, and Outlook stops converting. It shows no message. With that rule alone, the Rules Wizard window opened with only the user's own rules, nothing was saved, and the rule stayed on. Since the rule is still on, Outlook asks again the next time the Rules Wizard opens, and stops again.
* When the server gives an empty value, the rule is converted: it was saved as "Inbox Assistant rule #1", and the Inbox Assistant's rule was turned off.

**[Inferred]** So on a server that gives an error for the missing property, Outlook 97 converts no rule made by Exchange 5.0's Inbox Assistant. Which answer Exchange 5.0 gives wasn't seen.

**Checked.** Ran it with the CD's Exchange client:

* Outlook 97 without the Rules Wizard: Tools, Inbox Assistant, Add Rule, "Hello" in Subject, Delete, OK. The server got one rule, with `MSFT:TDX Rules` and no provider data or name.
* Outlook 97 with the Rules Wizard, on that rule: Yes to the prompt converted nothing and turned nothing off, and the rules file was unchanged. Opened again after Cancel, the Rules Wizard asked again, and again converted nothing.
* The server's answer for the missing property, an error or an empty value, came from a server model.

**For a reader or writer.** The conversion in [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) needs rules with provider data.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules).

## 15. Outlook 97 asks about the conflict again after Client

**Versions.** Outlook 97.

**What happens.** When the user picks Client in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), Outlook 97 uploads the local rules at once. It writes the rules file only if the user then changes something in the Rules Wizard window and clicks OK. Otherwise the file stays as it was, so the next time the window opens Outlook makes the same comparison and asks again. Each Client answer uploads the rules again.

**Checked.** Ran it with the CD's Exchange client: the server had two uploaded rules and the file had the same rules, never uploaded. After Client and OK with nothing changed, the file was unchanged and the window asked again. After Client, a change and OK, it didn't.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "The server's rules when the window opens".

## 16. Outlook 97 reads an address value from outside its block

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** In an address list, each string or binary value is stored as an offset into the entry's block ([AddressParameter](Parameters/AddressParameter.md)). When it loads the rules, Outlook 97 turns every offset into a pointer with MAPI's `ScRelocProps`, which doesn't check them, and Outlook 97 doesn't check them either. A value whose offset or length takes it past the end of the block points at whatever memory follows the block. Outlook 97 shows no message. Running the rule compares that memory, and the next save writes it into the file in the value's place, with its offset made good. A value far enough outside the block points at memory that isn't there. MAPI's helpers then refuse the entry, and Outlook 97 goes on as in [§17](#17-outlook-97-cant-save-an-address-list-with-a-property-type-mapi-refuses): it loads the rules with no message and can't save them.

**Checked.** This was seen by running Outlook 97's own code, with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`. In `Outlook97_SentTo.rwz`, whose block is `0xF9` bytes, `PR_SEARCH_KEY` (`0x300B0102`)'s 27 bytes were moved from offset `0xC8` to `0xF0`. Outlook 97 loaded the rule with no message. The save wrote the key back at `0xC8`: its first 9 bytes were the end of the block, and the other 18 were the bytes after the block in memory. Offsets `0x7FFF` and `0x1000000` were saved as zeros, the emulator's empty memory.

**Samples.** In `Bugs/`:

* `Bug_Outlook97_SearchKeyPastItsBlock.rwz`: `Outlook97_SentTo.rwz` with that offset changed to `0xF0`.
* `Bug_Outlook97_AddressPointsNowhere.rwz`: `Outlook97_From.rwz`'s rules, in Outlook 97's own copy, with 6 bytes of the address block repeated at 199. One of the entry's strings then points at memory that isn't there (`0xBFF08042` in the run).

**For a reader or writer.** Readers SHOULD reject a value that doesn't lie inside its block. A rules file saved by Outlook 97 can hold values made of other memory, where the file it loaded had such a value.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "Address lists".

## 17. Outlook 97 can't save an address list with a property type MAPI refuses

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** MAPI's property helpers refuse an entry with a string or binary they can't read ([§16](#16-outlook-97-reads-an-address-value-from-outside-its-block)), and some property types, among them `PT_UNSPECIFIED` (`0x0000`) and `PT_NULL` (`0x0001`) ([AddressParameter](Parameters/AddressParameter.md)). When an address list in the file holds a property of such a type, Outlook 97 loads the rules with no message, though MAPI fails to relocate or copy the entry; Outlook 97 doesn't check either result, and keeps the entry with no properties. When it saves, it copies the entry again, which fails again, and it doesn't check that either. It then writes the entry's BlockSize and block from a size and pointer that were never set: whatever an earlier call left on the stack. What follows depends on those bytes.

**Checked.** This was seen by running Outlook 97's own code, with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`. With `PR_RECIPIENT_TYPE` (`0x0C150003`)'s type changed to `0`, `1`, `9` or `0x1000` in `Outlook97_SentTo.rwz`, Outlook 97 loaded the rules with no message. In every save, the size left on the stack was `0x10004800` bytes (256 MB), and the pointer was an address in the stack. Outlook 97's buffer for the file grew to that size, and copying that many bytes from the stack ran off its end. Nothing caught the access violation, and the rules file was left as it was. Where the buffer can't grow that far, MFC throws `CMemoryException` instead. Saved on its own, nothing caught it. Saved by the Rules Wizard window's OK, OK caught it and showed "Out of memory.", and Outlook went on. **[Inferred]** On a real system the stack holds other values, so the save may instead write a block of the wrong size.

**In the Rules Wizard.** Run in Outlook 97 on real MAPI, with such a rule imported with Import Rules:

* Describing the rule ends Outlook: the description reads the entry's display name from the missing properties, and nothing catches the access violation. Import selects the rule it imported, which describes it, so importing such a rule as the last one in the file ends Outlook.
* Imported after a plain rule, the window's OK uploads the rules to the Exchange server. The rule with the entry isn't uploaded: Outlook says "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated." and turns it off. Then the save fails as above, and Outlook ends. The server keeps the other rules.

**Sample.** `Bugs/Bug_Outlook97_RecipientTypeUnspecified.rwz`: `Outlook97_SentTo.rwz` with `PR_RECIPIENT_TYPE` (`0x0C150003`) made `PT_UNSPECIFIED`.

**For a reader or writer.** Writers MUST NOT write a property type that MAPI's helpers refuse. Readers SHOULD reject one.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "Address lists".

## 18. Outlook 97 reads past the end of a rules file

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Outlook 97 reads the rules file through MFC's archive, which fills its buffer from the file in blocks. When the file ends early, a fill copies nothing and reports no error, so the archive goes on reading the bytes it already had. Outlook 97 doesn't check for the end of the file either. So a file that ends early isn't always refused: according to where it ends, Outlook 97 refuses it with a message, loads it with values that aren't in the file, or ends with an access violation. A file it loads is then saved with those values. A count read from those bytes can be large: Outlook 97 then makes that many rules or values, which can take a long time and a lot of memory.

**Checked.** This was seen by running Outlook 97's own code. `Outlook97_BodyContains.rwz`'s rules, in Outlook 97's own copy, are 162 bytes. Cut at every length from 30 bytes, they were refused with "An attempt was made to access past its end." (71 lengths), "has a bad format." (16) or "contained an unexpected object." (14), were loaded (19), or ended with an access violation (12). Cut at 63 bytes, inside the rule's header, the rule was loaded with no message and saved with no elements and with RunError and ServerRule `0x000E0000`, half of each made of bytes not in the file.

Two more files show how far this goes:

* With 4 bytes taken out of the header of `Outlook97_NotifyDelivered.rwz`'s rules, the rule count is read from the rule's name: `0x6C65`. Outlook 97 loaded 27,749 rules with no message, and saved them in a file of 444,146 bytes.
* Cut at 157 bytes, inside the form names of `0x00DF` ("with *selected properties* of documents or forms") in `Outlook97_FormFieldsNotTested.rwz`'s rules, the count of names was `0xECD01`: the file's last byte, then three bytes left in the buffer from the start of the file. Outlook 97 read 970,497 names, about 1.3 billion instructions, then refused the file with "has a bad format." and kept no rules.

**Samples.** In `Bugs/`, each in Outlook 97's own copy:

* `Bug_Outlook97_CutShort.rwz`: `Outlook97_BodyContains.rwz`'s rules cut at 63 bytes.
* `Bug_Outlook97_HeaderShifted.rwz`: `Outlook97_NotifyDelivered.rwz`'s rules without bytes 12–15.
* `Bug_Outlook97_CutInAStringList.rwz`: `Outlook97_FormFieldsNotTested.rwz`'s rules cut at 157 bytes.

**For a reader or writer.** Readers SHOULD refuse a file that ends early. A rules file saved by Outlook 97 may have values that weren't in the file it loaded.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "Streams that end early".

## 19. Outlook 97 gives a document property's copy another property's tag

**Versions.** Outlook 97.

**What happens.** Outlook 97 saves each Office document property picked from the menu as two records. The second is a copy with MatchIfMissing `0` ([FormParameter](Parameters/FormParameter.md#matchifmissing)). The Document or Form Properties dialog keeps a list of 52 names, each with a type and the ID the store gave it. The list has the 26 internal names in the menu's order, then the 26 display names in the same order. The first record has the property's internal name. For the copy, Outlook 97 starts at the internal name's place and moves on as many places as the property's place in the dialog's list, counting from 0. It uses the tag of the name it reaches. The property's display name is 26 places on, so only the list's first property gets its own tag. For example, a list of Bytes, Author, Words and Creation Time gave copies with the tags of ByteCount, ByteCount, the display name Bytes and HiddenCount.

The copy then tests that other property, with the criterion's condition and value. Take a rule with Author "is (exactly)" Smith, then Words "is at least" 7. Words' copy tests Author. A message by Smith with no word count matched the rule. A message by Smith with 7 words matched. A message with 7 words and no Author didn't, and nor did a message by Smith with 3 words.

**Checked.** Run in Outlook 97 on Windows Messaging's own MAPI, with Personal Folders' IDs, and on the CD's Exchange client, with mail delivered while Outlook ran. On Exchange the named property IDs came from a server model that gives each name one ID, as MS-OXCPRPT 3.2.5.10 requires. The result doesn't depend on the IDs' values.

**For a reader or writer.** The second record of a pair can name another property, with that property's type. Keep it as it is.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 20. Outlook 97 saves a number it refuses

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), a number box is checked one way and saved another.

* The check refuses 0, text that isn't a number, and numbers outside -2147483648 to 2147483647, with "Invalid property value(s); numeric value out of range". It also refuses "0e1", ".e", "1e400" and "1e-400".
* The save keeps only the whole number at the start of the box. So "1.5", "1e3", "1e+3", "1e+x", "1e-0", "1.5e3" and "1e-320" are saved as 1, and "07" as 7, without a message.
* "0.99999999999999999999", ".5" and "0.05" pass the check and are saved as 0, the one value the check is there to refuse.

The check reads the box as a floating-point number, while the save reads only the whole number at its start. As a floating-point number, ".5" and "0.05" aren't 0, "0.99999999999999999999" rounds to 1, "1e-320" is a tiny number that isn't 0, and "1e-400" is too small and becomes 0.

**Checked.** Run in real Outlook 97 on Windows Messaging's own MAPI, with the Office field Pages, making the corpus cases `Property_Number_*`. `Property_Number_AlmostOne` saved NumberValue `0`.

**For a reader or writer.** A number criterion from Outlook 97 can have the value `0`, and its value can differ from what was typed ([FormParameter](Parameters/FormParameter.md)).

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 21. Outlook 97 loses an unfinished criterion it offers to finish

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Closing the Document or Form Properties dialog with a criterion typed but not added to the list asks "You have a partially-specified criterion which has not been added to the list. Would you like to finish specifying it now?". Yes keeps the dialog open, but first sets its boxes up again for the field, as picking the field does: the condition goes back to the field's first, and the value box is emptied. What was typed is lost, and Add to List then saves the criterion with an empty value.

**Checked.** Run in real Outlook 97 on Windows Messaging's own MAPI, making the corpus cases `Property_NotAdded_Yes` and `Property_NotAdded_No`. The Yes case types its value again before Add to List.

**For a reader or writer.** A criterion from Outlook 97 can have an empty value ([FormParameter](Parameters/FormParameter.md)).

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 22. Outlook 97 crashes modifying a rule with no event

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Modify opens the wizard on a page chosen from the rule's elements. A rule Outlook writes always has the event `0x0190` ("apply this rule *after the message arrives*"), and it opens on the start page. A rule with no `0x0190` and no element with a parameter, such as "sent directly to me" and "delete it" alone, opens on the last page instead. That page's set-up uses the wizard's own Finish button, which Outlook adds to the window only after the first page is shown. So it reads through a null pointer, and the access violation ends Outlook 97.

**Checked.** This was seen by running Outlook 97 on such a rule, made by hand and imported with Import Rules. The page that is shown first, and the code that reads the button, were read.

**For a reader or writer.** Write `0x0190` in every rule.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 23. Outlook 97 exports rules loaded at 970101 that a new profile refuses

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Outlook 97 keeps the version of the rules file it loaded. A file stamped 970101, from a build before Outlook 97, has no MatchIfMissing in its document properties ([FormParameter](Parameters/FormParameter.md)). Export Rules then writes the document properties without the field, though an export has no version stamp. In the same run, Import reads the export back the same way and adds its rules. A new profile reads an export as 970102, with the field, and refuses the file: "The file you are trying to import has an improper format. No rules were added."

**Checked.** This was seen by running Outlook 97 with a rules file stamped 970101 holding a document properties condition, exporting, and importing the export in the same run and in a new profile.

**For a reader or writer.** If an export with document properties doesn't read with MatchIfMissing, read it again without the field.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 24. Outlook 97 crashes uploading a converted person test with no people

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Converting an Inbox Assistant rule, Outlook 97 makes "from *people or public group*" (`0x00CB`) from a test of `PR_SENDER_SEARCH_KEY`, and "sent to *people or public group*" (`0x00CC`) from a test of `PR_SEARCH_KEY`. It takes the people from the person's `RES_COMMENT` around the test, or from the `RES_SUBRESTRICTION` on the recipients ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). A `RES_PROPERTY` test with neither around it still gives the element, but with no address list. The Rules Wizard window shows the rule, and OK then uploads it. Building the element's server form, Outlook counts the entries of the missing address list, reads through a null pointer, and the access violation ends Outlook 97 before anything is saved.

**Checked.** This was seen by running Outlook 97 on Inbox Assistant rows put on the server by hand: one testing `PR_SENDER_SEARCH_KEY` with `RELOP_EQ`, and one testing `PR_SEARCH_KEY` with `RELOP_EQ`. Each ended Outlook on its own. With both rules deleted in the window before OK, Outlook went on, and both rows were turned off either way. The Inbox Assistant's own dialogs always put the comment or the subrestriction around these tests ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)), so only another program's rows do this.

**For a reader or writer.** A `0x00CB` or `0x00CC` with no address list can't be uploaded by Outlook 97.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules).
