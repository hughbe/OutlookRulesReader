# Bugs in Outlook's rules

This document lists mistakes in how Outlook reads, writes, converts or runs rules. In each of them Outlook does something its own design doesn't intend, or loses what a rule says. Each entry says which versions have the bug, what happens, how it was checked, and where the evidence is. A reader or writer of rules files may need to allow for them.

The entries' numbers are fixed, because other pages cite them, and some numbers are unused.

As elsewhere in this specification, **[Inferred]** marks a conclusion that wasn't seen directly ([Rules §1.5](Rules.md#15-conventions)). The evidence, with addresses, is in the [decompilation notes](Decompilation.md).

## Contents

* [4. Outlook 2002–2024 and Microsoft 365 end when they save an empty slot](#4-outlook-20022024-and-microsoft-365-end-when-they-save-an-empty-slot)
* [5. Outlook 2002 to 2016 compare the date span in UTC](#5-outlook-2002-to-2016-compare-the-date-span-in-utc)
* [6. Outlook 97's size exception misses the bounds](#6-outlook-97s-size-exception-misses-the-bounds)
* [7. Outlook 97 forwards a message twice](#7-outlook-97-forwards-a-message-twice)
* [8. Outlook 97, 98 and 2000 can't test some form fields](#8-outlook-97-98-and-2000-cant-test-some-form-fields)
* [9. Outlook 97 to 2010 lose a custom action's export number](#9-outlook-97-to-2010-lose-a-custom-actions-export-number)
* [10. Outlook 97 crashes on a recipient with no address type](#10-outlook-97-crashes-on-a-recipient-with-no-address-type)
* [12. Modify in Outlook 97 to 2003 reads an event choice it never set](#12-modify-in-outlook-97-to-2003-reads-an-event-choice-it-never-set)
* [13. Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules](#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)
* [15. Outlook 97 asks about the conflict again after Client](#15-outlook-97-asks-about-the-conflict-again-after-client)
* [16. Outlook 97, 98 and 2000 read an address value from outside its block](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)
* [17. Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)
* [18. Outlook 97 reads past the end of a rules file](#18-outlook-97-reads-past-the-end-of-a-rules-file)
* [19. Outlook 97 to Microsoft 365 give a document property's copy another property's tag](#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag)
* [20. Outlook 97, 98 and 2000 save a number they refuse](#20-outlook-97-98-and-2000-save-a-number-they-refuse)
* [21. Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish)
* [22. Outlook 97, 98 and 2000 crash modifying a rule with no event](#22-outlook-97-98-and-2000-crash-modifying-a-rule-with-no-event)
* [23. Outlook 97 exports rules loaded at 970101 that a new profile refuses](#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses)
* [24. Outlook 97 to 2024 and Microsoft 365 crash uploading a person condition with no people](#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-person-condition-with-no-people)
* [25. Outlook 97 empties its rules file on a full disk](#25-outlook-97-empties-its-rules-file-on-a-full-disk)
* [26. Outlook 97 to 2007 start with no rules when another program has their rules file open](#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)
* [27. Export Rules and Import Rules misreport file errors](#27-export-rules-and-import-rules-misreport-file-errors)
* [28. Outlook 97 to 2016 turn rules off when the server goes down during an upload](#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)
* [29. Outlook 97 deletes a deferred action message after a server outage without running it](#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)
* [30. Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)
* [31. The Exchange assistants write an unset reply template GUID](#31-the-exchange-assistants-write-an-unset-reply-template-guid)
* [32. Outlook 97 and 2002 to Microsoft 365 lose a category when the server goes down as a rule runs](#32-outlook-97-and-2002-to-microsoft-365-lose-a-category-when-the-server-goes-down-as-a-rule-runs)
* [33. Outlook 97 crashes choosing document properties in a profile with no default store](#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store)
* [34. Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section](#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)
* [35. Outlook 97 and 98 can split a double-byte character in their rules file's name](#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name)
* [36. Outlook 98's client-only warning has mismatched quotes](#36-outlook-98s-client-only-warning-has-mismatched-quotes)
* [37. A custom action that raises an exception ends Outlook 97 to 2010](#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010)
* [38. After a failed save, Outlook 98 and 2000 give each rule the on/off state of the rule below it](#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)
* [39. Outlook 2000 repeats the junk list's name in a junk-mail condition](#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition)
* [40. Outlook 2000 and the server disagree on words in an Exchange sender's address](#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address)
* [41. Outlook 2000 ends when it forwards to a contact that isn't there](#41-outlook-2000-ends-when-it-forwards-to-a-contact-that-isnt-there)
* [42. Outlook 2002 writes Outlook 97's rules so that nothing can read them](#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)
* [43. Outlook 2002 leaves rules out of its Outlook 2000 export](#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export)
* [44. Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files)
* [45. Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties)
* [46. Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance)
* [47. Outlook 97, 98 and 2000 delete a rules file they can't read](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)
* [48. Outlook 2002 to 2024 and Microsoft 365 export a newer rule without its conditions and actions](#48-outlook-2002-to-2024-and-microsoft-365-export-a-newer-rule-without-its-conditions-and-actions)
* [49. Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag)
* [50. Outlook 2007 to 2021 read their RSS conditions back as a form condition](#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition)
* [51. Outlook 2002 to Microsoft 365 drop some server conditions and leave the rule on](#51-outlook-2002-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)
* [52. Outlook 2002 to 2007 change some Outlook Express rules as they import them](#52-outlook-2002-to-2007-change-some-outlook-express-rules-as-they-import-them)
* [53. Outlook 2002, 2003 and 2007 keep part of a damaged older rule](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)
* [54. Outlook 97, 98 and 2000 convert some server rules to rules for every message](#54-outlook-97-98-and-2000-convert-some-server-rules-to-rules-for-every-message)
* [55. Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook](#55-outlook-2002-and-2003-lose-a-server-rule-when-their-rules-came-from-a-newer-outlook)
* [56. Outlook 97, 2000 and 2002 forward only the first message with each subject](#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject)

## 4. Outlook 2002–2024 and Microsoft 365 end when they save an empty slot

**Versions.** Outlook 2002–2024 and Microsoft 365.

**What happens.** When a rule's element list has an empty slot, Outlook means to write the null object tag `0x0000` with nothing after it ([Rules §2.5](Rules.md#25-object-tag)). It never gets that far. Before it writes a rule, it makes a second list of the elements, sorted by each one's place in the usual order ([Rules §5.4](Rules.md#54-element-order)), and asks each element for that place. An empty slot has no element to ask, and the access violation ends Outlook. The second list doesn't change the order in which the elements are written.

Reading can't make an empty slot. Outlook takes any tag other than `0xFFFF` as the start of an element. After a null tag it therefore reads the next bytes as that element's fields, finds an identifier it doesn't know, and refuses the file. No sample contains an empty slot.

**Checked.** The save and the load were seen by running each version's own functions, without starting Outlook, in all ten versions.

* For the save, a condition or the last element was emptied in a loaded rule. Outlook's own save and an export each ended with an access violation. That Outlook asks each element for its place was read in Outlook 2002's code. With elements out of order, Outlook 2002 got the places and still wrote them in the file's order.
* For the load, a file had a null tag between its two elements.

**For a reader or writer.** A file from these versions has no null tag, and one with a null tag can't be loaded by them.

**Evidence.** [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2002–2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§20.3](Decompilation.md#203-the-bugs) (the save, in each version).

## 5. Outlook 2002 to 2016 compare the date span in UTC

**Versions.** Outlook 2002–2013, and Outlook 2016 before its update 16.0.5149.1000, when Outlook runs the rule itself. The update fixes it when an Office update switch is on. Outlook 2019–2024 and Microsoft 365 don't do this unless an Office setting turns the fix off.

**What happens.** "Received *in a specific date span*" (`0x00E1`) compares the message's received time, as stored in UTC, with dates the user entered in local time. The span is off by the time zone's offset. In a time zone five hours behind UTC, "after 1 January 2007 00:00" matches mail from 19:00 on 31 December. The condition that these versions upload to the server has the right time.

**Checked.** This was seen by running each version's own functions, without starting Outlook, with the computer in UTC, five hours behind it and five hours ahead of it.

* Outlook 2002–2016 matched the same messages in all three time zones. Outlook 2016 was run without the update.
* Outlook 2019–2024 and Microsoft 365 matched by local time in each.
* The uploaded condition had the right time in UTC in every version.

**For a reader or writer.** The dates in the file are local times ([TimeParameter](Parameters/TimeParameter.md)).

**Evidence.** [`0x00E1`](Elements/0x00E1.md#running), [Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§20.3](Decompilation.md#203-the-bugs) (every version).

## 6. Outlook 97's size exception misses the bounds

**Versions.** Outlook 97, on the Exchange server. Outlook 98–2024 and Microsoft 365 don't do this.

**What happens.** On the server, "with a size *in a specific range*" (`0x00E0`) becomes "`PR_MESSAGE_SIZE` at least the minimum and at most the maximum". Its exception, `0x020C` ("except if it has a size *in a specific range*"), should be the opposite. Instead Outlook 97 uploads it as the opposite of "more than the minimum and less than the maximum". So a message whose size is exactly the minimum or the maximum matches the condition, but the exception doesn't exclude it. On the client, an exception is its condition's test inverted ([Running §3](Running.md#3-condition-tests)), so the same rule can treat such a message differently on the server and on the client.

**Checked.** This was seen by running Outlook 97's own code.

**In Outlook 98 and 2000.** On the server the condition and the exception are exact opposites. The condition is more than the minimum and less than the maximum, and the exception is `RES_NOT` around the same range. This was seen in the rules both versions uploaded.

On the client, the test drops the part of a kilobyte left over and includes both bounds, so a message at a bound can match on the client and not on the server. In Outlook 98 this was seen by running it: with 10 to 12 KB, its own test matched messages of 10,240 to 13,311 bytes, and the uploaded condition was more than 10,240 and less than 12,288. For Outlook 2000 the client's test was read from the code.

**In Outlook 2002–2024 and Microsoft 365.** The exception is `RES_NOT` around the condition's range, which leaves out both bounds. This was seen by running each version's own upload.

**Evidence.** [`0x00E0`](Elements/0x00E0.md#on-the-exchange-server), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) and [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§19.3](Decompilation.md#193-uploading) (the uploads in Outlook 2002–2024 and Microsoft 365).

## 7. Outlook 97 forwards a message twice

**Versions.** Outlook 97. Outlook 98 and 2000 didn't do this when they were run, but by their code they could in one case, below. In Outlook 2002–2024 and Microsoft 365, a deferred action message doesn't cause a second forward, but new mail might, as described below.

**What happens.** Outlook 97 gives the Exchange server its rules. A rule the server can run by itself, such as "forward it to", goes up with its own actions. A rule with client-only parts goes up with a deferred action that hands the message back ([Server rules §2](ServerRules.md#2-uploading-rules)). When a message matches both kinds, the server forwards it, and hands it back for the other rule. Outlook 97 then runs its rules on the message again.

* It leaves out the forward rule when the rules file marks it as uploaded (ServerRule `1`, [Rules §5.1](Rules.md#51-ruleheader)) and the message is in an Exchange mailbox (or was received at an `EX` address).
* When the forward rule's ServerRule is `0` but the server has the rule, the forward runs again, and a second copy is sent.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client:

* Outlook 97 uploaded `Outlook97_Forward.rwz`'s rule with `OP_FORWARD`, and `Outlook97_AssignToCategory.rwz`'s with `OP_DEFER_ACTION`, and set both rules' ServerRule.
* Mail then arrived while Outlook wasn't running, on a server that runs `OP_FORWARD` as MS-OXORULE describes. The server forwarded it once.
* With that rules file, Outlook set the category and submitted nothing, so one forward went out. With the samples' own file (ServerRule `0`), Outlook also submitted a forward, from the mailbox's owner, and two went out.
* Mail that arrived while Outlook was running gave the same result: one forward with the rules file Outlook wrote, and two with the samples' own file.

**In Outlook 98.** With "forward it to Bob Jones" and a client-only rule for the same mail, both uploaded, the server forwarded the message once and Outlook 98 didn't forward it again. The result was the same with ServerRule `0` on the forward rule in the rules file.

**In Outlook 2000.** With ServerRule `1` on the forward rule, such a message was forwarded once. The rest was read from the code:

* Outlook 2000 doesn't run its rules on new mail in the profile's own mailbox. It runs them there only for deferred action messages.
* It then leaves out a rule whose ServerRule is `0`, and a rule that has nothing for the client to do. So the server's forward isn't repeated.
* With Personal Folders as the default store, rules do run on new mail, and a rule on the server with ServerRule `0` in the file could run twice. Outlook 98 does the same, by its code. Neither was run that way.

**Deferred action messages in Outlook 2002–2024 and Microsoft 365.** A message from a rule of version 1000000 or later holds the whole rule, and Outlook runs that rule alone ([Server rules §4](ServerRules.md#running-deferred-actions)). One from an older rule holds one byte, and Outlook then runs its stored rules once. It leaves out those with ServerRule `0`, and those that the server can do by itself, unless Outlook is offline and the rule moves or copies the message ([Running §2.1](Running.md#21-rules-left-to-the-server)). This was seen by running each version's own functions. Outlook 2010 and later run only the stored rules below version 1000000 for such a message (read from the code).

**New mail in Outlook 2002–2024 and Microsoft 365.** Outlook doesn't look at ServerRule when it runs its rules on new mail, so a rule the server has already carried out runs again. In the runs, a "delete it" rule with ServerRule `1` ran on new mail in an Exchange mailbox and in Personal Folders.

From Outlook 2007 on, rules run on new mail only when the mail store marks the message with the message flag `0x10000` (read from the code). So a second forward depends on whether the Exchange store marks mail that the server's rules have already handled. Only a real Exchange server can show that.

**Evidence.** [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§20.2](Decompilation.md#202-handed-back-rules) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 8. Outlook 97, 98 and 2000 can't test some form fields

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 can't test lists of numbers, but they can test Unicode text.

**What happens.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), Outlook 97 offers a form's fields of several types, but two of them can't be tested:

* A multi-valued number field (`PT_MV_LONG`) offers no test to choose. Added to the list, its record has StringMatch `-1` and no value.
* For a Unicode text field (`PT_UNICODE`), the dialog takes the text, but the record has an empty StringValue.

**Checked.** This was seen by running Outlook 97's own code, with a form whose fields had these types. It was seen again in Outlook 97 on Windows Messaging's own MAPI, in the test case `Property_FormTypes`. The Unicode field's "draft" was saved as an empty StringValue. The multi-valued number field, offered with an empty Condition list, saved "3" as 0.

**In Outlook 98.** The dialog was run with a form whose fields had these types. "draft", typed for a Unicode text field, was saved as an empty StringValue. A multi-valued number field had an empty Condition list and no box for a value, and its record has StringMatch `-1` and no value.

**In Outlook 2000** (read from the code). As in Outlook 98, the dialog lists both kinds of field. For a list of numbers it shows no conditions and no value box. For Unicode text it shows the text conditions, and doesn't store the text that was typed.

**In Outlook 2002–2024 and Microsoft 365** (read from the code). The dialog lists a form's `PT_MV_LONG` field, because it ignores the bit that marks a list when it chooses which fields to show. Picking the field gives no conditions and no value box. Add to List still adds it, with StringMatch `-1`. A `PT_UNICODE` field gets the text conditions, and its text is kept.

**For a reader or writer.** A DocumentProperty record for a list of numbers can have StringMatch `-1`, outside the values in [FormParameter](Parameters/FormParameter.md#layout).

**Evidence.** [FormParameter: Forms' fields](Parameters/FormParameter.md#forms-fields), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 9. Outlook 97 to 2010 lose a custom action's export number

**Versions.** Outlook 97–2010. It can't happen in Outlook 2013–2024 and Microsoft 365, which don't run a custom action.

**What happens.** The Location of "perform *a custom action*" (`0x013F`) is `4.0;`*path*`;`*number*, where *number* picks the DLL's export ([`0x013F`](Elements/0x013F.md#the-custom-action-interface)).

1. To load the action, Outlook 97 writes a NUL over the second `;`, in Location itself rather than in a copy. This happens when the user clicks Change in the "Select Custom Action" dialog, and each time the rule runs.
2. The next save writes Location with the NUL in it.
3. When the rules are read again, Location ends at the NUL, so Outlook 97 looks for export `1`.
4. If the action's export has another number, it isn't found, and the action is skipped without a message.

**Checked.** This was seen by running Outlook 97 with Microsoft's AdContac sample, whose action is export `1`.

* Chosen and changed in the Rules Wizard, the action was saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`, NUL, `1` ([`0x013F`](Elements/0x013F.md#microsofts-adcontac-sample)).
* With a rule whose Location named export `2` as Select Custom Action copies it, `4.0;`*path*`;2`, mail arriving made Outlook ask AdContac for export `2`. AdContac has no export `2`, so the action was skipped without a message.
* With the same rule saved as Outlook 97 saves it, `4.0;`*path*, NUL, `2`, Outlook asked for export `1`, and AdContac's action ran.

**In Outlook 98.** Outlook 98 loses the number in another way. The Location it saves ends at the DLL's path, with no NUL and no number after it.

* An action chosen and changed in the Rules Wizard was saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`.
* With a rule whose Location named export `2`, which AdContac doesn't have, mail arriving made Outlook look for export `2`. The action was skipped without a message. The export made afterwards had lost the number, so the next session looks for export `1`.
* With the same rule saved as Outlook 97 saves it, with a NUL before the `2`, Outlook 98 ran export `1`.

**In Outlook 2000.** An action chosen in the Rules Wizard was saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`, with no number, as in Outlook 98. Its own functions were also run without starting Outlook, with a rule whose Location is `4.0;C:\actions.dll;2`. Running that rule on a message asked the DLL for export `2`. The Location was then saved with a NUL and the `2`, as in Outlook 97, whether or not the rules had been saved before the run. Loaded again, the rule asked for export `1`.

**In Outlook 2002–2010.** This was seen by running each version's own functions, without starting Outlook, with a rule whose Location is `4.0;C:\actions.dll;2`. Running it on a message asked the DLL for export `2`. The rules were then saved, loaded again and run again, and that run asked for export `1`.

* The Location saved after the first run usually ends at the DLL's path, as in Outlook 98.
* When the rules had also been saved before that run, the Location was saved with a NUL and the `2`, as in Outlook 97. By then Outlook had counted the string's length.
* An export and Outlook's own copy had the same Location.

**Sample.** In `Actions/PerformCustomActionAction/Outlook97_PerformCustomAction.rwz`, Location ends `autoread.dll`, NUL, `1`. That action is export `1`, so it still loads.

**For a reader or writer.** A Location from Outlook 97, or from Outlook 2000–2010, can contain a NUL. The part after it is the export number that was lost. A Location from Outlook 98–2010 can have no export number.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2003 and 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2010).

## 10. Outlook 97 crashes on a recipient with no address type

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't do this.

**What happens.** "Sent to *people or public group*" (`0x00CC`) compares each recipient's `PR_ADDRTYPE` with `CCMAIL` ([`0x00CC`](Elements/0x00CC.md#running)). It doesn't check that the recipient has an address type. When neither the recipient table nor the address book gives one, Outlook 97 reads the error value MAPI returns in its place as the address of a string, and the access violation ends Outlook 97. This happens even when an earlier recipient has already matched.

Such a recipient is allowed. A recipient row's address type can be "no type" (MS-OXCDATA 2.8.3.1), and a MIME reader sets no address type for an Internet address with no address part (MS-OXCMAIL 2.2.3.1.1).

**Checked.** This was seen by running Outlook 97's own code, with a message whose recipient had a search key and a recipient type but no address type. It was also seen in Outlook 97 on the CD's Exchange client, with a message delivered while Outlook ran.

* A recipient that had only a display name and `PR_RECIPIENT_TYPE` `MAPI_TO`, with or without a search key, ended Outlook 97.
* So did one that came after a recipient the condition matched.
* So did one with the one-off entry ID a MIME reader gives such an address (MS-OXCMAIL 2.2.3.1.1), with an empty address type and address.
* The message stayed in the Inbox.

The access violation needs the error value not to be a readable address, as on Windows NT 4.0, where this was run. On Windows 95 it depends on what else is running: `0x8004010F` lies in the part of memory that all programs share there ([Microsoft Q125691](https://ftp.zx.net.nz/pub/Patches/ftp.microsoft.com/MISC/KB/en-us/125/691.HTM)), so it can be a readable address.

**In Outlook 98 and 2000.** Both were run, and went on. In Outlook 98, a message to Bob Jones with a second recipient that had only a display name and a recipient type arrived in Personal Folders. "Sent to Bob Jones, assign it to the Business category" gave it the category.

**In Outlook 2002–2024 and Microsoft 365** (read from the code). Outlook tests that the address type is there before it compares it.

**For a reader or writer.** Nothing in the rules file causes this.

**Evidence.** [Decompilation §3.4](Decompilation.md#34-the-rule-evaluator) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 12. Modify in Outlook 97 to 2003 reads an event choice it never set

**Versions.** Outlook 97–2003. Outlook 2007–2024 and Microsoft 365 never show the page that reads the choice in Modify.

**What happens.** Modify opens the wizard on a rule and ticks "received" or "sent" on its start page from the flags of `0x0190` ("apply this rule *after the message arrives*"): `0x1` ticks "received", and otherwise `0x4` ticks "sent" ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). With neither bit, such as flags `0` or `8`, Outlook doesn't set the choice, so it is whatever was left in memory.

* If that ticks a button, Next and Finish save that event.
* If it ticks neither, the conditions page offers nothing. Next or Finish asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". After Yes, the description shows the placeholder "after arrival", and Finish refuses the rule because a value isn't set.

**Checked.** This was seen by running Outlook 97 on a rule with flags `0`, and with flags `8`, with the choice set just before Outlook read it. `0` or `1` ticked "received" or "sent", and Finish saved `1` or `4`. `7` ticked neither. That Outlook never sets the choice was read from the code. The choice is kept on the stack, so it holds what earlier code left there, which wasn't seen on Windows.

**In Outlook 98.** The first page has a list of types in place of the two buttons ([Rules Wizard §12.9](RulesWizard.md#129-renaming-and-modifying-a-rule)), and the choice isn't set either when the event has neither flag (read from the code). It was run with flags `0` and with flags `8`. Going through each page to Finish asked "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". After Yes, the rule kept all its elements, although the question says they are removed, and was saved as a rule for sent messages.

**In Outlook 2000** (read from the code). As in Outlook 98, the first page sets the choice for a received or a sent message, and leaves it unset for any other event. Next and Finish compare it with the rule's event, and ask "Changing the event type will remove all conditions, actions, and exceptions…" when they differ.

**In Outlook 2002 and 2003** (read from the code).

* Modify opens the wizard on its start page when an element of the rule has a parameter, and `0x0190` has one. The page sets the choice for a received or a sent message only. It shows a list of templates in place of the two buttons, so the user can't see the choice.
* Next and Finish use whatever was in memory. `0` makes the rule one for received messages and `1` one for sent messages, with no question while every element fits.
* Any other value asks "Changing the event type will remove all conditions, actions, and exceptions. Are you sure you want this to happen?", and Yes stores an event with neither flag.

**In Outlook 2007–2024 and Microsoft 365** (read from the code). Modify opens the wizard on the conditions page, with only a Next button, so the start page can't be reached.

* The description box shows "Apply this rule" with nothing after it. The event is plain text there, so there is nothing to click.
* In Outlook 2010, the conditions page lists only the conditions the rule already has.
* In Outlook 2007 and 2010, Next and Finish say that a value in the rule description wasn't set, and stay on the page. Outlook 2007's words are "A value in the 'Rule description' box was not set. To set a value, click underlined words in the Rule description area."

**What the description says.** Each version's own function was run for the rule's first line, with every flag:

| Flags | Outlook 97–2002 | Outlook 2003–2024 and Microsoft 365 |
|---|---|---|
| `0x1` | after the message arrives | The same |
| `0x4` | after I send the message | The same |
| `0x5` | after the message arrives or after I send the message | The same |
| `0x8` | after the server receives the message | Nothing |
| `0`, `0x2` or `0x10` | after arrival | Nothing |

**For a reader or writer.** Write `0x0190` with `0x1` or `0x4` set. A rule with neither bit can't be relied on to open the same way twice.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 13. Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules

**Versions.** Outlook 97, 98 and 2000. Outlook 2002 has a different fault, below. Outlook 2003–2024 and Microsoft 365 have neither fault.

**What happens.** When the user agrees to convert the Inbox Assistant's rules, Outlook 97 reads each rule's `PR_RULE_PROVIDER_DATA` without checking that the rule has it. The Inbox Assistant doesn't write it ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)), and the server keeps provider data only when a client sets it (MS-OXORULE). For a rule property with no value, the server gives either a default value or an error, as its implementation chooses (MS-OXORULE 3.1.4.1).

* When the server gives an error, Outlook takes the error code in place of the data's size, and asks for that much memory (`0x8004010F` bytes, more than a program can have). That fails, and Outlook stops converting. It shows no message. Since the rule is still on, Outlook asks again the next time the Rules Wizard opens, and stops again.
* When the server gives an empty value, the rule is converted.

**[Inferred]** So on a server that gives an error for the missing property, Outlook 97 converts no rule made by Exchange 5.0's Inbox Assistant. Which answer Exchange 5.0 gives wasn't seen.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client:

* The rule was made in Outlook 97 without the Rules Wizard: Tools, Inbox Assistant, Add Rule, "Hello" in Subject, Delete, OK. The server got one rule, with `MSFT:TDX Rules` and no provider data or name.
* Outlook 97 with the Rules Wizard was then run on that rule, with a server that gave an error. The window opened with only the user's own rules. Yes to the prompt converted nothing and turned nothing off, and the rules file was unchanged. Opened again after Cancel, the Rules Wizard asked again, and again converted nothing.
* With an empty value, the rule was saved as "Inbox Assistant rule #1", and the Inbox Assistant's rule was turned off.
* The server's answer for the missing property, an error or an empty value, came from a server model.

**In Outlook 98.** With a server that gave an error for the missing `PR_RULE_PROVIDER_DATA`, Yes converted nothing, Outlook showed no message, and the rule stayed on the server, turned on. The window had no rules to export. The same happened with a rule made in Outlook 98's own Inbox Assistant, which doesn't write the property either. With an empty value, the rule was converted.

Microsoft's [Outlook 98 readme](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/183/129.HTM) describes Outlook 98 converting the Inbox Assistant's rules, which it can't do on a server that gives an error. What Exchange 5.5 gave for the missing property isn't known.

**In Outlook 2000.** Its conversion was run by itself on three of the Inbox Assistant's rules, with an error in place of the second one's provider data. It converted the first and ended there with no message. The server's rules weren't changed. With an empty value, or 4 bytes of data, all three were converted. Read from the code: Outlook 2000 converts the rules each time the window opens, and doesn't ask first.

**In Outlook 2002** (read from the code). Outlook still uses the provider data without testing whether the server gave an error in its place. It takes the error code as the length of a copy into a 4-byte variable, which has to end in a fault. If the server gives an empty value, the conversion goes on.

**In Outlook 2003–2024 and Microsoft 365** (read from the code). Outlook 2003 skips a rule whose provider data comes back as an error, or converts it without that data, and goes on with the others. The later versions check that the server gave the provider data. In Outlook 2007 a conversion doesn't need it, and Outlook 2010–2024 and Microsoft 365 don't convert Inbox Assistant rules.

**For a reader or writer.** The conversion in [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) needs rules with provider data.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) and [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002 and 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 15. Outlook 97 asks about the conflict again after Client

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't do this.

**What happens.** When the user picks Client in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), Outlook 97 uploads the local rules at once. It writes the rules file only if the user then changes something in the Rules Wizard window and clicks OK. Otherwise the file stays as it was, so the next time the window opens Outlook makes the same comparison and asks again. Each Client answer uploads the rules again.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client. The server had two uploaded rules and the file had the same rules, never uploaded. After Client and OK with nothing changed, the file was unchanged and the window asked again. After Client, a change and OK, it didn't ask again.

**In Outlook 98.** With the rules file of a profile whose rules had been uploaded, and a server that had none of them, Client uploaded the rules. After OK with nothing changed, the window opened again without asking.

**In Outlook 2000.** It didn't ask again at the next start. The rest was read from the code:

* It doesn't ask again in the same session either. After Client, OK uploads the rules and saves the file even when nothing changed, and gives both the same time.
* Outlook 2000 uploads only at OK, where Outlook 98 uploads as soon as the user picks Client. So Cancel after Client leaves the server and the file as they were, and the question comes again.

**In Outlook 2002–2024 and Microsoft 365.** Each version's own functions were run. Client uploads nothing at once, and marks the rules as changed. The next save replaces the server's rules and gives both copies the same time, and Outlook doesn't ask again. After Cancel, it asks at the next comparison.

**Evidence.** [Decompilation §3.6.12](Decompilation.md#3612-the-servers-rules-and-the-windows) (Outlook 97, "The server's rules when the window opens"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§22.4](Decompilation.md#224-the-conflict-question) (Outlook 2002–2024 and Microsoft 365).

## 16. Outlook 97, 98 and 2000 read an address value from outside its block

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2016 also load a value that lies outside its block, but they refuse one that MAPI can't read. Outlook 2019–2024 and Microsoft 365 load only values a little outside the block.

**What happens.** In an address list, each string or binary value is stored as an offset into the entry's block ([AddressParameter](Parameters/AddressParameter.md)). When it loads the rules, Outlook 97 turns every offset into a pointer with MAPI's `ScRelocProps`, which doesn't check them, and Outlook 97 doesn't check them either. A value whose offset or length takes it past the end of the block points at whatever memory follows the block.

* Outlook 97 shows no message. Running the rule compares that memory, and the next save writes it into the file in the value's place, with a correct offset.
* A value far enough outside the block points at memory that isn't there. MAPI's helpers then refuse the entry, and Outlook 97 goes on as in [§17](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses): it loads the rules with no message and can't save them.

**Checked.** This was seen by running Outlook 97's own code, with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`. In `Outlook97_SentTo.rwz`, whose block is `0xF9` bytes, the 27 bytes of `PR_SEARCH_KEY` (`0x300B0102`) were moved from offset `0xC8` to `0xF0`. Outlook 97 loaded the rule with no message. The save wrote the key back at `0xC8`: its first 9 bytes were the end of the block, and the other 18 were the bytes after the block in memory. Offsets `0x7FFF` and `0x1000000` were saved as zeros, which is what the emulator's unused memory holds.

**In Outlook 98.** In a rule "from Bob Jones" with an address block of `0xEC` bytes, the offset of `PR_SEARCH_KEY`, a value of 43 bytes, was changed. The rules loaded with no message, and the description still showed Bob Jones. After the rule was renamed, both the export and OK wrote 43 bytes of other memory in the key's place. With the offset `0xE0`, they were the last 12 bytes of the block, `ENTS/CN=BOB` and a NUL, and 31 bytes that weren't in the file. With the offset `0x1000000` they were zeros.

**In Outlook 2000.** This was seen by running its own functions that load and save rules, without starting Outlook. The offset and the length of `PR_SEARCH_KEY` were changed in `Outlook97_SentTo.rwz`, which was imported, and in a rules file of Outlook 2000's own whose block is `0x132` bytes with a key of 23 bytes.

* Both loaded with no error, with the offsets `0x7FFF` and `0x1000000` and the length `0x1000` too.
* With the key moved to the last 9 bytes of the block, the save wrote those 9 bytes and 14 zeros in its place. With the two far offsets it wrote 23 zeros, and with the length `0x1000` a key of `0x1000` bytes.
* `Bug_Outlook97_AddressPointsNowhere.rwz` loaded with no error, as in Outlook 97.

**In Outlook 2002–2016.** These versions stop loading when `ScRelocProps` fails, but none of them compares an offset or a length with the size of the block. This was seen by running their own functions that load and save rules, without starting Outlook, on `Outlook97_SentTo.rwz`.

* With `PR_SEARCH_KEY` moved to `0xF0`, each loaded the rule with no error, and saved 27 bytes that began with the last 9 bytes of the block.
* With the offsets `0x7FFF` and `0x1000000`, and with a length of `0x1000`, each also loaded and saved the value.
* Each refused `Bug_Outlook97_AddressPointsNowhere.rwz`, whose string points at memory that isn't there: as an import with `0x80070057`, and as Outlook's own copy with `0x8007000E`.

**In Outlook 2019–2024 and Microsoft 365.** This was seen in the same way.

* With `PR_SEARCH_KEY` moved to `0xF0`, they loaded and saved the value as Outlook 2002–2016 do.
* They give MAPI the size of the block. MAPI refuses a value that ends past it and a string that starts past it, and a string without its ending zero. But the 64-bit versions have by then made the block larger, by 8 bytes for each property, and the offsets still count from the smaller block.
* They refused the offsets `0x7FFF` and `0x1000000` and the length `0x1000` with `0x8004011B`, and `Bug_Outlook97_AddressPointsNowhere.rwz` with `0x80070057`.
* In this block of `0xF9` bytes with 8 properties, a value ending at `0x140` still loaded. One ending at `0x141` stopped the load with `0x8004011B` (`MAPI_E_CORRUPT_DATA`), and so did a string at `0x140`.

**Samples.** In `Bugs/`:

* `Bug_Outlook97_SearchKeyPastItsBlock.rwz`: `Outlook97_SentTo.rwz` with that offset changed to `0xF0`.
* `Bug_Outlook97_AddressPointsNowhere.rwz`: `Outlook97_From.rwz`'s rules, in Outlook 97's own copy, with 6 bytes of the address block repeated at 199. One of the entry's strings then points at memory that isn't there (`0xBFF08042` in the run).

**For a reader or writer.** Readers SHOULD reject a value that doesn't lie inside its block. A rules file saved by Outlook can hold values made of other memory, where the file it loaded had such a value.

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Address lists"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2007–2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 17. Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses

**Versions.** Outlook 97, 98 and 2000. In Outlook 2002–2016 this happens only with `PT_NULL`, and other such types stop the rules from loading. Outlook 2019–2024 and Microsoft 365 don't load any of them.

**What happens.** MAPI's property helpers refuse an entry with a string or binary they can't read ([§16](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)), and some property types, among them `PT_UNSPECIFIED` (`0x0000`) and `PT_NULL` (`0x0001`) ([AddressParameter](Parameters/AddressParameter.md)).

* When an address list in the file holds a property of such a type, MAPI fails to relocate or copy the entry. Outlook 97 checks neither result. It loads the rules with no message, and keeps the entry with no properties.
* When it saves, it copies the entry again. That fails again, and Outlook 97 doesn't check that result either. It then writes the entry's BlockSize and block from a size and pointer that were never set, so they are whatever an earlier call left on the stack. What follows depends on those bytes.

**Checked.** This was seen by running Outlook 97's own code, with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`. The type of `PR_RECIPIENT_TYPE` (`0x0C150003`) was changed to `0`, `1`, `9` or `0x1000` in `Outlook97_SentTo.rwz`.

* Outlook 97 loaded the rules with no message.
* In every save, the size left on the stack was `0x10004800` bytes (256 MB), and the pointer was an address in the stack. Outlook 97's buffer for the file grew to that size, and copying that many bytes from the stack ran off its end. Nothing caught the access violation, and the rules file was left as it was.
* Where the buffer can't grow that far, MFC throws `CMemoryException` instead. In a save on its own, nothing caught it. In a save by the Rules Wizard window's OK, OK caught it and showed "Out of memory.", and Outlook went on.
* **[Inferred]** On a real system the stack holds other values, so the save may instead write a block of the wrong size.

Such a rule was also imported with Import Rules, in Outlook 97 on real MAPI:

* Describing the rule ends Outlook. The description reads the entry's display name from the missing properties, and nothing catches the access violation. Import selects the rule it imported, which describes it, so importing such a rule as the last one in the file ends Outlook.
* When the rule was imported after a plain rule, the window's OK uploaded the rules to the Exchange server, but not the rule with the entry. Outlook said "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated." and turned it off. Then the save failed as above, and Outlook ended. The server kept the other rules.

**In Outlook 98.** This was run with `PR_RECIPIENT_TYPE` made `PT_UNSPECIFIED` in a rule imported with Import Rules:

* Describing the rule ends Outlook 98 with an access violation, as in Outlook 97. Importing such a rule as the last one in the file does this at once.
* When another rule is the one described, OK uploads the other rules and refuses this one, with the message Outlook 97 shows about the server's space. The save then fails with "The operation failed." The rules file is left cut short inside this rule, at 395 bytes in the run, and Outlook 98 goes on.

**In Outlook 2000.** This was seen by running its own functions that load and save rules, without starting Outlook. The same property was given the types `0`, `1`, `9` and `0x1000`.

* The rules loaded with no error each time, from an import and from Outlook 2000's own rules file.
* The next save failed with `0x80030057`, and left the rules file cut short where the address block starts: a file of 585 bytes became one of 241.
* The next load found that file unreadable and deleted it ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)). So all the rules in the file are lost.
* A property with the tag `0x00000001`, which is `PT_NULL` with the property number 0, loaded and was saved.

**In Outlook 2002–2024 and Microsoft 365.** Outlook checks the result of MAPI's relocation. The same four types were tried by running each version's own functions that load and save rules, without starting Outlook.

* With `0`, `9` and `0x1000`, every version refused to load the file, with `0x80070057`.
* With `PT_NULL` (`1`), Outlook 2002–2016 loaded it, and the next save failed with the same error. Outlook 2019–2024 and Microsoft 365 refused to load it.
* A property with the tag `0x00000001` loaded and was saved in all of them.

**Sample.** `Bugs/Bug_Outlook97_RecipientTypeUnspecified.rwz`: `Outlook97_SentTo.rwz` with `PR_RECIPIENT_TYPE` made `PT_UNSPECIFIED`.

**For a reader or writer.** Writers MUST NOT write a property type that MAPI's helpers refuse. Readers SHOULD reject one.

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Address lists"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2007–2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 18. Outlook 97 reads past the end of a rules file

**Versions.** Outlook 97. Outlook 98 and 2000 do this in one case, with a wrong count of rules in an import. Outlook 2002–2024 and Microsoft 365 don't: a read that gives fewer bytes than it asked for ends the load with an error.

**What happens.** Outlook 97 reads the rules file through MFC's archive, which fills its buffer from the file in blocks. When the file ends early, a fill copies nothing and reports no error, so the archive goes on reading the bytes it already had. Outlook 97 doesn't check for the end of the file either. So a file that ends early isn't always refused. According to where it ends, Outlook 97 does one of these:

* It refuses the file with a message.
* It loads the file with values that aren't in it, and then saves the rules with those values. A count read from those bytes can be large. Outlook 97 then makes that many rules or values, which can take a long time and a lot of memory.
* It ends with an access violation.

**Checked.** This was seen by running Outlook 97's own code. `Outlook97_BodyContains.rwz`'s rules, in Outlook 97's own copy, are 162 bytes. They were cut at every length from 30 bytes:

* 71 lengths were refused with "An attempt was made to access  past its end.", 16 with "has a bad format." and 14 with "contained an unexpected object."
* 19 lengths were loaded. Cut at 63 bytes, inside the rule's header, the rule was loaded with no message. It was saved with no elements and with RunError and ServerRule `0x000E0000`, half of each made of bytes not in the file.
* 12 lengths ended with an access violation.

Two more files show how far this goes:

* With 4 bytes taken out of the header of `Outlook97_NotifyDelivered.rwz`'s rules, the rule count is read from the rule's name: `0x6C65`. Outlook 97 loaded 27,749 rules with no message, and saved them in a file of 444,146 bytes.
* `Outlook97_FormFieldsNotTested.rwz`'s rules were cut at 157 bytes, inside the form names of `0x00DF` ("with *selected properties* of documents or forms"). The count of names was `0xECD01`: the file's last byte, then three bytes left in the buffer from the start of the file. Outlook 97 read 970,497 names, about 1.3 billion instructions, then refused the file with "has a bad format." and kept no rules.

**In Outlook 98.** Outlook 98 refused files that ended in the header, after the count of rules, inside a rule and inside a rule's name, both as its own rules file and with Import Rules. Import Rules accepted a file whose count of rules was one too many. It read the footer's bytes as another rule, with no name and turned off, and showed no message. As its own rules file, Outlook 98 refused the same file ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

**In Outlook 2000.** This was seen by running its own functions that load and save rules, without starting Outlook.

* It refused `Outlook97_BodyContains.rwz` cut at every length, as an import, with `0x800300FD`. Two rules files of its own, of 262 and 585 bytes, cut at every length, gave no rules, and each file was deleted ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)).
* As an import, it accepted a file whose count of rules was one too many, as Outlook 98 does, and had one rule more than the file holds. As its own rules file, it refused the same file.
* It refused the three samples below.

**In Outlook 2002–2024 and Microsoft 365.** They were run in the same way. Each version refused every cut length of that file with `0x800300FD`, as an import and as its own copy. Each also refused the file with the wrong count and the three samples below. A read that gives fewer bytes than it asked for ends the load with an error.

In a file of their own format, Outlook 2002 to 2016 give the error and still keep part of the damaged rule ([§53](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule), [Decompilation §22.10](Decompilation.md#2210-rules-that-outlook-cant-read)).

**Samples.** In `Bugs/`, each in Outlook 97's own copy:

* `Bug_Outlook97_CutShort.rwz`: `Outlook97_BodyContains.rwz`'s rules cut at 63 bytes.
* `Bug_Outlook97_HeaderShifted.rwz`: `Outlook97_NotifyDelivered.rwz`'s rules without bytes 12–15.
* `Bug_Outlook97_CutInAStringList.rwz`: `Outlook97_FormFieldsNotTested.rwz`'s rules cut at 157 bytes.

**For a reader or writer.** Readers SHOULD refuse a file that ends early. A rules file saved by Outlook 97 may have values that weren't in the file it loaded.

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Streams that end early"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 19. Outlook 97 to Microsoft 365 give a document property's copy another property's tag

**Versions.** Every version, Outlook 97–2024 and Microsoft 365, when the user opens a saved pair in the dialog and clicks OK. Only Outlook 97 also does it for a property the user has just picked.

**What happens.** Outlook 97 saves an Office document property as a pair of records. The first has the property's internal name. The second is a copy with MatchIfMissing `0` ([FormParameter](Parameters/FormParameter.md#matchifmissing)), and it can get another property's tag. The copy then tests that other property, with the criterion's condition and value.

**When a saved pair is opened.** The Document or Form Properties dialog keeps the first record of each pair and makes the copies again when the user clicks OK. Every version takes the copy's tag from the property's place in the dialog's list, and not from the property:

| Place in the dialog's list | The copy gets the tag of |
|---|---|
| First | Author |
| Second | ByteCount |
| Third | Category, and so on through the 26 internal names |
| 27th and later | The 26 display names, in the same order |

So a rule with one pair, Words, comes back with a copy that tests Author. If the dialog isn't opened, the pair keeps its tags.

**When a property is picked, in Outlook 97.** Outlook 97 makes a pair for each property picked from the menu.

* The dialog keeps a list of 52 names, each with a type and the ID the store gave it. The list has the 26 internal names in the menu's order, then the 26 display names in the same order.
* For the copy, Outlook 97 starts at the internal name's place and moves on as many places as the property's place in the dialog's list, counting from 0. It uses the tag of the name it reaches.
* For example, a list of Bytes, Author, Words and Creation Time gave copies with the tags of ByteCount, ByteCount, the display name Bytes and HiddenCount.

Take a rule with Author "is (exactly)" Smith, then Words "is at least" 7. The copy of Words tests Author. These messages were tried:

* A message by Smith with no word count, and one by Smith with 7 words, matched the rule.
* A message with 7 words and no Author, and one by Smith with 3 words, didn't.

**Checked.** This was seen in Outlook 97 on Windows Messaging's own MAPI, with Personal Folders' IDs, and on the CD's Exchange client, with mail delivered while Outlook ran. On Exchange the named property IDs came from a server model that gives each name one ID, as MS-OXCPRPT 3.2.5.10 requires. The result doesn't depend on the IDs' values.

Opening a saved pair was seen in every version. Outlook 97 and 98 were started, and opened imported rules with one pair and with 33. In the later versions, the dialog's own functions were called without starting Outlook.

**In Outlook 98–2024 and Microsoft 365.** A property the user picks is saved as one record with MatchIfMissing `0`, so it has no copy to go wrong. In Outlook 98, Bytes, Author, Words and Creation Time in one list each kept their own tag.

**For a reader or writer.** The second record of a pair can name another property, with that property's type. Keep it as it is.

**Evidence.** [FormParameter](Parameters/FormParameter.md#in-the-rules-wizard), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§22.5](Decompilation.md#225-pairs-of-document-properties) (every version).

## 20. Outlook 97, 98 and 2000 save a number they refuse

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 refuse every number they would save as 0.

**What happens.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), a number box is checked one way and saved another.

* The check refuses 0, text that isn't a number, and numbers outside -2147483648 to 2147483647, with "Invalid property value(s); numeric value out of range". It also refuses "0e1", ".e", "1e400" and "1e-400".
* The save keeps only the whole number at the start of the box. So "1.5", "1e3", "1e+3", "1e+x", "1e-0", "1.5e3" and "1e-320" are saved as 1, and "07" as 7, without a message.
* "0.99999999999999999999", ".5" and "0.05" pass the check and are saved as 0, the one value the check is there to refuse.

The check reads the box as a floating-point number, while the save reads only the whole number at its start. As a floating-point number, ".5" and "0.05" aren't 0, "0.99999999999999999999" rounds to 1, "1e-320" is a tiny number that isn't 0, and "1e-400" is too small and becomes 0.

**Checked.** This was seen in Outlook 97 on Windows Messaging's own MAPI, with the Office field Pages, in the test cases `Property_Number_*`. `Property_Number_AlmostOne` saved NumberValue `0`.

**In Outlook 98.** In the box for Pages, "1.1" and "1e3" were saved as 1 and "0.99999999999999999999" as 0, without a message. "0" was refused with "Invalid property value(s); numeric value out of range".

**In Outlook 2000** (read from the code). As in Outlook 98, the check uses the number as it was typed, and the save uses its whole part, also after the message.

**In Outlook 2002–2024 and Microsoft 365** (read from the code). The check and the save use the same whole number, taken from the start of the box.

* A result of 0 is refused, in Outlook 2007 with "Invalid property value(s); numeric value out of range.", so "0.5" and "0.99999999999999999999" are refused, as "0" is.
* "1.5" and "1e3" are saved as 1 without a message.
* An empty box isn't checked. In Outlook 2010 it is saved as 0 after a field has been picked. After double-clicking a criterion in the list, it keeps that criterion's number.
* In Outlook 2010, a number outside -2147483648 to 2147483647 is saved as the nearest of those two, without a message.

**For a reader or writer.** A number criterion can have the value `0`, and its value can differ from what was typed ([FormParameter](Parameters/FormParameter.md)).

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 21. Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish

**Versions.** Outlook 97–2024 and Microsoft 365.

**What happens.** Closing the Document or Form Properties dialog with a criterion typed but not added to the list asks "You have a partially-specified criterion which has not been added to the list. Would you like to finish specifying it now?". Yes keeps the dialog open, but first sets its boxes up again for the field, as picking the field does. The condition goes back to the field's first, and the value box is emptied. What was typed is lost, and Add to List then saves the criterion with an empty value.

**Checked.** This was seen in Outlook 97 on Windows Messaging's own MAPI, in the test cases `Property_NotAdded_Yes` and `Property_NotAdded_No`. The Yes case types its value again before Add to List.

**In Outlook 98.** The same question came for "Author contains Kim". After Yes the value box was empty, and "Kim" had to be typed again. After No the dialog closed with only the criteria already in the list.

**In Outlook 2000–2024 and Microsoft 365** (read from the code). Yes sets the boxes up again as picking the field does, as in Outlook 98. In Outlook 2007 the question is "You have a partially-specified criterion that has not been added to the list. Would you like to finish specifying it now?", and Outlook 2010–2024 and Microsoft 365 ask the same.

**For a reader or writer.** A criterion from any of these versions can have an empty value ([FormParameter](Parameters/FormParameter.md)).

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 22. Outlook 97, 98 and 2000 crash modifying a rule with no event

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 don't do this.

**What happens.** Modify opens the wizard on a page chosen from the rule's elements. A rule Outlook writes always has the event `0x0190` ("apply this rule *after the message arrives*"), and it opens on the start page. A rule with no `0x0190` and no element with a parameter, such as "sent directly to me" and "delete it" alone, opens on the last page instead. As that page is set up, Outlook uses the wizard's own Finish button, which it adds to the window only after the first page is shown. So it reads through a null pointer, and the access violation ends Outlook 97.

**Checked.** This was seen by running Outlook 97 on such a rule, made by hand and imported with Import Rules. Which page is shown first, and why the button isn't there, were read from the code.

**In Outlook 98.** Modify on "sent directly to me" and "delete it" alone, imported from a file made by hand, started the wizard on its last page, and an access violation ended Outlook 98.

**In Outlook 2000** (read from the code). As in Outlook 98, with no element that has a value, the wizard starts on its last page, which uses the Finish button before it has been made.

**In Outlook 2002 and 2003** (read from the code). Modify still starts on the last page for such a rule, but Outlook first tests that the Finish button is there.

**In Outlook 2007–2024 and Microsoft 365** (read from the code). Modify always opens the wizard on the conditions page, whatever elements the rule has. In Outlook 2010 the last page still uses the Finish button without testing for it, but it is never the first page shown.

**For a reader or writer.** Write `0x0190` in every rule.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 23. Outlook 97 exports rules loaded at 970101 that a new profile refuses

**Versions.** Outlook 97. Outlook 98 and later don't do this.

**What happens.** Outlook 97 keeps the version of the rules file it loaded until it saves the file outside the Rules Wizard window. A file stamped 970101, from a build before Outlook 97, has no MatchIfMissing in its document properties ([FormParameter](Parameters/FormParameter.md)). OK in the window saves the file at 970101 again, and Export Rules writes the document properties without the field, though an export has no version stamp. In the same run, Import reads the export back the same way and adds its rules. A new profile reads an export as 970102, with the field, and refuses the file: "The file you are trying to import has an improper format. No rules were added."

**Checked.** This was seen by running Outlook 97 with a rules file stamped 970101 holding a document properties condition, exporting, and importing the export in the same run and in a new profile. The save that Outlook 97 uses outside the window was run on its own with the same file. It wrote 970102, with the field.

**In Outlook 98.** Started with Outlook 97's own rules file at 970101, which holds a document property with no MatchIfMissing, Outlook 98 loaded the rule. It exported it at 970812, and imported that export with no message.

**In Outlook 2000.** Its own functions that load and save rules were run without starting Outlook. It loaded Outlook 97's own rules file at 970101, which holds document properties with no MatchIfMissing. It saved the rules at 970812 with the field, and read that file back. Export Rules itself wasn't run.

**In Outlook 2002–2024 and Microsoft 365.** Each version's own functions were run on the same file as an import.

| Version | Loads the file | Its exports at 970812 and 980413 |
|---|---|---|
| Outlook 2002 | Yes | Nothing from Outlook 2002 on can read them ([§42](#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)) |
| Outlook 2003 | Yes | Have the field, and every later version reads them |
| Outlook 2007–2024 and Microsoft 365 | No, `0x800300FD` | |

**For a reader or writer.** If an export with document properties doesn't read with MatchIfMissing, read it again without the field.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 24. Outlook 97 to 2024 and Microsoft 365 crash uploading a person condition with no people

**Versions.** Outlook 97–2024 and Microsoft 365. Outlook 2003's Rules and Alerts window turns such a rule off before it can be uploaded. From Outlook 2010 on, only a rule that another program wrote under Outlook's provider name can cause it.

**What happens.** Converting an Inbox Assistant rule, Outlook 97 makes "from *people or public group*" (`0x00CB`) from a test of `PR_SENDER_SEARCH_KEY`, and "sent to *people or public group*" (`0x00CC`) from a test of `PR_SEARCH_KEY`. It takes the people from the person's `RES_COMMENT` around the test, or from the `RES_SUBRESTRICTION` on the recipients ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

A `RES_PROPERTY` test with neither around it still gives the element, but with no address list. The Rules Wizard window shows the rule, and OK then uploads it. To make the element's server form, Outlook counts the entries of the missing address list. It reads through a null pointer, and the access violation ends Outlook 97 before anything is saved.

**Checked.** This was seen by running Outlook 97 on Inbox Assistant rows put on the server by hand: one testing `PR_SENDER_SEARCH_KEY` with `RELOP_EQ`, and one testing `PR_SEARCH_KEY` with `RELOP_EQ`. Each ended Outlook on its own. With both rules deleted in the window before OK, Outlook went on, and both rows were turned off either way. The Inbox Assistant's own dialogs always put the comment or the subrestriction around these tests ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)), so only another program's rows do this.

The upload was also seen in Outlook 2002–2024 and Microsoft 365 by running each version's own functions, without starting Outlook. A row on the server had the provider `RuleOrganizer` and a condition that tests `PR_SENDER_SEARCH_KEY` or `PR_SEARCH_KEY` with no `RES_COMMENT` around it. Each version read the row back as a rule that is on, with `0x00CB` or `0x00CC` and no address list. Uploading the rules then ended with an access violation in all ten versions, and nothing caught it. By then the upload had removed the old row, so the rule was gone from the server too. The parts below say when each version's windows get as far as that upload.

**In Outlook 98.** The same two rows, each on its own, were converted to rules with no people. OK then ended Outlook 98 with an access violation as it uploaded them. With both rules deleted in the window before OK, Outlook went on.

**In Outlook 2000.** Its functions were run by themselves on the same two kinds of row. Both the conversion and the read-back gave a rule that is on and has no people, and uploading it ended with an access violation that nothing caught. A row that had been read back was already gone from the server by then. A converted one was still there. Unlike Outlook 98, Outlook 2000 deletes the Inbox Assistant's rules from the server before it uploads, so those rules are lost when Outlook ends (read from the code).

**What the Rules Wizard window does about it.** From Outlook 2000 on, the window has a check for values that aren't set, and a person condition with no people fails it. The check and OK were run in each version, on a rule with no people and on one with nothing missing:

| Version | When the window opens | OK |
|---|---|---|
| Outlook 2000 and 2002 | Shows nothing. The rule stays on | If the user hasn't edited a value, OK saves the rule on, with no message, and the upload crashes. If the user has edited one, OK says "A value in the 'Rule description' box has not been set…" and saves nothing |
| Outlook 2003 and 2007 | Says that a rule has a missing value | Turns the rule off and asks about it. Yes saves it off, and No goes back to the window |
| Outlook 2010–2024 and Microsoft 365 | Says that a rule has a missing value (read from the code) | Turns the rule off and asks about it |

So OK is safe from Outlook 2003 on.

**In Outlook 2002 and 2003** (read from the code). The rules are converted as the window opens, as in Outlook 2000.

**In Outlook 2007** (read from the code). It converts Inbox Assistant rules. A rule with no people can still reach the upload in two ways, because neither goes through OK:

* Outlook reads back rules whose provider is its own, `RuleOrganizer`, and saves them again at once.
* The Rules and Alerts window has converted an Inbox Assistant rule, and the user chooses another folder and answers Yes to "The changes for the current folder have not been saved. Would you like to save now?".

The message that OK shows starts "Some of your rules do not have all their options set.". The upload skips rules that are off.

**In Outlook 2010–2024 and Microsoft 365** (read from the code). They don't convert Inbox Assistant rules. They make these conditions with no address list when they read back a rule whose provider starts with `RuleOrganizer`, whose provider data starts with `1` and whose test has no `RES_COMMENT` around it. Outlook always writes the comment, so another program has to have made the rule. Choosing another folder in the window and answering Yes saves the rules without the check, as in Outlook 2007.

**For a reader or writer.** A `0x00CB` or `0x00CC` with no address list ends Outlook when it uploads the rule.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) (the upload, in Outlook 2002–2024 and Microsoft 365), [§22.7](Decompilation.md#227-rules-with-a-missing-value) (the check and OK, in Outlook 2000–2024 and Microsoft 365).

## 25. Outlook 97 empties its rules file on a full disk

**Versions.** Outlook 97. Outlook 98 and 2000 also leave the file cut short or empty, but they say so. It can't happen in the same way in Outlook 2002–2024 and Microsoft 365, which keep their rules in the store.

**What happens.** Outlook 97 saves its own copy of the rules by deleting the rules file, creating it again and writing the whole stream in one write, with no temporary file ([Storage §3](Storage.md#3-outlook-97s-rules-file)). It doesn't check whether the save worked, and shows no message when it fails.

* On a full disk, deleting the old file frees its space, so a save that needs no more disk clusters than the old file works.
* A save that needs more, such as the first save of a profile or a save after rules were added, creates the file and then can't write to it. The file is left with 0 bytes, and the rules saved before are lost.
* At the next start, Outlook 97 reports the empty file as a stream that ends early and starts with no rules.

On Windows 95 a write to a full disk writes the part that fits and reports success, where Windows NT fails the whole write. So there the save that needs more clusters than the old file leaves the file cut short where the disk ran out, again with no message.

**Checked.** This was seen by running Outlook 97 with a disk that had no free space:

* The first save left a file of 0 bytes.
* A save that grew the file from 164 to 166 bytes, in the same cluster, worked.
* A save that needed one more cluster than the old file, which was 621 bytes, left a file of 0 bytes.
* Outlook 97 started on a file of 0 bytes said "There was an error reading your rules:  An attempt was made to access  past its end." and went on with no rules. The next OK, with room on the disk, wrote a normal file.

Outlook 97 was also run on Windows 95:

* The first save left a file of 0 bytes, as on Windows NT.
* A save that grew the file from 621 bytes (one cluster) to 4506 bytes left its first 4096 bytes, which fill the cluster the deleted old file freed.
* Outlook 97 started on that file said "There was an error reading your rules:  An attempt was made to access  past its end." and went on with no rules. The next OK wrote a new file of 164 bytes.

**In Outlook 98.** OK on a full disk said "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." and left the window open. The file held the first 3,950 of 4,514 bytes, and Outlook 98 can't read such a file ([Storage §4](Storage.md#4-outlook-98s-rules-file)). The rules are lost unless the user makes room and saves again while the window is open.

**In Outlook 2000.** Its own save function was run without starting Outlook. On a full disk a save of the same size worked, and one that had to grow the file gave an error and left a file of 0 bytes. Read from the code, OK ends with that error and the window stays open, as in Outlook 98. So the rules can still be saved while the window is open, once there is room.

**In Outlook 2002–2007** (read from the code). They read an older version's rules file only to take it over, when the store has no rules yet, or to import it. When Outlook 2002 or 2003 takes over a file that Outlook 97 or 98 left empty, it starts with no rules and shows no message.

**In Outlook 2010–2024 and Microsoft 365** (read from the code). They don't read an older version's rules file at all.

**For a reader or writer.** A rules file of 0 bytes in the Windows directory can be what is left of Outlook 97's rules after a full disk. It holds no rules to recover. On Windows 95 the file can instead end after a multiple of 4096 bytes, part of the way through a rule. Readers SHOULD refuse it as a file that ends early.

**Evidence.** [Decompilation §3.6.2](Decompilation.md#362-loading-and-saving-the-rules-file) (Outlook 97, "File errors"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 26. Outlook 97 to 2007 start with no rules when another program has their rules file open

**Versions.** Outlook 97–2007. Outlook 2002, 2003 and 2007 keep their rules in the store, so they are affected only while they take over an older version's file. It can't happen in Outlook 2010–2024 and Microsoft 365, which don't read an older version's file.

**What happens.** When Outlook 97 can't open or read its rules file at start-up, it reads the rules from the profile instead, where it never writes them ([Storage §3](Storage.md#3-outlook-97s-rules-file)). So a rules file that another program has open for writing, or has locked part of, gives Outlook 97 no rules, and it shows no message. Outlook 97 opens the file letting others only read it, so this happens even when the other program lets others write the file.

What follows depends on whether the rules were uploaded to an Exchange server:

* **[Inferred]** Without uploaded rules, the Rules Wizard window shows no rules. If the other program has closed the file by the time the user saves changed rules, the save replaces the file with only the rules made since.
* With uploaded rules, the window asks about the conflict with the server's rules ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). Client keeps no rules and takes Outlook's rules off the server, and the next save replaces the file. Server brings back only the rules the server runs, without the rules for sent messages and with "delete it" changed to "move it to the Deleted Items folder".

Either way, the rules that were in the file are lost if the window saves after the other program has let go of the file. While the other program still has it open without letting others delete it, the save fails ([Storage §3](Storage.md#3-outlook-97s-rules-file)) and the file keeps its rules.

**Checked.** This was seen by running Outlook 97 with the rules file held by another program:

* One program had it open for reading and writing, shared both, and then closed it. Outlook 97 had no rules and showed no message. The rules had been uploaded. After Client and Yes to "There are no rules in your current selection. Do you wish to proceed?", a new rule and OK wrote a file with only the new rule.
* Another held it in the same way and kept it open. Server brought back the two rules for received messages and not the one for sent messages. The window's save couldn't replace the file, which kept its three rules.
* A third had it open for reading, with its first 16 bytes locked. Outlook 97 had no rules and showed no message, and the window's save couldn't replace the file either.
* A read-only file loaded as usual.

**In Outlook 98.** With its rules file open for reading and writing in another program, which shared both, and with the file open in a program that shared nothing, Outlook 98 started with no rules and no message. The rules had been uploaded, so the window asked about the conflict. After Client and a new rule, OK said "The operation failed. An object could not be found." because the other program still had the file, which kept its rules. A read-only file loaded as usual.

**In Outlook 2000.** Its own load function was run without starting Outlook. It gave no rules, no error and no message when another program had the file open for reading and writing, whether that program shared both or nothing. The file was kept. When the other program had the file open only for reading and shared reading, the rules loaded.

**In Outlook 2002, 2003 and 2007.** When the store has no rules yet, they read the older version's rules file. Their own functions that load a store's rules were run without starting Outlook, on an Outlook 98 file with two rules. None of them reported an error or showed a message, and the file was never changed.

| The other program | Outlook 2002 and 2003 | Outlook 2007 |
|---|---|---|
| Has the file open for writing, or shares nothing, or has locked its first bytes | No rules, and nothing is saved | Only "Clear categories on mail (recommended)", which Outlook makes itself. It is saved in the store |
| Has locked part of the second rule | The first rule, and nothing is saved | The first rule, which is saved in the store |
| Has the file open for reading, and shares reading | Both rules | Both rules |

* **Outlook 2002 and 2003** read the file again the next time the rules load, and then took over both rules. They do this only until Outlook has saved any rules in the store.
* **Outlook 2007** saves as part of the same load, so it never reads the file again, and the rules missing from the store stay missing. Import Rules can still read them from the file. With the `AcceptCategories` setting at `1`, Outlook 2007 doesn't make its own rule. It then saved nothing when it could read no rules, and took over both at the next load.

**For a reader or writer.** The file itself is unchanged until the next save.

**Evidence.** [Decompilation §3.6.2](Decompilation.md#362-loading-and-saving-the-rules-file) (Outlook 97, "File errors"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§21.3](Decompilation.md#213-an-older-versions-rules) (Outlook 2002, 2003 and 2007), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 27. Export Rules and Import Rules misreport file errors

**Versions.** Outlook 97, and in part Outlook 98–2024 and Microsoft 365. Import Rules blames the file's format in every version. Export Rules doesn't name a full disk in Outlook 2002 and 2003, and names the right error in the other versions after Outlook 97.

**What happens.** Two of the Rules Wizard's file messages name the wrong error ([Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97)):

* **Export Rules.** When a write fails, as on a full disk, Outlook 97 shows "Export:file open failed due to: " followed by the system's description, such as "Disk full while accessing C:\FULL.RWZ.". But the file was opened, and it was the write that failed. Export Rules writes straight into the chosen file, which it has already emptied. So the failed export also leaves a file with only the export's first blocks of 4096 bytes, or none, which isn't a whole rules file. **[Inferred]** An existing file chosen for the export is lost in the same way.
* **Import Rules.** When it can't read a file because another program has locked part of it, Outlook 97 says "The file you are trying to import has an improper format. No rules were added.", as for a file that isn't a rules file.

**Checked.** This was seen by running Outlook 97:

* Export Rules of 108 bytes to a disk with no free space showed the full-disk message and left a file of 0 bytes.
* Export Rules of 4450 bytes to a disk with one free cluster showed the same message and left the export's first 4096 bytes, which end inside a rule's name.
* Import Rules of a file with a locked range showed the improper-format message and added no rules.
* On Windows 95, Export Rules showed the same message, "Export:file open failed due to: Disk full while accessing C:\FULL.RWZ.". With no free space it left a file of 0 bytes, and with room for one cluster it left the export's first 4096 bytes. There the write itself reports success, and the Rules Wizard finds the short count and reports the full disk.

**In Outlook 98.** Some of these errors have a message of their own:

* Export Rules names the right error for a full disk: "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." The file is still left empty or cut short. With room for one cluster of 4,096 bytes, an export of 4,426 bytes was left at 4,094 bytes.
* Export Rules to a file another program has open says "Unable to write to ; it is read-only or someone else has it open.", with no file name.
* Import Rules still says "The file you are trying to import has an improper format. No rules were added." for a file that another program has locked, has open for writing, or doesn't share.

**In Outlook 2000** (read from the code). As in Outlook 98, a full disk has an error text of its own. When the chosen file can't be opened, the message has no file name. A failed export has already emptied the file. Import Rules gives the improper-format message for a locked file.

**In Outlook 2002 and 2003** (read from the code).

* When a write fails, the message says only "The operation failed.", and doesn't name a full disk. The file has already been emptied, and what was written to it is left.
* When the file can't be opened, the message is "Unable to write to *name*; it is read-only or someone else has it open.", with the name.
* Import Rules gives the improper-format message for any error in opening or reading the file but a few, such as running out of memory.

**In Outlook 2007–2024 and Microsoft 365** (read from the code). Export Rules names the right error. Import Rules still says "The file you are trying to import has an improper format. No rules were added." for any error but a few, such as running out of memory.

**For a reader or writer.** A file that ends after a multiple of 4096 bytes, part of the way through a rule, can be an export cut short by a full disk. Readers SHOULD refuse it as a file that ends early.

**Evidence.** [Decompilation §3.6.4](Decompilation.md#364-the-rules-wizard-window-import-rules-and-export-rules) (Outlook 97, "The Rules Wizard dialog, Import Rules and Export Rules"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 28. Outlook 97 to 2016 turn rules off when the server goes down during an upload

**Versions.** Outlook 97–2016. Outlook 2019–2024 and Microsoft 365 do it only when they can read the server's rules after the write has failed.

**What happens.** When the Exchange server can't be reached while the Rules Wizard window's OK uploads the rules, every rule's write fails. Outlook 97 treats this as the server refusing the rules for lack of space ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)):

* It shows "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated.", although the problem was the network.
* Each rule that the server would have run is saved turned off, with ServerRule `0`.
* It saves ServerRulesOutOfDate as `0`, although the upload had already taken Outlook's old rules off the server and none were added.

When the server is back, nothing uploads the rules again, because ServerRulesOutOfDate says the server is up to date. The rules the outage turned off stay off on the client, and the server has none of them, until the user turns them on again and clicks OK. The same happens when the server goes down as the upload looks up the named property of a "flagged for *action*" rule.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client, with the server stopped during the upload of two rules, one the server could run and one client-only.

* The first was saved turned off and the second stayed on, both with ServerRule `0`, and the server had no `RuleOrganizer` rules. After the server came back, opening the window uploaded nothing.
* With the server stopped at the named-property lookup, the "flagged for Follow up" rule was saved turned off, after the same message.

**In Outlook 98.** With the server stopped as OK uploaded a rule the server could run and a client-only rule, Outlook 98 showed the same message. The first rule was saved turned off and the second stayed on, both with ServerRule `0`, and ServerRulesOutOfDate was `0`. After the server came back, opening the window uploaded nothing.

**In Outlook 2000.** Its upload was run by itself, with a rule the server can run and a client-only rule.

* When each write failed, the first was turned off and the second stayed on, as in Outlook 98, and the server had neither. This was the same for a network error and for a refusal, and the upload returned the error.
* When the server's rules couldn't be read at all, no rule was turned off.
* When a second upload failed after a first had worked, the first rule was turned off although the server still had both.

Read from the code: the message is Outlook 97's. OK clears ServerRulesOutOfDate whether or not rules failed, so nothing uploads them again. When the server's rules can't be opened at all, OK sets it, and the next opening of the window uploads.

**In Outlook 2002–2016.** This was seen by running each version's own functions, without starting Outlook, with a rule the server can run and a client-only rule, both on. They turn a rule off after any error while uploading it, without telling a lost connection from a refusal.

* When each write failed, both rules were turned off, including the client-only one, with ServerRule `0`. The upload itself reported success. The same happened with `MAPI_E_NETWORK_ERROR` (`0x80040115`) and with a refusal.
* When the server's rules couldn't be read at all, the upload ended before that and no rule was turned off.
* When the rules had been uploaded before and the server then failed during a second upload, both rules were turned off, although the server still had both rows.

What the user sees, and what happens later, was read from the code:

* **Outlook 2002 and 2003** show a message for a rule that is turned off. Both versions keep their rules in a message in the same mailbox. While the server is down, saving that message fails too, so the rules stored there keep their old state. Only the rules in memory are off.
* **Outlook 2007 and 2010** say "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. This could be because some of the parameters are not supported, or there is insufficient space to store all of your rules." The rules aren't uploaded again unless the user turns them on. When Outlook next loads the rules, it compares the date it stored with the date in the server's rows. If they differ, it asks which rules to keep. Client uploads only the rules that are on. Server replaces the rules on the computer with those the server still has.

What happens once the server is back was run in each version:

| Before the failed upload | When the rules are next loaded | At the next save |
|---|---|---|
| The rules had never been uploaded | Outlook asks nothing and uploads nothing | Nothing is uploaded. The rules stay off |
| The rules had been uploaded before | Outlook asks which rules to keep | After Client, the server's old rules are removed and none are added. After Server, the rules come back on. In Outlook 2002, the two that were turned off stay in the list as well |

**In Outlook 2019–2024 and Microsoft 365.** The same was run. They write all the rules in one call, don't look at its result, and read the server's rules back after it. A rule that has a ServerRuleId and isn't on the server is turned off.

* When only the write failed, both rules were turned off.
* When the server's rules couldn't be read after the write either, both rules stayed on, with ServerRule `1`, although the server had neither.
* When the rules had been uploaded before and the second write failed, both rules stayed on, because the server still had the earlier rows. Once the server was back, Outlook asked nothing, and the next save wrote the rules again.

Outlook 2019 and 2021 also keep the older way of writing the rules, which does as Outlook 2016 does. Outlook 2024 and Microsoft 365 never use it (read from the code).

**For a reader or writer.** A rules file with ServerRulesOutOfDate `0` and rules turned off with ServerRule `0` can mean that the server has none of the rules. ServerRule `1` in a file from Outlook 2019 or later doesn't show that the server has the rule.

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) and [§22.8](Decompilation.md#228-after-a-failed-upload) (Outlook 2002–2024 and Microsoft 365).

## 29. Outlook 97 deletes a deferred action message after a server outage without running it

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't do this.

**What happens.** While Outlook 97 runs, it runs its rules on new mail when it is told of the mail, and deletes the server's deferred action message for that mail without running anything ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

* When the server goes down after the mail is delivered and before Outlook is told of it, Outlook never runs its rules on the mail.
* When the server comes back, the Exchange client connects again and Outlook reads the Deferred Action Folder again. It then deletes the deferred action message without running any rules, as it does for a message whose mail it has already handled.
* The client-only actions of the rules that matched the mail never run, and nothing is shown.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client and an uploaded client-only rule that shows the New Item Alert window. Mail that matched it was delivered, the server was stopped before Outlook was told of the mail, and the server was started again. The deferred action message was deleted, the mail stayed in the Inbox, and the New Item Alert window was never shown.

**In Outlook 98.** With an uploaded client-only rule that assigns a category, the server was stopped after the mail was delivered and before Outlook was told of it. Outlook 98 showed "The operation failed." When the server was back, the mail got its category.

**In Outlook 2000–2024 and Microsoft 365** (read from the code). Outlook runs the rules, or from Outlook 2002 the message's own rule, before it deletes the deferred action message, also when it reads the folder again after an outage. The versions differ in when they delete a message whose rule didn't run properly:

* **Outlook 2000** deletes it whether or not the run worked, so a run that fails while the server accepts the deletion still loses the message.
* **Outlook 2002** keeps it when the run fails, and deletes it when the mail can't be opened.
* **Outlook 2003** looks on the server, in Cached Exchange Mode, for a mail that it can't open on the computer, and keeps the message when the mail is there.
* **Outlook 2007** keeps it when a network error or a lost session stops it from opening the message. After any other error, or a run that fails, it deletes it.
* **Outlook 2010** keeps it when the message can't be opened because of a network error. It deletes it when the message can't be opened for another reason, when the run fails, when the mail it refers to can't be found, and when it is an old message for another computer's or profile's rule.
* **Outlook 2013–2024 and Microsoft 365** keep it when the mail can't be opened because of a network error, and delete it when the run fails for another reason.

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 30. Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 don't stop at a condition or action they can't convert: they go on with the other rules ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). Another error, such as running out of memory, still ends the conversion.

**What happens.** Outlook 97 reads a server rule's condition and actions by copying them, and it can't copy some restrictions and actions that MS-OXCDATA and MS-OXORULE allow ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)):

* an empty `RES_OR` or `RES_AND`;
* a `RES_COMMENT` with no restriction or with no properties;
* a value of type `PtypServerId`;
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` or `OP_COPY` with an empty FolderEID.

The CD's Exchange client also can't read a rule with a `RES_COUNT`. When one rule fails in this way, Outlook stops reading rules there, with no message:

* **Converting Inbox Assistant rules.** The rules before it are converted and turned off on the server. That rule and every rule after it are left on the server, turned on and not converted.
* **Reading the server's rules back after Server in the conflict dialog.** The rules before it are kept and the rest are dropped ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The next upload removes Outlook's old rules by their position in the table ([Server rules §2](ServerRules.md#2-uploading-rules)), so it can leave the rule that stopped the read and remove a later rule of Outlook's that wasn't read back.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client, on three rules written by another client. The second rule had each of these in turn:

* an empty `RES_OR` alone, inside a `RES_AND`, inside a `RES_OR` and inside a `RES_NOT`;
* a `RES_COMMENT` with no restriction;
* a `RES_COUNT`;
* a `RES_PROPERTY` and a `RES_CONTENT` on `PidTagSentMailSvrEid` (`0x674000FB`);
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` with an empty FolderEID.

Each time the first rule was converted and turned off, and the second and third stayed on.

In the read-back run, the server had Outlook's rule "Bob Jones", then "Empty or" with an empty `RES_OR`, then "Beta", the last two written by another client under `RuleOrganizer`. Server kept "Bob Jones", and OK's upload left the server with "Empty or" and "Bob Jones". "Beta" was gone from both the server and the client.

**In Outlook 98.** Outlook 98 stops in the same way, with no message.

* Converting, it stopped at each of the forms tried in Outlook 97, above, and at a `RES_COMMENT` with no properties. The rule before it was converted and deleted from the server. OK then turned off the rule that stopped the conversion and the one after it, except for the `RES_COUNT` and the `OP_MOVE`, where both stayed on.
* Reading back, it stopped at an empty `RES_OR`, an empty `RES_AND`, an empty `RES_OR` inside a `RES_AND`, a `RES_COUNT`, and a `RES_EXIST` on `PR_BODY`. The rules before it were kept, and it and the rules after it weren't read.

**In Outlook 2000.** Its conversion and its read-back were run by themselves on three rules.

* Both kept only the first, with no message, when the second had an empty `RES_OR`, an empty `RES_AND`, an empty `RES_OR` inside a `RES_AND`, a `RES_COMMENT` with no restriction, an `OP_DEFER_ACTION` with no data, or an `OP_MOVE` with an empty FolderEID.
* A `RES_EXIST` on `PR_BODY` didn't stop either of them. The server's rules weren't changed by the reading.
* Read from the code: when at least one rule was converted, OK deletes the Inbox Assistant's rules from the server, including the one that stopped the conversion and those after it, which weren't converted. Those rules are lost. How many are deleted depends on whether the server's table drops a deleted row at once.

**In Outlook 2002 and 2003** (read from the code). A rule with a condition or action that can't be converted is turned off. A converted Inbox Assistant rule also gets a mark in its name. Outlook then goes on with the next rule. Two things still end the reading, and the rules after it aren't read: an ordinary error, such as running out of memory, and a rule of Outlook's own whose embedded copy can't be read.

**For a reader or writer.** A program that writes server rules for Outlook 97, 98 or 2000 to read SHOULD avoid these forms. A `RES_OR` with no restrictions can be left out, and a `RES_COMMENT` can hold the restriction it describes.

**Evidence.** [Decompilation §3.6.13](Decompilation.md#3613-converting-the-inbox-assistants-rules) ("Server rules Outlook 97 can't copy") and [§16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 31. The Exchange assistants write an unset reply template GUID

**Versions.** The Inbox Assistant and Out of Office Assistant of `EMSUIX32.DLL` 5.0.1457.3, from the Outlook 97 CD.

**What happens.** A "Reply with" rule's `OP_REPLY` names its template by its folder and message, and has a 16-byte ReplyTemplateGUID. MS-OXORULE 2.2.5.1.2.2 says it equals the template's `PR_REPLY_TEMPLATE_ID` (`0x65C20102`). The assistants never set it: the 16 bytes are whatever was in memory when the rule was made, and they are written to the server as they are ([Exchange assistants §6](ExchangeAssistants.md#reply-templates)). Opening the rule again and clicking OK writes the same bytes again. The AutoReply rule's `OP_OOF_REPLY` had a GUID of all zeros in every run.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client.

* For an Inbox Assistant rule, and for a rule from the Folder Assistant's moderated folder with Custom Response ([Exchange assistants §1](ExchangeAssistants.md#moderated-folders)), the GUID was all zeros.
* The Out of Office Assistant was run twice, once to make a rule and once to open it again. Both times the server held `00 00 00 00 00 00 00 00 20 15 07 6C 00 00 00 00`. The value `0x6C071520` in it is an address in the Exchange client's address book provider, which is loaded in Outlook's memory.

**For a reader or writer.** A reader SHOULD NOT expect an assistant's reply GUID to match its template. **[Inferred]** A server that finds the template by the GUID, as MS-OXORULE describes, doesn't find it for these rules.

**Evidence.** [Decompilation §16.9](Decompilation.md#169-the-assistants-windows-in-outlook-97).

## 32. Outlook 97 and 2002 to Microsoft 365 lose a category when the server goes down as a rule runs

**Versions.** Outlook 97, Outlook 2002–2024 and Microsoft 365. Outlook 98 and 2000 don't do this.

**What happens.** Outlook 97 collects the changes a rule's actions make to the message, such as "assign it to the *category* category" ([`0x0133`](Elements/0x0133.md#running)), and writes them once when the run ends ([Running §2](Running.md#2-processing-the-rules)). When the message is in the Exchange mailbox and the server can't be reached, that save fails with `MAPI_E_NETWORK_ERROR` (`0x80040115`), and Outlook 97 ignores the failure. The message gets no category, no row is added to Rules in Error, no message is shown, and the rule stays on. When the server comes back, nothing runs the rule on the message again.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client.

* With "sent to Bob Jones, assign it to Business", the server was stopped as Outlook read the message's recipients. The rule still matched, and the save at the end of the run failed.
* With "with Budget in the subject, assign it to Business", the server was stopped at the save itself.
* In both runs the mail had no category and Outlook showed nothing. With the server up, the first rule gave the mail the Business category.

**In Outlook 98.** With "with Budget in the subject, assign it to the Business category", the server was stopped as Outlook 98 started on the rule's actions. Outlook showed "The operation failed." When the server was back, the mail got its category.

**In Outlook 2000** (read from the code). As in Outlook 98, the result of saving the message is ignored and nothing is added to Rules in Error, but the deferred action message stays in its folder, so the rule runs again later. With the save failing in a run of its functions, none of them showed a message. Outlook 98's "The operation failed." comes from outside the rules code, so only a started Outlook 2000 could show whether it has the same message. When a rule has moved a message and the original then can't be removed, Outlook 2000 adds "Cannot remove messages from the folder." to Rules in Error and turns the rule off. Outlook 98 ignores that failure.

**In Outlook 2002–2024 and Microsoft 365.** This was seen by running each version's own functions, without starting Outlook, on a message in Personal Folders whose save was made to fail.

* With `MAPI_E_NETWORK_ERROR` (`0x80040115`), each version tried the save once and ignored the failure. The message had no category, nothing was added to Rules in Error, no message was shown, and the rule stayed on.
* With `0x80040109`, which means that something else changed the message, each version saved again and the category was kept. When the second save failed too, the category was lost in the same way.

In Outlook 2002 and 2003, a rule that ran for a deferred action message can still run again (read from the code). Deleting that message also needs the server. If that fails too, the message is found again later and the rule runs again. So the category is lost only when the save fails and the deletion works.

With Cached Exchange Mode, Outlook 2010 saves the message in the copy on the computer (read from the code). What that save returns when the server can't be reached wasn't settled, in Outlook 2007 or 2010.

**For a reader or writer.** The rules file is unchanged.

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached" and "A category lost"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2024 and Microsoft 365).

## 33. Outlook 97 crashes choosing document properties in a profile with no default store

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't crash.

**What happens.** The dialog of "with *selected properties* of documents or forms" ([`0x00DF`](Elements/0x00DF.md)) opens the profile's default store. When the profile has no default store, the open fails with `MAPI_E_INVALID_ENTRYID` (`0x80040107`), and Outlook 97 uses the store it didn't get. The access violation ends Outlook 97. The dialog of "uses the *form name* form" ([`0x00E4`](Elements/0x00E4.md)) doesn't open the default store and works.

**Checked.** This was seen by running Outlook 97 with two profiles. In both, opening the condition's Document or Form Properties dialog ended Outlook 97.

* In the first, the Exchange service had been removed, and the Personal Folders left weren't the default store.
* In the second, the only Personal Folders service was removed while Outlook ran, which left the stores table empty.

**In Outlook 98.** In the first of these profiles, with the Exchange service removed, clicking the condition's underlined value showed "The operation failed.", and the wizard stayed open. It did the same in the second profile, with no stores at all.

**In Outlook 2000–2024 and Microsoft 365** (read from the code). Outlook checks whether it got a store. Without one, the dialog isn't shown in Outlook 2000–2010, and Outlook goes on. In Outlook 2002–2010, clicking the underlined value does nothing, and in Outlook 2007 and 2010 no message is shown.

**For a reader or writer.** Nothing in the rules file causes this.

**Evidence.** [Decompilation §3.6.17](Decompilation.md#3617-profiles) (Outlook 97, "Profiles"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 34. Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 keep their rules in the store, so it can't happen in the same way.

**What happens.** Outlook 97 keeps the profile's GUID and other settings in a profile section of its own ([Storage §3](Storage.md#3-outlook-97s-rules-file)). MAPI opens a profile section with full access, so when the user can't write that section's registry key, Outlook 97 can't open it at all. Outlook 97 then behaves in these ways:

* The Rules Wizard window can't tell that this profile wrote the server's rules, so it asks about the conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)) every time it opens, even when the rules are the same.
* Client says "There are no rules in your current selection. Do you wish to proceed?", and the window starts with no rules. The rules in the rules file aren't shown.
* OK opens the section before it writes the rules file. When that fails, it doesn't write the file, and shows no message. The rules made or changed in the window are lost on the client. With Server, OK still uploads them to the server.

**Checked.** This was seen by running Outlook 97 with the CD's Exchange client, with the Rules Wizard's profile section key (`f86ed2903a4a11cfb57e524153480001`) made read-only for the user. Every open of the section failed with `MAPI_E_NO_ACCESS` (`0x80070005`). After OK, the rules file was byte for byte the file that was there before. With the profile's own key read-only, Outlook 97 didn't start ([Storage §3](Storage.md#3-outlook-97s-rules-file)).

**In Outlook 98.** With the same section read-only, the window asked about the conflict. After Client or Server, a new rule and OK, Outlook 98 showed no message and the rules file was as it was before.

**In Outlook 2000.** Its own load and save functions were run without starting Outlook. With the section read-only, the save wrote no file and reported no error, and the load gave no rules and reported no error. With the section writable again, the save wrote the file.

**In Outlook 2002 and 2003** (read from the code). Saving the rules doesn't open the profile section. Taking over an older version's rules file does, for writing, so with a read-only section the old rules aren't taken over and no message is shown. Outlook tries again each time it loads the rules, until the store has rules of its own.

**For a reader or writer.** The rules file is unchanged.

**Evidence.** [Decompilation §3.6.17](Decompilation.md#3617-profiles) (Outlook 97, "A read-only profile"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 35. Outlook 97 and 98 can split a double-byte character in their rules file's name

**Versions.** Outlook 97, and Outlook 98 when the user's language isn't Japanese, Korean or Chinese. Outlook 2000 doesn't do this. Outlook 2002–2024 and Microsoft 365 keep their rules in the store, so it can't happen in the same way.

**What happens.** Outlook 97 names its rules file after the profile, and replaces the characters a file name can't hold ([Storage §3](Storage.md#3-outlook-97s-rules-file)).

On a double-byte code page such as 932 (Japanese), it means to keep each lead byte with its trail byte. Its test of whether a byte is a lead byte looks at the low byte of the string's address in memory instead of the character. So whether a trail byte is kept or replaced depends on where the name is in memory, not on the name. A trail byte with the value of a character a file name can't hold, such as `|` (`0x7C`), can be replaced with a space. That leaves a lead byte followed by a byte that doesn't make a character.

**Checked.** This was seen by running English Outlook 97 on Japanese Windows NT 4.0 (code page 932), with the profile 漾烟 (`E0 40 E0 7C`). Outlook 97 created the rules file `C:\WINDOWS\` followed by `E0 40 E0 20` and `.RWZ`: the trail byte `7C` of 烟 was replaced with a space. The rules in the file were written correctly.

**In Outlook 98.** The same profile, 漾烟 on Japanese Windows NT 4.0, had the rules file `E0 40 E0 20` and `.RWZ` in the application data folder. The user's language in that run was US English. Outlook 98's test reads the character, but Outlook uses it only when the user's language is Japanese, Korean or Chinese, and doesn't look at the code page (read from the code). With the user's language set to Japanese, the file was named 漾烟`.RWZ`, with both bytes kept.

**In Outlook 2000** (read from the code). It uses the test when either the user's language or the ANSI code page is Japanese, Korean or Chinese. So on such a code page it keeps both bytes of the character.

**In Outlook 2002 and 2003** (read from the code). They make the name only to find an older version's rules file, and keep both bytes. A file whose name Outlook 97 or 98 split isn't found, so its rules aren't taken over, and no message is shown.

**For a reader or writer.** On a double-byte code page, the name of Outlook 97's rules file can differ from the profile's name in more characters than [Storage §3](Storage.md#3-outlook-97s-rules-file) lists.

**Evidence.** [Decompilation §3.6.18](Decompilation.md#3618-code-page-932-and-windows-95) (Outlook 97, "Code page 932"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 36. Outlook 98's client-only warning has mismatched quotes

**Versions.** Outlook 98. Outlook 97's warning has matching quotes. In Outlook 2000–2024 and Microsoft 365 the warning doesn't name the rule, so it has no quotes ([Rules Wizard §13.2](RulesWizard.md#132-questions-and-warnings)).

**What happens.** When the user finishes a client-only rule, the Rules Wizard warns: `This rule, "<name>,' is a client-only rule, and will process only when Outlook is running.` The rule's name opens with a double quote and closes with a single one. Outlook 97's warning closes it with a double quote ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)).

**Checked.** This was seen by running Outlook 98, for every rule that got the warning ([Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule)). `OUTLLIB.DLL` holds the text with the same quotes.

**For a reader or writer.** The warning isn't stored in the rules file, so it changes nothing there.

**Evidence.** [Decompilation §4.5](Decompilation.md#45-checked-by-running-it) (Outlook 98), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 37. A custom action that raises an exception ends Outlook 97 to 2010

**Versions.** Outlook 97–2010. It can't happen in Outlook 2013–2024 and Microsoft 365, which don't run a custom action.

**What happens.** Outlook runs "perform *a custom action*" ([`0x013F`](Elements/0x013F.md)) by calling the custom action's DLL, and doesn't catch a C++ exception that comes out of it. Outlook then ends, and the mail the rule was running on stays where it was.

Microsoft's Exchange 5.5 sample AdContac ("Add Sender to Contacts") shows this. It makes a contact through Outlook's object model and then moves it to the folder picked. With the default Contacts folder picked, the contact is already there, Move fails with "Can't move the items." (`DISP_E_EXCEPTION`), and the sample's MFC wrapper throws `COleDispatchException`, which nothing catches.

**Checked.** For Outlook 97, 98 and 2000 this was seen by running them with the sample installed ([`0x013F`: Microsoft's AdContac sample](Elements/0x013F.md#microsofts-adcontac-sample)). For Outlook 2002–2010 it was seen by running each version's own functions, without starting Outlook, with a custom action that raises a Visual C++ exception (`0xE06D7363`). In all four, no code of Outlook's between the custom action and the function that runs the rules caught it. What happens around that function was read from the code.

**In Outlook 97.** The error's source is "OutlLib.dll". Outlook ended with the C++ run-time's "Runtime Error! … abnormal program termination" and exit code 3.

**In Outlook 98.** The error's source is "Microsoft Outlook". How Outlook ends depends on the process's top-level exception filter.

* While the filter the sample's C run-time sets as it loads is in place, Outlook 98 ends as Outlook 97 does, with "abnormal program termination" and exit code 3.
* Once Office's `MSO97.DLL` has replaced that filter and then removed its own, Windows shows its application error box and Outlook ends with exit code `0xE06D7363`, the code of a Visual C++ exception.

Outlook 98 ended the second way in every test case, for a rule on mail that arrived in Personal Folders or in the mailbox, and for a rule on mail being sent.

**In Outlook 2000.** Outlook ended with "Runtime Error! … abnormal program termination" and exit code 3, for a rule on mail that arrived in the mailbox, after the sample had made the contact.

**In Outlook 2002 and 2003** (read from the code). Nothing catches the exception for mail that arrives in an Exchange mailbox, neither in Outlook nor in the MAPI code that calls it.

**In Outlook 2007** (read from the code). Nothing in Outlook catches the exception, MFC's own exceptions included. Outlook's program and its MAPI library have no code that catches C++ exceptions. The exception reaches the filter Outlook sets for errors that nothing handles, which shows Office's crash window and ends Outlook. How each version of Windows treats an exception that leaves a window procedure, where these rules run, wasn't checked.

**In Outlook 2010** (read from the code). The rules code doesn't catch the exception. The code around it catches only MFC's own exceptions (`CException`), and only on some paths:

* When Outlook runs rules on mail being sent, an MFC exception becomes an error and the sending fails.
* When a rule runs from a window, as Run Rules Now does, Outlook shows a message and goes on.
* For mail that arrives, nothing was found that catches it.

An exception that nothing catches brings up Office's crash window, and then Outlook ends.

**For a reader or writer.** The rule is stored as any custom action is. The failure comes only when the rule runs on a message.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.6](Decompilation.md#46-running-rules-and-the-exchange-server) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2010).

## 38. After a failed save, Outlook 98 and 2000 give each rule the on/off state of the rule below it

**Versions.** Outlook 98 and 2000. It can't happen in the same way in Outlook 2002–2024 and Microsoft 365, which never make the `#NET FOLDERS#` rule.

**What happens.** To save its rules file, Outlook 98 puts its own `#NET FOLDERS#` rule at the head of the window's rules ([Storage §4](Storage.md#4-outlook-98s-rules-file)). When the save fails, because the file is read-only, another program has it open or the disk is full, the window stays open or is opened again with that rule still at the head. The list's rows and check boxes don't change, so each row now stands for the rule that was above it. The first row is described as `#NET FOLDERS#`'s, "Apply this rule after the message arrives" with "(none)" twice.

The next Export Rules or OK takes each rule's on/off state from the row at its new place:

* `#NET FOLDERS#` takes the state of the first rule. Export Rules writes the rule, which it normally leaves out. In Outlook's own file it is turned off, as usual.
* Each other rule takes the state of the rule below it.
* The last rule has no row, and is written with Enabled `3` ([Rules §5.1](Rules.md#51-ruleheader)).

**Checked.** This was seen by running Outlook 98:

* With a read-only file, OK failed for "Second", turned off, above "Renamed", turned on. The file was then made writable, and the rules exported and saved. Both files have `#NET FOLDERS#` turned off, "Second" turned on and "Renamed" with Enabled `3`.
* A rule that was on, with 7 copies that were off, was saved on a full disk. Room was made and the rules exported. The export has `#NET FOLDERS#` turned on, the first rule and all but the last copy turned off, and the last copy with Enabled `3`.

**In Outlook 2000** (read from the code). OK puts the `#NET FOLDERS#` rule at the head of the window's rules before it saves, and reads a row's on/off state, as Outlook 98 does.

**In Outlook 2002** (read from the code). OK copies the window's rules into the store's, and never puts a `#NET FOLDERS#` rule first. The window closes after OK, whether or not the save worked.

**For a reader or writer.** Treat every value of Enabled except `0` as on. A file from Outlook 98 whose last rule has Enabled `3` was saved after a failed save, and its other rules' on/off states may be another rule's.

**Evidence.** [Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 39. Outlook 2000 repeats the junk list's name in a junk-mail condition

**Versions.** Outlook 2000. Outlook 98 and Outlook 2002–2024 and Microsoft 365 don't do this.

**What happens.** The conditions "suspected to be junk e-mail or from *Junk Senders*" ([`0x00EB`](Elements/0x00EB.md)) and "containing adult content or from *Adult Content Senders*" ([`0x00EC`](Elements/0x00EC.md)) hold one value, the list's name, which Outlook fills in itself. Each time the Rules Wizard puts one of these conditions in a list box, it adds the name to the condition again, without checking whether it already has one. The rule's description then reads "suspected to be junk e-mail or from 'Junk Senders' or 'Junk Senders' or 'Junk Senders' …".

* While the rule was being made in the wizard, the description had the name 10 times. A rule imported from one of Outlook 98's files showed it 3 times. The count depends on how often the condition has been listed.
* A file stamped 970812 is unaffected, because Outlook writes only the first parameter of each element at that version ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* A file stamped 980413 holds every copy. With "print it" (`0x0148`) in the same rule, which needs that stamp, both the export and Outlook's own copy had NumberOfParameters 11 and the name 11 times, for `0x00EB` and for `0x00EC`.

**Checked.** This was seen by running Outlook 2000. The cause was read from the code.

**In Outlook 98.** Its files and its window have the name once.

**In Outlook 2002–2024 and Microsoft 365** (read from the code). Outlook 2002, 2003 and 2007 add the name only when the condition has none. Outlook 2010–2024 and Microsoft 365 no longer add the name of a junk list to a condition.

**Samples.** `Versions/Outlook2000_Versions_Repeated_0x00EB.rwz` and `Versions/Outlook2000_Versions_Repeated_0x00EC.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**For a reader or writer.** A reader MUST read NumberOfParameters as a count for these two elements too, and can use the first name. A writer SHOULD write one.

**Evidence.** [Decompilation §5.2](Decompilation.md#52-checked-by-running-it) (Outlook 2000), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 40. Outlook 2000 and the server disagree on words in an Exchange sender's address

**Versions.** Outlook 2000. Outlook 98 and Outlook 2002–2024 and Microsoft 365 don't do this.

**What happens.** "with *specific words* in the sender's address" ([`0x00E6`](Elements/0x00E6.md)) and its exception `0x0212` can give one result when Outlook runs the rule and another when the Exchange server does.

* Outlook looks for the words in `PR_SENDER_SEARCH_KEY` whatever the sender's address type. An Exchange sender's search key holds the distinguished name, such as `EX:/O=EXAMPLE/OU=SITE/CN=RECIPIENTS/CN=BOB`, so "example" matches every sender in the organisation "Example".
* The condition Outlook uploads also needs `PR_SENDER_ADDRTYPE` to be `SMTP`, so the server never matches an Exchange sender.

**Checked.** This was seen by running Outlook 2000 with the word "example" and a message from Bob Jones, an Exchange user. In Personal Folders Outlook moved the message, and in the mailbox the server left it in the Inbox. That Outlook doesn't test the address type was read from the code.

**In Outlook 98.** It tests the address type in both places: in the condition it uploads, and when it runs the rule itself.

**In Outlook 2002–2024 and Microsoft 365.** They test it in neither place, so the two agree. For the uploaded condition this was seen by running each version's own functions, without starting Outlook. For Outlook's own test it was read from the code.

**Samples.** `Conditions/Outlook2000_Conditions_Run_0x00E6.rwz` and `Conditions/Outlook2000_Conditions_Run_0x00E6_Server.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**For a reader or writer.** The file doesn't show the difference. A program that runs these rules has to choose one behaviour, and the server's is the one Outlook 98 has in both places.

**Evidence.** [`0x00E6`](Elements/0x00E6.md#on-the-exchange-server), [Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.4](Decompilation.md#64-running-client-rules) (Outlook 2002), [§7.8](Decompilation.md#78-evaluating-conditions-on-the-client) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§19.3](Decompilation.md#193-uploading) (the uploads in Outlook 2002–2024 and Microsoft 365).

## 41. Outlook 2000 ends when it forwards to a contact that isn't there

**Versions.** Outlook 2000. The Outlook Address Book provider (`CONTAB32.DLL`) of Outlook 98 and of Outlook 2002–2007 has the same fault. Outlook 2010–2024 and Microsoft 365 give no address in the same case, and don't end. By their code they still read a bad pointer in two other cases, which weren't seen.

**What happens.** When Outlook runs "forward it to *people or public group*" ([`0x012E`](Elements/0x012E.md)) for a contact that is no longer in Personal Folders, it can end with an access violation (`0xC0000005`) in `CONTAB32.DLL`. The provider takes the length of the contact's `PR_ADDRTYPE` and `PR_EMAIL_ADDRESS`. It checks for a property that came back as an error (`PT_ERROR`), but not for one that came back as `PT_NULL`.

In every one of these versions a missing contact is harmless on its own. The fault needs two things:

* The contact's entry ID belongs to another item by then. An entry ID in Personal Folders holds the file's ID and the item's number. A deleted contact's number wasn't given to another item when this was run. It can be when the contact's number was never saved, because Outlook ended first, or when the file was replaced with an older copy.
* The file has no IDs for the names of a contact's properties.

**Checked.** This was seen by running Outlook 2000. The contact was missing because Outlook had ended before the contact was written to the Personal Folders file. The cause was read from the code.

The address book and Personal Folders providers of Outlook 98–2024 and Microsoft 365 were also run on their own, without Outlook. Each was asked for a contact's address by the contact's entry ID:

| The entry ID | Outlook 98 and 2007 | Outlook 2000, 2002 and 2003 | Outlook 2010–2024 and Microsoft 365 |
| --- | --- | --- | --- |
| Of a contact that was deleted | `MAPI_E_NOT_FOUND` (`0x8004010F`) | The same | The same |
| Of a contact that was never written | `MAPI_E_NOT_FOUND` | The same | The same |
| Of a message, in a file that has never held a contact | Access violation (`0xC0000005`) | No address, and no crash | No address, and no crash |
| Of a message, in a file that has held a contact | No address, and no crash | The same | The same |

After `MAPI_E_NOT_FOUND`, `IAddrBook::PrepareRecips` still succeeds. A rule keeps the person's address type, address and search key, and every version left them as they were, so the rule still forwards to that address.

**In Outlook 2002 and 2003** (read from the code). When the store has no ID for the name of a contact's property, the provider gets `PT_NULL` for it, and reads the string's length through a null pointer. Like Outlook 2000, both ask the store to make a missing ID, and ask again without that only when the store refuses. So they get `PT_NULL` only when the store refuses. A Personal Folders file made the IDs when these versions' providers were run, and a file marked read-only didn't open at all.

**In Outlook 2007** (read from the code). `PR_ADDRTYPE` and `PR_EMAIL_ADDRESS` of a contact are kept in named properties. When the store has no ID for one of those names, the provider gets `PT_NULL` for it, tests only for `PT_ERROR`, and reads the string through a null pointer. A contact that can't be opened gives an error before that. So Outlook ends only when the entry ID opens an item in a store that has never had those names. A Personal Folders file doesn't open an item that isn't there, so the entry ID has to belong to another item.

**In Outlook 2010–2024 and Microsoft 365** (read from the code). The provider tests only for `PT_ERROR`, and a name that the store has no ID for gives `PT_NULL`, as in Outlook 2007.

* When both properties are `PT_NULL`, the function that measures the strings refuses the null pointer, and the provider says that the address has no search key.
* It would read through a bad pointer when `PR_ADDRTYPE` isn't text and its value isn't empty, or when `PR_ADDRTYPE` is Unicode text and `PR_EMAIL_ADDRESS` is `PT_NULL`. A contact that is gone doesn't give either of these.

**Sample.** `OldBugs/Outlook2000_OldBugs_Run_Forward_NoContact.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**For a reader or writer.** The rule is stored as any forward is, with the contact's address in it. The failure comes only when the rule runs on a message.

**Evidence.** [Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 98, 2007 and 2010), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 42. Outlook 2002 writes Outlook 97's rules so that nothing can read them

**Versions.** Outlook 2002. Outlook 2003–2024 and Microsoft 365 don't do this.

**What happens.** A rule imported from an Outlook 97 file keeps that file's version, 970102 ([Rules §9.2](Rules.md#92-a-rules-own-version)). When Outlook exports it as "Outlook 98 Compatible" or "Outlook 2000 Compatible", the file's stamp is 970812 or 980413, but the rule is still laid out for 970102. Its header has no Flags field, which every reader expects from 970812 ([Rules §3.4](Rules.md#34-version-dependent-fields)). Nothing in the file says so, because these formats have no stamp for each rule. A reader then takes the first 4 bytes of the element list for the Flags, and everything after them is misread.

* The same rules exported as "Rules Wizard rules" at 1000000 are fine, because each rule there has its own stamp.
* Upgrading the rules to Outlook 2002's version first avoids it ([Rules §9.3](Rules.md#93-upgrading-rules)).

**Checked.** This was seen by running Outlook 2002's own functions that load and save rules, without starting Outlook. 216 Outlook 97 files with rules were loaded as an import and saved in both formats. Outlook 2002's load function read none of the files back as they were. Most returned an error, and some stopped early and reported success. This library refuses all of them. That Import Rules keeps the version was read from the code.

**In Outlook 2003–2024 and Microsoft 365.** Their own functions were run in the same way, and each version read back all its exports at 970812 and 980413. When Outlook 2003 exports, it lays every rule out for the file's version.

**Samples.** `Bugs/Bug_Outlook2002_Outlook97Rules_98.rwz` and `Bugs/Bug_Outlook2002_Outlook97Rules_2000.rwz` are two of those files.

**For a reader or writer.** A reader that fails on a file stamped 970812 or 980413 MAY try again with no Flags field in the rules. A writer MUST lay out every rule of a G1 file for the file's own stamp.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 43. Outlook 2002 leaves rules out of its Outlook 2000 export

**Versions.** Outlook 2002. Outlook 2003–2024 and Microsoft 365 don't do this.

**What happens.** "Outlook 2000 Compatible Rules Wizard rules" should leave out only the rules Outlook 2000 can't hold ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Outlook 2002 also leaves out every rule at version 1000000 that has an element Outlook 2000 added: `0x00ED` ("with a relevance *in a specific range*"), or one of `0x0144` to `0x014A`, such as "print it" and "permanently delete it". Before checking the elements, Outlook puts the target's stamp in the rule's version word but not the stamp's index ([Rules §9.1](Rules.md#91-version-words)), and the check uses the index. With index 0, the target counts as 970102.

* The elements Outlook 98 has are unaffected, because they fit any version.
* A rule whose own version is 980413 isn't checked, so it is exported.
* The code that writes the file shows nothing about the missing rules.

**Checked.** This was seen by running Outlook 2002's own functions that load and save rules, without starting Outlook, on Outlook 2007's samples in Outlook 2002's format. The rules with `0x00ED`, `0x0145`, `0x0147`, `0x0148` and `0x014A` were left out at 980413, and Outlook 2007's own exports of the same rules for Outlook 2000 have them. The cause, and that `0x0144`, `0x0146` and `0x0149` are treated the same way, were read from the code.

**For a reader or writer.** A file for Outlook 2000 made by Outlook 2002 may hold fewer rules than the user had. A writer SHOULD compare stamps, not indexes.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003 and 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 44. Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files

**Versions.** Outlook 2002–2024 and Microsoft 365.

**What happens.** An Outlook 97 export has no stamp. The later versions recognise one by its first 4 bytes being `0x10000000` or more. Those bytes are the number of rules, then the length and first character of the first rule's name, so they can be lower:

* When the name has 255 characters or more, the third byte is `0xFF` and the fourth is the low byte of the name's length. That byte is below `0x10` for lengths of 256 to 271 characters, 512 to 527, and so on. Outlook then reads the file with its own newest layout, and takes four characters of the name as the size of a block of memory. For ordinary text that is 0.5 GB or more.
* When the name is empty, the third byte is `0` and the fourth is the first byte of Enabled, which is `1` for a rule that is on. Loading then fails.

Import Rules adds none of the file's rules, and Outlook goes on running. The message depends on the failure:

| What fails | Error | What the user sees (read from the code) |
|---|---|---|
| Windows refuses the block | `0x8007000E` | "Out of memory or system resources. Close some windows or programs and try again." |
| Outlook gets the block, and the file ends too soon, or the name is empty | `0x800300FD` | "The file you are trying to import has an improper format. No rules were added." |

A string of 65534 characters or more causes a different problem. Outlook 97 writes its length in a longer form that later versions don't know ([Rules §2.2](Rules.md#22-string)). They take the file, but read the string wrongly. In a file of three rules whose names have 65533, 65534 and 65535 characters, they load the first rule correctly. The second gets the name "þÿ" and the third an empty name, and both have no conditions or actions. Outlook reports success.

**Checked.** This was seen by running the ten versions' own functions that load and save rules, without starting Outlook. In all ten, first names of 256, 269, 4096, 4097 and 4352 characters failed, as did an empty one, and names of 100, 254, 255, 4095 and 4351 loaded. The file with the three long names was run in Outlook 2000 and in all ten.

**In Outlook 97, 98 and 2000.** They load an export whose first rule's name has 256 characters or is empty, with no message. Outlook 2000 refuses the export with the three long names.

**For a reader or writer.** Treat a first u32 of `0x01000000` or more as an Outlook 97 file ([Rules §3.2](Rules.md#32-identifying-the-format)). A writer of Outlook 97 files for Outlook 2002–2024 and Microsoft 365 SHOULD keep the first rule's name between 1 and 254 characters. It SHOULD also keep every string under 65534 characters.

**Evidence.** [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 45. Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties

**Versions.** Outlook 2007–2024 and Microsoft 365. Outlook 2000, 2002 and 2003 read these files.

**What happens.** Outlook 2003 and 2007 can write a file stamped 0 by accident ([Rules §3.5](Rules.md#35-version-0-streams-g0s)). In such a file a document property has no MatchIfMissing field, because that field needs version 970102. When Outlook 2007 or a later version loads the file, it gives each rule at least version 970102 and reads the field anyway. It takes the next 4 bytes for it, misreads everything after them, and loading fails. This affects rules "with *selected properties* of documents or forms" (`0x00DF`) and the exception for the same properties (`0x020B`).

**Checked.** This was seen in Outlook 2003–2024 and Microsoft 365 by running each version's own functions that load and save rules, without starting Outlook. Samples with document properties were exported at version 0: 18 by Outlook 2003 and 2007, 28 by Outlook 2010, 16 each by Outlook 2013, 2016 and 2019, and 8 each by Outlook 2021, 2024 and Microsoft 365. Outlook 2003 read all of its files back, and the other versions read none of their own. Outlook 2000 and 2002 read all 14 files that they were given from Outlook 2003.

**For a reader or writer.** Read a file stamped 0 without MatchIfMissing. A writer SHOULD NOT write version 0.

**Evidence.** [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2003 and 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 46. Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"

**Versions.** Outlook 2013–2024 and Microsoft 365. Outlook 2010 doesn't do this.

**What happens.** Outlook 2000–2010 have the condition "with a relevance *in a specific range*" (`0x00ED`), whose parameter is two numbers, and the action "add *number* to relevance" (`0x0145`), whose parameter is one number. Outlook 2013–2024 and Microsoft 365 keep both identifiers but read each parameter as text, which has another length:

* A file with a relevance range can't be loaded.
* For "add to relevance", Outlook takes the number for a text and its length. It loses the number, and reads whatever follows from the wrong place. A file loads when that rule is the last one, and is then saved with an empty text. A file with two such rules can't be loaded.

Few files have these elements. Outlook 2000–2007 offer them only with a registry key, and Outlook 2010 doesn't offer them.

**Checked.** This was seen in Outlook 2010–2024 and Microsoft 365 by running each version's own functions that load and save rules, without starting Outlook, on six samples that Outlook 2007 wrote and a file made from one of them.

**For a reader or writer.** Read these parameters as numbers, as Outlook 2000–2010 write them ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md), [RelevanceParameter](Parameters/RelevanceParameter.md)). A writer SHOULD NOT write either element in a file that Outlook 2013 or later has to load.

**Evidence.** [Decompilation §10.2](Decompilation.md#102-definitions-and-parameters) and [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 47. Outlook 97, 98 and 2000 delete a rules file they can't read

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2007 don't delete an older version's file they can't read. Outlook 2010–2024 and Microsoft 365 don't read that file.

**What happens.** When Outlook can't read its rules file, it says "There was an error reading your rules:", with "bad schema" after it in Outlook 98 and 2000, and deletes the file. The message doesn't say so. The user can't get the rules back from the file, even the ones before the damage.

* **Outlook 97** deletes the file for a version it doesn't take, an element it doesn't know or a stream that ends early. With an Exchange mailbox it also takes its own rules off the server ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
* **Outlook 98** leaves the file alone when it starts and when mail arrives, and deletes it when the Rules Wizard opens.
* **Outlook 2000**'s own load function deletes the file. A file with a version stamp of 1000000 or more is treated differently: Outlook 2000 asks whether to delete it ([Storage §5](Storage.md#5-outlook-2000s-rules-file)).

Outlook 98 and 2000 refuse a file that has lost only its last 4 bytes, although Import Rules reads every rule in it ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

**Checked.** Each version was run:

* Outlook 97 was run with files it can't read ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
* Outlook 98 was run with a file cut inside a rule. The file was deleted as the Rules Wizard opened, and not before.
* Outlook 2000's own load function was run without starting Outlook on an empty file, a file cut after 60 bytes, a file without its footer, a file with an element Outlook 2000 doesn't define and a file restamped 970102. Each was deleted. A damaged file marked read-only was kept.

**In Outlook 2002–2007.** They keep their rules in the store. They leave the older version's file as it is, but can take over a part of it without saying so ([§53](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)). When Outlook 2002 can't read the rules in the store, it gets an error and leaves them as they are.

**For a reader or writer.** Copy a damaged rules file somewhere else before Outlook opens it.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.8](Decompilation.md#68-where-the-rules-are-kept) and [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007).

## 48. Outlook 2002 to 2024 and Microsoft 365 export a newer rule without its conditions and actions

**Versions.** Outlook 2002–2024 and Microsoft 365. It can't happen in Outlook 97, 98 and 2000, whose formats have no version stamp for each rule.

**What happens.** Outlook keeps a rule from a newer version of Outlook as bytes, because it can't read the rule's elements ([Rules §5.5](Rules.md#55-rules-from-newer-versions)). Export Rules writes that rule with its name and its on/off state, but with no conditions, actions or exceptions. This happens in every file type, including Outlook's own. Outlook reports success, and each version loads the file as a rule that does nothing.

A rule is left out of an export when it has an element that the target version doesn't have ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Outlook hasn't read this rule's elements, so it finds none that don't fit, and writes the rule.

A rule reaches an older Outlook this way when two versions use the same mailbox, or when the older one imports a newer version's file. No version studied writes a rule newer than `0x140000`, so none of them makes a rule that Outlook 2010 or later would keep as bytes.

**Checked.** This was seen by running each version's own functions that load and save rules, without starting Outlook. In Outlook 2002, 2003 and 2007 the files were samples from later versions: 66, 65 and 4 of them. In the others they were files with a rule restamped `0x150000`. The exports of Outlook 2002, 2003 and 2007 load in later versions as rules with no conditions or actions.

**In Outlook 2002.** It also loses the elements in its own copy. It caps the version at 1000000 before it saves the rules, and writes the bytes it kept only when the version it is saving at is newer than that (read from the code). So the next time Outlook 2002 saves its rules, a rule that a newer Outlook put in the same mailbox loses its conditions and actions for good.

**In Outlook 2003–2024 and Microsoft 365.** They write the bytes back unchanged in their own copy, so only the export loses them.

**For a reader or writer.** An exported rule with no elements may have lost them this way. A writer SHOULD leave out of an export a rule whose elements it can't read, or write its bytes unchanged under the rule's own stamp when the format allows it.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010–2024 and Microsoft 365).

## 49. Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag

**Versions.** Outlook 97–2024 and Microsoft 365.

**What happens.** When Outlook reads back a server rule that doesn't hold a copy of Outlook's own rule, it makes a condition from each test in the rule's restriction. For a test of `PR_MESSAGE_FLAGS` with any flag but `MSGFLAG_HASATTACH`, it asks for the condition `0x00DD`, which no version of Outlook defines. It uses the missing definition anyway, and ends with an access violation. A test for unread mail and one for read mail both do this.

Outlook never writes such a test itself. The rule has to come from another client that writes rules with a provider starting with `RuleOrganizer`. The Inbox Assistant's "Only unread items" stands for the same test, but the box is greyed out in the version on the Outlook 97 CD ([Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions)).

**Checked.** This was seen by running each version's own function that reads the server's rules, without starting Outlook, on a model of the server's rules table. In Outlook 2000 and in every later version, nothing in those functions caught the access violation, so Windows ended the program. In Outlook 2000 a test of `MSGFLAG_HASATTACH` was read back without a crash. Converting the Inbox Assistant's rules wasn't run in Outlook 2002 and later.

**In Outlook 97 and 98.** They end in the same way when they convert or read back such a rule ([Server rules §5](ServerRules.md#5-reading-server-rules-back), [§7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). So an Inbox Assistant rule with such a test ends them when it is converted. Outlook 98 has deleted the rules converted before that one from the server by then, and never saved them.

**In Outlook 2002 and 2003.** A server rule with no `PR_RULE_CONDITION` ends Outlook in the same way. The later versions read it as a rule with no condition.

**For a reader or writer.** A client SHOULD NOT write a rule with provider `RuleOrganizer` that tests a message flag other than `MSGFLAG_HASATTACH`.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§19.4](Decompilation.md#194-reading-back) and [§22.10](Decompilation.md#2210-rules-that-outlook-cant-read) (Outlook 2002–2024 and Microsoft 365).

## 50. Outlook 2007 to 2021 read their RSS conditions back as a form condition

**Versions.** Outlook 2007–2021. Outlook 2024 and Microsoft 365 don't do this.

**What happens.** Outlook uploads its RSS conditions `0x00F5` ("from RSS Feeds with *specified text* in the title") and `0x00F7` ("from any RSS Feed") as a test that `PR_MESSAGE_CLASS` is the empty string, and means to turn that test back into "from any RSS Feed". But it looks for a missing text instead of an empty one, so it never recognises the test. The condition comes back as "uses the *form name* form" (`0x00E4`), for a form with no name.

This changes a rule whose actions can all run on the server, such as "from any RSS Feed, delete it", because the server then holds no copy of Outlook's rule. A rule that is handed back to Outlook is whole in its deferred action and comes back unchanged. Outlook reads the server's rules back when it has none of its own, or when the user picks Server in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

**Checked.** This was seen by running each version's own function that reads the server's rules, without starting Outlook, on a model of the server's rules table, with "from any RSS Feed, delete it" uploaded by the same version. The cause was read from the code.

**For a reader or writer.** Treat a server test that `PR_MESSAGE_CLASS` equals the empty string as "from any RSS Feed".

**Evidence.** [Decompilation §19.4](Decompilation.md#194-reading-back).

## 51. Outlook 2002 to Microsoft 365 drop some server conditions and leave the rule on

**Versions.** Outlook 2002–2024 and Microsoft 365. Outlook 98 stops reading the server's rules at a rule with `RES_EXIST` or an empty `RES_OR` ([§30](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)).

**What happens.** When Outlook reads back a server rule that doesn't hold a copy of its own rule, it leaves out some restrictions with no sign that anything is missing: `RES_EXIST` on a property such as `PR_BODY`, `RES_SIZE`, and an empty `RES_OR`. The rule stays on.

* A rule that deleted only the messages with one of these becomes a rule that deletes every message.
* An empty `RES_OR` matches no message, so that rule changes from one that does nothing to one that runs on everything.
* `RES_EXIST` on `PR_MESSAGE_CLASS`, which Outlook writes for a rule with no condition, is rightly left out.
* For a test of a property it doesn't know, such as `PR_CONVERSATION_TOPIC`, Outlook does turn the rule off.

Outlook itself never writes a restriction that changes the rule in this way, so the rule has to come from another client that uses a provider starting with `RuleOrganizer`.

**Checked.** This was seen by running each version's own function that reads the server's rules, without starting Outlook, on a model of the server's rules table. The rules' action was `OP_DELETE`, and each came back turned on with "delete it" and no condition.

**For a reader or writer.** A client that writes rules with provider `RuleOrganizer` SHOULD use only the restrictions listed on the elements' pages. A reader SHOULD turn off a rule when it leaves out part of its condition.

**Evidence.** [Decompilation §19.4](Decompilation.md#194-reading-back).

## 52. Outlook 2002 to 2007 change some Outlook Express rules as they import them

**Versions.** Outlook 2002, 2003 and 2007. Outlook 2010 has the same fault in its own part, but it can't import these rules, and neither can later versions ([Import §5](Import.md#5-later-versions-of-outlook)).

**What happens.** Three kinds of Outlook Express 5 rule come in wrong ([Import §4](Import.md#4-outlook-express-5)). The import still leaves every rule turned off, so nothing happens until the user turns one on.

* **A reversed "from".** A rule whose "from" criterion has the flag `0x1`, **[Inferred]** "is not from", becomes a rule for messages that are from that person. For a word criterion with the flag, Outlook leaves the rule out instead.
* **"All messages" with another criterion.** The rule comes in with no conditions, so it applies to every message. A rule that deletes messages with a word in the subject becomes one that deletes everything.
* **An importance other than low or high.** The import ends there with "Rules and Filters were not successfully imported.", and no rule is saved, not even those read before it.

**Checked.** This was seen by running Outlook 2002's own import, and Outlook 2002's `IMPMAIL.DLL` with the functions of Outlook 2003 and 2007 that make the rules, without starting Outlook. The Outlook Express rules came from a model of its rules manager. Whether Outlook Express itself makes rules like these wasn't checked.

**For a reader or writer.** Nothing in the file shows that a condition was lost.

**Evidence.** [Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import), [§7.5](Decompilation.md#75-import) (Outlook 2003), [§8.6](Decompilation.md#86-import) (Outlook 2007), [§9.5](Decompilation.md#95-import) (Outlook 2010).

## 53. Outlook 2002, 2003 and 2007 keep part of a damaged older rule

**Versions.** Outlook 2002, 2003 and 2007. Outlook 97, 98 and 2000 delete a rules file they can't read ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)), and Outlook 2010–2024 and Microsoft 365 don't read an older version's file.

**What happens.** When a store has no rules yet, these versions take over the rules in an older version's `.RWZ` file ([Storage §1](Storage.md#1-the-rules-message)). If the file ends too early, they keep the rules before the damage, and also what they had read of the damaged one. That rule is turned on, and nothing says that part of it, or the rules after it, are missing.

A rule's exceptions come last in the file, after its actions ([Rules §5.4](Rules.md#54-element-order)). So a rule can lose its exceptions and keep its action, and then act on the messages it was meant to leave alone.

| The file ends | What is kept of the rule |
|---|---|
| In the name | A rule with an empty name, and no conditions or actions |
| Before or in a condition | The name, and the conditions before it |
| Between the conditions and an action | The name and the conditions |
| Before or in an exception | The name, the conditions and the actions |

The `.RWZ` file isn't changed, so Import Rules can still be tried on it.

**Checked.** This was seen by running each version's own functions, without starting Outlook. The file held two Outlook 98 rules, the second with a condition, an action and an exception, and was cut at eight places. What the user sees was read from the code.

**In Outlook 2002 and 2003.** They write nothing at first, and read the file again the next time the rules load. The next save writes the shortened rules to the store, and from then on the file isn't read.

**In Outlook 2007.** It writes the shortened rules to the store as part of the same load, so the file isn't read again.

**For a reader or writer.** Report a file that ends early, and don't turn on a rule that was only read in part.

**Evidence.** [Decompilation §6.8](Decompilation.md#68-where-the-rules-are-kept) (Outlook 2002), [§7.7](Decompilation.md#77-the-rules-message-and-cached-exchange-mode) (Outlook 2003 and 2007), [§21.3](Decompilation.md#213-an-older-versions-rules) (Outlook 2002, 2003 and 2007).

## 54. Outlook 97, 98 and 2000 convert some server rules to rules for every message

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 do the same with two of the three restrictions when they read back the server's rules ([§51](#51-outlook-2002-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).

**What happens.** When Outlook converts the Inbox Assistant's rules ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)), it leaves out three kinds of restriction and shows no message: `RES_COMPAREPROPS`, which compares two properties, `RES_SIZE`, which tests a property's size, and `RES_EXIST`, which tests that a property is there. The converted rule is turned on.

* A rule whose only condition was one of these has no condition left, so a rule that deleted some messages becomes one that deletes every message.
* Beside another test in a `RES_AND`, only the other test is kept, so the rule runs on more messages than it did.

Outlook 97 and 98 ask before they convert. Outlook 2000 converts each time the Rules Wizard window opens, without asking (read from the code).

The Inbox Assistant itself writes only `RES_EXIST`, and always beside a test of the same property, where leaving it out does no harm. So a rule that loses its condition has to come from another client that uses the Inbox Assistant's provider, `MSFT:TDX Rules`.

**Checked.** This was seen by running Outlook 97 and 98 with an Exchange mailbox. The server had a rule with each restriction alone and one with each beside a test of the subject, all with the action `OP_DELETE`. Yes converted all of them. Outlook 2000's own conversion function was called on the same rules, without starting Outlook, with the same result.

In Outlook 98, reading back the server's rules is different: a `RES_EXIST` on `PR_BODY` stops the reading there ([§30](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)).

**For a reader or writer.** A converter SHOULD turn off a rule, or refuse it, when it leaves out part of its condition.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.2](Decompilation.md#42-exchange-server-rules) (Outlook 98), [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000).

## 55. Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook

**Versions.** Outlook 2002 and 2003. Outlook 97, 98 and 2000 don't have the field that causes it, and Outlook 2007–2024 and Microsoft 365 don't do it.

**What happens.** The rules stream says in WriterVersion which Outlook wrote it ([Rules §4.1](Rules.md#41-fields)). The fault needs three things:

1. The rules stream was written by a newer Outlook. WriterVersion is then above `1000000` in Outlook 2002, or above `1100000` in Outlook 2003.
2. The server's rules differ from the stored ones, and the user picks Server in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
3. The rules are then saved.

Outlook reads the rule back from the server and gives it WriterVersion as its version. The next save takes the rule for one that a newer Outlook made. By then it has removed the server's row, and it looks there for the row it should keep. The row is gone, so Outlook turns the rule off and writes nothing.

The rule is then missing from the server and turned off on the computer.

Only a rule that the server can do by itself is lost, such as "sent directly to me" with "delete it". A rule with a part for the client comes back whole, with its own version, and isn't affected.

**Checked.** This was seen by running each version's own functions, without starting Outlook, on a model of the server's rules table. The rules stream was loaded as the store's own and as an import, with the same results:

| WriterVersion | Outlook 2002 | Outlook 2003 | Outlook 2007–2024 and Microsoft 365 |
|---|---|---|---|
| 1000000 | Kept | Kept | Kept |
| 1100000 | Lost | Kept | Kept |
| 1200000 | Lost | Lost | Kept |
| `0x140000` and `0x150000` | Lost | Lost | Kept |

**For a reader or writer.** A program that writes the rules message for Outlook 2002 or 2003 SHOULD NOT give WriterVersion a value above that version's own.

**Evidence.** [Decompilation §22.9](Decompilation.md#229-a-rules-stream-from-a-newer-outlook).

## 56. Outlook 97, 2000 and 2002 forward only the first message with each subject

**Versions.** Outlook 97, 2000 and 2002. Outlook 98, 2003–2024 and Microsoft 365 forward every message without a prefix.

**What happens.** A rule forwards mail with "Backup report" in the subject, and a message called "Backup report" arrives every night. Outlook forwards the first and leaves out the rest until it is closed and started again. It shows nothing.

The check stops two people's rules from forwarding mail back and forth. These versions apply it to every subject, and later ones only to a subject with a prefix such as "RE:" ([Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded)). It compares the last 20 characters, so "Monday: daily backup report" and "Tuesday: daily backup report" count as the same subject.

It happens for "forward it to" and, in Outlook 2000 and 2002, for "forward it to *people or public group* as an attachment", when Outlook runs the action itself. A rule that the Exchange server runs isn't affected.

**Checked.** This was seen by starting Outlook 97, and by running the functions of each later version. What the check is for is inferred from the versions that look for a prefix.

**Evidence.** [Decompilation §22.16](Decompilation.md#2216-mail-that-isnt-answered-or-forwarded).
