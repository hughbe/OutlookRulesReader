# Bugs in Outlook's rules

This document lists mistakes in how Outlook reads, writes, converts or runs rules: places where Outlook does something its own design doesn't intend, or loses what a rule says. Each entry says which versions have it, what happens, and where the evidence is. A reader or writer of rules files may need to allow for them.

As elsewhere in this specification, **[Inferred]** marks a conclusion that wasn't seen directly. The evidence, with addresses, is in the [decompilation notes](Decompilation.md).

## Contents

* [1. Converting some Inbox Assistant rules crashes Outlook 97](#1-converting-some-inbox-assistant-rules-crashes-outlook-97)
* [2. Outlook 97 converts "not sent to me" into "sent to me"](#2-outlook-97-converts-not-sent-to-me-into-sent-to-me)
* [3. Outlook 97 switches off Inbox Assistant rules it can't convert](#3-outlook-97-switches-off-inbox-assistant-rules-it-cant-convert)
* [4. Outlook 2002–2024 write an empty slot that Outlook 2010 can't read](#4-outlook-20022024-write-an-empty-slot-that-outlook-2010-cant-read)
* [5. Outlook 2016 compares the date span in UTC](#5-outlook-2016-compares-the-date-span-in-utc)
* [6. Outlook 97's size exception misses the bounds](#6-outlook-97s-size-exception-misses-the-bounds)
* [7. Outlook 97 forwards a message twice](#7-outlook-97-forwards-a-message-twice)
* [8. Outlook 97 can't test some form fields](#8-outlook-97-cant-test-some-form-fields)
* [9. Outlook 97 loses a custom action's export number](#9-outlook-97-loses-a-custom-actions-export-number)
* [10. Outlook 97 crashes on a recipient with no address type](#10-outlook-97-crashes-on-a-recipient-with-no-address-type)
* [11. Outlook 97 drops an Inbox Assistant test with several words](#11-outlook-97-drops-an-inbox-assistant-test-with-several-words)
* [12. Outlook 97's Modify reads an event choice it never set](#12-outlook-97s-modify-reads-an-event-choice-it-never-set)
* [13. Outlook 97 can't convert the Inbox Assistant's own rules](#13-outlook-97-cant-convert-the-inbox-assistants-own-rules)
* [14. Outlook 97 leaves half of its old server rules](#14-outlook-97-leaves-half-of-its-old-server-rules)
* [15. Outlook 97 asks about the conflict again after Client](#15-outlook-97-asks-about-the-conflict-again-after-client)
* [19. Outlook 97 gives a document property's copy another property's tag](#19-outlook-97-gives-a-document-propertys-copy-another-propertys-tag)

## 1. Converting some Inbox Assistant rules crashes Outlook 97

**Versions.** Outlook 97. Outlook 98 handles the same actions ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)); how it converts the bitmask test wasn't checked.

**What happens.** When the user agrees to convert the Inbox Assistant's server rules, Outlook 97 turns each test and action into an element. Some become elements that aren't in Outlook 97's definition table ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)):

* An action of type `OP_OOF_REPLY` (an out-of-office reply), `OP_BOUNCE`, or any type after `OP_DELETE`, such as `OP_MARK_AS_READ`, becomes `0x013D`.
* A `RES_BITMASK` test of `PR_MESSAGE_FLAGS` whose mask isn't `MSGFLAG_HASATTACH` becomes `0x00DD`, or `0x0209` inside `RES_NOT`.

Adding such an element to the converted rule, Outlook 97 reads the missing definition through a null pointer. Nothing catches the error. The program's start-up code passes it to Windows and then ends Outlook, so Outlook's own shutdown doesn't run. Outlook leaves Windows' error report on. **[Inferred]** So Windows first tells the user that Outlook failed, as it does for any program (Windows 95 says the program "has performed an illegal operation").

Nothing is saved: the rules file isn't written and no rule is uploaded. But each Inbox Assistant rule read before the failing one has already been turned off on the server. Those rules then run nowhere: the server ignores them, and they aren't among the user's rules. They aren't deleted, so turning them on again with the Inbox Assistant brings them back ([§3](#3-outlook-97-switches-off-inbox-assistant-rules-it-cant-convert)). The next time the user agrees to convert, Outlook 97 reads only the rules still on, and fails on the same rule.

**Checked.** This was seen by running Outlook 97's own code, with access violations handed to its exception handlers as Windows hands them.

* It was run as Outlook 97 starts: `OUTLOOK.EXE` with its main library and message loop, on Windows Messaging's own MAPI, with a profile whose only service was the CD's Exchange client. The mailbox held three Inbox Assistant rules, given provider data and names. Only the Exchange server was stood in for, by one written from Microsoft's protocol documents.
* Tools, then Rules Wizard, asked "Rules Wizard has detected active Inbox Assistant rules located on the Microsoft Exchange Server. Would you like to convert these to Rules Wizard rules?", and Yes was chosen.
* None of Outlook's handlers caught the error. The start-up code passed it to Windows (`UnhandledExceptionFilter`) and ended Outlook with the error's code, `STATUS_ACCESS_VIOLATION` (`0xC0000005`).
* Nothing had turned off Windows' error report. The error mode was `SEM_FAILCRITICALERRORS | SEM_NOOPENFILEERRORBOX`, without `SEM_NOGPFAULTERRORBOX`. The only top-level exception filter was the C++ run-time's in `RULESWIZ.DLL`, which passed the error on.
* The rules file was unchanged, and only the first rule had been turned off on the server. Starting Outlook again asked again and failed the same way, with no change on the server.
* Each action and test in **What happens** was run the same way, and each ended Outlook at the same place.

**Which rules.** Outlook 97 gets this far only with rules that have provider data, and a name unless the server gives an empty one, which the Inbox Assistant doesn't write ([§13](#13-outlook-97-cant-convert-the-inbox-assistants-own-rules)). Among those, any rule with "Only unread items", in its Advanced dialog: that is a `RES_BITMASK` test of `MSGFLAG_READ` ([Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions)). The actions don't come from Exchange 5.0's Inbox Assistant, whose Delete is a move to Deleted Items, and which makes no out-of-office reply or bounce. The Out of Office Assistant makes them, but Outlook 97 doesn't convert its rules ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

**For a reader or writer.** Outlook 98 makes the same element for these actions, but it doesn't crash ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). A rule containing `0x013D` still can't be loaded by any version.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), [§16](Decompilation.md#16-exchanges-assistants-emsuix32dll).

## 2. Outlook 97 converts "not sent to me" into "sent to me"

**Versions.** Outlook 97. Not traced in later versions.

**What happens.** When it converts an Inbox Assistant rule, Outlook 97 turns any test of `PR_MESSAGE_TO_ME` into `0x00C8` ("where my name is in the To box"), whatever value the test looks for. So an Inbox Assistant rule for messages *not* sent to the user becomes a rule for messages that *are*. Tests of `PR_MESSAGE_CC_ME` and `PR_MESSAGE_RECIP_ME` are handled in the same way. Outlook 97's own rules, read back from the server, don't have the problem: their test for `0`, the server form of `0x00CA` ("where my name is not in the To box"), comes back as `0x00CA` ([Server rules §5](ServerRules.md#5-reading-server-rules-back)).

**Checked.** This was seen by running Outlook 97's own code.

**Which rules.** Exchange 5.0's Inbox Assistant isn't affected: its "Sent directly to me" tests `PR_MESSAGE_TO_ME` for anything but `0`, and its "Only items that do not match" wraps the condition in `RES_NOT`, which converts to an exception ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)).

**Evidence.** [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 3. Outlook 97 switches off Inbox Assistant rules it can't convert

**Versions.** Outlook 97. Outlook 98 deletes the rules it converts; what it does with the others wasn't traced.

**What happens.** Converting, Outlook 97 turns off on the server every Inbox Assistant rule it has read, including rules it couldn't convert: for example a rule that tests the message class, which it reports as "failed to import". Such a rule then no longer runs anywhere: it isn't among the user's rules, and the server ignores it. It isn't deleted, so turning it on again with the Inbox Assistant brings it back.

**Checked.** This was seen by running Outlook 97's own code.

**Evidence.** [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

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
* When the forward rule's ServerRule is `0` but the server has the rule, the forward runs again, and a second copy is sent. "Delete it" also runs again.

**Checked.** Ran it end to end with the CD's Exchange client:

* Outlook 97 uploaded `Outlook97_Forward.rwz`'s rule with `OP_FORWARD`, and `Outlook97_AssignToCategory.rwz`'s with `OP_DEFER_ACTION`, and set both rules' ServerRule.
* Mail then arrived while Outlook wasn't running, on a server that runs `OP_FORWARD` as MS-OXORULE describes. The server forwarded it once.
* With that rules file, Outlook set the category and submitted nothing, so one forward went out. With the samples' own file (ServerRule `0`), Outlook also submitted a forward, from the mailbox's owner, and two went out.

**Evidence.** [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 8. Outlook 97 can't test some form fields

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), Outlook 97 offers a form's fields of several types, but two of them can't be tested:

* A multi-valued number field (`PT_MV_LONG`) offers no test to choose. Added to the list, its record has StringMatch `-1` and no value.
* For a Unicode text field (`PT_UNICODE`), the dialog takes the text, but the record has an empty StringValue.

**Checked.** This was seen by running Outlook 97's own code, with a form whose fields had these types.

**For a reader or writer.** A DocumentProperty record from Outlook 97 can have StringMatch `-1`, outside the values in [FormParameter](Parameters/FormParameter.md#layout).

**Evidence.** [FormParameter: Forms' fields](Parameters/FormParameter.md#forms-fields), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 9. Outlook 97 loses a custom action's export number

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** A custom action's Location is `4.0;`*path*`;`*number*, where *number* picks the DLL's export ([0x013F](Elements/0x013F.md#the-custom-action-interface)).

1. To load the action, Outlook 97 writes a NUL over the second `;`, in Location itself rather than in a copy. This happens when the user clicks Change in the "Select Custom Action" dialog, and each time the rule runs.
2. The next save writes Location with the NUL in it.
3. When the rules are read again, Location ends at the NUL, so Outlook 97 looks for export `1`.
4. If the action's export has another number, it isn't found, and the action is skipped without a message.

**Checked.** This was seen by running Outlook 97's own code with a stand-in DLL whose action is export `3`: after Change, the rule was saved as `4.0;C:\EXCHANGE\RULEACT.DLL`, NUL, `3`, and when it ran, Outlook asked the DLL for export `1`.

Microsoft's AdContac sample, run in Outlook 97 itself, was saved the same way: `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`, NUL, `1` ([0x013F](Elements/0x013F.md#microsofts-adcontac-sample)).

The repository's Outlook 97 sample shows it: in `Actions/PerformCustomActionAction/Outlook97_PerformCustomAction.rwz`, Location ends `autoread.dll`, NUL, `1`. That action is export `1`, so it still loads.

**For a reader or writer.** A Location from Outlook 97 can contain a NUL. The part after it is the export number that was lost.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 10. Outlook 97 crashes on a recipient with no address type

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** "Sent to *people or public group*" (`0x00CC`) compares each recipient's `PR_ADDRTYPE` with `CCMAIL` ([0x00CC](Elements/0x00CC.md#running)). It doesn't check that the recipient has an address type. When neither the recipient table nor the address book gives one, Outlook 97 reads the error value MAPI returns in its place as the address of a string, and the access violation ends Outlook 97 (exit code `0xC0000005`). This happened even when an earlier recipient had already matched.

**Checked.** This was seen by running Outlook 97's own code, with a message whose recipient had a search key and a recipient type but no address type. It was also run inside Outlook 97 on the CD's Exchange client. A message delivered while Outlook ran, whose one recipient had only a display name and `MAPI_TO`, with or without a search key, ended Outlook 97. The message stayed in the Inbox.

**For a reader or writer.** Nothing in the rules file causes this. **[Inferred]** Real messages' recipients almost always have an address type, so it is rare.

**Evidence.** [Decompilation §3.4](Decompilation.md#34-the-rule-evaluator).

## 11. Outlook 97 drops an Inbox Assistant test with several words

**Versions.** Outlook 97. Outlook 98 has the bug only for a form property's several values (read from its code). Later versions weren't checked.

**What happens.** In the Inbox Assistant, several words in the Subject or Message body box, separated by `;`, become a `RES_OR` with one test of the same property for each word ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)). Converting the rule, Outlook 97 recognises a `RES_OR` of words only when it tests the subject and the body for the same words.

* Any other `RES_OR` of words is dropped without a message, and the rule is converted, turned on, without it. So a rule whose only condition is a subject with `hello` or `world` becomes a rule for every message, and its actions, such as a move or a delete, apply to all of them.
* The same happens to a form property set in the Advanced dialog with several values, such as an author of `Smith; Jones` or a list value of `Low; High` ([Exchange assistants §5](ExchangeAssistants.md#form-properties)). Its `RES_EXIST` is dropped too, so nothing of the property's test is left.
* The Inbox Assistant's rule is turned off, as every converted rule is ([§3](#3-outlook-97-switches-off-inbox-assistant-rules-it-cant-convert)).
* Outlook 98 reports several words in the subject, or in the body, as too complex, and doesn't convert the rule. It still drops a form property's several values and their `RES_EXIST` without a message ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

**Checked.** This was seen by running Outlook 97's own code on the restrictions the Inbox Assistant writes. Outlook 98's part was read from its code.

**Evidence.** [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Decompilation §16](Decompilation.md#16-exchanges-assistants-emsuix32dll).

## 12. Outlook 97's Modify reads an event choice it never set

**Versions.** Outlook 97. Later versions weren't checked.

**What happens.** Modify opens the wizard on a rule and ticks "received" or "sent" on its start page from the flags of `0x0190` ("apply this rule *after the message arrives*"): `0x1` ticks "received", and otherwise `0x4` ticks "sent" ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). With neither bit, such as flags `0` or `8`, Outlook doesn't set the choice, so it is whatever was left in memory.

* If that ticks a button, Next and Finish save that event.
* If it ticks neither, the event is cleared: the description shows the placeholder "after arrival", no condition is offered, and Finish refuses the rule because a value isn't set.

**Checked.** This was seen by running Outlook 97's own code. One run ticked neither button and another ticked "received", depending only on what was left in memory. The code that never sets the choice was read.

**For a reader or writer.** Write `0x0190` with `0x1` or `0x4` set. A rule with neither bit can't be relied on to open the same way twice.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).

## 13. Outlook 97 can't convert the Inbox Assistant's own rules

**Versions.** Outlook 97. Later versions weren't run on these rules.

**What happens.** When the user agrees to convert the Inbox Assistant's rules, Outlook 97 reads each rule's `PR_RULE_PROVIDER_DATA`, then its other properties, including `PR_RULE_NAME`. It doesn't check that either property is there. The Inbox Assistant writes neither ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)), and the server keeps provider data only when a client sets it (MS-OXORULE).

* With no provider data, Outlook takes the error code in place of the data's size, and asks for that much memory (`0x8004010F` bytes, more than a program can have). That fails, and Outlook stops converting. It shows no message. With that rule alone, the Rules Wizard window opened with only the user's own rules, nothing was saved, and the rule stayed on. **[Inferred]** Since the rule is still on, Outlook asks again each time the Rules Wizard opens.
* With provider data but no name, it depends on the server, which may give a default value or an error for the missing name (MS-OXORULE). With an error, Outlook reads the error code as the address of the name, and ends with an access violation, as in [§1](#1-converting-some-inbox-assistant-rules-crashes-outlook-97). With an empty name, as Exchange 5.0 gave ([Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule)), the rule is converted under the name "Inbox Assistant rule #1", and the Inbox Assistant's rule is turned off.

So Outlook 97 converts no rule made by Exchange 5.0's Inbox Assistant.

**Checked.** Ran it with the CD's Exchange client:

* Outlook 97 without the Rules Wizard: Tools, Inbox Assistant, Add Rule, "Hello" in Subject, Delete, OK. The server got one rule, with `MSFT:TDX Rules` and no provider data or name.
* Outlook 97 with the Rules Wizard, on that rule: Yes to the prompt converted nothing and turned nothing off, and the rules file was unchanged.
* The same rule given provider data by hand: with the server giving an error for the name, Outlook ended with the error `STATUS_ACCESS_VIOLATION` (`0xC0000005`); with the server giving "", the rule was converted and uploaded as a `RuleOrganizer` rule named "Inbox Assistant rule #1".

**For a reader or writer.** The conversion in [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) needs rules with both properties.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules).

## 14. Outlook 97 leaves half of its old server rules

**Versions.** Outlook 97.

**What happens.** Before it uploads its rules, Outlook 97 removes its old server rules one at a time ([Server rules §2](ServerRules.md#2-uploading-rules)). It opens the rules table once. For the first removal it goes to row 0, for the second to row 1, and so on, and it stops when the row number reaches the number of rows. On a table that drops a removed row at once, the later rows move up after each removal. So Outlook removes the first, third, fifth… old rule, and stops halfway: of n old rules, n/2 rounded down stay. The server then has two copies of those rules, and runs both.

Whether Exchange's rules table drops a removed row while it is open was not checked. MS-OXCTABL says tables are dynamic. With a table that doesn't change while open, every old rule is removed.

**Checked.** Ran it with the CD's Exchange client, against a server whose rules table drops removed rows. With two old rules, the first was removed and the second stayed. With three, the second stayed.

**For a reader or writer.** A server's rules table can hold older `RuleOrganizer` copies of rules that are in the rules file.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "Updating the Exchange server".

## 15. Outlook 97 asks about the conflict again after Client

**Versions.** Outlook 97.

**What happens.** When the user picks Client in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), Outlook 97 uploads the local rules at once. It writes the rules file only if the user then changes something in the Rules Wizard window and clicks OK. Otherwise the file stays as it was, so the next time the window opens Outlook makes the same comparison and asks again. Each Client answer uploads the rules again, with the removal of [§14](#14-outlook-97-leaves-half-of-its-old-server-rules).

**Checked.** Ran it with the CD's Exchange client: the server had two uploaded rules and the file had the same rules, never uploaded. After Client and OK with nothing changed, the file was unchanged and the window asked again. After Client, a change and OK, it didn't.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it), "The server's rules when the window opens".

## 19. Outlook 97 gives a document property's copy another property's tag

**Versions.** Outlook 97.

**What happens.** Outlook 97 saves each Office document property picked from the menu as two records. The second is a copy with MatchIfMissing `0` ([FormParameter](Parameters/FormParameter.md#matchifmissing)). The Document or Form Properties dialog keeps a list of 52 names, each with a type and the ID the store gave it. The list has the 26 internal names in the menu's order, then the 26 display names in the same order. The first record has the property's internal name. For the copy, Outlook 97 starts at the internal name's place and moves on as many places as the property's place in the dialog's list, counting from 0. It uses the tag of the name it reaches. The property's display name is 26 places on, so only the list's first property gets its own tag. For example, a list of Bytes, Author, Words and Creation Time gave copies with the tags of ByteCount, ByteCount, the display name Bytes and HiddenCount.

The copy then tests that other property, with the criterion's condition and value. Take a rule with Author "is (exactly)" Smith, then Words "is at least" 7. Words' copy tests Author. A message by Smith with no word count matched the rule. A message by Smith with 7 words matched. A message with 7 words and no Author didn't, and nor did a message by Smith with 3 words.

**Checked.** Run in Outlook 97 on Windows Messaging's own MAPI, with Personal Folders' IDs, and on the CD's Exchange client, with mail delivered while Outlook ran. **[Inferred]** On Exchange the named property IDs came from a server model.

**For a reader or writer.** The second record of a pair can name another property, with that property's type. Keep it as it is.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it).
