# Bugs in Outlook's rules

This document lists mistakes in how Outlook reads, writes, converts or runs rules. In each of them Outlook does something its own design doesn't intend, or loses what a rule says.

Each entry starts with three parts:

* **What goes wrong** says what a user or a program sees.
* **Versions** says which versions of Outlook have the bug.
* **What to do** says what a program that reads or writes rules files, or that runs rules, should allow for.

The parts after them give the details: how it happens, what the other versions do, how it was checked, and where the evidence is.

Where an entry says that a version's **own functions** were run, a test program called them directly, without starting Outlook. **Read from the code** marks what was read and not run. As elsewhere in this specification, **[Inferred]** marks a conclusion that wasn't seen directly ([Rules §1.5](Rules.md#15-conventions)). The evidence, with addresses, is in the [decompilation notes](Decompilation.md).

The entries' numbers are fixed, because other pages cite them, and some numbers are unused.

**If your program reads files that Outlook saved,** they can hold these things:

| What a file can hold | Bugs |
|---|---|
| Values made of other memory | [§16](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block), [§18](#18-outlook-97-reads-past-the-end-of-a-rules-file) |
| A document property with another property's tag, another number than the user typed, or no value | [§8](#8-outlook-97-98-and-2000-cant-test-some-form-fields), [§19](#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag), [§20](#20-outlook-97-98-and-2000-save-a-number-they-refuse), [§21](#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) |
| A custom action without its export number | [§9](#9-outlook-97-to-2010-lose-a-custom-actions-export-number) |
| The junk list's name several times | [§39](#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition) |
| On/off states or ServerRule values that don't show what the user chose or what the server has | [§28](#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload), [§38](#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it), [§79](#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change) |
| Rules laid out for another version than a reader expects | [§23](#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses), [§42](#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them), [§45](#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) |
| Fewer rules or conditions than the user had | [§43](#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export), [§48](#48-outlook-2002-to-2024-and-microsoft-365-export-a-newer-rule-without-its-conditions-and-actions), [§52](#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them), [§66](#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import), [§113](#113-outlook-2010-offers-to-import-outlook-express-rules-but-imports-none) |
| A file that ends early, or is empty | [§25](#25-outlook-97-empties-its-rules-file-on-a-full-disk), [§27](#27-export-rules-and-import-rules-misreport-file-errors) |

**If your program writes files for Outlook to load,** these things make Outlook fail or do something else than the rule says:

| What to leave out | Bugs |
|---|---|
| An empty slot in an element list | [§4](#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) |
| A rule with no event, or whose event is neither "received" nor "sent" | [§12](#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set), [§22](#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event) |
| An address list with a value outside its block, or a property type that MAPI refuses | [§16](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block), [§17](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses), [§92](#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) |
| An element without its value | [§24](#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) |
| A first rule with an empty name or certain long names, in an Outlook 97 file | [§44](#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) |
| A first rule whose name starts with a character outside ASCII, in an Outlook 97 file | [§57](#57-outlook-2000-cant-import-some-outlook-97-files) |
| A huge number of message classes, or for Outlook 97 a huge entry ID or address list | [§59](#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) |
| The stamp of Outlook 2010 or later, in a file for Outlook 97, 98 or 2000 | [§58](#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing) |
| Version 0 with document properties | [§45](#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) |
| A relevance range, or "add to relevance" | [§46](#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) |
| A WriterVersion above Outlook's own, in the rules message | [§55](#55-outlook-2002-and-2003-lose-a-server-rule-when-their-rules-came-from-a-newer-outlook) |
| A rule version above Outlook's own | [§62](#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) |
| The same ServerRuleId on two rules | [§63](#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) |

**The other bugs** are in what Outlook does with the rules:

* **Rules on an Exchange server:** [§117](#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data), [§116](#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants), [§115](#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook), [§112](#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store), [§110](#110-outlook-97-loses-the-inbox-assistants-rules-when-the-user-cancels-after-converting-them), [§109](#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook), [§108](#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address), [§107](#107-outlook-98-and-2000-dont-upload-a-first-rule-that-was-made-while-the-server-was-down), [§106](#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server), [§105](#105-outlook-97-can-delete-mail-for-good-that-the-servers-rule-only-moved), [§102](#102-outlook-98-says-it-cant-forward-meeting-messages-when-nothing-is-wrong), [§101](#101-custom-gives-a-new-delegate-every-right), [§100](#100-outlook-2003s-advanced-dialog-has-no-boxes-for-a-forms-texts-and-numbers), [§99](#99-the-exchange-assistants-of-outlook-2013-and-2016-lose-peoples-names), [§98](#98-the-exchange-assistants-delete-rules-they-cant-show), [§97](#97-an-address-with-smtp-in-small-letters-ends-outlook), [§96](#96-turning-a-moderated-folder-off-can-leave-its-rules), [§94](#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules), [§6](#6-outlook-97s-size-exception-misses-the-bounds), [§13](#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules), [§15](#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client), [§29](#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it), [§30](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy), [§31](#31-the-exchange-assistants-write-an-unset-reply-template-guid), [§40](#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address), [§49](#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag), [§50](#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition), [§51](#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on), [§54](#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message), [§60](#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is), [§61](#61-outlook-2002-and-2003-lose-letters-from-a-server-rule-in-rules-that-were-never-upgraded), [§62](#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook), [§63](#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid), [§64](#64-outlook-97-and-98-crash-reading-a-server-rule-that-joins-a-senders-name-with-another-test), [§67](#67-outlook-98-loses-its-own-rule-on-words-in-the-senders-address), [§68](#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data), [§69](#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back), [§70](#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id), [§71](#71-outlook-98-and-2000-move-the-date-span-when-they-read-their-own-rule-back), [§72](#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules), [§74](#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read), [§78](#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached), [§79](#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change).
* **Running rules on a message:** [§111](#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy), [§104](#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made), [§95](#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run), [§91](#91-outlook-98-doesnt-forward-a-message-that-has-no-text), [§5](#5-outlook-98-to-2016-compare-the-date-span-in-utc), [§7](#7-outlook-97-forwards-a-message-twice), [§10](#10-outlook-97-crashes-on-a-recipient-with-no-address-type), [§32](#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved), [§37](#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010), [§41](#41-outlook-2000-ends-when-it-forwards-to-a-contact-that-isnt-there), [§56](#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject), [§65](#65-outlook-98-still-reminds-of-a-message-whose-flag-a-rule-cleared), [§73](#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value), [§75](#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails).
* **Where Outlook keeps its rules file:** [§114](#114-outlook-2002-cant-load-the-rules-of-a-damaged-older-file-after-upgrading-them), [§26](#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open), [§34](#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section), [§35](#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name), [§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read), [§53](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule).
* **The Rules Wizard's windows:** [§113](#113-outlook-2010-offers-to-import-outlook-express-rules-but-imports-none), [§103](#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007), [§93](#93-outlook-2002-loses-a-rule-that-was-turned-on-or-off-with-the-space-bar), [§90](#90-create-rule-can-make-a-rule-that-never-runs), [§89](#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule), [§88](#88-outlook-98-does-nothing-with-an-export-or-import-path-of-130-characters-or-more), [§87](#87-outlook-97-can-store-another-actions-dll-for-a-custom-action), [§86](#86-outlook-2002-garbles-the-names-of-custom-actions-and-can-end), [§85](#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed), [§84](#84-update-now-in-outlook-97-uploads-a-rules-state-from-before-the-space-bar), [§83](#83-outlook-97-ends-when-a-long-export-doesnt-fit-on-the-disk), [§82](#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached), [§81](#81-outlook-2000-and-2002-undo-changes-to-the-large-message-rule), [§80](#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there), [§76](#76-outlook-97-cant-import-its-own-rules-file-and-can-end), [§77](#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000), [§33](#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store), [§36](#36-outlook-98s-client-only-warning-has-mismatched-quotes).

## Contents

* [4. Outlook 97 to Microsoft 365 end on an empty slot in an element list](#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list)
* [5. Outlook 98 to 2016 compare the date span in UTC](#5-outlook-98-to-2016-compare-the-date-span-in-utc)
* [6. Outlook 97's size exception misses the bounds](#6-outlook-97s-size-exception-misses-the-bounds)
* [7. Outlook 97 forwards a message twice](#7-outlook-97-forwards-a-message-twice)
* [8. Outlook 97, 98 and 2000 can't test some form fields](#8-outlook-97-98-and-2000-cant-test-some-form-fields)
* [9. Outlook 97 to 2010 lose a custom action's export number](#9-outlook-97-to-2010-lose-a-custom-actions-export-number)
* [10. Outlook 97 crashes on a recipient with no address type](#10-outlook-97-crashes-on-a-recipient-with-no-address-type)
* [12. Modify in Outlook 97 to 2002 reads an event choice it never set](#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set)
* [13. Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules](#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)
* [15. Outlook 97 and 2000 can ask about the conflict again after Client](#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client)
* [16. Outlook 97, 98 and 2000 read an address value from outside its block](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)
* [17. Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)
* [18. Outlook 97 reads past the end of a rules file](#18-outlook-97-reads-past-the-end-of-a-rules-file)
* [19. Outlook 97 to Microsoft 365 give a document property's copy another property's tag](#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag)
* [20. Outlook 97, 98 and 2000 save a number they refuse](#20-outlook-97-98-and-2000-save-a-number-they-refuse)
* [21. Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish)
* [22. Outlook 97 to 2002 crash modifying a rule with no event](#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event)
* [23. Outlook 97 exports rules loaded at 970101 that a new profile refuses](#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses)
* [24. Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)
* [25. Outlook 97 empties its rules file on a full disk](#25-outlook-97-empties-its-rules-file-on-a-full-disk)
* [26. Outlook 97 to 2007 start with no rules when another program has their rules file open](#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)
* [27. Export Rules and Import Rules misreport file errors](#27-export-rules-and-import-rules-misreport-file-errors)
* [28. Outlook 97 to 2016 turn rules off when the server goes down during an upload](#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)
* [29. Outlook 97 deletes a deferred action message after a server outage without running it](#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)
* [30. Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)
* [31. The Exchange assistants write an unset reply template GUID](#31-the-exchange-assistants-write-an-unset-reply-template-guid)
* [32. Outlook 97 to Microsoft 365 lose a category when a message can't be saved](#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved)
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
* [51. Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)
* [52. Outlook 2000 to 2007 change some Outlook Express rules as they import them](#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them)
* [53. Outlook 2002, 2003 and 2007 keep part of a damaged older rule](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)
* [54. Outlook 97 to 2007 convert some server rules to rules for every message](#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message)
* [55. Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook](#55-outlook-2002-and-2003-lose-a-server-rule-when-their-rules-came-from-a-newer-outlook)
* [56. Outlook 97, 2000 and 2002 forward only the first message with each subject](#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject)
* [57. Outlook 2000 can't import some Outlook 97 files](#57-outlook-2000-cant-import-some-outlook-97-files)
* [58. Outlook 97, 98 and 2000 import an Outlook 2010 file without saying that it added nothing](#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing)
* [59. A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later)
* [60. Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is)
* [61. Outlook 2002 and 2003 lose letters from a server rule in rules that were never upgraded](#61-outlook-2002-and-2003-lose-letters-from-a-server-rule-in-rules-that-were-never-upgraded)
* [62. Outlook 2002 to 2016 turn off a rule from a newer Outlook](#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook)
* [63. Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid)
* [64. Outlook 97 and 98 crash reading a server rule that joins a sender's name with another test](#64-outlook-97-and-98-crash-reading-a-server-rule-that-joins-a-senders-name-with-another-test)
* [65. Outlook 98 still reminds of a message whose flag a rule cleared](#65-outlook-98-still-reminds-of-a-message-whose-flag-a-rule-cleared)
* [66. Outlook 98 and 2000 lose parts of the Outlook Express rules that they import](#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import)
* [67. Outlook 98 loses its own rule on words in the sender's address](#67-outlook-98-loses-its-own-rule-on-words-in-the-senders-address)
* [68. Outlook 98 to 2016 crash on a server rule with long provider data](#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data)
* [69. Outlook 2000 and later lose a form that isn't installed when they read their own rule back](#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back)
* [70. Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id)
* [71. Outlook 98 and 2000 move the date span when they read their own rule back](#71-outlook-98-and-2000-move-the-date-span-when-they-read-their-own-rule-back)
* [72. A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules)
* [73. Outlook 97 to Microsoft 365 crash running a rule that lacks a value](#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value)
* [74. Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read)
* [75. Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails)
* [76. Outlook 97 can't import its own rules file, and can end](#76-outlook-97-cant-import-its-own-rules-file-and-can-end)
* [77. Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000)
* [78. Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached)
* [79. Outlook 2019 to Microsoft 365 don't say that the server refused a change](#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change)
* [80. Outlook 2000 to Microsoft 365 take a reply template that isn't there](#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there)
* [81. Outlook 2000 and 2002 undo changes to the Large Message Rule](#81-outlook-2000-and-2002-undo-changes-to-the-large-message-rule)
* [82. Outlook 2021 and later show no rules while the server can't be reached](#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached)
* [83. Outlook 97 ends when a long export doesn't fit on the disk](#83-outlook-97-ends-when-a-long-export-doesnt-fit-on-the-disk)
* [84. Update Now in Outlook 97 uploads a rule's state from before the space bar](#84-update-now-in-outlook-97-uploads-a-rules-state-from-before-the-space-bar)
* [85. Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed)
* [86. Outlook 2002 garbles the names of custom actions and can end](#86-outlook-2002-garbles-the-names-of-custom-actions-and-can-end)
* [87. Outlook 97 can store another action's DLL for a custom action](#87-outlook-97-can-store-another-actions-dll-for-a-custom-action)
* [88. Outlook 98 does nothing with an export or import path of 130 characters or more](#88-outlook-98-does-nothing-with-an-export-or-import-path-of-130-characters-or-more)
* [89. Outlook 2003 and later take "on this computer only" out of a rule](#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule)
* [90. Create Rule can make a rule that never runs](#90-create-rule-can-make-a-rule-that-never-runs)
* [91. Outlook 98 doesn't forward a message that has no text](#91-outlook-98-doesnt-forward-a-message-that-has-no-text)
* [92. Outlook 2002 and later crash on an address value far outside its block](#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block)
* [93. Outlook 2002 loses a rule that was turned on or off with the space bar](#93-outlook-2002-loses-a-rule-that-was-turned-on-or-off-with-the-space-bar)
* [94. Outlook 2003 and later crash after Server when the server has fewer rules](#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules)
* [95. Outlook 2013 and later turn off a reply rule when they close during a run](#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run)
* [96. Turning a moderated folder off can leave its rules](#96-turning-a-moderated-folder-off-can-leave-its-rules)
* [97. An address with smtp: in small letters ends Outlook](#97-an-address-with-smtp-in-small-letters-ends-outlook)
* [98. The Exchange assistants delete rules they can't show](#98-the-exchange-assistants-delete-rules-they-cant-show)
* [99. The Exchange assistants of Outlook 2013 and 2016 lose people's names](#99-the-exchange-assistants-of-outlook-2013-and-2016-lose-peoples-names)
* [100. Outlook 2003's Advanced dialog has no boxes for a form's texts and numbers](#100-outlook-2003s-advanced-dialog-has-no-boxes-for-a-forms-texts-and-numbers)
* [101. "Custom" gives a new delegate every right](#101-custom-gives-a-new-delegate-every-right)
* [102. Outlook 98 says it can't forward meeting messages when nothing is wrong](#102-outlook-98-says-it-cant-forward-meeting-messages-when-nothing-is-wrong)
* [103. Choosing a form with its own kind of list field ends Outlook 97 to 2007](#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007)
* [104. Outlook 2010 and later count a move on a full disk as made](#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made)
* [105. Outlook 97 can delete mail for good that the server's rule only moved](#105-outlook-97-can-delete-mail-for-good-that-the-servers-rule-only-moved)
* [106. Outlook 97 to 2002 lose a copied rule that was never on the server](#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server)
* [107. Outlook 98 and 2000 don't upload a first rule that was made while the server was down](#107-outlook-98-and-2000-dont-upload-a-first-rule-that-was-made-while-the-server-was-down)
* [108. Outlook 2010 to 2019 upload an old forward rule without its address](#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address)
* [109. Outlook 97, 98 and 2000 turn a server reply into one that needs Outlook](#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook)
* [110. Outlook 97 loses the Inbox Assistant's rules when the user cancels after converting them](#110-outlook-97-loses-the-inbox-assistants-rules-when-the-user-cancels-after-converting-them)
* [111. Outlook 98 and later lose a mail's rule when they can't load their own copy](#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy)
* [112. Outlook 97 to 2000 don't delete mail when the mailbox isn't the default store](#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store)
* [113. Outlook 2010 offers to import Outlook Express rules, but imports none](#113-outlook-2010-offers-to-import-outlook-express-rules-but-imports-none)
* [114. Outlook 2002 can't load the rules of a damaged older file after upgrading them](#114-outlook-2002-cant-load-the-rules-of-a-damaged-older-file-after-upgrading-them)
* [115. Importing an older version's rules that the server still has ends Outlook](#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook)
* [116. A form's property can lose the end of its name in the assistants](#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants)
* [117. Outlook 97 to 2002 end when a rule on the server has no provider data](#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data)

## 4. Outlook 97 to Microsoft 365 end on an empty slot in an element list

**What goes wrong.** Outlook ends with an access violation when it saves or exports a rule whose element list has an empty slot. Outlook 97 already ends when it loads a file with one.

**Versions.** Outlook 97–2024 and Microsoft 365.

**What to do.** Don't write the null object tag `0x0000` in an element list. No version writes one, and Outlook 98 and later refuse a file that has one.

**How it happens.** Outlook 2002 and later mean to write an empty slot as the null object tag with nothing after it ([Rules §2.5](Rules.md#25-object-tag)). They never get that far:

1. Before it writes a rule, Outlook makes a second list of the elements, sorted by each one's place in the usual order ([Rules §5.4](Rules.md#54-element-order)).
2. It asks each element for that place. An empty slot has no element to ask, and the access violation ends Outlook.

The second list doesn't change the order in which the elements are written.

From Outlook 98, loading a file can't make an empty slot. Outlook takes any tag other than `0xFFFF` as the start of an element. After a null tag it therefore reads the next bytes as that element's fields, finds an identifier it doesn't know, and refuses the file. No sample contains an empty slot.

Outlook 97 reads the null tag as an empty slot. The next time it goes through the rule's elements, while it is still loading, it ends at the missing one.

**Checked.** This was seen by running each version's own functions, in all thirteen versions.

* **Saving.** A condition or the last element was emptied in a loaded rule. Outlook's own save ended with an access violation, and so did an export.
* **Loading.** The file had a null tag between its two elements.
* **The second list.** That Outlook asks each element for its place was read in Outlook 2002's code. With elements out of order, Outlook 2002 got the places and still wrote the elements in the file's order.

**Evidence.** [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2002–2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§20.3](Decompilation.md#203-the-bugs) (the save, in each version), [§22.36](Decompilation.md#2236-an-empty-slot-in-outlook-97-98-and-2000) (Outlook 97, 98 and 2000).

## 5. Outlook 98 to 2016 compare the date span in UTC

**What goes wrong.** "Received *in a specific date span*" (`0x00E1`) goes by UTC instead of local time, so the span is off by the time zone's offset. In a time zone five hours behind UTC, "after 1 January 2007 00:00" matches mail from 19:00 on 31 December.

**Versions.** It happens when Outlook runs the rule itself, in these versions:

* Outlook 98–2013;
* Outlook 2016 before its update of February 2017, and later if a registry value turns the fix off;
* Outlook 2019–2024 and Microsoft 365, but only if an Office setting turns the fix off.

Outlook 97 doesn't have it: it compares in local time.

**What to do.** The dates in the file are local times ([TimeParameter](Parameters/TimeParameter.md)). A program that runs the rule has to compare them with the received time in local time.

**How it happens.** Outlook compares the message's received time, as stored in UTC, with dates the user entered in local time. The condition that these versions upload to the server has the right time.

**Checked.** This was seen by running each version's own functions, with the computer in UTC, five hours behind it and five hours ahead of it.

* Outlook 98–2016 matched the same messages in all three time zones. So did the later builds of Outlook 2010 (14.0.7261.5000) and 2013 (15.0.4517.1509).
* Outlook 2016's later build (16.0.5149.1000) matched by local time. With `Disable PU.2017.02` set to `1` under `HKEY_LOCAL_MACHINE\Software\Microsoft\Office\16.0\Outlook\Servicing`, it matched the same messages as Outlook 2016 RTM.
* Outlook 97, Outlook 2019–2024 and Microsoft 365 matched by local time in each. "After 1 January" begins at the end of that day in Outlook 97, and at its first midnight in the later versions.
* With the setting turned off, Outlook 2019–2024 and Microsoft 365 matched the same messages as Outlook 2016 in both of the other time zones. The setting is on unless something turns it off.
* The uploaded condition had the right time in UTC in every version.

**Evidence.** [`0x00E1`](Elements/0x00E1.md#running), [Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002 and later), [§22.40](Decompilation.md#2240-outlooks-tests-and-the-servers) and [§22.89](Decompilation.md#2289-dates-in-other-time-zones-and-deferred-action-messages-of-one-byte) (every version), [§22.125](Decompilation.md#22125-the-later-builds-of-outlook-2010-2013-and-2016) (later builds).

## 6. Outlook 97's size exception misses the bounds

**What goes wrong.** On the Exchange server, a message whose size is exactly the minimum or the maximum matches "with a size *in a specific range*" (`0x00E0`), but the exception, `0x020C` ("except if it has a size *in a specific range*"), doesn't exclude it.

**Versions.** Outlook 97, on the Exchange server. Outlook 98–2024 and Microsoft 365 don't do this.

**What to do.** Nothing in the rules file causes this. The mistake is in the condition that Outlook 97 uploads for the exception.

**How it happens.** The exception should be the opposite of the condition. Outlook 97 uploads these tests of `PR_MESSAGE_SIZE`:

| Element | What Outlook 97 uploads |
|---|---|
| The condition | At least the minimum and at most the maximum |
| The exception | The opposite of "more than the minimum and less than the maximum" |

On the client, an exception is its condition's test inverted ([Running §3](Running.md#3-condition-tests)). So the same rule can treat such a message differently on the server and on the client.

**By version.**

* **Outlook 98 and 2000, on the server.** The condition and the exception are exact opposites. The condition is more than the minimum and less than the maximum, and the exception is `RES_NOT` around the same range.
* **Outlook 98 and 2000, on the client.** The test drops the part of a kilobyte left over and includes both bounds. So a message at a bound can match on the client and not on the server.
* **Outlook 2002–2024 and Microsoft 365.** The exception is `RES_NOT` around the condition's range, which leaves out both bounds.

**Checked.**

* **Outlook 97.** Its own code was run.
* **Outlook 98.** It was run. With 10 to 12 KB, its own test matched messages of 10,240 to 13,311 bytes, and the uploaded condition was more than 10,240 and less than 12,288.
* **Outlook 2000.** The server's tests were seen in the rules it uploaded, and its own test was run on messages at the bounds.
* **Outlook 2002–2024 and Microsoft 365.** Each version's own upload was run.

**Evidence.** [`0x00E0`](Elements/0x00E0.md#on-the-exchange-server), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) and [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§19.3](Decompilation.md#193-uploading) (the uploads in Outlook 2002–2024 and Microsoft 365).

## 7. Outlook 97 forwards a message twice

**What goes wrong.** When a message matches a forward rule and a client-only rule, the Exchange server forwards it, and Outlook 97 can then forward it again. Two copies are sent.

**Versions.**

* Outlook 97.
* Outlook 98 and 2000 didn't do this in an Exchange mailbox. With Personal Folders as the default store they do it as Outlook 97 does.
* In Outlook 2002–2024 and Microsoft 365, a deferred action message doesn't cause a second forward, but new mail might.

**What to do.** When the server has a forward rule, its ServerRule should be `1` in the rules file ([Rules §5.1](Rules.md#51-ruleheader)). With `0`, Outlook 97 forwards the message again.

**How it happens.**

1. Outlook 97 gives the Exchange server its rules. A rule the server can run by itself, such as "forward it to", goes up with its own actions. A rule with client-only parts goes up with a deferred action that hands the message back ([Server rules §2](ServerRules.md#2-uploading-rules)).
2. When a message matches both kinds, the server forwards it, and hands it back for the other rule.
3. Outlook 97 runs its rules on the message again. It leaves out the forward rule when the rules file marks it as uploaded (ServerRule `1`) and the message is in an Exchange mailbox (or was received at an `EX` address).
4. When the forward rule's ServerRule is `0` but the server has the rule, the forward runs again, and a second copy is sent.

**By version.**

* **Outlook 98.** The server forwarded the message once and Outlook 98 didn't forward it again, with ServerRule `0` on the forward rule too.
* **Outlook 2000.** With ServerRule `1` on the forward rule, the message was forwarded once.
* **Outlook 98 and 2000, in the profile's own mailbox.** They don't run their rules on new mail there, only for deferred action messages. They then leave out a rule whose ServerRule is `0`, and a rule that has nothing for the client to do. So the server's forward isn't repeated.
* **Outlook 97, 98 and 2000, with Personal Folders as the default store.** Rules run on mail once it has been downloaded there. The server had already forwarded it. Outlook left the rule out when its ServerRule was `1` and `PR_RECEIVED_BY_ADDRTYPE` (`0x0075001E`) was `EX`. With ServerRule `0`, or with `SMTP`, Bob received the forward twice ([Decompilation §22.111](Decompilation.md#22111-delete-it-and-the-default-store)).
* **Outlook 2002–2024 and Microsoft 365, for a deferred action message.** What runs depends on the version of the rule that the message came from:
  * A message from a rule of version 1000000 or later holds the whole rule, and Outlook runs that rule alone ([Server rules §4](ServerRules.md#running-deferred-actions)).
  * A message from an older rule holds one byte, and Outlook then runs its stored rules once. Outlook 2003 and later run only those below version 1000000.
  * For a message that holds one byte, Outlook leaves out the rules with ServerRule `0`. It also leaves out those that the server can do by itself, unless Outlook is offline and the rule moves or copies the message ([Running §2.1](Running.md#21-rules-left-to-the-server)).
* **Outlook 2002–2024 and Microsoft 365, on new mail.** Outlook doesn't look at ServerRule when it runs its rules on new mail, so a rule the server has already carried out runs again.
* **Outlook 2007–2024 and Microsoft 365** run rules on new mail only when the mail store marks the message with the message flag `0x10000`. When the message has the flag `0x20000` too and has been read, no rule runs. Outlook 97, 98 and 2000 don't need the mark ([Decompilation §22.124](Decompilation.md#22124-the-mark-on-new-mail)).

So from Outlook 2007 on, a second forward depends on whether the Exchange store marks mail that the server's rules have already handled. Only a real Exchange server can show that.

**Checked.** Outlook 97 was run with the CD's Exchange client:

* It uploaded `Outlook97_Forward.rwz`'s rule with `OP_FORWARD`, and `Outlook97_AssignToCategory.rwz`'s with `OP_DEFER_ACTION`, and set both rules' ServerRule.
* Mail then arrived while Outlook wasn't running, on a server that runs `OP_FORWARD` as MS-OXORULE describes. The server forwarded it once.
* With the rules file Outlook had written, Outlook set the category and submitted nothing, so one forward went out. With the samples' own file (ServerRule `0`), Outlook also submitted a forward, from the mailbox's owner, and two went out.
* Mail that arrived while Outlook was running gave the same results.

The later versions were checked in these ways:

* **Outlook 98** was run with "forward it to Bob Jones" and a client-only rule for the same mail, both uploaded.
* **Outlook 2002–2024 and Microsoft 365.** Each version's own functions were run. A "delete it" rule with ServerRule `1` ran on new mail in an Exchange mailbox and in Personal Folders. A stored forward rule didn't run for another rule's deferred action message, with ServerRule `0` or `1`.

**Evidence.** [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§20.2](Decompilation.md#202-handed-back-rules) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§22.89](Decompilation.md#2289-dates-in-other-time-zones-and-deferred-action-messages-of-one-byte) (new mail and one byte).

## 8. Outlook 97, 98 and 2000 can't test some form fields

**What goes wrong.** In the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`), Outlook offers a form's fields of two types that it can't test. The criterion is saved without the value to test for.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 can't test lists of numbers, but they can test Unicode text.

**What to do.** Accept a DocumentProperty record for a list of numbers with StringMatch `-1`, which is outside the values in [FormParameter](Parameters/FormParameter.md#layout). One for a Unicode text field can have an empty StringValue.

**How it happens.** The dialog lists the field, but doesn't handle its type:

* **A multi-valued number field (`PT_MV_LONG`)** offers no test to choose. Added to the list, its record has StringMatch `-1` and no value.
* **A Unicode text field (`PT_UNICODE`)** takes the text, but the record has an empty StringValue.

**By version.**

* **Outlook 98** does as Outlook 97 does. A multi-valued number field has an empty Condition list and no box for a value.
* **Outlook 2000.** As in Outlook 98, the dialog lists both kinds of field. For a list of numbers it shows no conditions and no value box. For Unicode text it shows the text conditions, and doesn't store the text that was typed.
* **Outlook 2002–2024 and Microsoft 365:**
  * The dialog lists a form's `PT_MV_LONG` field, because it ignores the bit that marks a list when it chooses which fields to show. Picking the field gives no conditions and no value box. Add to List still adds it, with StringMatch `-1`.
  * A `PT_UNICODE` field gets the text conditions, and its text is kept.

**Checked.** The dialog was run with a form whose fields had these types.

* **Outlook 97.** Its own code was run. The result was the same in Outlook 97 on Windows Messaging's own MAPI, in the test case `Property_FormTypes`. The Unicode field's "draft" was saved as an empty StringValue. The multi-valued number field, offered with an empty Condition list, saved "3" as 0.
* **Outlook 98.** "draft", typed for a Unicode text field, was saved as an empty StringValue. The record of the multi-valued number field has StringMatch `-1` and no value.

**Evidence.** [FormParameter: Forms' fields](Parameters/FormParameter.md#forms-fields), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 9. Outlook 97 to 2010 lose a custom action's export number

**What goes wrong.** Outlook loses the number of the DLL's export from a "perform *a custom action*" rule (`0x013F`). When the rules are next loaded, it looks for export `1`. If the action's export has another number, the wrong export runs, or the action is skipped without a message.

**Versions.** Outlook 97–2010. It can't happen in Outlook 2013–2024 and Microsoft 365, which don't run a custom action.

**What to do.** Allow for both forms of a damaged Location:

* A NUL can stand before the number. The part after it is the export number that was lost.
* Location can end at the DLL's path, with no number.

**How it happens.** The action's Location is `4.0;`*path*`;`*number*, where *number* picks the DLL's export ([`0x013F`](Elements/0x013F.md#the-custom-action-interface)). This is what Outlook 97 does:

1. To load the action, Outlook 97 writes a NUL over the second `;`, in Location itself rather than in a copy. This happens when the user clicks Change in the "Select Custom Action" dialog, also when the DLL or its export isn't there, and each time the rule runs.
2. The next save writes Location with the NUL in it.
3. When the rules are read again, Location ends at the NUL, so Outlook 97 looks for export `1`.
4. If the action's export has another number, it isn't found, and the action is skipped without a message.

**By version.** Outlook 98 and later load the action in the same way. What they save depends on which copy of the rules is saved:

| Version | The rules that have just run | OK or Export Rules in the rules window, after Change or a run |
|---|---|---|
| Outlook 97 | A NUL, then the number | A NUL, then the number |
| Outlook 98 and 2000 | A NUL, then the number | Ends at the DLL's path |
| Outlook 2002–2010 | Ends at the path. If the rules had also been saved before the run, a NUL and then the number | Ends at the path |

From Outlook 98 on, the rules window works on a copy of the rules, and the copy ends at the NUL. An action that is chosen in Select Custom Action without a click on Change keeps its number in every version.

**Checked.** Outlook 97 and 98 were run with Microsoft's AdContac sample, whose action is export `1` ([`0x013F`](Elements/0x013F.md#microsofts-adcontac-sample)). It has no export `2`.

| Test | Outlook 97 | Outlook 98 |
|---|---|---|
| The action was chosen and changed in the Rules Wizard | Saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`, NUL, `1` | Saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL` |
| Mail arrived, with a rule whose Location named export `2` as Select Custom Action copies it, `4.0;`*path*`;2` | Asked AdContac for export `2`, and skipped the action without a message | The same. The export made afterwards had lost the number, so the next session looks for export `1` |
| Mail arrived, with the same rule as Outlook 97 saves it, `4.0;`*path*, NUL, `2` | Asked for export `1`, and AdContac's action ran | The same |

* **Outlook 2000.** An action chosen in the Rules Wizard was saved as `4.0;C:\WINDOWS\SYSTEM32\AdContac.DLL`. Its own functions were also run with a rule whose Location is `4.0;C:\actions.dll;2`. The run asked the DLL for export `2`. Loaded again, the rule asked for export `1`.
* **Outlook 2002–2010.** Each version's own functions were run with a rule whose Location is `4.0;C:\actions.dll;2`. The first run asked the DLL for export `2`. The rules were then saved, loaded again and run again, and that run asked for export `1`.
* **Outlook 97–2010.** An action was also chosen and changed in every version's rules window, and rules with each form of Location were saved with OK and Export Rules ([Decompilation §22.55](Decompilation.md#2255-choosing-a-custom-action)).

**Sample.** In `Actions/PerformCustomActionAction/Outlook97_PerformCustomAction.rwz`, Location ends `autoread.dll`, NUL, `1`. That action is export `1`, so it still loads.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2003 and 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2010).

## 10. Outlook 97 crashes on a recipient with no address type

**What goes wrong.** Outlook 97 ends with an access violation when it tests a condition on recipients against a message that has a recipient with no address type. This happens even when an earlier recipient has already matched. These conditions and their exceptions are affected:

| Condition | Mail that an Exchange mailbox received | Other mail |
|---|---|---|
| "sent to *people or public group*" (`0x00CC`) | Ends Outlook | Ends Outlook |
| "sent directly to me" (`0x00C8`), "sent only to me" (`0x00C9`), "where my name is not in the To box" (`0x00CA`), "where my name is in the Cc box" (`0x00E2`) and "where my name is in the To or Cc box" (`0x00E3`) | Works, because Outlook doesn't look at the recipients | Ends Outlook |

"With *specific words* in the recipient's address" (`0x00E5`) isn't affected.

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't do this.

**What to do.** Nothing in the rules file causes this.

**How it happens.** All these conditions compare each recipient with a person in the same way, and first compare the recipient's `PR_ADDRTYPE` (`0x3002001E`) with `CCMAIL` ([`0x00CC`](Elements/0x00CC.md#running)). When neither the recipient table nor the address book gives an address type, MAPI returns an error value in its place. Outlook 97 doesn't check for that, and reads the error value as the address of a string.

Such a recipient is allowed. A recipient row's address type can be "no type" (MS-OXCDATA 2.8.3.1), and a MIME reader sets no address type for an Internet address with no address part (MS-OXCMAIL 2.2.3.1.1).

The access violation needs the error value not to be a readable address, as on Windows NT 4.0, where this was run. On Windows 95 it depends on what else is running. With readable memory at that address, Outlook 97 went on and tested the condition as usual. `0x8004010F` lies in the part of memory that all programs share there ([Microsoft Q125691](https://ftp.zx.net.nz/pub/Patches/ftp.microsoft.com/MISC/KB/en-us/125/691.HTM)), so it can be a readable address.

**By version.**

* **Outlook 98 and later** went on when they were run. The recipient counts as nobody, and the other recipients decide as usual.
* **Outlook 2002–2024 and Microsoft 365** test that the address type is there before they compare it.

**Checked.** Outlook 97's own code was run on a message whose recipient had a search key and a recipient type but no address type. It was also seen in Outlook 97 on the CD's Exchange client, with a message delivered while Outlook ran:

* A recipient that had only a display name and `PR_RECIPIENT_TYPE` `MAPI_TO`, with or without a search key, ended Outlook 97.
* So did one that came after a recipient the condition matched.
* So did one with the one-off entry ID a MIME reader gives such an address (MS-OXCMAIL 2.2.3.1.1), with an empty address type and address.
* The four conditions on the user's name that were tried there ended Outlook 97 too (`0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`).
* The message stayed in the Inbox.

Every version's own code was also run with each condition and exception, on messages that had such a recipient alone, before or after another one, and beside the user ([Decompilation §22.71](Decompilation.md#2271-recipients-with-no-address-type-and-older-rules-in-exports)).

In Outlook 98, a message to Bob Jones arrived in Personal Folders, with a second recipient that had only a display name and a recipient type. "Sent to Bob Jones, assign it to the Business category" gave it the category.

**Evidence.** [Decompilation §3.4](Decompilation.md#34-the-rule-evaluator) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 12. Modify in Outlook 97 to 2002 reads an event choice it never set

**What goes wrong.** Modify opens a rule whose event is neither "received" nor "sent" with whatever choice was left in memory. The user can then save the rule with an event it never had, or be asked to accept the loss of its conditions, actions and exceptions.

**Versions.** Outlook 97–2002. From Outlook 2003 on, Modify never shows the page that has the choice.

**What to do.** Write `0x0190` with `0x1` or `0x4` set. A rule with neither bit can't be relied on to open the same way twice.

**How it happens.** Modify opens the wizard on its first page and sets the choice from the flags of `0x0190` ("apply this rule *after the message arrives*"). `0x1` chooses "received", and otherwise `0x4` chooses "sent" ([Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97)). With neither bit, such as flags `0` or `8`, Outlook doesn't set the choice, and Next and Finish use what was in memory:

| Left in memory | What Next does |
|---|---|
| "received" or "sent" | The rule gets that event. |
| Anything else | The rule gets an event without flags. The description shows the placeholder "after arrival", the pages list only the elements that the rule already has, and Finish refuses the rule because a value isn't set. |

**The question.** Outlook first asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?" ("…Are you sure you want this to happen?" from Outlook 2000). After Yes, the rule keeps all its elements, although the question says they are removed. After No, the page stays.

**By version.**

* **Outlook 97** shows the choice as two buttons. When it was run, neither was ticked.
* **Outlook 98, 2000 and 2002** show a list of types of rule in place of the buttons, so the user can't see the choice ([Rules Wizard §12.9](RulesWizard.md#129-renaming-and-modifying-a-rule)).
  * Outlook 98 made the rule one for sent messages when it was run.
  * In Outlook 2000, the choice was neither.
  * Outlook 2002 was run with each choice. It asks nothing when what was left means "received", or when every element of the rule fits the event it gets.
* **Outlook 2003 and later** open the wizard on the conditions page, which has no Back button. The description shows "Apply this rule" with nothing after it, and there is nothing to click. The page lists only the conditions the rule already has. Next and Finish say that a value isn't set, and stay on the page.

**What the description says.** The rule's first line depends on the flags:

| Flags | Outlook 97–2002 | Outlook 2003–2024 and Microsoft 365 |
|---|---|---|
| `0x1` | after the message arrives | The same |
| `0x4` | after I send the message | The same |
| `0x5` | after the message arrives or after I send the message | The same |
| `0x8` | after the server receives the message | Nothing |
| `0`, `0x2` or `0x10` | after arrival | Nothing |

**Checked.** Every version was run on a rule with flags `0` and with flags `8`, with Next and with Finish. In Outlook 97 and 2002 the memory was also set to each choice just before Outlook read it. The result followed what was there, so these versions don't set the choice. What Windows leaves in that memory wasn't seen.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365). The runs are in [§22.51](Decompilation.md#2251-the-element-definitions).

## 13. Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules

**What goes wrong.** Outlook can stop converting the Inbox Assistant's rules at the first one that has no provider data, and shows no message. That rule and the ones after it aren't converted. It depends on what the server gives for the missing property.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002 crashes instead. Outlook 2003 and 2007 convert the rules, and Outlook 2010 and later don't convert any.

**What to do.** The conversion in [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) needs rules with provider data. A program that writes Inbox Assistant rules for these versions to convert can set `PR_RULE_PROVIDER_DATA` itself.

**How it happens.** Outlook 97 reads each rule's `PR_RULE_PROVIDER_DATA` without checking that the rule has it. The Inbox Assistant doesn't write it ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)), and the server keeps provider data only when a client sets it (MS-OXORULE). For a rule property with no value, the server gives either a default value or an error, as its implementation chooses (MS-OXORULE 3.1.4.1).

* **An error.** Outlook takes the error code in place of the data's size, and asks for that much memory (`0x8004010F` bytes, more than a program can have). That fails, and Outlook stops converting with no message.
* **An empty value.** The rule is converted.

After an error the rule is still on, so Outlook asks again the next time the Rules Wizard opens, and stops again.

**[Inferred]** So on a server that gives an error for the missing property, Outlook 97 converts no rule made by Exchange 5.0's Inbox Assistant. Which answer Exchange 5.0 gives wasn't seen.

**By version.**

* **Outlook 98** does the same. OK then turns off the rules that it didn't convert, so they stop running ([§30](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). What Exchange 5.5 gave for the missing property isn't known. Microsoft's [Outlook 98 readme](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/183/129.HTM) describes Outlook 98 converting the Inbox Assistant's rules, which it can't do on a server that gives an error.
* **Outlook 2000** converts the rules before the one with the error, and stops there with no message. It converts the rules each time the window opens, and doesn't ask first. OK then deletes all the Inbox Assistant's rules from the server, so the ones it didn't convert are lost ([§30](#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)).
* **Outlook 2002** also uses the provider data without testing for an error. It takes the error code as the length of a copy into a 4-byte variable, and ends with an access violation. If the server gives a value, the conversion goes on.
* **Outlook 2003 and 2007** convert a rule whose provider data comes back as an error, and go on with the others.
* **Outlook 2010–2024 and Microsoft 365** don't convert Inbox Assistant rules.

**Checked.** Outlook 97 was run with the CD's Exchange client. The server's answer for the missing property, an error or an empty value, came from a server model.

* The rule was made in Outlook 97 without the Rules Wizard: Tools, Inbox Assistant, Add Rule, "Hello" in Subject, Delete, OK. The server got one rule, with `MSFT:TDX Rules` and no provider data or name.
* Outlook 97 with the Rules Wizard was then run on that rule, with a server that gave an error. The window opened with only the user's own rules. Yes to the prompt converted nothing and turned nothing off, and the rules file was unchanged.
* Opened again after Cancel, the Rules Wizard asked again, and again converted nothing.
* With an empty value, the rule was saved as "Inbox Assistant rule #1", and the Inbox Assistant's rule was turned off.

Outlook 98 and 2000 were tried with the same two answers:

* **Outlook 98, with an error.** Yes converted nothing, Outlook showed no message, and the rule stayed on the server, turned on. The window had no rules to export. The same happened with a rule made in Outlook 98's own Inbox Assistant, which doesn't write the property either.
* **Outlook 98, with an empty value.** The rule was converted.
* **Outlook 2000.** Its conversion was run by itself on three of the Inbox Assistant's rules.
  * With an error in place of the second one's provider data, it converted the first and stopped. The server's rules weren't changed.
  * With an empty value, or 4 bytes of data, it converted all three.

The conversion of Outlook 2002, 2003 and 2007 was run by itself on three rules, with an error for the second one's provider data. Outlook 2002 crashed, and Outlook 2003 and 2007 converted all three ([Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007)).

The rules window of every version was also opened with three such rules on the server, with both answers for the second one ([Decompilation §22.75](Decompilation.md#2275-inbox-assistant-rules-without-provider-data-in-the-window)).

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) and [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002 and 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) (Outlook 2000 to 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 15. Outlook 97 and 2000 can ask about the conflict again after Client

**What goes wrong.** After the user picks Client in the conflict dialog and clicks OK with nothing else changed, Outlook can ask the same question again the next time the Rules Wizard window opens. Each Client answer uploads the rules again.

**Versions.** Outlook 97, when its rules had never been uploaded. Outlook 97 and 2000, when an old rule is left on the server. Outlook 98, 2002–2024 and Microsoft 365 don't do this.

**What to do.** Nothing is lost, because each Client answer uploads the user's rules. To stop the question, change a rule and click OK.

**How it happens.** At Client ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), Outlook 97 uploads its own rules at once. It writes the rules file only if the user then changes something in the Rules Wizard window and clicks OK. If the rules in the file had never been uploaded, the file still says so, and the next opening asks again. If they had been uploaded before, the server now has them with the file's time, and nothing is asked.

**A rule left on the server.** Outlook 97, 98 and 2000 remove their old rules by position. When the server's table drops a removed row at once, some of the old rules stay ([Server rules §2](ServerRules.md#2-uploading-rules)). If such a rule was uploaded later than the rules in the file, the question comes back:

* in Outlook 97 after Client, when nothing was changed;
* in Outlook 2000 after OK, when nothing was changed. It gives the file and the uploaded rules the time of rules that were never saved, so any rule left over is newer.

**By version.**

| Version | When it uploads the rules after Client | When OK saves its own copy | After Cancel in the rules window |
|---|---|---|---|
| Outlook 97 | At once | Only after a change | As after OK |
| Outlook 98 | At once, and again at OK | Always | Asks again |
| Outlook 2000–2024 and Microsoft 365 | At OK | Always | Asks again |

A change to the rules and OK stop the question in every version, except in Outlook 97 when an old rule that was never saved is left on the server. Cancel in the question itself changes nothing, and the next opening asks again.

**Checked.** Every version's rules window was opened with four pairs of rules, and Outlook 97, 98 and 2000 with both kinds of table ([Decompilation §22.74](Decompilation.md#2274-client-in-the-conflict-question)):

* the same rules on both sides, with the server's uploaded two days later;
* only one of these rules on the server;
* rules in the file that had never been uploaded;
* no rules on the server.

**Evidence.** [Decompilation §3.6.12](Decompilation.md#3612-the-servers-rules-and-the-windows) (Outlook 97, "The server's rules when the window opens"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) and [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§22.4](Decompilation.md#224-the-conflict-question) (Outlook 2002–2024 and Microsoft 365).

## 16. Outlook 97, 98 and 2000 read an address value from outside its block

**What goes wrong.** When a value in an address list points past the end of its block, Outlook loads whatever memory follows the block, with no message. The next save writes that memory into the file in the value's place, with a correct offset.

**Versions.**

* Outlook 97, 98 and 2000.
* Outlook 2002–2016 also load a value that lies outside its block. If it points at memory that isn't there, they crash ([§92](#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block)).
* Outlook 2019–2024 and Microsoft 365 load only values a little outside the block. They refuse the others, or crash ([§92](#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block)).

**What to do.** Readers SHOULD reject a value that doesn't lie inside its block. A rules file saved by Outlook can hold values made of other memory, where the file it loaded had such a value.

**How it happens.** In an address list, each string or binary value is stored as an offset into the entry's block ([AddressParameter](Parameters/AddressParameter.md)). When it loads the rules, Outlook 97 turns every offset into a pointer with MAPI's `ScRelocProps`. Neither MAPI nor Outlook 97 checks the offsets.

* **A value a little outside the block** points at the memory that follows it, and the next save writes that memory. When the rule runs, Outlook 97, 98 and 2000 compare the recipients with it, so the rule no longer finds the person. Later versions still do, because they compare more than the search key.
* **A value far enough outside** points at memory that isn't there. MAPI's helpers then refuse the entry, and Outlook 97 goes on as in [§17](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses): it loads the rules with no message and can't save them.

**By version.**

* **Outlook 98 and 2000** also load such a value and save other memory in its place.
* **Outlook 2002–2016** stop loading when `ScRelocProps` fails, but none of them compares an offset or a length with the size of the block.
* **Outlook 2019–2024 and Microsoft 365** give MAPI the size of the block. MAPI refuses a binary value that ends past it. It refuses a string that starts past it only when that is the last property in the list ([§92](#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block)).
  * The 64-bit versions have by then rounded the block up to a multiple of 16 bytes and added 8 bytes for each property, and the offsets still count from the smaller block. So a value a little outside still loads.
* **A string without its ending zero, at the end of the block,** loads in every version. Up to Outlook 2013 it goes on with the memory after the block. From Outlook 2016 the block always has zeros after it.

**Checked.** In each version the offset or the length of `PR_SEARCH_KEY` (`0x300B0102`) was changed.

**Outlook 97.** Its own code was run, with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`. The block of `Outlook97_SentTo.rwz` is `0xF9` bytes, and the key's 27 bytes were moved from offset `0xC8` to `0xF0`.

* Outlook 97 loaded the rule with no message. The save wrote the key back at `0xC8`. Its first 9 bytes were the end of the block, and the other 18 were the bytes after the block in memory.
* Offsets `0x7FFF` and `0x1000000` were saved as zeros, which is what the emulator's unused memory holds.

**Outlook 98.** The rule was "from Bob Jones", with an address block of `0xEC` bytes and a key of 43 bytes. The rules loaded with no message, and the description still showed Bob Jones. After the rule was renamed, both the export and OK wrote 43 bytes of other memory in the key's place:

* With the offset `0xE0`, they were the last 12 bytes of the block, `ENTS/CN=BOB` and a NUL, and 31 bytes that weren't in the file.
* With the offset `0x1000000`, they were zeros.

**Outlook 2000.** Its own functions were run on two files. One was `Outlook97_SentTo.rwz`, which was imported. The other was a rules file of Outlook 2000's own, whose block is `0x132` bytes with a key of 23 bytes.

* Both loaded with no error, with the offsets `0x7FFF` and `0x1000000` and the length `0x1000` too.
* With the key moved to the last 9 bytes of the block, the save wrote those 9 bytes and 14 zeros in its place. With the two far offsets it wrote 23 zeros, and with the length `0x1000` a key of `0x1000` bytes.
* `Bug_Outlook97_AddressPointsNowhere.rwz` loaded with no error, as in Outlook 97.

**Outlook 2002–2016.** Their own functions were run on `Outlook97_SentTo.rwz`.

* With `PR_SEARCH_KEY` moved to `0xF0`, each loaded the rule with no error, and saved 27 bytes that began with the last 9 bytes of the block.
* With the offsets `0x7FFF` and `0x1000000`, and with a length of `0x1000`, each also loaded and saved the value.
* Each refused `Bug_Outlook97_AddressPointsNowhere.rwz`, as an import with `0x80070057` and as Outlook's own copy with `0x8007000E`. The repeated bytes in that file also shift the properties after them, so these have types that MAPI refuses ([§17](#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses)).

**Outlook 2019–2024 and Microsoft 365.** Their own functions were run on the same file.

* With `PR_SEARCH_KEY` moved to `0xF0`, they loaded and saved the value as Outlook 2002–2016 do.
* They refused the offsets `0x7FFF` and `0x1000000` and the length `0x1000` with `0x8004011B`, and `Bug_Outlook97_AddressPointsNowhere.rwz` with `0x80070057`.
* In this block of `0xF9` bytes with 8 properties, a value ending at `0x140` still loaded. One ending at `0x141` stopped the load with `0x8004011B` (`MAPI_E_CORRUPT_DATA`), and so did the last property's string at `0x140`.

**Every version** was then given rules in its own format whose key or name lies outside the block. The rules were loaded, saved, described in the rules window and run on messages ([Decompilation §22.72](Decompilation.md#2272-damaged-address-lists)).

**Samples.** In `Bugs/`:

* `Bug_Outlook97_SearchKeyPastItsBlock.rwz`: `Outlook97_SentTo.rwz` with that offset changed to `0xF0`.
* `Bug_Outlook97_AddressPointsNowhere.rwz`: `Outlook97_From.rwz`'s rules, in Outlook 97's own copy, with 6 bytes of the address block repeated at 199. One of the entry's strings then points at memory that isn't there (`0xBFF08042` in the run).

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Address lists"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2007–2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 17. Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses

**What goes wrong.** When an address list in a rules file holds a property of a type that MAPI refuses, such as `PT_UNSPECIFIED`, Outlook loads the rules with no message. It then can't save them, and can end while it describes the rule or saves it.

**Versions.**

* Outlook 97, 98 and 2000.
* In Outlook 2002–2016 this happens only with `PT_NULL`, and only in a file that is imported. Other such types stop the rules from loading.
* Outlook 2019–2024 and Microsoft 365 don't load any of them.
* Outlook 98 has the same trouble with a list whose first address has no properties at all.

**What to do.** Writers MUST NOT write a property type that MAPI's helpers refuse. Readers SHOULD reject one.

**How it happens.** MAPI's property helpers refuse an entry with a string or binary they can't read ([§16](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)). They also refuse some property types, among them `PT_UNSPECIFIED` (`0x0000`) and `PT_NULL` (`0x0001`) ([AddressParameter](Parameters/AddressParameter.md)). Outlook 97 checks none of their results:

1. When it loads the rules, MAPI fails to relocate or copy the entry. Outlook 97 keeps the entry with no properties.
2. When it saves, it copies the entry again, which fails again.
3. It then writes the entry's BlockSize and block from a size and pointer that were never set. They are whatever an earlier call left on the stack, and what follows depends on those bytes.

**By version.** This is what happened with `PT_UNSPECIFIED` and the other types tried, `1`, `9` and `0x1000`:

| Version | Loading | Saving |
|---|---|---|
| Outlook 97 | No message | An access violation ends Outlook, and the rules file is left as it was |
| Outlook 98 | No message | "The operation failed." The rules file is left cut short inside this rule, and Outlook goes on |
| Outlook 2000 | No message | "The operation failed." (`0x80030057`). The rules file is left cut short where the address block starts |
| Outlook 2002–2016 | Refused with `0x80070057`, but an import with `PT_NULL` loads | With `PT_NULL`, the same error. No message is shown |
| Outlook 2019–2024 and Microsoft 365 | Refused with `0x80070057` | |

* **In Outlook 97, 98 and 2000, describing the rule ends Outlook.** The description reads the entry's display name from the missing properties, and nothing catches the access violation. Import describes the last rule in the file, so such a rule there ends Outlook at once.
* **In Outlook 98 and 2000, all the rules in the file are lost.** The next load finds the cut file unreadable and deletes it ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)).
* **In Outlook 2002–2016, Import Rules loses rules without a message.** It adds the rules up to the one with `PT_NULL`, and leaves out those after it. OK then shows nothing either:
  * Outlook 2002 stores that rule with no conditions or actions, turned on.
  * Outlook 2003–2016 store nothing, so everything that was changed in the window is lost.
* **From Outlook 2002, the rules window doesn't open** when the stored rules have such a type. Outlook 2003 shows "Could not complete the operation. One or more parameter values are not valid.", and Outlook 2007 and later write a message to the event log.
* **In Outlook 98, a first address with no properties** also breaks the save. OK says "The operation failed.", the rules file is cut short inside this rule, and the next session has no rules. An address with no properties later in the list is saved, and so is an empty list. The other versions save all of these.
  * With an Exchange mailbox, OK has already uploaded the rules when the save fails, and the server gets them all.
  * Create Rule breaks the rules file in the same way when any other rule has such a list, and shows no message.
* **A property with the tag `0x00000001`**, which is `PT_NULL` with the property number 0, loaded and was saved in Outlook 2000–2024 and Microsoft 365.

**Checked.** The type of `PR_RECIPIENT_TYPE` (`0x0C150003`) was changed to `0`, `1`, `9` or `0x1000` in `Outlook97_SentTo.rwz`.

**Outlook 97, its own code,** with MAPI's property helpers from Windows Messaging's `MAPI32.DLL`:

* In every save, the size left on the stack was `0x10004800` bytes (256 MB), and the pointer was an address in the stack. The buffer for the file grew to that size, and the copy ran off the end of the stack. Nothing caught the access violation.
* Where the buffer can't grow that far, MFC throws `CMemoryException` instead. In a save on its own, nothing caught it. In a save by the Rules Wizard window's OK, OK caught it and showed "Out of memory." The window stayed open, and the rules file wasn't changed.
* **[Inferred]** On a real system the stack holds other values, so the save may instead write a block of the wrong size.

**Outlook 97 on real MAPI.** Such a rule was imported with Import Rules after a plain rule:

* The window's OK uploaded the rules to the Exchange server, but not the rule with the entry. Outlook turned that rule off and said "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated."
* Then the save failed as above, and Outlook ended. The server kept the other rules.

**Outlook 98.** The rule was imported with Import Rules. When another rule was the one described, OK uploaded the other rules and refused this one, with the message Outlook 97 shows about the server's space. The file the failed save left was 395 bytes.

**Outlook 2000.** Its own functions were run. The rules loaded from an import and from Outlook 2000's own rules file. The failed save made a file of 585 bytes into one of 241. In its rules window, with an Exchange mailbox, OK did what Outlook 98's did.

**Outlook 2002–2024 and Microsoft 365.** The same four types were tried with each version's own functions, and in its rules window ([Decompilation §22.72](Decompilation.md#2272-damaged-address-lists)).

**Sample.** `Bugs/Bug_Outlook97_RecipientTypeUnspecified.rwz`: `Outlook97_SentTo.rwz` with `PR_RECIPIENT_TYPE` made `PT_UNSPECIFIED`.

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Address lists"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2007–2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365), [§22.114](Decompilation.md#22114-what-a-save-keeps-and-the-dialogs-of-the-values) (addresses with no properties).

## 18. Outlook 97 reads past the end of a rules file

**What goes wrong.** Outlook 97 doesn't always refuse a rules file that ends early. It can load the file with values that aren't in it and save them, or end with an access violation.

**Versions.** Outlook 97. Outlook 98 and 2000 do this in one case, with a wrong count of rules in an import. Outlook 2002–2024 and Microsoft 365 don't.

**What to do.** Readers SHOULD refuse a file that ends early. A rules file saved by Outlook 97 may have values that weren't in the file it loaded.

**How it happens.** Outlook 97 reads the rules file through MFC's archive, which fills its buffer from the file in blocks. When the file ends early, a fill copies nothing and reports no error, so the archive goes on reading the bytes it already had. Outlook 97 doesn't check for the end of the file either. According to where the file ends, it does one of these:

* It refuses the file with a message.
* It loads the file with values that aren't in it, and then saves the rules with those values. A count read from those bytes can be large. Outlook 97 then makes that many rules or values, which can take a long time and a lot of memory.
* It ends with an access violation.

**By version.**

* **Outlook 97** treats a cut file in the same way when Import Rules reads it. It refuses a file whose count of rules is one too many, as an import and as its own copy.
* **Outlook 97, with a whole file from a later version.** Import Rules takes the first two bytes of the later file's stamp for the number of rules, and so reads past the end. It normally refuses the file, but some files end Outlook. Of twenty Outlook 98 files with one rule, whose names had 1 to 20 letters, only the one with 5 letters did. Outlook 98 and 2000 refuse every file from a later version.
* **Outlook 98.** Import Rules accepts a file whose count of rules is one too many. It reads the footer's bytes as another rule, with no name and turned off, and shows no message. As its own rules file, Outlook 98 refuses the same file ([Storage §4](Storage.md#4-outlook-98s-rules-file)).
* **Outlook 2000** does the same with that file as an import, and has one rule more than the file holds. As its own rules file, it refuses it.
* **Outlook 2002–2024 and Microsoft 365** refuse such a file. A read that gives fewer bytes than it asked for ends the load with an error.
* **Outlook 2002–2016, in a file of their own format,** give the error and still keep part of the damaged rule ([§53](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule), [Decompilation §22.10](Decompilation.md#2210-rules-that-outlook-cant-read)).

**Checked.** Outlook 97's own code was run on `Outlook97_BodyContains.rwz`'s rules, in Outlook 97's own copy, which are 162 bytes. They were cut at every length from 30 bytes:

| Lengths | What happened |
|---|---|
| 71 | Refused with "An attempt was made to access  past its end." |
| 16 | Refused with "has a bad format." |
| 14 | Refused with "contained an unexpected object." |
| 19 | Loaded |
| 12 | Ended with an access violation |

Cut at 63 bytes, inside the rule's header, the rule was loaded with no message. It was saved with no elements and with RunError and ServerRule `0x000E0000`, half of each made of bytes not in the file.

Two more files show how far this goes:

* With 4 bytes taken out of the header of `Outlook97_NotifyDelivered.rwz`'s rules, the rule count is read from the rule's name: `0x6C65`. Outlook 97 loaded 27,749 rules with no message, and saved them in a file of 444,146 bytes.
* `Outlook97_FormFieldsNotTested.rwz`'s rules were cut at 157 bytes, inside the form names of `0x00DF` ("with *selected properties* of documents or forms"). The count of names was `0xECD01`, which is the file's last byte, then three bytes left in the buffer from the start of the file.

  Outlook 97 read 970,497 names, about 1.3 billion instructions, then refused the file with "has a bad format." and kept no rules.

The later versions were given these files:

* **Outlook 98** refused files that ended in the header, after the count of rules, inside a rule and inside a rule's name, both as its own rules file and with Import Rules. By its own functions, it refused `Outlook97_BodyContains.rwz` cut at every length, and the three samples below, with `0x800300FD`.
* **Outlook 2000**, by its own functions, refused `Outlook97_BodyContains.rwz` cut at every length, as an import, with `0x800300FD`. Two rules files of its own, of 262 and 585 bytes, cut at every length, gave no rules, and each file was deleted ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)). It refused the three samples below.
* **Outlook 2002–2024 and Microsoft 365**, by their own functions, refused every cut length of that file with `0x800300FD`, as an import and as their own copy. They also refused the file with the wrong count and the three samples below.

**Samples.** In `Bugs/`, each in Outlook 97's own copy:

* `Bug_Outlook97_CutShort.rwz`: `Outlook97_BodyContains.rwz`'s rules cut at 63 bytes.
* `Bug_Outlook97_HeaderShifted.rwz`: `Outlook97_NotifyDelivered.rwz`'s rules without bytes 12–15.
* `Bug_Outlook97_CutInAStringList.rwz`: `Outlook97_FormFieldsNotTested.rwz`'s rules cut at 157 bytes.

**Evidence.** [Decompilation §3.6.3](Decompilation.md#363-rules-files-built-to-test-the-format) (Outlook 97, "Streams that end early"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 19. Outlook 97 to Microsoft 365 give a document property's copy another property's tag

**What goes wrong.** Outlook saves an Office document property as a pair of records, and the second record can get another property's tag. The rule then also tests that other property, with the criterion's condition and value.

**Versions.** Every version, Outlook 97–2024 and Microsoft 365, when the user opens a saved pair in the dialog and clicks OK. Only Outlook 97 also does it for a property the user has just picked.

In Outlook 97 the rule keeps the wrong tag. In later versions it lasts until the rules are saved and read again, because loading a rule finds each tag again from the record's name ([FormParameter](Parameters/FormParameter.md#proptag)).

**What to do.** Accept a pair whose second record names another property, with that property's type. Keep it as it is.

**How it happens.** Outlook 97 saves the pair. The first record has the property's internal name. The second is a copy with MatchIfMissing `0` ([FormParameter](Parameters/FormParameter.md#matchifmissing)). The copy's tag goes wrong in two cases.

**When a saved pair is opened.** The Document or Form Properties dialog keeps the first record of each pair and makes the copies again when the user clicks OK. Every version takes the copy's tag from the property's place in the dialog's list, and not from the property:

| Place in the dialog's list | The copy gets the tag of |
|---|---|
| First | Author |
| Second | ByteCount |
| Third | Category, and so on through the 26 internal names |
| 27th and later | The 26 display names, in the same order |

So a rule with one pair, Words, comes back with a copy that tests Author. The rule then also applies to a message that has an author and no word count. If the dialog isn't opened, Outlook 97 saves the pair with the tags that it had, and later versions with the tags of the records' names.

**When a property is picked, in Outlook 97.** Outlook 97 makes a pair for each property picked from the menu.

* The dialog keeps a list of 52 names, each with a type and the ID the store gave it. The list has the 26 internal names in the menu's order, then the 26 display names in the same order.
* For the copy, Outlook 97 starts at the internal name's place and moves on as many places as the property's place in the dialog's list, counting from 0. It uses the tag of the name it reaches.
* For example, a list of Bytes, Author, Words and Creation Time gave copies with the tags of ByteCount, ByteCount, the display name Bytes and HiddenCount.

Take a rule with Author "is (exactly)" Smith, then Words "is at least" 7. The copy of Words tests Author. These messages were tried:

* A message by Smith with no word count, and one by Smith with 7 words, matched the rule.
* A message with 7 words and no Author, and one by Smith with 3 words, didn't.

Outlook 2000 and later read the same pairs from a file and matched only the messages by Smith with 7 words or more. Outlook 98 matched none of them, because it looked for a property called Words ([FormParameter](Parameters/FormParameter.md#proptag)).

**By version.** In Outlook 98–2024 and Microsoft 365, a property the user picks is saved as one record with MatchIfMissing `0`, so it has no copy to go wrong.

**Checked.**

* **Picking a property** was seen in Outlook 97 on Windows Messaging's own MAPI, with Personal Folders' IDs, and on the CD's Exchange client, with mail delivered while Outlook ran. In Outlook 98, Bytes, Author, Words and Creation Time in one list each kept their own tag.
* **Opening a saved pair** was seen in every version. Outlook 97 and 98 were started, and opened imported rules with one pair and with 33. In the later versions, the dialog's own functions were called.
* **The messages that a pair matches** were tried in every version, with pairs from a file, with properties picked in the dialog, and in Outlook 2000 and later with a pair that was opened in the dialog ([Decompilation §22.76](Decompilation.md#2276-the-tags-of-a-saved-pair)).

On Exchange the named property IDs came from a server model that gives each name one ID, as MS-OXCPRPT 3.2.5.10 requires. The result doesn't depend on the IDs' values.

**Evidence.** [FormParameter](Parameters/FormParameter.md#in-the-rules-wizard), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§22.5](Decompilation.md#225-pairs-of-document-properties) (every version).

## 20. Outlook 97, 98 and 2000 save a number they refuse

**What goes wrong.** A number typed in the Document or Form Properties dialog of "with *selected properties* of documents or forms" (`0x00DF`) can be saved as another number, without a message. ".5" is saved as 0, which the dialog refuses when the user types it.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 refuse every number they would save as 0.

**What to do.** Accept a number criterion with the value `0`. Its value can differ from what was typed ([FormParameter](Parameters/FormParameter.md)).

**How it happens.** The check reads the box as a floating-point number, while the save reads only the whole number at its start.

| What is typed | The check | Saved as |
|---|---|---|
| 0, text that isn't a number, a number outside -2147483648 to 2147483647, "0e1", ".e", "1e400" or "1e-400" | Refuses it with "Invalid property value(s); numeric value out of range" | |
| "1.5", "1e3", "1e+3", "1e+x", "1e-0", "1.5e3" or "1e-320" | Passes | 1 |
| "07" | Passes | 7 |
| "0.99999999999999999999", ".5" or "0.05" | Passes | 0 |

As a floating-point number, ".5" and "0.05" aren't 0, "0.99999999999999999999" rounds to 1, "1e-320" is a tiny number that isn't 0, and "1e-400" is too small and becomes 0.

**By version.**

* **Outlook 98** does the same.
* **Outlook 2000.** As in Outlook 98, the check uses the number as it was typed, and the save uses its whole part, also after the message.
* **Outlook 2002–2024 and Microsoft 365.** The check and the save use the same whole number, taken from the start of the box.
  * A result of 0 is refused, in Outlook 2007 with "Invalid property value(s); numeric value out of range.", so "0.5" and "0.99999999999999999999" are refused, as "0" is.
  * "1.5" and "1e3" are saved as 1 without a message.
  * An empty box isn't checked. In Outlook 2010 it is saved as 0 after a field has been picked. After double-clicking a criterion in the list, it keeps that criterion's number.
  * In Outlook 2010, a number outside -2147483648 to 2147483647 is saved as the nearest of those two, without a message.

**Checked.**

* **Outlook 97** was run on Windows Messaging's own MAPI, with the Office field Pages, in the test cases `Property_Number_*`. `Property_Number_AlmostOne` saved NumberValue `0`.
* **Outlook 98** was run. In the box for Pages, "1.1" and "1e3" were saved as 1 and "0.99999999999999999999" as 0, without a message. "0" was refused with the message above.

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 21. Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish

**What goes wrong.** When the user closes the Document or Form Properties dialog with an unfinished criterion, Outlook offers to let them finish it. Yes empties the value box, and Add to List then saves the criterion with an empty value.

**Versions.** Outlook 97–2024 and Microsoft 365.

**What to do.** Accept a criterion with an empty value from any of these versions ([FormParameter](Parameters/FormParameter.md)).

**How it happens.** The criterion has been typed but not added to the list. Closing the dialog then asks "You have a partially-specified criterion which has not been added to the list. Would you like to finish specifying it now?".

Yes keeps the dialog open, but first sets its boxes up again for the field, as picking the field does. The condition goes back to the field's first, and what was typed is lost.

**By version.**

* **Outlook 98** does the same.
* **Outlook 2000–2024 and Microsoft 365** set the boxes up again too.
* **The question** in Outlook 2007 is "You have a partially-specified criterion that has not been added to the list. Would you like to finish specifying it now?", and Outlook 2010–2024 and Microsoft 365 ask the same.

**Checked.**

* **Outlook 97** was run on Windows Messaging's own MAPI, in the test cases `Property_NotAdded_Yes` and `Property_NotAdded_No`. The Yes case types its value again before Add to List.
* **Outlook 98** was run with "Author contains Kim". After Yes the value box was empty, and "Kim" had to be typed again. After No the dialog closed with only the criteria already in the list.

**Evidence.** [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97), [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 22. Outlook 97 to 2002 crash modifying a rule with no event

**What goes wrong.** Modify ends Outlook with an access violation on a rule that has no `0x0190` ("apply this rule *after the message arrives*") and no element with a parameter, such as "sent directly to me" and "delete it" alone.

**Versions.** Outlook 97–2002. Later versions open such a rule as usual, and Finish saves it.

**What to do.** Write `0x0190` in every rule. Outlook always does.

**How it happens.** Modify opens the wizard on a page chosen from the rule's elements. A rule with `0x0190` opens on the first page. A rule with no `0x0190` and no element with a parameter opens on the last page instead.

As the last page is set up, Outlook uses the wizard's own Finish button, which it adds to the window only after the first page is shown. So it reads through a null pointer. From Outlook 2003 on, Modify always opens the conditions page.

**Checked.** Every version was run on "sent directly to me" and "delete it" alone. Which page is shown first, and why the button isn't there, were read from the code of Outlook 97.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365). The runs are in [§22.51](Decompilation.md#2251-the-element-definitions).

## 23. Outlook 97 exports rules loaded at 970101 that a new profile refuses

**What goes wrong.** Outlook 97 can export rules with document properties in the layout of a build before Outlook 97, with nothing in the file to say so. A new profile then refuses the export, or Outlook ends as it reads it.

**Versions.** Outlook 97. Outlook 98 and later don't do this.

**What to do.** If an export with document properties doesn't read with MatchIfMissing, read it again without the field.

**How it happens.** A rules file stamped 970101, from a build before Outlook 97, has no MatchIfMissing in its document properties ([FormParameter](Parameters/FormParameter.md)). Outlook 97 keeps the version of the rules file it loaded until it saves the file outside the Rules Wizard window.

1. OK in the window saves the file at 970101 again.
2. Export Rules writes the document properties without the field, though an export has no version stamp.
3. In the same run, Import reads the export back the same way and adds its rules.
4. A new profile reads an export as 970102, with the field, and refuses the file: "The file you are trying to import has an improper format. No rules were added."
5. If the rule also names a form, Outlook 97 reads the start of the form's class as the number of forms. It ends with an access violation ([§59](#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later)).

**By version.**

* **Outlook 98 and 2000** load Outlook 97's own rules file at 970101, write the rules at 970812 with the field, and can read them back.
* **Outlook 2002–2024 and Microsoft 365** were given the same file as an import:

| Version | Loads the file | Its exports |
|---|---|---|
| Outlook 2002 | Yes | Don't have the field. No version can read those at 970812 and 980413 ([§42](#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them)). Outlook 2002 and later can read the one at 1000000, because each rule in it is stamped 970101 |
| Outlook 2003 | Yes | Have the field. Each version reads the formats that it knows |
| Outlook 2007–2016 | No: `0x800300FD`, or `0x8007000E` if the rule names a form | |
| Outlook 2019–2024 and Microsoft 365 | No: `0x800300FD`. Outlook ends if the rule names a form ([§59](#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later)) | |

This is what each version's Import Rules does with Outlook 97's export:

| Version | The rule names no form | The rule names a form |
|---|---|---|
| Outlook 97 | "The file you are trying to import has an improper format. No rules were added." | Outlook ends |
| Outlook 98–2016 | The same message | "Out of memory or system resources. Close some windows or programs and try again." |
| Outlook 2019–2024 and Microsoft 365 | The same message | Outlook ends |

**Checked.**

* **Outlook 97** was run with a rules file stamped 970101 holding a document properties condition. The export was imported in the same run and in a new profile.
* **Outlook 97's save outside the window** was run on its own with the same file. It wrote 970102, with the field.
* **Outlook 98** was started with Outlook 97's own rules file at 970101, which holds a document property with no MatchIfMissing. It loaded the rule, exported it at 970812, and imported that export with no message.
* **Outlook 2000.** Its own functions were run on such a file. They saved the rules at 970812 with the field, and read that file back. Export Rules itself wasn't run.
* **Outlook 2002–2024 and Microsoft 365.** Each version's own functions were run.
* **Every version** was given an export without the field in Import Rules, with a form and without one ([Decompilation §22.77](Decompilation.md#2277-a-file-stamped-970101)).

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 24. Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value

**What goes wrong.** A rule has one of the elements below without its value. Outlook ends with an access violation when it uploads the rule to the Exchange server.

Another program can write such a rule. Outlook can also make one itself, from a rule on the server that tests a sender or a recipient without naming the person.

**Versions.** Outlook 97–2024 and Microsoft 365. What the user does when it happens depends on the version:

| Version | When Outlook ends |
|---|---|
| Outlook 97 and 98 | At OK after a change. With a move or copy that has no folder, as the window opens |
| Outlook 2000 | At OK after a change, or at Update Now |
| Outlook 2002 | At OK after a change |
| Outlook 2003, 2013, 2016 and 2019 | It doesn't end in the window. OK turns the rule off, and the upload leaves out rules that are off |
| Outlook 2007 and 2010 | As the window opens, if they add their own "Clear categories on mail" rule, because they then upload the whole list. After that, OK turns the rule off |
| Outlook 2021, 2024 and Microsoft 365 | At OK after a change. OK turns the rule off, but the upload includes rules that are off |

**A rule that was just imported.** The table is for a rule that was already saved. OK doesn't ask about the missing value of a rule imported since the window opened. It leaves the rule on and uploads it, which ends Outlook 2002–2024 and Microsoft 365. Without an Exchange mailbox, OK saves the rule turned on, with no message. This was tried with a move that has no folder in every version from 2002, and with forward and from people in Outlook 2019 and later.

**What to do.**

* Write every element that has a parameter with its value ([Rules §5.3](Rules.md#53-element)).
* A server rule that tests `PR_SENDER_SEARCH_KEY` or `PR_SEARCH_KEY` needs the person's `RES_COMMENT` around the test, or the `RES_SUBRESTRICTION` on the recipients, as the Inbox Assistant's rules have.

**How it happens.** Outlook reads the value to make the element's server form ([Server rules §3](ServerRules.md#3-server-forms-of-elements)), and doesn't check that it is there.

**Elements that end Outlook,** with their exceptions:

| Element | Versions |
|---|---|
| `0x00CB`, `0x00CC` (people), `0x00CF` (words in the subject or body), `0x00D0` (flag), `0x00D2` (importance), `0x00D3` (sensitivity), `0x00E0` (size), `0x00E1` (dates) | Every version |
| `0x012C` (move), `0x0139` (copy), `0x012E` (forward) | Every version |
| `0x00CD`, `0x00CE` (words in the subject, or in the body), `0x00E4` (form) | Outlook 97 and 98 |
| `0x00E6` (words in the sender's address) | Outlook 97 to 2000 |
| `0x00E8` (words in the header) | Outlook 98 and 2000 |
| `0x0144` (redirect), `0x0146` (server reply), `0x0147` (forward as attachment) | Outlook 2000 and later |
| `0x00EF` (this computer) | Outlook 2002 and later |
| `0x0153` (retention policy) | Outlook 2010 and later |

**The other elements** don't end Outlook. Most are parts that only Outlook handles, and the rule is handed back to it as usual ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). The rest are uploaded like this:

| Element without its value | What Outlook uploads |
|---|---|
| Words (`0x00CD`, `0x00CE`, `0x00E6`, `0x00E8`) in Outlook 2003 and later | An empty `RES_COMMENT` |
| The same in Outlook 2002 | A restriction with the type `0xFFFFFFFF`, which MAPI doesn't define |
| The exceptions for words in Outlook 2002 and later | A test that no message meets, so the server never runs the rule |
| A form (`0x00E4`) in Outlook 2002 and later | An empty `RES_OR`, which no message meets. Its exception lets every message through |
| `0x00CD`, `0x00CE` or `0x00E4` in Outlook 2000 | Nothing. The upload stops with the error `0x80004005` |
| `0x00F3` (Alert E-mail) in Outlook 2003 and later | Nothing. The rule is left out without an error |
| `0x00F5` (RSS feeds) in Outlook 2007 and later | A test for an empty message class |

### Rules that Outlook makes itself

Outlook makes "from *people or public group*" (`0x00CB`) from a server rule's test of `PR_SENDER_SEARCH_KEY`, and "sent to *people or public group*" (`0x00CC`) from a test of `PR_SEARCH_KEY`. It takes the people from the person's `RES_COMMENT` around the test, or from the `RES_SUBRESTRICTION` on the recipients ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

A test with neither around it still gives the element, but with no people. The Inbox Assistant's own dialogs always put one of them there ([Exchange assistants §4](ExchangeAssistants.md#4-conditions)), so only another program's rules lead to this.

**Converting an Inbox Assistant rule.** What OK does then depends on the version:

| Version | OK | The Inbox Assistant's rule afterwards |
|---|---|---|
| Outlook 97 | Ends Outlook before anything is saved | Still on the server, turned off |
| Outlook 98, 2000 and 2002 | Ends Outlook before anything is saved | Lost. It is gone from the server, and Outlook hasn't saved its own copy |
| Outlook 2003 and 2007 | Asks about the missing value, and saves the rule turned off | Gone from the server |
| Outlook 2010–2024 and Microsoft 365 | Doesn't convert the rule | Still on the server, turned on |

**Reading back a rule of Outlook's own.** Every version makes these conditions when it reads back a rule whose provider starts with `RuleOrganizer`, whose provider data starts with `1` and whose test has no `RES_COMMENT` around it. Outlook always writes the comment, so another program has to have changed the rule. When the user keeps the server's rules:

| Version | As the window opens | OK |
|---|---|---|
| Outlook 97–2002 | Shows the rule, turned on | Ends Outlook |
| Outlook 2003, 2013, 2016 and 2019 | Says that rules contain errors | Asks, saves the rule turned off, and deletes it from the server |
| Outlook 2007 and 2010 | The same as Outlook 2003. If they add their "Clear categories on mail" rule, they upload every rule and end | The same as Outlook 2003 |
| Outlook 2021, 2024 and Microsoft 365 | Says that rules contain errors | Asks, and saves the rule turned off. The server's copy stays turned on, because Outlook sends only its place and the time |

**Choosing another folder.** From Outlook 2002 the window can show the rules of more than one folder ([Rules Wizard §3.7](RulesWizard.md#37-choosing-another-folder)). When the user chooses another one, Outlook asks "The changes for the current folder have not been saved. Would you like to save now?". Yes saves and uploads the rules without looking for missing values. In a mailbox that ends Outlook in every version that has the question, before anything is saved.

### What the window does with such a rule

| Version | When the window opens | OK |
|---|---|---|
| Outlook 97–2002 | Says nothing. The rule stays on | Saves and uploads the rule. If the user has edited a value in the window, it says "A value in the 'Rule description' box has not been set…" and saves nothing |
| Outlook 2003–2024 and Microsoft 365 | Says "One or more rules contain errors. Delete or modify these rules." | Asks "Some of your rules do not have all their options set. …". Yes saves the rule turned off, and No goes back to the window |

**Checked.**

* **Every element.** Each condition, exception and action with a parameter was uploaded without it, with each version's own functions.
* **The window.** It was opened in a mailbox in every version, with a rule that lacks its people, words, importance, folder or recipients. Then another rule was turned off, and OK clicked.
* **Outlook 97** was run on two Inbox Assistant rows put on the server by hand, which tested `PR_SENDER_SEARCH_KEY` and `PR_SEARCH_KEY` with `RELOP_EQ`. Each ended Outlook on its own. With both rules deleted in the window before OK, Outlook went on. Both rows were turned off either way.
* **Outlook 98** was run on the same two rows, each on its own. OK ended it as it uploaded the rule. With both rules deleted before OK, Outlook went on.
* **The two conditions in every version.** Each version's functions read back a row that tests one of the search keys. They made a rule that is on, with `0x00CB` or `0x00CC` and no people, and ended when they uploaded it. By then the old row was gone from the server.
* **The three ways in the window.** An Inbox Assistant rule was converted and saved, a changed rule of Outlook's own was kept with Server, and another folder was chosen, in the window of every version that can do it. The server's rows and the saved rules were read at the moment of the access violation.

**Samples.** Each file has one rule with one element that lacks its value, in version `0x140000`. Microsoft 365 imports all three:

* `Bugs/Bug_Outlook365_MoveWithoutFolder.rwz`: move (`0x012C`).
* `Bugs/Bug_Outlook365_ForwardWithoutPeople.rwz`: forward (`0x012E`).
* `Bugs/Bug_Outlook365_FromWithoutPeople.rwz`: from people (`0x00CB`).

In an Exchange mailbox, Outlook 2010 and later then crash at OK. Outlook 2002–2007 don't upload a rule from a newer version ([Rules §5.5](Rules.md#55-rules-from-newer-versions)), so they turn it off. With the rule's VersionStamp changed to 1000000, they crash too.

**Evidence.** [Decompilation §22.48](Decompilation.md#2248-uploading-a-rule-that-lacks-a-value) (every element), [§22.78](Decompilation.md#2278-a-server-rule-that-names-no-person) (the two conditions), [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) (the upload, in Outlook 2002–2024 and Microsoft 365), [§22.7](Decompilation.md#227-rules-with-a-missing-value) (the check and OK, in Outlook 2000–2024 and Microsoft 365).

## 25. Outlook 97 empties its rules file on a full disk

**What goes wrong.** When Outlook 97 saves its rules on a full disk, it can leave the rules file empty, with no message. The rules saved before are lost.

**Versions.** Outlook 97. Outlook 98 and 2000 also leave the file cut short or empty, but they say so. It can't happen in the same way in Outlook 2002–2024 and Microsoft 365, which keep their rules in the store.

**What to do.** A rules file of 0 bytes in the Windows directory can be what is left of Outlook 97's rules after a full disk. It holds no rules to recover. On Windows 95 the file can instead end after a multiple of 4096 bytes, part of the way through a rule. Readers SHOULD refuse it as a file that ends early.

**How it happens.** Outlook 97 saves its own copy of the rules by deleting the rules file, creating it again and writing the whole stream in one write, with no temporary file ([Storage §3](Storage.md#3-outlook-97s-rules-file)). It doesn't check whether the save worked.

* On a full disk, deleting the old file frees its space, so a save that needs no more disk clusters than the old file works.
* A save that needs more, such as the first save of a profile or a save after rules were added, creates the file and then can't write to it. The file is left with 0 bytes.
* At the next start, Outlook 97 reports the empty file as a stream that ends early and starts with no rules.

On Windows 95 a write to a full disk writes the part that fits and reports success, where Windows NT fails the whole write. So there a save that needs more clusters leaves the file cut short where the disk ran out, again with no message.

**By version.**

* **Outlook 98.** OK says "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." and leaves the window open.
  * Outlook 98 can't read the file it leaves ([Storage §4](Storage.md#4-outlook-98s-rules-file)). The rules are lost unless the user makes room and saves again while the window is open.
* **Outlook 2000** does the same, with the same message.
* **Outlook 2002–2007** read an older version's rules file only to take it over, when the store has no rules yet, or to import it.
  * When the file is empty, they start with none of its rules and show no message. The file isn't changed.
  * Outlook 2002 and 2003 read the file again at each load until the store has rules. Outlook 2007 saves a rule of its own, "Clear categories on mail (recommended)", in the same load, so it doesn't read the file again.
* **Outlook 2010–2024 and Microsoft 365** don't read an older version's rules file at all.

**Checked.** Outlook 97 was run with a disk that had no free space:

| Save | Windows NT | Windows 95 |
|---|---|---|
| The first save | A file of 0 bytes | A file of 0 bytes |
| From 164 to 166 bytes, in the same cluster | Worked | Not run |
| From 621 bytes to one more cluster | A file of 0 bytes | A save of 4506 bytes left its first 4096 bytes, which fill the cluster the deleted old file freed |

Started on the empty or cut file, Outlook 97 said "There was an error reading your rules:  An attempt was made to access  past its end." and went on with no rules. The next OK, with room on the disk, wrote a normal file. On Windows 95 it was 164 bytes.

The later versions were checked in these ways:

* **Outlook 98** was run. The file held the first 3,950 of 4,514 bytes.
* **Outlook 2000.** Its own save function was run. A save of the same size worked.

**Evidence.** [Decompilation §3.6.2](Decompilation.md#362-loading-and-saving-the-rules-file) (Outlook 97, "File errors"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 26. Outlook 97 to 2007 start with no rules when another program has their rules file open

**What goes wrong.** When another program has the rules file open as Outlook starts, Outlook can start with no rules and show no message. The rules in the file are then lost if the user saves rules after the other program has closed it.

**Versions.** Outlook 97–2007. Outlook 2002, 2003 and 2007 keep their rules in the store, so they are affected only while they take over an older version's file. It can't happen in Outlook 2010–2024 and Microsoft 365, which don't read an older version's file.

**What to do.** Don't keep Outlook's rules file open for writing, and don't lock part of it. The file itself is unchanged until the next save.

**How it happens.** Outlook 97 opens the file in a way that lets other programs only read it. So it can't open a file that another program has open for writing, even when that program lets others write it. A lock on part of the file stops the reading too. Outlook 97 then reads the rules from the profile instead, where it never writes them ([Storage §3](Storage.md#3-outlook-97s-rules-file)).

What follows depends on whether the rules were uploaded to an Exchange server:

* Without uploaded rules, the Rules Wizard window shows no rules. If the other program has closed the file by the time the user saves changed rules, the save replaces the file with only the rules made since.
* With uploaded rules, Outlook 97, 98 and 2000 ask about the conflict with the server's rules as the window opens ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)):
  * **Client** keeps no rules and takes Outlook's rules off the server, and the next save replaces the file.
  * **Server** brings back only the rules the server runs, without the rules for sent messages and with "delete it" changed to "move it to the Deleted Items folder".

While the other program still has the file open without letting others delete it, the save fails ([Storage §3](Storage.md#3-outlook-97s-rules-file)) and the file keeps its rules.

**By version.**

* **Outlook 98 and 2000** also have no rules and show no message when another program has the file open for writing, or doesn't share it. When the other program only reads the file and shares reading, the rules load.
  * When the other program has locked a part of the file, they take it for a damaged file ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)).
  * A new rule and OK replace the file once the other program has closed it, as in Outlook 97.
* **Outlook 2002, 2003 and 2007** read the older version's rules file when the store has no rules yet. None of them reported an error or showed a message, and the file was never changed.

This is what the last three did with an Outlook 98 file of two rules:

| The other program | Outlook 2002 and 2003 | Outlook 2007 |
|---|---|---|
| Has the file open for writing, or shares nothing, or has locked its first bytes | No rules, and nothing is saved | Only "Clear categories on mail (recommended)", which Outlook makes itself. It is saved in the store |
| Has locked part of the second rule | The first rule, and nothing is saved | The first rule, which is saved in the store |
| Has the file open for reading, and shares reading | Both rules | Both rules |

* **Outlook 2002 and 2003** read the file again the next time the rules load, and then took over both rules. They do this only until Outlook has saved any rules in the store.
* **Outlook 2007** saves as part of the same load, so it never reads the file again, and the rules missing from the store stay missing. Import Rules can still read them from the file.

With the `AcceptCategories` setting at `1`, Outlook 2007 doesn't make its own rule. It then saved nothing when it could read no rules, and took over both at the next load.

**Checked.** Outlook 97 was run with the rules file held by another program:

* One program had it open for reading and writing, shared both, and then closed it. Outlook 97 had no rules and showed no message.
  * The rules had been uploaded. After Client and Yes to "There are no rules in your current selection. Do you wish to proceed?", a new rule and OK wrote a file with only the new rule.
* Another held it in the same way and kept it open. Server brought back the two rules for received messages and not the one for sent messages. The window's save couldn't replace the file, which kept its three rules.
* A third had it open for reading, with its first 16 bytes locked. Outlook 97 had no rules and showed no message, and the window's save couldn't replace the file either.
* A read-only file loaded as usual.

The later versions were checked in these ways:

* **Outlook 98** was run with the file open for reading and writing in a program that shared both, and in one that shared nothing. The rules had been uploaded, so the window asked about the conflict.
  * After Client and a new rule, OK said "The operation failed. An object could not be found." because the other program still had the file, which kept its rules.
  * A read-only file loaded as usual.
* **Outlook 2000**'s Rules Wizard window was opened with the file held in each of these ways.
* **Outlook 2002, 2003 and 2007.** Their own functions that load a store's rules were run.

**Evidence.** [Decompilation §3.6.2](Decompilation.md#362-loading-and-saving-the-rules-file) (Outlook 97, "File errors"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§21.3](Decompilation.md#213-an-older-versions-rules) (Outlook 2002, 2003 and 2007), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 27. Export Rules and Import Rules misreport file errors

**What goes wrong.** Some of the Rules Wizard's messages about files name the wrong error, or name it badly:

* Export Rules on a full disk gives a message about something else, or a general one. Only Outlook 97 says that the disk is full, and it also says that the file couldn't be opened, when it was the write that failed.
* Export Rules to a file that another program has open leaves out the file's name in Outlook 98 and 2000. Outlook 2003 and 2007 show only the first letter of its path.
* Import Rules says that a file has an improper format when another program has only locked a part of it. Outlook 97 also says so when it runs out of memory.

**Versions.** Outlook 97–2024 and Microsoft 365, as in the table.

**What to do.** An export that ends part of the way through a rule can have been cut short by a full disk. Readers SHOULD refuse it as a file that ends early.

**By version.**

| Version | Export Rules on a full disk | Export Rules when the file can't be opened |
|---|---|---|
| Outlook 97 | "Export:file open failed due to: Disk full while accessing C:\OUT.RWZ." | "Unable to write to C:\OUT.RWZ; it is read-only or opened by someone else." |
| Outlook 98 and 2000 | "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." | "Unable to write to ; it is read-only or someone else has it open." |
| Outlook 2002 | "The operation failed." | "Unable to write to C:\OUT.RWZ; it is read-only or someone else has it open." |
| Outlook 2003 | "The operation failed." | "Unable to write to C; it is read-only or someone else has it open." |
| Outlook 2007 | "The operation failed." | "Cannot write to C; it is read-only or someone else has it open." |
| Outlook 2010–2016 | "The operation failed." | "Cannot write to C:\OUT.RWZ; it is read-only or someone else has it open." |
| Outlook 2019–2024 and Microsoft 365 | "An unexpected error has occurred." | The same as Outlook 2010 |

**Import Rules** says "The file you are trying to import has an improper format. No rules were added." for a file with a locked part in every version, as for a file that isn't a rules file.

**Import Rules, when memory runs out.** Outlook 97 gives the improper-format message here too, although nothing is wrong with the file. Outlook 98 and later say "Out of memory or system resources. Close some windows or programs and try again." No version adds a rule.

**What is left of the export.** Export Rules writes straight into the chosen file, which it has already emptied. An old file with that name is lost.

* Outlook 97 leaves the export's first blocks of 4,096 bytes, or none.
* Later versions leave as much as fits. With room for 4,096 bytes, Outlook 2010 left 3,774 and Outlook 2002 left 4,095.
* A longer export ends Outlook 97 ([§83](#83-outlook-97-ends-when-a-long-export-doesnt-fit-on-the-disk)).

**How it happens.** In Outlook 2003 and 2007, the message has a place for an ANSI string and gets the path in UTF-16. The second byte of the first letter is `0`, which ends the string.

**Checked.** Every version was run, with no space on the disk and with room for 4,096 bytes, with a file open in another program, and with a file of which another program had locked 16 bytes. The window stayed open each time, and the rules in it were unchanged.

**On Windows 95** a write to a full disk reports success and gives a shorter count. All three versions that run there notice it. Outlook 97 shows the message in the table, and Outlook 98 and 2000 show "The operation failed." Outlook 97 was run on Windows 95. For Outlook 98 and 2000, only the write behaved as it does there.

**Evidence.** [Decompilation §22.49](Decompilation.md#2249-exports-update-now-and-the-computers-id) (every version), [§3.6.4](Decompilation.md#364-the-rules-wizard-window-import-rules-and-export-rules) (Outlook 97, "The Rules Wizard dialog, Import Rules and Export Rules"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 28. Outlook 97 to 2016 turn rules off when the server goes down during an upload

**What goes wrong.** When the Exchange server can't be reached while OK uploads the rules, Outlook turns off the rules it couldn't upload, as if the server had refused them for lack of space. In most cases they stay off when the server is back, and nothing uploads them again.

**Versions.** Outlook 97–2016. Outlook 2019–2024 and Microsoft 365 do it only when they can read the server's rules after the write has failed.

**What to do.**

* A rules file with ServerRulesOutOfDate `0` and rules turned off with ServerRule `0` can mean that the server has none of the rules.
* ServerRule `1` in a file from Outlook 2019 or later doesn't show that the server has the rule.

**How it happens.** Every rule's write fails, and Outlook 97 treats this as the server refusing the rules for lack of space ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)):

* It shows "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated.", although the problem was the network.
* Each rule that the server would have run is saved turned off, with ServerRule `0`.
* It saves ServerRulesOutOfDate as `0`, although the upload had already taken Outlook's old rules off the server and none were added.

When the server is back, nothing uploads the rules again, because ServerRulesOutOfDate says the server is up to date. The server has none of the rules until the user turns them on again and clicks OK.

**When the rules had been uploaded before**, the server still has its old ones after the failed upload. Outlook 97, 98 and 2000 turn off the rule that the server can run, and ask which rules to keep the next time the window opens:

* After **Client**, the server's old rules are removed, and only the rules that are still on are uploaded. Outlook 97 and 98 first say "There are no rules in your current selection. Do you wish to proceed?", although there are.
* After **Server**, the window has the server's rules and Outlook's own, so each rule is there twice.

**By version.** Outlook 98 does the same, with the same message. The later versions differ in what they turn off.

**Outlook 2000.** What is turned off depends on what failed:

* When each write fails, the rule the server can run is turned off and the client-only rule stays on, as in Outlook 98. This was the same for a network error and for a refusal, and the upload returned the error.
* When the server's rules can't be read at all, no rule is turned off.

The message is Outlook 97's. OK clears ServerRulesOutOfDate whether or not rules failed, so nothing uploads them again. When the server's rules can't be opened at all, OK sets it, and the next opening of the window uploads the rules without asking. Outlook 97 and 98 do that too.

**Outlook 2002–2016.** Outlook turns a rule off after any error while uploading it, without telling a lost connection from a refusal.

* When each write fails, client-only rules are turned off too, with ServerRule `0`. The upload itself reports success. The same happened with `MAPI_E_NETWORK_ERROR` (`0x80040115`) and with a refusal.
* When the server's rules can't be read at all, the upload ends before that and no rule is turned off.
* When the server fails during a second upload, both rules are turned off, although the server still has both rows.

The user sees one of these messages:

* **Outlook 2002 and 2003:** "One or more rules could not be uploaded to Exchange server and have been deactivated. This could be because some of the parameters are not supported or there is insufficient space to store all of your rules."
* **Outlook 2007–2016:** "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. This could be because some of the parameters are not supported, or there is insufficient space to store all of your rules."

These versions keep their rules in a message in the same mailbox, so saving the rules can fail as well. A second message then says that the server can't be reached. The window stays open, and the stored rules are as they were before.

* **Outlook 2003–2016** show every rule turned off in the window. If the server is back, the next OK saves them like that.
* **Outlook 2002** has said that the rules were deactivated, but shows them turned on. The next OK saves them turned on.

When Outlook next loads the rules, it compares the date it stored with the date in the server's rows. If they differ, it asks which rules to keep. Client uploads only the rules that are on. Server replaces the rules on the computer with those the server still has.

This is what each version does once the server is back:

| Before the failed upload | When the rules are next loaded | At the next save |
|---|---|---|
| The rules had never been uploaded | Outlook asks nothing and uploads nothing | Nothing is uploaded. The rules stay off |
| The rules had been uploaded before | Outlook asks which rules to keep | After Client, the server's old rules are removed and none are added. After Server, the rules come back on. In Outlook 2002, the two that were turned off stay in the list as well |

**Outlook 2019–2024 and Microsoft 365.** Outlook writes all the rules in one call, doesn't look at its result, and reads the server's rules back after it. A rule that has a ServerRuleId and isn't on the server is turned off.

* When only the write fails, both rules are turned off.
* When the server's rules can't be read after the write either, both rules stay on, with ServerRule `1`, although the server has neither. OK shows no message. The next time the window opens, Outlook asks which rules to keep, and Client uploads them.
* When the rules had been uploaded before and the second write fails, both rules stay on, because the server still has the earlier rows. Once the server is back, Outlook asks nothing, and the next save writes the rules again.

**The named property of a flag.** The upload of a "flagged for *action*" rule asks the server for the number of the property that holds the flag's text ([`0x00D0`](Elements/0x00D0.md)).

* When the server goes down at that moment, this rule and those after it can't be written. They are turned off as above. From Outlook 2002 the rules before it are turned off too.
* When only that question fails and the server then takes the rules, most versions upload a rule that never matches, and say nothing:

| Version | What it does with the "flagged for *action*" rule |
|---|---|
| Outlook 97 | Uploads it with a number from memory in place of the property's |
| Outlook 98 and 2000 | Upload it with a test of property `0` |
| Outlook 2002 | Uploads it with a test of property `0`. It turns off the first of the rules, for which it looks up other properties, and shows its message |
| Outlook 2003 | Turns every rule off, because it looks up other properties for each of them, and shows its message |
| Outlook 2007–2024 and Microsoft 365 | Upload it with a test of property `0` |

**The older way of uploading.** Outlook 2019 and 2021 also keep the older way of writing the rules, which does as Outlook 2016 does. Outlook 2024 and Microsoft 365 never use it (read from the code).

**Checked.** In each version the upload was of one rule the server could run and one client-only rule, both on.

* **Outlook 97** was run with the CD's Exchange client, with the server stopped during the upload. The first rule was saved turned off and the second stayed on, both with ServerRule `0`, and the server had no `RuleOrganizer` rules. After the server came back, opening the window uploaded nothing.
* **The named property.** With the server stopped at the lookup, Outlook 97 saved the "flagged for Follow up" rule turned off, after the same message. Every version's own functions were also run with only the lookup failing, and with the server failing from the lookup on.
* **A second upload.** In every version's window, two uploaded rules changed places, and the upload failed. The window was opened again with the server back, and closed with OK after Client and after Server.
* **Outlook 98** was run in the same way as Outlook 97, with the same results. ServerRulesOutOfDate was `0`.
* **Outlook 2000.** Its upload was run by itself. It was also started, and the server was stopped before OK and as the first rule was written.
* **Outlook 2002–2024 and Microsoft 365.** Each version's own functions were run, for the upload and for what happens once the server is back. The rules window was opened, and the server failed before OK, as the first rule was written, and as the rules were saved ([Decompilation §22.73](Decompilation.md#2273-the-server-goes-down-at-ok)).

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) and [§22.8](Decompilation.md#228-after-a-failed-upload) (Outlook 2002–2024 and Microsoft 365).

## 29. Outlook 97 deletes a deferred action message after a server outage without running it

**What goes wrong.** When the Exchange server goes down after mail is delivered and before Outlook 97 is told of it, the client-only rules that matched the mail never run. Outlook 97 shows nothing.

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't do this.

**What to do.** Nothing in the rules file causes this.

**How it happens.** While Outlook 97 runs, it runs its rules on new mail when it is told of the mail. It deletes the server's deferred action message for that mail without running anything ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

1. The server goes down, and Outlook 97 is never told of the mail. It never runs its rules on it.
2. When the server comes back, the Exchange client connects again and Outlook reads the Deferred Action Folder again.
3. It deletes the deferred action message without running any rules, as it does for a message whose mail it has already handled.

**By version.** Outlook 98 runs the rules when the server is back.

Outlook 2000–2024 and Microsoft 365 run the rules, or from Outlook 2002 the message's own rule, before they delete the deferred action message. They do so when they read the folder again after an outage too.

**When something fails.** Outlook 97 and 98 run their rules for the deferred action messages that wait on the server as they start. This is what each version does with such a message when a step fails:

| What fails | Outlook 97–2003 | Outlook 2007–2024 and Microsoft 365 |
|---|---|---|
| Reading the deferred action message or its list of actions | They delete the message | They keep it when the connection was lost (errors `0x80040115`, `0x80040125` and `0x80040126`), and delete it after any other error |
| Opening the mail that it refers to | They delete the message | They keep it, whatever the error is, and also when the mail has been deleted |
| Reading or saving the mail while the rule runs | They delete the message | They delete the message |

* No version shows a message in any of these cases.
* In Cached Exchange Mode, Outlook 2003 asks the server for a mail that isn't on the computer. It keeps the deferred action message when the server has the mail.
* When the server is down, deleting the message fails too. Outlook then finds the message again later and runs the rule again.

**Checked.**

* **Outlook 97** was run with the CD's Exchange client and an uploaded client-only rule that shows the New Item Alert window. Mail that matched it was delivered, the server was stopped before Outlook was told of the mail, and the server was started again.
  * The deferred action message was deleted, the mail stayed in the Inbox, and the window was never shown.
* **Outlook 98** was run in the same way, with an uploaded client-only rule that assigns a category. No message was shown. When the server was back, the mail got its category.
* **When something fails.** Outlook 97 and 98 were started with a deferred action message waiting on the server, and each of the steps in the table was made to fail. For Outlook 2000–2024 and Microsoft 365, each version's own function for one deferred action message was run in the same way.

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 30. Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy

**What goes wrong.** Outlook stops reading the server's rules at one that it can't copy, and shows no message. That rule and every rule after it are left out.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 don't stop at a condition or action they can't convert.

**What to do.** A program that writes server rules for Outlook 97, 98 or 2000 to read SHOULD avoid the forms below. A `RES_OR` with no restrictions can be left out, and a `RES_COMMENT` can hold the restriction it describes.

**How it happens.** Outlook 97 reads a server rule's condition and actions by copying them. It can't copy these restrictions and actions, which MS-OXCDATA and MS-OXORULE allow ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)):

* an empty `RES_OR` or `RES_AND`;
* a `RES_COMMENT` with no restriction or with no properties;
* a value of one of these types: `0x0000`, `0x0008`, `0x0009`, `0x000D`, `0x0012`, `PtypServerId` (`0x00FB`), `0x00FD` and `0x00FE`;
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` or `OP_COPY` with an empty FolderEID;
* an action of type `0`, or no actions at all.

A rule with no `PR_RULE_PROVIDER_DATA` also stops the reading. The CD's Exchange client also can't read a rule with a `RES_COUNT`. What is lost depends on what Outlook was doing:

* **Converting Inbox Assistant rules.** The rules before it are converted and turned off on the server. That rule and every rule after it are left on the server, turned on and not converted.
* **Reading the server's rules back after Server in the conflict dialog.** The rules before it are kept and the rest are dropped ([Server rules §5](ServerRules.md#5-reading-server-rules-back)).

After a read-back, the next upload removes Outlook's old rules by their position in the table ([Server rules §2](ServerRules.md#2-uploading-rules)). So the server can lose rules that weren't read back. With rules A, B and C on the server and a B that stops the reading, this is left after OK:

| Version | If the table closes up after each removed row | If the rows keep their places |
|---|---|---|
| Outlook 97 | B and A. C is lost | A. B and C are lost |
| Outlook 98 and 2000 | A, C, and A again. B is lost | A. B and C are lost |

Which of the two a real Exchange server does isn't known.

**By version.**

* **Outlook 98, converting.** It stops in the same way, and deletes the rules it converted from the server. OK then turns off the rule that stopped the conversion and the one after it, except for the `RES_COUNT` and the `OP_MOVE`, where both stayed on.
* **Outlook 98, reading back.** It keeps the rules before the one that stopped it.
* **Outlook 2000** stops in the same way in both.
* **Outlook 2000, at OK.** When at least one rule was converted, OK deletes every rule of the Inbox Assistant from the server. The ones it didn't convert are lost.
* **Outlook 2002–2024 and Microsoft 365** go on with the other rules ([Server rules §5](ServerRules.md#5-reading-server-rules-back)).
* **Outlook 2002–2007, converting,** end with an access violation at two of these forms, a `RES_COMMENT` with no restriction and an `OP_DEFER_ACTION` with no data. They convert a rule with any of the others ([Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007)).
* **Outlook 2002–2024 and Microsoft 365, reading back,** end with an access violation at the same two forms. The other forms are in [Server rules §5.5](ServerRules.md#55-the-same-rules-in-each-version).

In Outlook 2002 to 2007, a rule with a condition or action that can't be converted is turned off. A converted Inbox Assistant rule also gets a mark in its name.

One thing still ends the reading in Outlook 2002 and later. After a rule of Outlook's own whose embedded copy can't be read, the other rules aren't read ([§72](#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules)).

**When memory runs out at one rule:**

* **Outlook 97, 98 and 2000** stop reading there with no message, as at a rule they can't copy.
* **Outlook 2002–2024 and Microsoft 365, reading back,** go on with the rules after it. The rule itself is turned off and loses its condition, and Outlook says that some rules couldn't be retrieved intact.
* **Outlook 2002–2007, converting,** go on in the same way, with "(failed): " before the rule's name and no message.

Outlook can also end with an access violation, depending on what the memory was for. With large blocks of memory, this was seen in Outlook 2002, 2007, 2024 and Microsoft 365.

**Checked.** Outlook 97 was run with the CD's Exchange client, on three rules written by another client. The second rule had each of these in turn:

* an empty `RES_OR` alone, inside a `RES_AND`, inside a `RES_OR` and inside a `RES_NOT`;
* a `RES_COMMENT` with no restriction;
* a `RES_COUNT`;
* a `RES_PROPERTY` and a `RES_CONTENT` on `PidTagSentMailSvrEid` (`0x674000FB`);
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` and an `OP_COPY` with an empty FolderEID;
* an empty `RES_AND`, and an empty `RES_OR` and `RES_AND` in a `RES_SUBRESTRICTION`.

Each time the first rule was converted and turned off, and the second and third stayed on.

In the read-back run, the server had Outlook's rule "Bob Jones", then "Empty or" with an empty `RES_OR`, then "Beta", the last two written by another client under `RuleOrganizer`. Server kept "Bob Jones", and OK's upload left the server with "Empty or" and "Bob Jones". "Beta" was gone from both the server and the client.

The later versions were tried with these:

* **Outlook 98, converting:** each of the forms tried in Outlook 97, and a `RES_COMMENT` with no properties.
* **Outlook 98, reading back:** an empty `RES_OR`, an empty `RES_AND`, an empty `RES_OR` inside a `RES_AND`, and a `RES_COUNT`.
* **Outlook 2000, both:** an empty `RES_OR`, an empty `RES_AND`, an empty `RES_OR` inside a `RES_AND`, a `RES_COMMENT` with no restriction, an `OP_DEFER_ACTION` with no data, and an `OP_MOVE` with an empty FolderEID.

* **Outlook 2000, converting:** also a `RES_COMMENT` with no properties, a `RES_COUNT`, an `OP_COPY` with an empty FolderEID, and a rule with no actions or an action of type `0`.
* **Outlook 2002, 2003 and 2007, converting:** all the forms tried in Outlook 2000.

In Outlook 2000 the conversion and the read-back were run by themselves on three rules, and kept only the first. The reading didn't change the server's rules. The function that OK calls to delete the converted rules was run too, and it deleted every rule of the Inbox Assistant.

**Evidence.** [Decompilation §3.6.13](Decompilation.md#3613-converting-the-inbox-assistants-rules) ("Server rules Outlook 97 can't copy") and [§16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) and [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) (converting, Outlook 2000 to 2007), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 31. The Exchange assistants write an unset reply template GUID

**What goes wrong.** The assistants' "Reply with" rules name their reply template with a GUID that was never set. It doesn't match the template's own.

**Versions.** Outlook 97, 98 and 2000 leave 16 bytes that were in memory. Outlook 2002 and later write zeros, which don't match the template either.

**What to do.** A reader SHOULD NOT expect an assistant's reply GUID to match its template. **[Inferred]** A server that finds the template by the GUID, as MS-OXORULE describes, doesn't find it for these rules.

**How it happens.** A "Reply with" rule's `OP_REPLY` names its template by its folder and message, and has a 16-byte ReplyTemplateGUID. MS-OXORULE 2.2.5.1.2.2 says it equals the template's `PR_REPLY_TEMPLATE_ID` (`0x65C20102`).

The assistants write whatever 16 bytes were in memory when the rule was made ([Exchange assistants §6](ExchangeAssistants.md#reply-templates)). Opening the rule again and clicking OK writes the same bytes again, in every version from Outlook 97 to Microsoft 365. The AutoReply rule's `OP_OOF_REPLY` had a GUID of all zeros in every run.

**Checked.** A "Reply with" rule was made in every version. In Outlook 98, an Inbox Assistant rule had `BC 71 05 20 00 00 00 00 70 08 05 00 20 76 05 20`. The other two assistants' rules had zeros, and so did a rule from a moderated folder with Custom Response. In Outlook 2000 the GUIDs held pieces of text, such as "lder" and "ccept". Outlook 97 was run with the CD's Exchange client:

* For an Inbox Assistant rule, and for a rule from the Folder Assistant's moderated folder with Custom Response ([Exchange assistants §1](ExchangeAssistants.md#moderated-folders)), the GUID was all zeros.
* The Out of Office Assistant was run twice, once to make a rule and once to open it again. Both times the server held `00 00 00 00 00 00 00 00 20 15 07 6C 00 00 00 00`.

The value `0x6C071520` in that GUID is an address in the Exchange client's address book provider, which is loaded in Outlook's memory.

**Evidence.** [Decompilation §16.9](Decompilation.md#169-the-assistants-windows-in-outlook-97) and [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 32. Outlook 97 to Microsoft 365 lose a category when a message can't be saved

**What goes wrong.** A rule's changes to a message, such as a category, are saved once, when the run ends. When that save fails, Outlook ignores it. The change is lost, Outlook shows nothing, and the rule stays on.

**Versions.** Outlook 97–2024 and Microsoft 365. When the whole Exchange server goes down, only Outlook 97 loses the change for good.

**What to do.** Nothing. The rules file is unchanged.

**How it happens.** Outlook collects the changes that the actions make, such as "assign it to the *category* category" ([`0x0133`](Elements/0x0133.md#running)), and writes them at the end of the run ([Running §2](Running.md#2-processing-the-rules)). The save can fail because the server can't be reached (`0x80040115`) or refuses it. No row is added to Rules in Error.

**When something else has changed the message** in the meantime, the save fails with `0x80040109`:

| Version | What Outlook does |
|---|---|
| Outlook 97, 98 and 2000 | Tries once. The change is lost |
| Outlook 2002–2024 and Microsoft 365 | Saves again, and the change is kept. When the second save fails too, it is lost |

**When the server goes down during the run,** the message is in the mailbox, and the server has left a deferred action message for the rule:

* **Outlook 97** loses the change. When the server is back, it deletes the deferred action message without running the rule ([§29](#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)).
* **Outlook 98 and later** delete the deferred action message after the run, and that fails too while the server is down. Outlook finds it again later and runs the rule again, so the change is made in the end. No message is shown.
* **Outlook 2010 with Cached Exchange Mode** saves the message in the copy on the computer (read from the code). What that save returns when the server can't be reached wasn't settled, in Outlook 2007 or 2010.

**A move whose original can't be removed.** When the store refuses to move a message, Outlook copies it to the folder and then deletes the original. If that fails too, the message is in both folders:

| Version | What Outlook shows | Whether the rule stays on |
|---|---|---|
| Outlook 97 and 98 | Nothing | Yes |
| Outlook 2000 | "Cannot remove messages from the folder." in Rules in Error | No |
| Outlook 2002–Microsoft 365 | "Cannot remove messages from the folder." in Rules in Error, for each message | Yes |

* When the store answers that it did only a part of the work (`MAPI_W_PARTIAL_COMPLETION`, `0x00040680`), Outlook 2003 and later show nothing. Outlook 2000 and 2002 show the same as for an error.

**Checked.** Outlook 97 was run with the CD's Exchange client:

* With "sent to Bob Jones, assign it to Business", the server was stopped as Outlook read the message's recipients. The rule still matched, and the save at the end of the run failed.
* With "with Budget in the subject, assign it to Business", the server was stopped at the save itself.
* In both runs the mail had no category and Outlook showed nothing. With the server up, the first rule gave the mail the Business category.

The later versions were checked in these ways:

* **Outlook 98** was run with "with Budget in the subject, assign it to the Business category". The server was stopped as Outlook 98 started on the rule's actions.
* **Outlook 2000.** With the save failing in a run of its functions, none of them showed a message. A started Outlook 2000 showed none either when the server went down at the save.
* **Every version's own functions** were run on a message in Personal Folders whose save was made to fail with `0x80040115`, `0x80070005` and `0x80040109`.
* **The move** was run in Outlook 97 to 2007 on two messages in a row. The store's functions that move and delete messages were made to fail.

**Evidence.** [Decompilation §3.6.15](Decompilation.md#3615-when-the-server-cant-be-reached) (Outlook 97, "When the server can't be reached" and "A category lost"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2024 and Microsoft 365).

## 33. Outlook 97 crashes choosing document properties in a profile with no default store

**What goes wrong.** In a profile with no default store, Outlook 97 ends with an access violation when the user opens the dialog of "with *selected properties* of documents or forms" ([`0x00DF`](Elements/0x00DF.md)).

**Versions.** Outlook 97. Outlook 98–2024 and Microsoft 365 don't crash.

**What to do.** Nothing in the rules file causes this.

**How it happens.** The dialog opens the profile's default store. Without one, the open fails with `MAPI_E_INVALID_ENTRYID` (`0x80040107`), and Outlook 97 uses the store it didn't get. The dialog of "uses the *form name* form" ([`0x00E4`](Elements/0x00E4.md)) doesn't open the default store and works.

**By version.** What clicking the condition's underlined value does:

| Version | No default store when Outlook starts | The only store is removed while Outlook runs |
|---|---|---|
| Outlook 97 | Outlook ends | Outlook ends |
| Outlook 98–2000 | "The operation failed.", and the wizard stays open | "The operation failed.", and the wizard stays open |
| Outlook 2002–2007 | The dialog isn't shown, and there is no message | The dialog opens, because Outlook still has the store |
| Outlook 2010–Microsoft 365 | The dialog isn't shown, and there is no message | The dialog isn't shown, and there is no message |

**Checked.** Every version was run with both profiles, and a form could be chosen for `0x00E4` in the first one. Outlook 2002 and later keep the rules in the default store, so their rules window can't be used without one. For the first profile, the dialog was opened there without the window.

**Evidence.** [Decompilation §22.63](Decompilation.md#2263-profiles-with-no-default-store) (every version), [§3.6.17](Decompilation.md#3617-profiles) (Outlook 97, "Profiles"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 34. Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section

**What goes wrong.** When the user can't write the registry key where Outlook keeps its settings for the profile, OK in the Rules Wizard doesn't save the rules file and shows no message. The rules made or changed in the window are lost on the client.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2024 and Microsoft 365 keep their rules in the store, and save them without opening the profile section.

**What to do.** Nothing in the rules file shows it. While the section can't be written, the rules file stays unchanged. If the section becomes writable while Outlook is open, close the window with Cancel and start Outlook again before changing rules. OK would save only the rules in the window, and the rules in the file would be lost.

**How it happens.** Outlook 97 keeps the profile's GUID and other settings in a profile section of its own ([Storage §3](Storage.md#3-outlook-97s-rules-file)). MAPI opens a profile section with full access, so when the user can't write that section's registry key, Outlook 97 can't open it at all.

* **As the window opens**, it can't tell that this profile wrote the server's rules. So it asks about the conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)) every time, even when the rules are the same.
* **Client** says "There are no rules in your current selection. Do you wish to proceed?", and the window starts with no rules. The rules in the rules file aren't shown. Outlook 2000 doesn't ask this.
* **OK** opens the section before it writes the rules file. When that fails, it doesn't write the file. With Server, OK still uploads the rules to the server.
* **OK once the section can be written again**, in the same session, writes the file. The window still has only the rules made in it since Outlook started, so the older rules in the file are replaced.

**By version.**

* **Outlook 98 and 2000** don't write the file either, and don't report it.
* **Outlook 2002–2024 and Microsoft 365** don't open the profile section to save the rules.
* **Outlook 2002, 2003 and 2007** open it for writing to take over an older version's rules file. With a read-only section the old rules aren't taken over, and no message is shown.
  * Outlook 2002 and 2003 try again each time they load the rules, and take the rules over once the section can be written.
  * Outlook 2007 saves a rule of its own, "Clear categories on mail (recommended)", in the same load. So it doesn't try again, and the old rules stay in the file. Import Rules can still read them.

**Checked.**

* **Outlook 97** was run with the CD's Exchange client, with the Rules Wizard's profile section key (`f86ed2903a4a11cfb57e524153480001`) made read-only for the user. Every open of the section failed with `MAPI_E_NO_ACCESS` (`0x80070005`). After OK, the rules file was byte for byte the file that was there before.
* **The profile's own key.** With that one read-only, Outlook 97, 98 and 2000 didn't start. Each showed "An unexpected error has occurred." and then "Unable to open the Outlook window. You don't have appropriate permission to perform this operation." The rules file was unchanged.
* **Outlook 98** was run with the same section read-only. The window asked about the conflict. After Client or Server, a new rule and OK, the rules file was as it was before.
* **Outlook 2000** was run in the same way as Outlook 98, with the same result. When its own save function was called with the section writable again, it wrote the file.
* **Outlook 97, 98 and 2000, with the section writable again.** A rule was turned off in the window, and OK was clicked. The file then had only the rule that had been made in the window.
* **Outlook 2002–2024 and Microsoft 365.** Rules and Alerts was opened with the section read-only, a rule was turned off, and OK was clicked. The rules were saved, and Outlook never asked the registry for the section after the change.
* **Outlook 2002, 2003 and 2007** were also run with an older version's rules file, with the section read-only and then writable.

**Evidence.** [Decompilation §3.6.17](Decompilation.md#3617-profiles) (Outlook 97, "A read-only profile"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§22.85](Decompilation.md#2285-a-profile-that-cant-be-written) (every version).

## 35. Outlook 97 and 98 can split a double-byte character in their rules file's name

**What goes wrong.** On a double-byte code page such as 932 (Japanese), Outlook can replace the second byte of a character with a space when it names its rules file after the profile. The byte before it then doesn't make a character.

**Versions.** Outlook 97, and Outlook 98 when the user's language isn't Japanese, Korean or Chinese. Outlook 2000 doesn't do this. Outlook 2002–2024 and Microsoft 365 keep their rules in the store, so it can't happen in the same way.

**What to do.** On a double-byte code page, the name of Outlook 97's rules file can differ from the profile's name in more characters than [Storage §3](Storage.md#3-outlook-97s-rules-file) lists.

**How it happens.** Outlook 97 replaces the characters of the profile's name that a file name can't hold ([Storage §3](Storage.md#3-outlook-97s-rules-file)). It means to keep each lead byte with its trail byte. A trail byte can have the value of a character a file name can't hold, such as `|` (`0x7C`).

Outlook 97's test of whether a byte is a lead byte looks at the low byte of the string's address in memory instead of the character. So whether a trail byte is kept or replaced depends on where the name is in memory, not on the name.

**By version.**

* **Outlook 97** names the file in the same way whatever the user's language.
* **Outlook 98.** The test reads the character, but Outlook uses it only when the user's language is Japanese, Korean or Chinese, and doesn't look at the code page.
* **Outlook 2000** uses the test when either the user's language or the ANSI code page is Japanese, Korean or Chinese. So on such a code page it keeps both bytes of the character.
* **Outlook 2002, 2003 and 2007** make the name only to find an older version's rules file, and keep both bytes. A file whose name Outlook 97 or 98 split isn't found, so its rules aren't taken over, and no message is shown.

**Checked.** Outlook 97 and 98 were run on Japanese Windows NT 4.0 (code page 932), with the profile 漾烟 (`E0 40 E0 7C`).

* **English Outlook 97** created the rules file `C:\WINDOWS\` followed by `E0 40 E0 20` and `.RWZ`. The trail byte `7C` of 烟 was replaced with a space. The rules in the file were written correctly.
* **Outlook 98, with US English as the user's language,** had the rules file `E0 40 E0 20` and `.RWZ` in the application data folder.
* **Outlook 98, with Japanese as the user's language,** named the file 漾烟`.RWZ`, with both bytes kept.
* **Outlook 2000.** Its own save function was run with English and Japanese as the user's language, on code pages 932 and 1252. On 932 it kept both bytes with either language.
* **Outlook 2002, 2003 and 2007.** Their own load functions were run on code page 932. They took over the rules in 漾烟`.RWZ`, and none from the split name.
* **Korean and Chinese.** Outlook 98 and 2000 were also run with Korean, and with the Chinese of Taiwan and of China, as the user's language. Each counted as Japanese does.

**Evidence.** [Decompilation §3.6.18](Decompilation.md#3618-code-page-932-and-windows-95) (Outlook 97, "Code page 932"), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 36. Outlook 98's client-only warning has mismatched quotes

**What goes wrong.** Outlook 98's warning about a client-only rule opens the rule's name with a double quote and closes it with a single one: `This rule, "<name>,' is a client-only rule, and will process only when Outlook is running.`

**Versions.** Outlook 98. Outlook 97's warning has matching double quotes ([Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97)). In Outlook 2000–2024 and Microsoft 365 the warning doesn't name the rule, so it has no quotes ([Rules Wizard §13.2](RulesWizard.md#132-questions-and-warnings)).

**What to do.** Nothing. The warning isn't stored in the rules file.

**How it happens.** The Rules Wizard shows the warning when the user finishes a client-only rule. `OUTLLIB.DLL` holds the text with these mismatched quotes.

**Checked.** This was seen by running Outlook 98, for every rule that got the warning ([Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule)).

**Evidence.** [Decompilation §4.5](Decompilation.md#45-checked-by-running-it) (Outlook 98), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 37. A custom action that raises an exception ends Outlook 97 to 2010

**What goes wrong.** When the DLL of a custom action raises a C++ exception, Outlook ends. The mail the rule was running on stays where it was.

**Versions.** Outlook 97–2010. It can't happen in Outlook 2013–2024 and Microsoft 365, which don't run a custom action.

**What to do.** Nothing in the rules file shows it. The rule is stored as any custom action is, and the failure comes only when the rule runs on a message.

**How it happens.** Outlook runs "perform *a custom action*" ([`0x013F`](Elements/0x013F.md)) by calling the custom action's DLL, and doesn't catch an exception that comes out of it.

Microsoft's Exchange 5.5 sample AdContac ("Add Sender to Contacts") shows this. It makes a contact through Outlook's object model and then moves it to the folder picked. With the default Contacts folder picked:

1. The contact is already there, so Move fails with "Can't move the items." (`DISP_E_EXCEPTION`).
2. The sample's MFC wrapper throws `COleDispatchException`, which nothing catches.

**By version.** How Outlook ends depends on the version:

* **Outlook 97 and 2000** end with the C++ run-time's "Runtime Error! … abnormal program termination" and exit code 3. In Outlook 97 the error's source is "OutlLib.dll".
* **Outlook 98** ends in one of two ways, depending on the process's top-level exception filter. The error's source is "Microsoft Outlook".
  * While the filter the sample's C run-time sets as it loads is in place, Outlook 98 ends as Outlook 97 does.
  * Once Office's `MSO97.DLL` has replaced that filter and then removed its own, Windows shows its application error box and Outlook ends with exit code `0xE06D7363`, the code of a Visual C++ exception.
* **Outlook 2002 and 2003.** Nothing catches the exception for mail that arrives in an Exchange mailbox, neither in Outlook nor in the MAPI code that calls it.
* **Outlook 2007.** Nothing in Outlook catches the exception, MFC's own exceptions included. Outlook's program and its MAPI library have no code that catches C++ exceptions. The exception reaches the filter Outlook sets for errors that nothing handles, which shows Office's crash window and ends Outlook.
* **Outlook 2010.** The rules code doesn't catch the exception. The code around it catches only MFC's own exceptions (`CException`), and only on some paths:
  * **Run Rules Now** catches it, and Outlook goes on. Outlook writes "The operation failed." to Windows' application event log (source Outlook, event 27) and shows no message. It had disabled the Run Rules Now window for the run and doesn't enable it again. Rules and Alerts behind it is disabled as well, so the user can't close either window.
  * **Mail being sent.** The exception becomes an error, and the sending fails. This was read from the code.
  * **Mail that arrives.** Nothing was found that catches it. This was read from the code.

In Outlook 2007 and 2010, an exception that nothing catches brings up Office's crash window, and then Outlook ends. That was read from the code too.

**Checked.**

* **Outlook 97, 98 and 2000** were run with the sample installed ([`0x013F`: Microsoft's AdContac sample](Elements/0x013F.md#microsofts-adcontac-sample)).
  * Outlook 98 ended the second way in every test case, for a rule on mail that arrived in Personal Folders or in the mailbox, and for a rule on mail being sent.
  * All three were run with a rule on mail that arrived in the mailbox. Each ended after the sample had made the contact.
  * All three were also run with a rule on mail being sent, and with an exception raised as the action started. Each ended, with an exception of MFC's `CException` class and with one of another class. The exit code was 3 in Outlook 97 and 2000, and `0xE06D7363` in Outlook 98.
* **Outlook 97–2010.** Each version's own functions that run the rules were run with a custom action that throws a C++ exception, once an exception of MFC's `CException` class and once one of another class. In every version Outlook ended with "Runtime Error!" and exit code 3, because only a C run-time's filter was in place. The mail was unchanged and in its folder, and no later action or rule had run.
* **Run Rules Now** was run in Outlook 2000–2010 with the same two exceptions. Only Outlook 2010 went on, and only after the `CException`.

How each version of Windows treats an exception that leaves a window procedure, where Outlook 2007 runs these rules, wasn't checked.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.6](Decompilation.md#46-running-rules-and-the-exchange-server) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§20.3](Decompilation.md#203-the-bugs) (Outlook 2002–2010), [§22.86](Decompilation.md#2286-a-custom-action-that-raises-an-exception) (Outlook 97–2010).

## 38. After a failed save, Outlook 98 and 2000 give each rule the on/off state of the rule below it

**What goes wrong.** After a save of the rules file fails, the next save or export gives each rule the on/off state of the rule below it.

**Versions.** Outlook 98 and 2000. It can't happen in the same way in Outlook 2002–2024 and Microsoft 365, which never make the `#NET FOLDERS#` rule.

**What to do.** Treat every value of Enabled except `0` as on. A file from Outlook 98 whose last rule has Enabled `3` was saved after a failed save, and its other rules' on/off states may be another rule's.

**How it happens.** To save its rules file, Outlook 98 puts its own `#NET FOLDERS#` rule at the head of the window's rules ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

1. The save fails, because the file is read-only, another program has it open or the disk is full. The window stays open or is opened again with that rule still at the head.
2. The list then starts with `#NET FOLDERS#` and no longer shows the last rule, but its check boxes don't move. So each check box now belongs to the rule that was above it. The first row's description is `#NET FOLDERS#`'s, "Apply this rule after the message arrives" with "(none)" twice.
3. The next Export Rules or OK takes each rule's on/off state from the row at its new place.

So this is what is written:

* `#NET FOLDERS#` takes the state of the first rule. Export Rules writes the rule, which it normally leaves out. In Outlook's own file it is turned off, as usual.
* Each other rule takes the state of the rule below it.
* The last rule has no row, and is written with Enabled `3` ([Rules §5.1](Rules.md#51-ruleheader)).

**By version.**

* **Outlook 2000** does the same as Outlook 98.
* **Outlook 97** closes the window after a save that fails, so there is no next save.
* **Outlook 2002–2024 and Microsoft 365** say that the save failed and keep the window open. Each rule keeps its own on/off state in the next save or export.

**Checked.** Outlook 98 was run:

* With a read-only file, OK failed for "Second", turned off, above "Renamed", turned on. The file was then made writable, and the rules exported and saved. Both files have `#NET FOLDERS#` turned off, "Second" turned on and "Renamed" with Enabled `3`.
* Outlook 2000 was run with a read-only file too, and four rules in the window.
* A rule that was on, with 7 copies that were off, was saved on a full disk. Room was made and the rules exported. The export has `#NET FOLDERS#` turned on, the first rule and all but the last copy turned off, and the last copy with Enabled `3`.

Outlook 2002–2024 and Microsoft 365 were run with a store that refused one save. The rules were then saved again or exported from the same window.

**Evidence.** [Decompilation §22.87](Decompilation.md#2287-a-failed-save-the-junk-lists-name-and-an-exchange-sender), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 39. Outlook 2000 repeats the junk list's name in a junk-mail condition

**What goes wrong.** Outlook 2000 adds the junk list's name to a junk-mail condition again each time the Rules Wizard lists the condition. The description then reads "suspected to be junk e-mail or from 'Junk Senders' or 'Junk Senders' or 'Junk Senders' …", and a file can hold every copy.

**Versions.** Outlook 2000. Outlook 98 and Outlook 2002–2024 and Microsoft 365 don't do this.

**What to do.** A reader MUST read NumberOfParameters as a count for these two elements too, and can use the first name. A writer SHOULD write one.

**How it happens.** Two conditions are affected: "suspected to be junk e-mail or from *Junk Senders*" ([`0x00EB`](Elements/0x00EB.md)) and "containing adult content or from *Adult Content Senders*" ([`0x00EC`](Elements/0x00EC.md)). Each holds one value, the list's name, which Outlook fills in itself. The Rules Wizard adds the name as it puts the condition in a list box, without checking whether it already has one.

Whether a file holds the copies depends on its stamp:

* **970812.** The file is unaffected, because Outlook writes only the first parameter of each element at that version ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* **980413.** The file holds every copy.

**By version.**

* **Outlook 98 and 2002** have the name once, in the window and in the file, after the rule has been changed in the wizard.
* **Outlook 2003–2024 and Microsoft 365** describe a rule from a file with the name once. Their Rules and Alerts window deletes these rules as it opens, so they can't be changed there.

**Checked.** Outlook 98, 2000 and 2002 were run, with a rule changed in the wizard and then saved and exported. The later versions' functions that describe a rule were run too. The cause was read from the code.

* While the rule was being made in the wizard, the description had the name 10 times. A rule imported from one of Outlook 98's files showed it 3 times. The count depends on how often the condition has been listed.
* "Print it" (`0x0148`) in the same rule needs the stamp 980413. With it, both the export and Outlook's own copy had NumberOfParameters 11 and the name 11 times, for `0x00EB` and for `0x00EC`.

**Samples.** `Versions/Outlook2000_Versions_Repeated_0x00EB.rwz` and `Versions/Outlook2000_Versions_Repeated_0x00EC.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**Evidence.** [Decompilation §22.87](Decompilation.md#2287-a-failed-save-the-junk-lists-name-and-an-exchange-sender) (Outlook 98–Microsoft 365), [§5.2](Decompilation.md#52-checked-by-running-it) (Outlook 2000).

## 40. Outlook 2000 and the server disagree on words in an Exchange sender's address

**What goes wrong.** "with *specific words* in the sender's address" ([`0x00E6`](Elements/0x00E6.md)) and its exception `0x0212` can match an Exchange sender when Outlook 2000 runs the rule, and never do when the Exchange server runs it.

**Versions.** Outlook 2000. Outlook 97, 98 and 2002–2024 and Microsoft 365 don't do this.

**What to do.** The file doesn't show the difference. A program that runs these rules has to choose one behaviour, and the server's is the one that Outlook 97 and 98 have in both places.

**How it happens.**

* **Outlook** looks for the words in `PR_SENDER_SEARCH_KEY` whatever the sender's address type. An Exchange sender's search key holds the distinguished name, such as `EX:/O=EXAMPLE/OU=SITE/CN=RECIPIENTS/CN=BOB`. So "example" matches every sender in the organisation "Example".
* **The condition Outlook uploads** also needs `PR_SENDER_ADDRTYPE` to be `SMTP`, so the server never matches an Exchange sender.

**By version.**

* **Outlook 97 and 98** test the address type in both places: in the condition they upload, and when they run the rule themselves.
* **Outlook 2002–2024 and Microsoft 365** test it in neither place, so the two agree.

**Checked.**

* **Outlook 2000** was run with the word "example" and a message from Bob Jones, an Exchange user. In Personal Folders Outlook moved the message, and in the mailbox the server left it in the Inbox.
* **Every version from Outlook 97 to Microsoft 365** was run on a message from an Exchange sender, with the condition and with the exception. The restriction that each version uploads for the two was looked at as well.

**Samples.** `Conditions/Outlook2000_Conditions_Run_0x00E6.rwz` and `Conditions/Outlook2000_Conditions_Run_0x00E6_Server.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**Evidence.** [`0x00E6`](Elements/0x00E6.md#on-the-exchange-server), [Decompilation §22.87](Decompilation.md#2287-a-failed-save-the-junk-lists-name-and-an-exchange-sender), [§4.6](Decompilation.md#46-running-rules-and-the-exchange-server) (Outlook 98), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.4](Decompilation.md#64-running-client-rules) (Outlook 2002), [§7.8](Decompilation.md#78-evaluating-conditions-on-the-client) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365), [§19.3](Decompilation.md#193-uploading) (the uploads in Outlook 2002–2024 and Microsoft 365).

## 41. Outlook 2000 ends when it forwards to a contact that isn't there

**What goes wrong.** Outlook 2000 can end with an access violation (`0xC0000005`) in `CONTAB32.DLL` when it runs "forward it to *people or public group*" ([`0x012E`](Elements/0x012E.md)) for a contact that is no longer in Personal Folders.

**Versions.**

* Outlook 2000.
* The Outlook Address Book provider (`CONTAB32.DLL`) of Outlook 97, 98 and 2002–2007 has the same fault.
* Outlook 2010–2024 and Microsoft 365 give no address in the same case, and don't end. They end only for an entry with an address type, in a file that has no ID for the name of the address.

**What to do.** Nothing in the rules file shows it. The rule is stored as any forward is, with the contact's address in it, and the failure comes only when the rule runs on a message.

**How it happens.** The provider takes the length of the contact's `PR_ADDRTYPE` and `PR_EMAIL_ADDRESS`. It checks for a property that came back as an error (`PT_ERROR`), but not for one that came back as `PT_NULL`.

In every one of these versions a missing contact is harmless on its own. The fault needs two things:

* The contact's entry ID belongs to another item by then.
* The file has no IDs for the names of a contact's properties.

An entry ID in Personal Folders holds the file's ID and the item's number. A deleted contact's number wasn't given to another item when this was run. The number can go to another item in two cases:

* the contact's number was never saved, because Outlook ended first;
* the file was replaced with an older copy.

**By version.** The address book and Personal Folders providers of every version from Outlook 97 to Microsoft 365 were run on their own, without Outlook. Each was asked for a contact's address by the contact's entry ID:

| The entry ID | Outlook 97, 98 and 2007 | Outlook 2000–2003 and 2010–Microsoft 365 |
| --- | --- | --- |
| Of a contact that was deleted | `MAPI_E_NOT_FOUND` (`0x8004010F`) | `MAPI_E_NOT_FOUND` |
| Of a contact that was never written | `MAPI_E_NOT_FOUND` | `MAPI_E_NOT_FOUND` |
| Of a message, in a file that has never held a contact | Access violation (`0xC0000005`) | No address, and no crash |
| Of a message, in a file that has held a contact | No address, and no crash | No address, and no crash |

After `MAPI_E_NOT_FOUND`, `IAddrBook::PrepareRecips` still succeeds. A rule keeps the person's address type, address and search key, and every version left them as they were, so the rule still forwards to that address.

When the contact is there, `PrepareRecips` replaces the rule's address and search key with the contact's in Outlook 97–2016. Outlook 2019 and later replace only the search key and keep the address in the rule.

**The missing IDs.** A contact's `PR_ADDRTYPE` and `PR_EMAIL_ADDRESS` are kept in named properties. The provider asks the store for the IDs of those names. When the store has no ID for one of them, the provider gets `PT_NULL` for that property.

| Version | Asks the store to make a missing ID | Without the IDs, `PrepareRecips` |
| --- | --- | --- |
| Outlook 97 and 98 | No | Ends with an access violation |
| Outlook 2000, 2002 and 2003 | Yes. If the store refuses, it asks again without that | Ends with an access violation |
| Outlook 2007 | No | Ends with an access violation |
| Outlook 2010–Microsoft 365 | No | Succeeds, and leaves the person as they were |

A Personal Folders file makes the IDs when it is asked to, so Outlook 2000–2003 end only with a store that refuses. A Personal Folders file marked read-only doesn't open in any version.

**A type without an address.** Outlook 2010–Microsoft 365 also end with an access violation, for an entry that has an address type, in a file that has no ID for the name of the address. `PrepareRecips` was run for such a contact:

| Its address type | Outlook 97 and 98 | Outlook 2000–2003 | Outlook 2007–Microsoft 365 |
| --- | --- | --- | --- |
| ANSI text | Access violation | Leaves the person as they were | Access violation |
| Unicode text | Leaves the person as they were | Leaves the person as they were | Access violation |
| A number or bytes | Leaves the person as they were | Leaves the person as they were | Leaves the person as they were |

**Checked.**

* **Outlook 2000** was run. The contact was missing because Outlook had ended before the contact was written to the Personal Folders file. The cause was read from the code.
* **Every version's** address book provider was run, with a store that made the missing IDs and with one that refused to.

**Sample.** `OldBugs/Outlook2000_OldBugs_Run_Forward_NoContact.rwz` in the [corpus](../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md).

**Evidence.** [Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server) (Outlook 2000), [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 98, 2007 and 2010), [§9.9](Decompilation.md#99-evidence-for-each-element) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 42. Outlook 2002 writes Outlook 97's rules so that nothing can read them

**What goes wrong.** When Outlook 2002 exports a rule that came from an Outlook 97 file as "Outlook 98 Compatible" or "Outlook 2000 Compatible", no version of Outlook can read the rules in the file. Most files are refused. A file with one rule can load as a rule that has nothing in it, with no message.

**Versions.** Outlook 2002. Outlook 2003–2024 and Microsoft 365 don't do this.

**What to do.** A reader that fails on a file stamped 970812 or 980413 MAY try again with no Flags field in the rules. A writer MUST lay out every rule of a G1 file for the file's own stamp.

**How it happens.** A rule imported from an Outlook 97 file keeps that file's version, 970102 ([Rules §9.2](Rules.md#92-a-rules-own-version)).

1. The export's stamp is 970812 or 980413, but the rule is still laid out for 970102. Its header has no Flags field, which every reader expects from 970812 ([Rules §3.4](Rules.md#34-version-dependent-fields)).
2. Nothing in the file says so, because these formats have no stamp for each rule.
3. A reader takes the first 4 bytes of the element list for the Flags, and misreads everything after them.

| Reader | A file with one rule | A file with several rules |
|---|---|---|
| Outlook 98 and 2000 | Imported as a rule with the right name, turned on, with no conditions or actions | Refused |
| Outlook 2002 and later | The same if the rule has a list of people. Otherwise refused | Refused |

There are two ways round it:

* The same rules exported as "Rules Wizard rules" at 1000000 are fine, because each rule there has its own stamp.
* Upgrading the rules to Outlook 2002's version first avoids it ([Rules §9.3](Rules.md#93-upgrading-rules)).

**By version.** Outlook 2003 lays every rule out for the file's version when it exports. It and the later versions read back all their exports at 970812 and 980413.

**Checked.** Each version's own functions were run. In Outlook 2002, 216 Outlook 97 files with rules were loaded as an import and saved in both formats:

* Outlook 2002's load function read none of the files back as they were. Most returned an error, and some stopped early and reported success.
* This library refuses all of them.

Outlook 97 rules with each element were then imported into every version from 2002 and exported again. All of them keep the version 970102 in Outlook's own copy. Only Outlook 2002's files for Outlook 98 and 2000 were broken, and Upgrade Now before the export avoided it. Outlook 98 and 2000 were given some of the files ([Decompilation §22.71](Decompilation.md#2271-recipients-with-no-address-type-and-older-rules-in-exports)).

**Samples.** `Bugs/Bug_Outlook2002_Outlook97Rules_98.rwz` and `Bugs/Bug_Outlook2002_Outlook97Rules_2000.rwz` are two of those files.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 43. Outlook 2002 leaves rules out of its Outlook 2000 export

**What goes wrong.** "Outlook 2000 Compatible Rules Wizard rules" from Outlook 2002 leaves out rules that Outlook 2000 can hold. Nothing says that they are missing.

**Versions.** Outlook 2002. Outlook 2003–2024 and Microsoft 365 don't do this.

**What to do.** A file for Outlook 2000 made by Outlook 2002 may hold fewer rules than the user had. A writer SHOULD compare stamps, not indexes.

**How it happens.** The export should leave out only the rules Outlook 2000 can't hold ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Outlook 2002 also leaves out every rule at version 1000000 that has an element Outlook 2000 added. Those are `0x00ED` ("with a relevance *in a specific range*") and `0x0144` to `0x014A`, such as "print it" and "permanently delete it".

Before checking the elements, Outlook puts the target's stamp in the rule's version word but not the stamp's index ([Rules §9.1](Rules.md#91-version-words)), and the check uses the index. With index 0, the target counts as 970102.

These rules are exported as usual:

* a rule with only elements that Outlook 98 has, because they fit any version;
* a rule whose own version is 980413, because it isn't checked.

Outlook shows no message about the rules it leaves out.

**Checked.** Outlook 2002's own functions were run on Outlook 2007's samples in Outlook 2002's format.

* The rules with `0x00ED`, `0x0145`, `0x0147`, `0x0148` and `0x014A` were left out at 980413. Outlook 2007's own exports of the same rules for Outlook 2000 have them.
* Made files with `0x0144`, `0x0146`, `0x0147` and `0x0149` were run in every version from 2002. Outlook 2002 left the rules out, and the later versions wrote them ([Decompilation §22.21](Decompilation.md#2221-files-made-for-one-question)).
* Export Rules was run in the window of each version from 2002 with a rule that has "permanently delete it". Outlook 2002 left it out and showed no message ([Decompilation §22.71](Decompilation.md#2271-recipients-with-no-address-type-and-older-rules-in-exports)).
* The cause was read from the code.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003 and 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.9](Decompilation.md#109-evidence-for-each-element) (Outlook 2013), [§11.10](Decompilation.md#1110-evidence-for-each-element) (Outlook 2016), [§12.10](Decompilation.md#1210-evidence-for-each-element) (Outlook 2019), [§13.10](Decompilation.md#1310-evidence-for-each-element) (Outlook 2021), [§14.10](Decompilation.md#1410-evidence-for-each-element) (Outlook 2024), [§15.10](Decompilation.md#1510-evidence-for-each-element) (Microsoft 365).

## 44. Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files

**What goes wrong.** Import Rules refuses an Outlook 97 export when the first rule's name is empty, or has 256 to 271 characters, 512 to 527, and so on. It adds none of the file's rules, and Outlook goes on running.

**Versions.** Outlook 2002–2024 and Microsoft 365.

**What to do.**

* Treat a first u32 of `0x01000000` or more as an Outlook 97 file ([Rules §3.2](Rules.md#32-identifying-the-format)).
* A writer of Outlook 97 files for these versions SHOULD keep the first rule's name between 1 and 254 characters. It SHOULD also keep every string under 65534 characters.

**How it happens.** An Outlook 97 export has no stamp. The later versions recognise one by its first 4 bytes being `0x10000000` or more. Those bytes are the number of rules, then the length and first character of the first rule's name, so they can be lower:

* **A name of 255 characters or more.** The third byte is `0xFF` and the fourth is the low byte of the name's length. That byte is below `0x10` for the lengths above.
  * Outlook then reads the file with its own newest layout, and takes four characters of the name as the size of a block of memory. For ordinary text that is 0.5 GB or more.
* **An empty name.** The third byte is `0` and the fourth is the first byte of Enabled, which is `1` for a rule that is on.

The message depends on the failure:

| What fails | Error | What the user sees |
|---|---|---|
| Windows refuses the block | `0x8007000E` | "Out of memory or system resources. Close some windows or programs and try again." |
| Outlook gets the block, and the file ends too soon, or the name is empty | `0x800300FD` | "The file you are trying to import has an improper format. No rules were added." |

**A string of 65534 characters or more** causes a different problem. Outlook 97 writes its length in a longer form that later versions don't know ([Rules §2.2](Rules.md#22-string)). They take the file and report success, but read the string wrongly. A file of three rules whose names have 65533, 65534 and 65535 characters loaded like this:

* The first rule loaded correctly.
* The second got the name "þÿ" and the third an empty name. Both have no conditions or actions.

**By version.** Outlook 97, 98 and 2000 load an export whose first rule's name has 256 characters or is empty, with no message. Outlook 2000 refuses the export with the three long names.

**Checked.** Rules and Alerts was opened in every version, and Import Rules was given names of 0, 254, 255, 256 and 4096 characters. More lengths were tried by running the ten versions' own functions. In all ten, first names of 256, 269, 4096, 4097 and 4352 characters failed, as did an empty one, and names of 100, 254, 255, 4095 and 4351 loaded. The file with the three long names was run in Outlook 2000 and in all ten.

**Evidence.** [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 45. Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties

**What goes wrong.** Outlook can't load a file stamped 0 that has a rule "with *selected properties* of documents or forms" (`0x00DF`) or the exception for the same properties (`0x020B`). Outlook 2019 and later end if the parameter also names a message class.

**Versions.** Outlook 2007–2024 and Microsoft 365. Outlook 2000, 2002 and 2003 read these files.

**What to do.** Read a file stamped 0 without MatchIfMissing. A writer SHOULD NOT write version 0.

**How it happens.** Outlook 2003 and 2007 can write a file stamped 0 by accident ([Rules §3.5](Rules.md#35-version-0-streams-g0s)). In such a file a document property has no MatchIfMissing field, because that field needs version 970102.

When Outlook 2007 or a later version loads the file, it gives each rule at least version 970102 and reads the field anyway. It takes the next 4 bytes for it, misreads everything after them, and loading fails.

The bytes that it misreads as the number of message classes are the start of a class name, such as `08 49 50 4D` for "IPM". That is more than a thousand million classes:

| Version | What happens |
|---|---|
| Outlook 2007–2016 | The load fails with "out of memory" (`0x8007000E`) |
| Outlook 2019–2024 and Microsoft 365 | Outlook ends ([§59](#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later)) |

A parameter with no message class fails with `0x800300FD` in all of them.

**Checked.** Each version's own functions were run, in Outlook 2003–2024 and Microsoft 365. Samples with document properties were exported at version 0:

| Version | Files exported | Read back by the same version |
|---|---|---|
| Outlook 2003 and 2007 | 18 | All of Outlook 2003's, none of Outlook 2007's |
| Outlook 2010 | 28 | None |
| Outlook 2013, 2016 and 2019 | 16 each | None |
| Outlook 2021, 2024 and Microsoft 365 | 8 each | None |

Outlook 2000 and 2002 read all 14 files that they were given from Outlook 2003. Import Rules was also given a file with the condition and one with the exception in every version. Outlook 97 and 98 take the stamp for a number of rules, and add nothing.

**Evidence.** [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2003 and 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010), [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 46. Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"

**What goes wrong.** Outlook can't load a file with a relevance range (`0x00ED`), and loses the number of "add *number* to relevance" (`0x0145`).

**Versions.** Outlook 2013–2024 and Microsoft 365. Outlook 2010 doesn't do this.

**What to do.** Read these parameters as numbers, as Outlook 2000–2010 write them ([RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md), [RelevanceParameter](Parameters/RelevanceParameter.md)). A writer SHOULD NOT write either element in a file that Outlook 2013 or later has to load.

**How it happens.** Outlook 2000–2010 have the condition "with a relevance *in a specific range*", whose parameter is two numbers, and the action "add *number* to relevance", whose parameter is one number. Outlook 2013–2024 and Microsoft 365 keep both identifiers but read each parameter as text, which has another length.

For "add to relevance", Outlook takes the number for a text and its length. It loses the number, and reads whatever follows from the wrong place:

* **When that element is the last one in the file,** the number decides.
  * The file loads with 0 to 3 in the format of Outlook 97 to 2000, or with 0 or 1 in the later format, and is then saved with an empty text.
  * With 4 or more it is refused, except 255.
* **When something follows,** such as another action or a second rule, the file is normally refused.

The first byte of the number is taken for the length of the text. Outlook then reads that many characters from what follows the element, and the file ends too soon.

Few files have these elements. Outlook 2000–2007 offer them only with a registry key, and Outlook 2010 doesn't offer them.

**Checked.** This was seen in Outlook 2010–2024 and Microsoft 365 by running each version's own functions, on six samples that Outlook 2007 wrote, and on files made with numbers from 0 to 1000. Which versions offer the two elements was seen by opening the wizard in each ([Decompilation §22.21](Decompilation.md#2221-files-made-for-one-question)).

**Evidence.** [Decompilation §10.2](Decompilation.md#102-definitions-and-parameters) and [§10.8](Decompilation.md#108-running-its-load-and-save-functions) (Outlook 2013), [§11.9](Decompilation.md#119-running-its-load-and-save-functions) (Outlook 2016), [§12.9](Decompilation.md#129-running-its-load-and-save-functions) (Outlook 2019), [§13.9](Decompilation.md#139-running-its-load-and-save-functions) (Outlook 2021), [§14.9](Decompilation.md#149-running-its-load-and-save-functions) (Outlook 2024), [§15.9](Decompilation.md#159-running-its-load-and-save-functions) (Microsoft 365).

## 47. Outlook 97, 98 and 2000 delete a rules file they can't read

**What goes wrong.** When Outlook can't read its rules file, it deletes the file, and its message doesn't say so. The user can't get the rules back from the file, even the ones before the damage. Outlook 98 and 2000 can delete a file that has nothing wrong with it.

**Versions.** Outlook 97, 98 and 2000. Outlook 2002–2007 don't delete an older version's file they can't read. Outlook 2010–2024 and Microsoft 365 don't read that file.

**What to do.** Copy a damaged rules file somewhere else before Outlook opens it.

**How it happens.** Outlook says "There was an error reading your rules:", with "bad schema" after it in Outlook 98 and 2000. When the file is deleted depends on the version:

* **Outlook 97** deletes the file for a version it doesn't take, an element it doesn't know or a stream that ends early. With an Exchange mailbox it also takes its own rules off the server ([Storage §3](Storage.md#3-outlook-97s-rules-file)). Outlook 98 and 2000 leave them there.
* **Outlook 98** leaves the file alone when it starts. It deletes the file when the Rules Wizard opens, or when mail is downloaded to Personal Folders and Outlook reads its rules to run them.
* **Outlook 2000** deletes it as it starts when the profile has an Exchange mailbox, and otherwise when the Rules Wizard opens. For a version stamp of 1000000 or more, Outlook 2000 asks whether to delete it ([Storage §5](Storage.md#5-outlook-2000s-rules-file)).

**A locked file.** Another program, such as one that makes backups, can lock a part of the file while it reads it. Outlook 98 and 2000 then say "bad schema" as well, and delete the file if the other program lets others delete it. Outlook 97 has no rules and says nothing, and keeps the file.

Outlook 98 and 2000 refuse a file that has lost only its last 4 bytes, although Import Rules reads every rule in it ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

**By version.** Outlook 2002–2007 keep their rules in the store. They leave the older version's file as it is, but can take over a part of it without saying so ([§53](#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)). When Outlook 2002 can't read the rules in the store, it gets an error and leaves them as they are.

**Checked.**

* **Outlook 97** was run with files it can't read ([Storage §3](Storage.md#3-outlook-97s-rules-file)).
* **Outlook 98** was run with a file cut inside a rule. The file was deleted as the Rules Wizard opened, and not before.
* **All three** were run with a file cut in its header while mail arrived, in the mailbox and in Personal Folders ([Decompilation §22.119](Decompilation.md#22119-the-rules-file-in-a-session-of-outlook-97-98-and-2000)).
* **Outlook 2000** was run with 17 damaged files, and so were the other two. [Storage §5.1](Storage.md#51-missing-and-damaged-files) lists what it did.
* **A damaged file marked read-only** was kept by all three, with the same message.
* **Outlook 2002–2024 and Microsoft 365** were run with a damaged Outlook 98 file in the place where Outlook 2002–2007 look for one. Every version left the file as it was.
* **A locked file** was run in all three, with its first 16 bytes or a part of its second rule locked.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter) (Outlook 2000), [§6.8](Decompilation.md#68-where-the-rules-are-kept) and [§6.9](Decompilation.md#69-evidence-for-each-element) (Outlook 2002), [§7.11](Decompilation.md#711-evidence-for-each-element) (Outlook 2003), [§8.10](Decompilation.md#810-evidence-for-each-element) (Outlook 2007).

## 48. Outlook 2002 to 2024 and Microsoft 365 export a newer rule without its conditions and actions

**What goes wrong.** Export Rules writes a rule from a newer version of Outlook with its name and its on/off state, but with no conditions, actions or exceptions. Outlook reports success, and each version loads the file as a rule that does nothing.

**Versions.** Outlook 2002–2024 and Microsoft 365. It can't happen in Outlook 97, 98 and 2000, whose formats have no version stamp for each rule.

**What to do.** An exported rule with no elements may have lost them this way. A writer SHOULD leave out of an export a rule whose elements it can't read, or write its bytes unchanged under the rule's own stamp when the format allows it.

**How it happens.** Outlook keeps a rule from a newer version as bytes, because it can't read the rule's elements ([Rules §5.5](Rules.md#55-rules-from-newer-versions)). An export leaves out a rule when it has an element that the target version doesn't have ([Rules §9.4](Rules.md#94-exporting-to-older-formats)). Outlook hasn't read this rule's elements, so it finds none that don't fit, and writes the rule.

This happens in every file type, including Outlook's own.

A rule reaches an older Outlook this way when two versions use the same mailbox, or when the older one imports a newer version's file. No version studied writes a rule newer than `0x140000`, so none of them makes a rule that Outlook 2010 or later would keep as bytes.

**By version.**

* **Outlook 2002** also loses the elements in its own copy. The next time it saves its rules, a rule that a newer Outlook put in the same mailbox loses its conditions and actions for good.
  * It keeps the rule's bytes in memory, but never writes them. Its save function gave the rule no conditions or actions at every version it was asked for, from 1000000 to 1200000.
  * Its export keeps the rule's own version. Later versions write the export's version on the rule.
* **Outlook 2003–2024 and Microsoft 365** write the bytes back unchanged in their own copy, so only the export loses them.

**Checked.** Each version's own functions were run.

* **Outlook 2002, 2003 and 2007** were given samples from later versions: 66, 65 and 4 of them. Their exports load in later versions as rules with no conditions or actions.
* **The others** were given files with a rule restamped `0x150000`.

**Evidence.** [Decompilation §6.1](Decompilation.md#61-format) and [§6.7](Decompilation.md#67-running-its-load-and-save-functions) (Outlook 2002), [§7.10](Decompilation.md#710-running-its-load-and-save-functions) (Outlook 2003), [§8.9](Decompilation.md#89-running-its-load-and-save-functions) (Outlook 2007), [§9.8](Decompilation.md#98-running-its-load-and-save-functions) (Outlook 2010–2024 and Microsoft 365).

## 49. Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag

**What goes wrong.** Outlook ends with an access violation when it reads back a server rule that tests a message flag other than `MSGFLAG_HASATTACH`, such as the one for read or unread mail. A bit mask test (`RES_BITMASK`) of any other property, such as `PR_IMPORTANCE`, ends it too.

**Versions.** Outlook 97–2024 and Microsoft 365.

**What to do.** A client SHOULD NOT write a rule with provider `RuleOrganizer` that has a `RES_BITMASK`, except one for `MSGFLAG_HASATTACH` in `PR_MESSAGE_FLAGS`.

**How it happens.** When a server rule doesn't hold a copy of Outlook's own rule, Outlook makes a condition from each test in the rule's restriction. For a `RES_BITMASK` with any mask but `MSGFLAG_HASATTACH`, it asks for the condition `0x00DD`, which no version of Outlook defines. It uses the missing definition anyway.

The crash comes before Outlook saves anything, so the user's own rules and the server's stay as they were.

Outlook never writes such a test itself. The rule has to come from another client that writes rules with a provider starting with `RuleOrganizer`. The Inbox Assistant's "Only unread items" stands for the same test, but the box is greyed out in the version on the Outlook 97 CD ([Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions)).

**By version.**

* **Outlook 97 to 2007** end in the same way when they convert an Inbox Assistant rule with such a test ([Server rules §5](ServerRules.md#5-reading-server-rules-back), [§7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). Outlook 98 has deleted the rules converted before that one from the server by then, and never saved them.
* **Outlook 2002 and 2003** also end on a server rule with no `PR_RULE_CONDITION`. The later versions read it as a rule with no condition.

**Checked.** Each version's own function that reads the server's rules was run on a model of the server's rules table.

* In Outlook 2000 and in every later version, nothing in those functions caught the access violation, so Windows ended the program.
* In Outlook 2000 a test of `MSGFLAG_HASATTACH` was read back without a crash.
* Bit mask tests of `PR_IMPORTANCE` and `PR_MESSAGE_SIZE` ended every version, and so did one of `PR_FLAG_STATUS` in Outlook 2002 and later, where it was tried.
* Converting an Inbox Assistant rule with a test of `MSGFLAG_READ` ended Outlook 2000, 2002, 2003 and 2007 too.

**Evidence.** [Decompilation §16.7](Decompilation.md#167-outlook-97-converting-these-rules) (Outlook 97), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) (Outlook 98), [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) (Outlook 2000), [§19.4](Decompilation.md#194-reading-back) and [§22.10](Decompilation.md#2210-rules-that-outlook-cant-read) (Outlook 2002–2024 and Microsoft 365), [§22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) (converting, Outlook 2000 to 2007).

## 50. Outlook 2007 to 2021 read their RSS conditions back as a form condition

**What goes wrong.** When Outlook reads its rules back from the server, "from any RSS Feed" comes back as "uses the *form name* form" (`0x00E4`), for a form with no name.

**Versions.** Outlook 2007–2021. Outlook 2024 and Microsoft 365 don't do this.

**What to do.** Treat a server test that `PR_MESSAGE_CLASS` equals the empty string as "from any RSS Feed".

**How it happens.** Outlook uploads its RSS conditions `0x00F5` ("from RSS Feeds with *specified text* in the title") and `0x00F7` ("from any RSS Feed") as a test that `PR_MESSAGE_CLASS` is the empty string. It means to turn that test back into "from any RSS Feed". But it looks for a missing text instead of an empty one, so it never recognises the test.

Outlook reads the server's rules back when it has none of its own, or when the user picks Server in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). What comes back depends on the rule's actions:

* **All of them can run on the server,** as in "from any RSS Feed, delete it". The server then holds no copy of Outlook's rule, so the condition changes.
* **The rule is handed back to Outlook.** It is whole in its deferred action and comes back unchanged.

**Checked.** Each version's own function that reads the server's rules was run on a model of the server's rules table, with "from any RSS Feed, delete it" uploaded by the same version. A rule with an action for Outlook came back unchanged. The cause was read from the code.

**Evidence.** [Decompilation §19.4](Decompilation.md#194-reading-back).

## 51. Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on

**What goes wrong.** When Outlook reads back another client's server rule, it can leave out part of the condition and keep the rule on, usually with no sign that anything is missing. A rule that deleted only some messages becomes a rule that deletes every message.

**Versions.** Outlook 97–2024 and Microsoft 365. Which conditions are dropped depends on the version.

**What to do.** A client that writes rules with provider `RuleOrganizer` SHOULD use only the restrictions listed on the elements' pages. A reader SHOULD turn off a rule when it leaves out part of its condition.

**How it happens.** It happens to a server rule that doesn't hold a copy of Outlook's own rule. What Outlook does depends on the restriction:

| Restriction | What Outlook does |
|---|---|
| A test that `PR_SENDER_NAME`, or a recipient's `PR_DISPLAY_NAME`, equals a name | Leaves it out, and the rule stays on. A test that the name contains a text is kept |
| A test of `PR_RECIPIENT_TYPE` | Leaves it out, and the rule stays on |
| `RES_SIZE` | The same |
| `RES_EXIST` on a property such as `PR_BODY` | The same |
| A `RES_OR` of tests that don't fit one element, such as "important, or sent to me" | Leaves the whole `RES_OR` out. The rule stays on in every version, unless its first test is of a text ([Server rules §5.5](ServerRules.md#55-the-same-rules-in-each-version)) |
| An empty `RES_OR`, which matches no message | The same in Outlook 2002 and later. A rule that did nothing now runs on everything. Outlook 97, 98 and 2000 stop reading at it |
| `RES_EXIST` on `PR_MESSAGE_CLASS`, which Outlook writes for a rule with no condition | Leaves it out, rightly |

**The next OK can change the server's rule too.** Outlook 2002 to 2016 upload the rule again without the condition, with a test that every message passes. The server then runs its actions on all mail, also when Outlook isn't running. From Outlook 2019, OK leaves the server's rule as it is.

A test of a property that no element has, such as `PR_CONVERSATION_TOPIC`, is handled differently in each version:

| Version | What it does with the rule |
|---|---|
| Outlook 97 and 98 | Leaves out the whole rule |
| Outlook 2000 | Leaves out the test and keeps the rule on. It shows no message |
| Outlook 2002 and later | Leaves out the test. It turns the rule off when that test is alone or last in a `RES_AND`, and leaves it on when another test follows |

Outlook itself never writes a restriction that changes the rule in this way, so the rule has to come from another client that uses a provider starting with `RuleOrganizer`.

**Checked.** Outlook 97 and 98 were started with the rules on a model of the server, and read them after Server was picked in the conflict dialog. In Outlook 2000 and later, each version's own function that reads the server's rules was run on a model of the server's rules table. Each rule came back turned on, with its action and no condition.

OK was clicked in the rules window of every version, after Server had brought back a "delete it" rule with an empty `RES_OR`.

**Evidence.** [Decompilation §19.4](Decompilation.md#194-reading-back) and [§22.23](Decompilation.md#2223-the-same-server-rules-in-every-version).

## 52. Outlook 2000 to 2007 change some Outlook Express rules as they import them

**What goes wrong.** Three kinds of Outlook Express 5 rule come in wrong ([Import §4](Import.md#4-outlook-express-5)). One is reversed, one applies to every message, and one ends the import.

**Versions.** Outlook 2000, 2002, 2003 and 2007. Outlook 2010 has the same fault in its own part, but it can't import these rules, and neither can later versions ([Import §5](Import.md#5-later-versions-of-outlook)).

**What to do.** Nothing in the file shows that a condition was lost. The import leaves every rule turned off, so nothing happens until the user turns one on.

**How it happens.** This is what becomes of each kind:

* **A reversed "from".** A rule whose "from" criterion has the flag `0x1`, **[Inferred]** "is not from", becomes a rule for messages that are from that person. For a word criterion with the flag, Outlook leaves the rule out instead.
* **"All messages" with another criterion.** The rule comes in with no conditions, so it applies to every message. A rule that deletes messages with a word in the subject becomes one that deletes everything.
* **An importance other than low or high.** The import ends there with "Rules and Filters were not successfully imported.", and no rule is saved, not even those read before it.

**Checked.** The whole import was run in Outlook 2000, 2002, 2003 and 2007 with their own `IMPMAIL.DLL`, and in Outlook 2010 with Outlook 2002's. A rule before the one with the unknown importance was saved only when that rule was left out of the import. The Outlook Express rules came from a model of its rules manager. Whether Outlook Express itself makes rules like these wasn't checked.

**Evidence.** [Decompilation §6.6](Decompilation.md#66-outlook-express-rule-import), [§7.5](Decompilation.md#75-import) (Outlook 2003), [§8.6](Decompilation.md#86-import) (Outlook 2007), [§9.5](Decompilation.md#95-import) (Outlook 2010), [§22.30](Decompilation.md#2230-outlook-express-rules-in-outlook-98-and-2000) (Outlook 2000).

## 53. Outlook 2002, 2003 and 2007 keep part of a damaged older rule

**What goes wrong.** When Outlook takes over an older version's rules file that ends too early, it keeps part of the damaged rule, turned on. The rule can have its action but not its exceptions, and then act on the messages it was meant to leave alone.

**Versions.** Outlook 2002, 2003 and 2007. Outlook 97, 98 and 2000 delete a rules file they can't read ([§47](#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)), and Outlook 2010–2024 and Microsoft 365 don't read an older version's file.

**What to do.** Report a file that ends early, and don't turn on a rule that was only read in part.

**How it happens.** When a store has no rules yet, these versions take over the rules in an older version's `.RWZ` file ([Storage §1](Storage.md#1-the-rules-message)). They keep the rules before the damage, and also what they had read of the damaged one. Nothing says that part of it, or the rules after it, are missing.

A rule's exceptions come last in the file, after its actions ([Rules §5.4](Rules.md#54-element-order)):

| The file ends | What is kept of the rule |
|---|---|
| In the name | A rule with an empty name, and no conditions or actions |
| Before or in a condition | The name, and the conditions before it |
| Between the conditions and an action | The name and the conditions |
| Before or in an exception | The name, the conditions and the actions |

The `.RWZ` file isn't changed, so Import Rules can still be tried on it.

**By version.**

* **Outlook 2002 and 2003** write nothing at first, and read the file again the next time the rules load. The next save writes the shortened rules to the store, and from then on the file isn't read. In Outlook 2002 that save can lose all the rules ([§114](#114-outlook-2002-cant-load-the-rules-of-a-damaged-older-file-after-upgrading-them)).
* **Outlook 2007** writes the shortened rules to the store as part of the same load, so the file isn't read again.

**Checked.** Each version's own functions were run. The file held two Outlook 98 rules, the second with a condition, an action and an exception, and was cut at eight places. Rules and Alerts was then opened with a cut file. It listed what had been read, with no message.

**Evidence.** [Decompilation §6.8](Decompilation.md#68-where-the-rules-are-kept) (Outlook 2002), [§7.7](Decompilation.md#77-the-rules-message-and-cached-exchange-mode) (Outlook 2003 and 2007), [§21.3](Decompilation.md#213-an-older-versions-rules) (Outlook 2002, 2003 and 2007).

## 54. Outlook 97 to 2007 convert some server rules to rules for every message

**What goes wrong.** When Outlook converts the Inbox Assistant's rules, it leaves out some kinds of restriction, shows no message and turns the converted rule on. A rule that deleted some messages can become one that deletes every message.

**Versions.** Outlook 97 to 2007. Outlook 2002–2024 and Microsoft 365 do the same with two of the three restrictions when they read back the server's rules ([§51](#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).

**What to do.** A converter SHOULD turn off a rule, or refuse it, when it leaves out part of its condition.

**How it happens.** The conversion ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)) leaves out these restrictions:

* `RES_COMPAREPROPS`, which compares two properties;
* `RES_SIZE`, which tests a property's size;
* `RES_EXIST`, which tests that a property is there;
* `RES_PROPERTY` on the name of the sender or of a recipient, which tests the whole name.

Outlook 97 and 98 leave out more:

| Restriction | Outlook 97 | Outlook 98 |
|---|---|---|
| Several words in one box, such as `hello; world` in Subject | Left out | The rule isn't converted, and a message says so |
| A `RES_OR` of tests of different properties, such as the subject or the importance | Left out | Left out |
| A `RES_OR` of a sender's name and another test | Only the sender is kept | Only the sender is kept |
| A `RES_OR` of several texts in one form property | Left out | Left out |

What the rule becomes depends on the rest of its condition:

* A rule whose only condition was one of these has no condition left, so it runs on every message.
* Beside another test in a `RES_AND`, only the other test is kept, so the rule runs on more messages than it did.

The Inbox Assistant writes `RES_EXIST` only beside a test of the same property, where leaving it out does no harm. It also writes several words, and several texts in one form property. Outlook 97 and 98 only convert its rules when they have a name and provider data ([§13](#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)). The other restrictions have to come from another client that uses its provider, `MSFT:TDX Rules`.

**By version.**

* **Outlook 97 and 98** ask before they convert.
* **Outlook 2000 to 2007** convert each time their rules window opens, without asking.
* **Outlook 2010–2024 and Microsoft 365** don't convert these rules.
* **Outlook 2002 to 2007** do the same with an empty `RES_OR` or `RES_AND` and with a `RES_COUNT`, which stop the conversion in earlier versions.

**Checked.**

* **Outlook 97 and 98** were run with an Exchange mailbox. The server had a rule with each restriction alone and one with each beside a test of the subject, all with the action `OP_DELETE`. Yes converted all of them.
* **Outlook 2000 to 2007.** Each version's own conversion function was called on rules with each of the three restrictions, and turned each rule on without it.
* **Every version** was run with the six rules on the server and its rules window open. After OK, Outlook 97 to 2007 had saved all six, turned on.

**Evidence.** [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) (Outlook 97), [§4.2](Decompilation.md#42-exchange-server-rules) (Outlook 98), [§5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) and [§22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) (Outlook 2000 to 2007), [§22.109](Decompilation.md#22109-converting-the-inbox-assistants-rules-in-outlook-97-to-2007) (Outlook 97 to 2007).

## 55. Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook

**What goes wrong.** Outlook turns off a server rule and removes it from the server, when its stored rules were written by a newer Outlook and the user takes the server's rules.

**Versions.** Outlook 2002 and 2003. Outlook 97, 98 and 2000 don't have the field that causes it, and Outlook 2007–2024 and Microsoft 365 don't do it.

**What to do.** A program that writes the rules message for Outlook 2002 or 2003 SHOULD NOT give WriterVersion a value above that version's own.

**How it happens.** The rules stream says in WriterVersion which Outlook wrote it ([Rules §4.1](Rules.md#41-fields)). The fault needs three things:

1. The rules stream was written by a newer Outlook. WriterVersion is then above `1000000` in Outlook 2002, or above `1100000` in Outlook 2003.
2. The server's rules differ from the stored ones, and the user picks Server in the conflict dialog ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
3. The rules are then saved.

Outlook reads the rule back from the server and gives it WriterVersion as its version. The next save takes the rule for one that a newer Outlook made. By then it has removed the server's row, and it looks there for the row it should keep. The row is gone, so Outlook turns the rule off and writes nothing.

Only a rule that the server can do by itself is lost, such as "sent directly to me" with "delete it". A rule with a part for the client comes back whole, with its own version, and isn't affected.

**Checked.** Each version's own functions were run on a model of the server's rules table. The rules stream was loaded as the store's own and as an import, with the same results:

| WriterVersion | Outlook 2002 | Outlook 2003 | Outlook 2007–2024 and Microsoft 365 |
|---|---|---|---|
| 1000000 | Kept | Kept | Kept |
| 1100000 | Lost | Kept | Kept |
| 1200000 | Lost | Lost | Kept |
| `0x140000` and `0x150000` | Lost | Lost | Kept |

**Evidence.** [Decompilation §22.9](Decompilation.md#229-a-rules-stream-from-a-newer-outlook).

## 56. Outlook 97, 2000 and 2002 forward only the first message with each subject

**What goes wrong.** A rule forwards mail with "Backup report" in the subject, and a message called "Backup report" arrives every night. Outlook forwards the first and leaves out the rest until it is closed and started again. It shows nothing.

**Versions.** Outlook 97, 2000 and 2002. Outlook 98, 2003–2024 and Microsoft 365 forward every message without a prefix.

**What to do.** Nothing in the rules file causes this. A program that runs rules can make this check only for a subject with a prefix, as the later versions do.

**How it happens.** The check stops two people's rules from forwarding mail back and forth. These versions apply it to every subject, and later ones only to a subject with a prefix such as "RE:" ([Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded)). It compares the last 20 characters, so "Monday: daily backup report" and "Tuesday: daily backup report" count as the same subject.

It happens when Outlook runs one of these actions itself:

* "forward it to";
* in Outlook 2000 and 2002, "forward it to *people or public group* as an attachment".

A rule that the Exchange server runs isn't affected.

**Checked.** This was seen by starting Outlook 97, and by running the functions of each later version. What the check is for is inferred from the versions that look for a prefix.

**Evidence.** [Decompilation §22.16](Decompilation.md#2216-mail-that-isnt-answered-or-forwarded).

## 57. Outlook 2000 can't import some Outlook 97 files

**What goes wrong.** Import Rules refuses an Outlook 97 export when the first rule's name starts with a letter such as "É", or with a Japanese character. It adds none of the file's rules.

**Versions.** Outlook 2000. Outlook 97, 98, 2002–2024 and Microsoft 365 import these files.

**What to do.**

* Read the first 4 bytes of a file as an unsigned number when testing for a version stamp ([Rules §3.2](Rules.md#32-identifying-the-format)).
* A writer of Outlook 97 files SHOULD start the first rule's name with an ASCII character, and keep the name under 255 characters.

**How it happens.** An Outlook 97 export has no stamp, and Outlook 2000 recognises one by its first 4 bytes being 1000000 or more. It compares them as a signed number, so a value of `0x80000000` or more counts as negative and the file isn't recognised.

Those bytes are the number of rules, then the length and first character of the first rule's name. The fourth byte is `0x80` or more in two cases:

* the name starts with a character of `0x80` or more in the file's code page;
* the name has 255 characters or more, and the low byte of its length is `0x80` or more. Lengths of 255 and 384 to 511 are examples.

The same name in a later rule causes no problem. Neither does one in a file with a stamp, which Outlook 98 and later write.

**Checked.** Import Rules was used in every version, on names that start with "É" in the first and the second rule. The other versions' own functions were run on first names of "Etage", "Étage" and eight others. Outlook 2000 gave the error `0x800300FD` or `0x84104005`.

**Evidence.** [Decompilation §22.21](Decompilation.md#2221-files-made-for-one-question).

## 58. Outlook 97, 98 and 2000 import an Outlook 2010 file without saying that it added nothing

**What goes wrong.** The user imports a rules file that Outlook 2010 or later exported. Outlook adds none of its rules and shows no message, so the import looks as if it worked.

**Versions.** Outlook 97, 98 and 2000. They refuse a file in the format of Outlook 2002, 2003 or 2007, and Outlook 97 and 98 then say that it "has an improper format".

**What to do.** Export for these versions with the "Outlook 98 Compatible" or "Outlook 2000 Compatible" file type. Outlook 97 imports neither.

**How it happens.** These versions don't know the stamp `0x140000`, so they read the file as an Outlook 97 export, which has no stamp and starts with its number of rules. The first two bytes of `0x140000` are `00 00`, so the file seems to hold no rules. A file with stamp `0x150000` gives the same result, and Outlook 97 and 98 also find no rules in a file with stamp `0`.

The stamps of Outlook 2002, 2003 and 2007 start with other bytes. Outlook then looks for thousands of rules and fails.

**Checked.** Outlook 97's Rules Wizard ran on its own, Outlook 98 was started, and Outlook 2000's load function was called. Each was given two sample files from Outlook 2010 or later, and files from Outlook 2003 and 2007.

**Evidence.** [Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version).

## 59. A huge count in a rules file ends Outlook 97, and Outlook 2019 and later

**What goes wrong.** Outlook closes while it imports a damaged rules file, because one of the file's counts is far too large.

**Versions.** Which count does it depends on the version:

| Version | Counts that end Outlook |
|---|---|
| Outlook 97 | The size of a folder's entry IDs, the number of people, the number of a person's properties, and the number of message classes in a [FormParameter](Parameters/FormParameter.md) |
| Outlook 98–2016 | None |
| Outlook 2019–2024 and Microsoft 365 | The number of message classes, from `0x20000000` |

**What to do.** Check each count against the number of bytes that are left before using it.

**How it happens.** Outlook 97 asks for the memory and doesn't check whether it got it, so it writes to an address that isn't there.

Outlook 2019 and later multiply the number of message classes by 8 to get the size of a list. When the result doesn't fit in 32 bits, their check ends the program on purpose.

**Checked.** Every version was given an import with `0x20000000` in each count and size of the format, one at a time. Outlook 97's loop over that many document properties wasn't run to its end. The counts that aren't in the table made the versions refuse the file, with three exceptions that load it:

* Outlook 97 and 98 take any NumberOfParameters but 0 as 1;
* Outlook 98 and 2000 import a file with a damaged footer;
* Outlook 98 imports nothing from a file with that many document properties, and shows no message.

A file stamped 0 can have such a count without being damaged ([§45](#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties)).

**Sample.** `Bugs/Bug_Outlook365_HugeNumberOfClasses.rwz`: a file in version 980413, whose first rule has one message class and the count `0x20000000`. Outlook 2019–2024 and Microsoft 365 close when they import the file.

**Evidence.** [Decompilation §22.22](Decompilation.md#2222-the-same-files-in-every-version).

## 60. Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"

**What goes wrong.** Outlook reads back a server rule with its condition reversed. "Delete messages whose importance is not high" becomes "delete messages marked as high importance".

**Versions.** Outlook 97–2024 and Microsoft 365.

**What to do.** A client that writes rules with provider `RuleOrganizer` SHOULD put a `RES_NOT` around an equality test instead of using `RELOP_NE`. Outlook reads that back as an exception.

**How it happens.** It happens to a server rule that doesn't hold a copy of Outlook's own rule. Outlook makes a condition from the property and the value of each `RES_PROPERTY`, and looks at the relation only for a size and a date:

| Test | Comes back as |
|---|---|
| Importance, sensitivity, the subject or `PR_MESSAGE_TO_ME`, with any of the six relations | The condition for "equal to" |
| A size or a date, more than or at least | The condition with that lower limit |
| A size or a date, less than or at most | The condition with that upper limit |
| A size or a date, equal or not equal to | The condition with neither limit, so it no longer tests anything |

A `RES_CONTENT` loses its match mode in the same way. A test that the whole subject is "x" becomes "with *x* in the subject".

Outlook itself never writes these tests, so the rule has to come from another client that uses a provider starting with `RuleOrganizer`.

**Checked.** Outlook 97 and 98 were started with such rules on a model of the server, and read them after Server was picked in the conflict dialog. In Outlook 2000 and later, each version's own function that reads the server's rules was run. Every relation was tried in Outlook 2002 and later, and "is not", "equal to", "less than" and "more than" in the others.

**Evidence.** [Decompilation §22.23](Decompilation.md#2223-the-same-server-rules-in-every-version).

## 61. Outlook 2002 and 2003 lose letters from a server rule in rules that were never upgraded

**What goes wrong.** Letters outside the computer's code page turn into question marks in a rule that Outlook reads back from the server. "Ω日" in the rule's name became "O?".

**Versions.** Outlook 2002 and 2003, when the user's rules came from Outlook 2000 or earlier and were never upgraded. Outlook 2007–2024 and Microsoft 365 keep the letters.

**What to do.** Give a rule that is made from a server rule version 1000000 or later, whatever the version of the other rules.

**How it happens.** Outlook makes a new rule from a server rule that doesn't hold a copy of its own. Outlook 2002 and 2003 give the new rule the version of the user's other rules, which is WriterVersion ([Rules §9.1](Rules.md#91-version-words)). Below 1000000 a rule's strings are ANSI, so the letters are lost when Outlook saves the rule. Later versions raise the new rule to 1000000.

**Checked.** Each version's own functions read a server rule whose name and words had such letters, with WriterVersion 980413 and 1000000. With 1000000, no version lost any.

**Evidence.** [Decompilation §22.23](Decompilation.md#2223-the-same-server-rules-in-every-version).

## 62. Outlook 2002 to 2016 turn off a rule from a newer Outlook

**What goes wrong.** A rule that a newer Outlook made is turned off when the older Outlook uploads the rules to the Exchange server. It is then off in the newer Outlook too. Outlook shows no message.

**Versions.** Outlook 2002–2016. Outlook 2019–2024 and Microsoft 365 leave the rule on.

**What to do.** Use only one version of Outlook with a mailbox, or turn the rule on again in the newer version. A program that writes rules for an older Outlook SHOULD give each rule the lowest version its elements allow ([Rules §9.2](Rules.md#92-a-rules-own-version)).

**How it happens.** Outlook keeps a rule that is newer than itself without reading its elements ([Rules §5.5](Rules.md#55-rules-from-newer-versions)), so it can't build a server rule from it. It treats the rule as one that failed to upload, which it turns off.

* A rule that already has a server copy stays on, and its copy gets a new sequence.
* No version studied writes a rule newer than `0x140000`. So only Outlook 2002, 2003 and 2007 can meet such a rule from another Outlook.

**Checked.** Each version's own functions loaded a newer rule beside one of its own, uploaded both to a model of the server and saved them. Loading and saving without the upload left the rule on.

**Evidence.** [Decompilation §22.24](Decompilation.md#2224-uploading-rules-in-every-version).

## 63. Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId

**What goes wrong.** Only one of the two rules is on the Exchange server after an upload. Outlook still shows both as on, and doesn't say that one is missing.

**Versions.** Outlook 2002–2016. Outlook 2019–2024 and Microsoft 365 upload the second one as a new rule with a new ServerRuleId.

**What to do.** A program that writes a rules file SHOULD set ServerRuleId to `0`, or to a different number for each rule.

**How it happens.** Outlook finds the server copy of each rule by its ServerRuleId ([Server rules §2.3](ServerRules.md#23-recording-the-upload)). Both rules find the same copy, so the second is written over the first.

It wasn't checked whether Outlook itself can give two rules the same number.

**Checked.** Each version's own functions uploaded two such rules to a model of the server that had a copy of the first.

**Evidence.** [Decompilation §22.24](Decompilation.md#2224-uploading-rules-in-every-version).

## 64. Outlook 97 and 98 crash reading a server rule that joins a sender's name with another test

**What goes wrong.** Outlook closes while it reads the server's rules, after the user chooses Server in the conflict dialog. It happens each time, so the user can't take the server's rules.

**Versions.** Outlook 97 and 98. Outlook 2000 and later leave the condition out ([§51](#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).

**What to do.** A client that writes rules with provider `RuleOrganizer` SHOULD NOT join a test of `PR_SENDER_NAME` with a test of another property in a `RES_OR`.

**How it happens.** The rule has a `RES_OR` that starts with a `RES_CONTENT` test of `PR_SENDER_NAME` (`0x0C1A001E`), followed by a test whose value isn't a text, such as the importance.

Outlook makes one "from" condition of such a `RES_OR`, and takes the value of every test in it as a sender's name. A number isn't the address of a text, so reading it ends Outlook with an access violation.

When the other test has a text, Outlook doesn't crash but changes the rule. "From Kim, or with budget in the subject" becomes "from Kim or budget".

**Checked.** Outlook 97 and 98 were started with such rules on a model of an Exchange server. Outlook 2000 and later were given the same rules by calling their functions.

**Evidence.** [Decompilation §22.23](Decompilation.md#2223-the-same-server-rules-in-every-version).

## 65. Outlook 98 still reminds of a message whose flag a rule cleared

**What goes wrong.** A flagged message arrives with a reminder, and a rule with "clear the Message Flag" ([`0x0132`](Elements/0x0132.md)) runs on it. The flag goes, but Outlook still shows the reminder when it is due.

**Versions.** Outlook 98 only. The rules of every other version turn the reminder off.

**What to do.** A program that runs rules should set `PidLidReminderSet` (`0x8503`) to false when it clears a flag.

**How it happens.** Outlook 98 looks up the IDs of six named properties and leaves the name of the last one out. So it uses the wrong ID for two of them:

| What it means to write | Where it goes |
|---|---|
| `PidLidReminderSet` (`0x8503`), whether there is a reminder | A property of `PSETID_Common` with the number `0` |
| `PidLidReminderSignalTime` (`0x8560`), when to show it | `PidLidReminderSet`, as a time |

"Clear the Message Flag" writes false to the property with the number `0`, and leaves `PidLidReminderSet` true.

"Flag message for *action in a number of days*" ([`0x0131`](Elements/0x0131.md#running)) has the same mistake. Outlook 98 still shows the reminder of a message that its own rule flagged. Its rules can also clear that reminder.

**Checked.** Outlook 97 and 98 were started with four messages, one in each run. The clock was then moved on by three days:

| Message | Outlook 97 | Outlook 98 |
|---|---|---|
| A rule flags it | Shows the reminder | Shows the reminder |
| A rule flags it, and the next one clears the flag | No reminder | No reminder |
| It arrives with a reminder | Shows the reminder | Shows the reminder |
| It arrives with a reminder, and a rule clears the flag | No reminder | Shows the reminder |

In each case the message was in the search folder "Reminders" when a reminder followed, and not in it otherwise. The Office Assistant showed the reminder in its balloon. In Outlook 2000 and later, the rules' own functions were called, and `PidLidReminderSet` became false.

**Evidence.** [Decompilation §22.29](Decompilation.md#2229-conditions-and-actions-in-outlook-97-and-98).

## 66. Outlook 98 and 2000 lose parts of the Outlook Express rules that they import

**What goes wrong.** Some rules come in from Outlook Express with less than they had ([Import](Import.md)), and Outlook says that the import succeeded:

| Rule | Version | What becomes of it |
|---|---|---|
| A reply, from Outlook Express 4 | Outlook 98 | The rule never sends a reply, and nothing is shown |
| Addresses with a comma between them, from Outlook Express 4 | Outlook 98 | The comma becomes part of the address: "a@x.com, b@x.com" gives "a@x.com," and "b@x.com" |
| Several words in one criterion, from Outlook Express 5 | Outlook 2000 | Only the first word is saved |

**Versions.** Outlook 98 and 2000, as in the table. Outlook 2002 and later import these rules whole.

**What to do.** Nothing in the file shows what was lost. A reply (`0x012F`) whose path ends in `.eml` probably came from this import.

**How it happens.**

* **The reply.** Outlook 98 stores the path of Outlook Express's own reply file. When the rule runs, it opens that file as a template, which it isn't.
* **The comma.** Outlook 98 separates the addresses only at spaces.
* **The words.** Outlook 2000 keeps its rules in Outlook 98's format until a rule needs its own, and an element in that format has one text. The import doesn't notice that a rule with several words needs the newer format. When the rules are already in the newer format, every word is saved.

**Checked.** The imports of both versions were run with Outlook Express 4 rules in the registry, and Outlook 2000's with Outlook Express 5 rules from a model of its rules manager. The imported reply was then run on a message in Outlook 98. The same rule with a real template sent its reply.

**Evidence.** [Decompilation §22.30](Decompilation.md#2230-outlook-express-rules-in-outlook-98-and-2000).

## 67. Outlook 98 loses its own rule on words in the sender's address

**What goes wrong.** The user picks Server when Outlook asks which rules to keep ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). Outlook 98 then leaves out each rule with "with *specific words* in the sender's address" ([`0x00E6`](Elements/0x00E6.md)) or its exception, `0x0212`. It shows no message.

**Versions.** Outlook 98 only. Outlook 97 and 2000 upload the same condition and read it back.

**What to do.** Nothing in the rules file shows that a rule was lost.

**How it happens.** Outlook 98 uploads the condition as two tests, joined with "and":

* the type of the sender's address, `PR_SENDER_ADDRTYPE` (`0x0C1E001E`), equals `SMTP`;
* the sender's search key, `PR_SENDER_SEARCH_KEY` (`0x0C1D0102`), contains the word.

When it reads the rule back, it has no element for the first test, and it leaves out a rule with a test that it doesn't know. The rules after it are read.

This happens to a rule that the server can run by itself. A rule with a client-only part keeps a copy of itself on the server ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)), and comes back whole.

**Checked.** Outlook 97 and 98 were started with a model of an Exchange server. Outlook uploaded a rule with the condition, started again with another rule, and read the server's rules after Server. The rule came back in Outlook 97 and not in Outlook 98. A rule on words in the subject came back in both. In Outlook 2000, its own functions that upload and read rules were called.

**Evidence.** [Decompilation §22.31](Decompilation.md#2231-server-rules-in-outlook-97-98-and-2000).

## 68. Outlook 98 to 2016 crash on a server rule with long provider data

**What goes wrong.** Outlook ends with an access violation while it reads the server's rules, when one of them has more provider data than Outlook writes. The user sees this after choosing Server when Outlook asks which rules to keep ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). Outlook 98, 2000 and 2002 also end when they convert such a rule of the Inbox Assistant.

**Versions.** Outlook 98 to 2016.

**What to do.** Provider data with version `1` SHOULD be at most `0x1C` bytes long ([Server rules §2.1](ServerRules.md#21-provider-data)). Outlook never writes more, so the rule has to come from another program that uses Outlook's provider name.

**How it happens.** In provider data with version `1`, the rule's Flags are the 4 bytes at offset `0x18`. These versions copy everything from there to the end of the data into a 4-byte variable, and overwrite what is stored after it.

**By version.** The data had the Flags and then other bytes. Each version read a rule with only the 4 bytes of Flags correctly, and one with 512 bytes ended every version in the table. These are the lengths that were tried in between:

| Version | Longest that did no visible harm | Shortest that ended Outlook |
|---|---|---|
| Outlook 98 | 32 bytes | 64 bytes |
| Outlook 2000 | 16 bytes | 24 bytes |
| Outlook 2002 and 2003 | 8 bytes | 12 bytes |
| Outlook 2007 and 2010 | 4 bytes | 5 bytes |
| Outlook 2013 | 32 bytes | 64 bytes |
| Outlook 2016 | 64 bytes | 128 bytes |

Outlook 97 doesn't read the Flags. Outlook 2019 and later copy at most 4 bytes.

**When they convert an Inbox Assistant rule**, the length matters in three versions:

| Version | Up to 28 bytes | 29 to 40 bytes | 64 bytes and more |
|---|---|---|---|
| Outlook 97, 2003 and 2007 | Converts the rule | Converts the rule | Converts the rule |
| Outlook 98 and 2000 | Converts the rule | Converts the rule | Ends |
| Outlook 2002 | Converts the rule | Turns the rule off. At 40 bytes the rule has no condition and no action | Ends |

**Checked.** Each version's own function that reads the server's rules was run on a model of the server's rules table.

**Evidence.** [Decompilation §22.32](Decompilation.md#2232-more-server-rules-in-every-version), [§22.109](Decompilation.md#22109-converting-the-inbox-assistants-rules-in-outlook-97-to-2007).

## 69. Outlook 2000 and later lose a form that isn't installed when they read their own rule back

**What goes wrong.** A rule with "uses the *form name* form" ([`0x00E4`](Elements/0x00E4.md)) loses the form's name when Outlook reads the rule back from the server on a computer where that form isn't installed. The rule stays on, and no message is shown. It then applies to no message at all.

**Versions.** Outlook 2000–2024 and Microsoft 365. Outlook 97 and 98 keep the form.

**What to do.** A `0x00E4` with no value can be a rule that lost its form in this way. Nothing in the file says which form it was.

**How it happens.** The server holds only the form's message class. Outlook looks the class up among the forms on the computer to get the form's name:

* When none of the rule's forms is installed, the condition has no value.
* When some are, the condition keeps those and leaves out the others.

Outlook 97 and 98 also store the form's name on the server, as a second test ([Server rules §3](ServerRules.md#3-server-forms-of-elements)).

A rule with a part that needs Outlook keeps a copy of itself on the server, and comes back whole ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

**Checked.** Each version's own function read server rules with one and with two message classes, with the forms installed and without them. Rules with this condition and no value were then run on messages, and matched none.

**Evidence.** [Decompilation §22.32](Decompilation.md#2232-more-server-rules-in-every-version).

## 70. Outlook 97 to 2019 crash uploading a person with a search key and no entry ID

**What goes wrong.** Outlook ends when it uploads a rule about a person whose address has a `PR_SEARCH_KEY` (`0x300B0102`) and no `PR_ENTRYID` (`0x0FFF0102`). This applies to "from *people or public group*" ([`0x00CB`](Elements/0x00CB.md)) and "sent to *people or public group*" ([`0x00CC`](Elements/0x00CC.md)).

**Versions.** Outlook 97 to 2019. Outlook 2021, 2024 and Microsoft 365 test the person's name instead.

**What to do.** An address in one of these conditions MUST have `PR_ENTRYID` when it has `PR_SEARCH_KEY`. Outlook always writes both.

**How it happens.** Outlook puts the entry ID into the comment beside the test of the search key ([Server rules §3](ServerRules.md#3-server-forms-of-elements)). It doesn't check that the address has one:

* Outlook 97 to 2010 read through a null pointer, and the access violation ends them.
* Outlook 2013, 2016 and 2019 call a function of Office's library that notices the missing data and ends the program itself.

**Checked.** Each version's own upload was run on a rule with such an address in each of the two conditions. An address with neither property was uploaded as a test of the name in every version.

**Evidence.** [Decompilation §22.32](Decompilation.md#2232-more-server-rules-in-every-version).

## 71. Outlook 98 and 2000 move the date span when they read their own rule back

**What goes wrong.** The dates in "received *in a specific date span*" ([`0x00E1`](Elements/0x00E1.md)) change when Outlook reads the rule back from the server. They move by the computer's offset from UTC. On a computer at UTC−5, "after 1 March 23:59" becomes "after 2 March 04:59".

**Versions.** Outlook 98 and 2000. Outlook 97, and Outlook 2002 and later, get the right time.

**What to do.** Nothing in the file shows that the dates have moved. A date from Outlook 98 or 2000 that isn't at 23:59 or 00:00 can come from this.

**How it happens.** Every version converts the dates from local time to UTC when it uploads the rule. These two versions don't convert them back. If the rule is then uploaded again, the dates are converted a second time, so the server's copy moves too.

A rule with a part that needs Outlook keeps a copy of itself on the server, and its dates stay as they were ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

**Checked.** Each version's own function read a server rule with a date, with the computer's time zone set to UTC, UTC−5 and UTC+5:30.

**Evidence.** [Decompilation §22.32](Decompilation.md#2232-more-server-rules-in-every-version).

## 72. A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules

**What goes wrong.** A rule that needs Outlook has a copy of itself in the server rule ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). When that copy is cut short, Outlook doesn't read the rules after it:

| Version | What the user sees | Rules that are left |
|---|---|---|
| Outlook 97 | "An attempt was made to access  past its end.", " has a bad format." or " contained an unexpected object.", and then a Rules Wizard window that lists no rules, not even the user's own | OK saves the user's own rules and those read before the damaged one, and turns them off. Cancel changes nothing |
| Outlook 98 and 2000 | Nothing, although they contain the message below | Every rule but the damaged one. OK saves those |
| Outlook 2002–2024 and Microsoft 365 | "There was an error reading the rules from the server. …" | Those read before the damaged one, and an empty rule that is on |

From Outlook 2002, OK writes nothing if the user hasn't changed a rule. After a change, it does this:

* **Outlook 2002–2016** save the rules in the window and take the others off the server. So the rules after the damaged one are lost in both places. The damaged rule is saved without conditions or actions, and isn't uploaded.
* **Outlook 2019–2024 and Microsoft 365** say "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated." They turn off the damaged rule in Outlook's own copy, which no longer has the rules after it. The server keeps the damaged rule and those after it.

**Versions.** Outlook 97, and Outlook 2002–2024 and Microsoft 365. Outlook 98 and 2000 leave the damaged rule out and go on.

**What to do.** A program that copies rules between mailboxes MUST copy the whole of `PR_RULE_PROVIDER_DATA` and of the deferred action's data. If Outlook shows one of these messages, click Cancel, which changes nothing. If Outlook's own copy has the rules, open the window again and answer Client in the conflict question. OK then writes a whole copy of each rule to the server.

**How it happens.** Outlook 97 reads the copy as it reads a rules file. The error leaves the whole reading, and Outlook's window shows the general message for a file that ends too early. The message has a gap where the file's name would be, because no file is being read.

In Outlook 97, a copy that ends exactly between two numbers can also end Outlook with an access violation, or be read as a rule with fewer elements ([§18](#18-outlook-97-reads-past-the-end-of-a-rules-file)).

**Checked.** Every version was run with a model of an Exchange server that held three rules, the second with its copy cut. The user answered Server in the conflict question, and then clicked OK, clicked Cancel, or turned off the first rule and clicked OK.

**Evidence.** [Decompilation §22.32](Decompilation.md#2232-more-server-rules-in-every-version) and [§22.88](Decompilation.md#2288-damaged-files-names-and-server-rules-in-the-rules-window).

## 73. Outlook 97 to Microsoft 365 crash running a rule that lacks a value

**What goes wrong.** Outlook ends with an access violation when mail arrives and a rule has one of the conditions or actions below without its value.

**Versions.** Outlook 97–2024 and Microsoft 365, each with the elements in the tables.

**What to do.** Every element that has a parameter SHOULD be written with it ([Rules §5.3](Rules.md#53-element)). A rule that lacks one SHOULD be turned off.

**How it happens.** Outlook reads the value without checking that it is there. Outlook 97 to 2002 save such a rule turned on, with no message, when it comes from an imported file. Later versions turn it off at OK ([Rules Wizard §3.1](RulesWizard.md#31-missing-values-and-run-rules-now)). Uploading such a rule ends Outlook too ([§24](#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)).

**Conditions, and their exceptions:**

| Element | Versions that end |
|---|---|
| `0x00CB`, `0x00CC` (people), `0x00D2` (importance), `0x00D3` (sensitivity), `0x00D7` (category), `0x00E0` (size), `0x00E1` (dates) | Every version |
| `0x00CD`, `0x00CE`, `0x00CF` (words), `0x00E4` (form) | Outlook 97 and 98 |
| `0x00E5`, `0x00E6` (words in an address) | Outlook 97 to 2000 |
| `0x00E8` (words in the header) | Outlook 98 and 2000 |
| `0x00ED` (relevance) | Outlook 2000 to 2010 |
| `0x00EF` (this computer), `0x00F0` (Address Book) | Outlook 2002 and later |

**Actions:**

| Element | Versions that end |
|---|---|
| `0x012E` (forward), `0x0130` (alert), `0x0131` (flag), `0x0133` (category), `0x0137` (importance), `0x0138` (sensitivity), `0x013C` (Cc), `0x013E` (defer) | Every version |
| `0x0147` (forward as attachment) | Outlook 2000 and later |
| `0x012C` (move), `0x0139` (copy) | Outlook 97 to 2002 |
| `0x012F` (reply), `0x0146` (server reply) | Outlook 2013 and later |
| `0x013F` (custom action) | Outlook 97 to 2010 |
| `0x0145` (relevance) | Outlook 2003 to 2010 |
| `0x0153` (retention policy) | Outlook 2010 and later |

**Every other element without its value** does no harm:

* A condition matches no message, and an exception lets every message through. The one difference is `0x00E9` ("from senders on my *Exception List*"), which matches every message in Outlook 98 to 2002.
* An action changes nothing, and most are listed in Rules in Error ([Running §5](Running.md#5-errors)).

**Checked.** Outlook 97 and 98 were started, imported a rule with no importance or no words, saved it, and ended when the first message arrived. The same rule with its value ran as usual. Every element was then tried on messages with each version's own functions, and nothing in those functions caught the access violation.

**Evidence.** [Decompilation §22.33](Decompilation.md#2233-rules-that-lack-a-value-on-a-message).

## 74. Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read

**What goes wrong.** Outlook reads a server rule whose name is longer than 65,535 characters, and saves its rules. The next time it loads them, it refuses them or gets rules with the wrong contents.

**Versions.** Outlook 98, 2000, 2002, 2003 and 2007.

**What to do.** A program that writes rules to the server SHOULD keep `PR_RULE_NAME` well below 65,536 characters. The Rules Wizard itself takes 256.

**How it happens.** The length of a string has two bytes in these versions ([Rules §2.2](Rules.md#22-string)). Outlook writes the low 16 bits of the real length and then every character, so whatever reads the rules takes the rest of the name for other fields. A name of 70,000 characters gets the length 4,464.

**By version:**

| Version | A server rule's name of 65,536 characters or more |
|---|---|
| Outlook 97 | Saved with a 4-byte length, and read again |
| Outlook 98, 2000 and 2002 | Saved with the wrong length. The rules are refused when they are loaded |
| Outlook 2003 and 2007 | Saved with the wrong length. The rules load without an error, but have other contents |
| Outlook 2010–2024 and Microsoft 365 | Cut to 65,535 characters |

**Checked.** Each version's own functions read a server rule with names of 300, 65,535, 65,536 and 70,000 characters, saved the rules and loaded them again. The programs weren't started for this, so what the user is shown is not known.

**Evidence.** [Decompilation §22.35](Decompilation.md#2235-long-strings-and-large-counts).

## 75. Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails

**What goes wrong.** Outlook asks the address book about a message's recipients before it tests a condition on them. If the address book returns an error, the first such condition of the run gets a wrong result. In Outlook 97, 98 and 2000, "where my name is not in the To box" then matches every message.

**Versions.** Outlook 97 to Microsoft 365.

**What to do.** Nothing in the rules helps. The next message is tested correctly once the address book works again.

**How it happens.** Outlook reads the message's recipients and calls `IAddrBook::PrepareRecips` ([Running §3.2](Running.md#32-what-outlook-reads-for-the-tests)). When the call fails, the test ends as if there were no recipients. Outlook keeps the rows it read, so the next condition on recipients in the same run uses them and gets the right result.

**By version.** This is what the first condition matches after the error:

| Condition | Outlook 97–2000 | Outlook 2002–2024 and Microsoft 365 |
|---|---|---|
| `0x00C8` ("where my name is in the To box") | No message | No message |
| `0x00C9` ("sent only to me") | No message | No message |
| `0x00CA` ("where my name is not in the To box") | Every message | No message |
| `0x00CC` ("sent to *people or public group*") | The right messages | The right messages |
| `0x00E2` ("where my name is in the Cc box") | The right messages | No message |
| `0x00E3` ("where my name is in the To or Cc box") | Only messages with the user in the Cc box | No message |
| `0x00E5` ("with *specific words* in the recipient's address") | No message | No message |

Each exception has the opposite result, so a rule with "except where my name is in the To box" runs on the messages it should leave alone.

**Checked.** Every version ran the seven conditions and their exceptions on four messages, with an address book that works and with one that returns an error. The error was made by the test. What makes a real address book fail here isn't known.

**Evidence.** [Decompilation §22.39](Decompilation.md#2239-the-order-of-the-tests-and-what-outlook-reads-for-them).

## 76. Outlook 97 can't import its own rules file, and can end

**What goes wrong.** Import Rules in Outlook 97 doesn't read the rules file that Outlook 97 itself keeps, for example one copied from another computer. It says "The file you are trying to import has an improper format. No rules were added." With some files Outlook ends with an access violation instead, and changes that weren't saved are lost.

**Versions.** Outlook 97. Outlook 98 and later import the file.

**What to do.** Use Export Rules in Outlook 97 to make a file for its Import Rules.

**How it happens.** An export of Outlook 97 holds only the rules and how many there are. Its own rules file also has a version and a header before them ([Rules §3.1](Rules.md#31-generations)). Import Rules reads every file as an export, so it takes the wrong bytes for the rules. It ended with a file whose only rule was on and had a name of four letters. Outlook 97 adds a tab to the name, which makes it five bytes long.

**Checked.** Outlook 97 was started, saved its rules, and imported the file it had saved. Files with one, two and three rules were refused. So were files with one rule whose name had three or five letters, and files whose only rule was off.

**Evidence.** [Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests).

## 77. Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000

**What goes wrong.** Export Rules writes a question mark for each letter that the computer's code page doesn't have, when the file is for Outlook 98 or Outlook 2000. On Windows with a Western European code page, a rule named "жук" is exported as "???". Outlook shows no message.

**Versions.** Outlook 2002–2024 and Microsoft 365.

**What to do.** Export with the first file type, "Rules Wizard rules (\*.rwz)", or for Outlook 2002. Both keep every letter. The first type writes an older format only for rules that were never upgraded ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

**How it happens.** The formats of Outlook 98 and 2000 hold text in the computer's ANSI code page ([Rules §2.2](Rules.md#22-string)). Windows replaces the letters that this code page doesn't have.

**Checked.** The rule was exported from each version's rules window in every file type. The names were lost in the types for Outlook 98 and 2000 and in no other. On code page 932, Japanese text was kept in every type.

**Evidence.** [Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server).

## 78. Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached

**What goes wrong.** The user changes a rule while Outlook can't open the server's rules, and clicks OK. Outlook saves the change in its own copy and shows no message. When the server is back, it can go on running the old rules.

**Versions.** Outlook 2002–2024 and Microsoft 365. From Outlook 2013 this happens only when the number of rules that are on stays the same.

**What to do.** Make another change once the server can be reached. It uploads every rule.

**How it happens.** Outlook doesn't record that the server is out of date, because these versions don't use ServerRulesOutOfDate ([Rules §4.4](Rules.md#44-server-settings)). At the next opening it compares its rules with the server's:

* **Outlook 2002–2010** find no difference, whatever the change was. A rule that the user turned off goes on running on the server.
* **Outlook 2013–2024 and Microsoft 365** compare how many rules are on. After one was turned off, they ask which rules to keep. After a change that keeps the number, such as a new order, they ask nothing.

After the user picks Client, Outlook 2019 uploads every rule and still says that rules "cannot be uploaded to Microsoft Exchange and have been deactivated". The rules are on the server, and none was turned off.

**Checked.** The server's rules couldn't be opened as the window opened, at OK, or both. One rule was turned off, and in another run two rules changed places. The window was then opened again with the server back, and OK was clicked.

**Evidence.** [Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server).

## 79. Outlook 2019 to Microsoft 365 don't say that the server refused a change

**What goes wrong.** The user changes a rule and clicks OK, and the Exchange server refuses the change. Outlook shows no message, and the server goes on running the rules as they were.

**Versions.** Outlook 2019–2024 and Microsoft 365. Outlook 2002–2016 show a message and turn every rule off ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).

**What to do.** Open the rules window again after a change, and check that the change is still there.

* ServerRule `1` in a file from these versions doesn't show that the server has the rule as it is in the file.

**How it happens.** After the upload, Outlook looks whether each rule is on the server. It finds the old copies there and takes the upload as done.

**By version.** The versions differ at the next opening:

* **Outlook 2019** asks which rules to keep.
* **Outlook 2021–2024 and Microsoft 365** ask nothing and take the server's rules, so the change is undone. A rule that the user turned off is on again.

When the server refuses the first upload, it has no old copies. Every version then shows the message and turns the rules off.

**Checked.** Three rules were uploaded. One was then turned off while the server refused every change, and the window was opened again.

**Evidence.** [Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server).

## 80. Outlook 2000 to Microsoft 365 take a reply template that isn't there

**What goes wrong.** The user types a template's path in "Select a Reply Template". Outlook takes the path without a word when there is no such file. When its folder doesn't exist either, Outlook says "Directory change failed. Defaulting to previous directory." and closes the dialog. The rule then has a path that the user didn't type, a file with that name in the user's own folder of templates.

**Versions.** Outlook 2000–2024 and Microsoft 365. Outlook 97 and 98 don't take a file that doesn't exist.

**What to do.** Look at the template's path in the rule's description after choosing it.

**How it happens.** The dialog opens the folder of the typed path. When that fails, it stays in the folder it had, `%APPDATA%\Microsoft\Templates`, and puts the typed file name after it.

**Checked.** `C:\MINE\Reply.oft` was typed in every version, with the file there, with only the folder there, and with neither.

**Evidence.** [Decompilation §22.43](Decompilation.md#2243-the-dialog-for-a-reply-template).

## 81. Outlook 2000 and 2002 undo changes to the Large Message Rule

**What goes wrong.** The user gives the "Large Message Rule" an upper size or another message in the Rules Wizard. Later the user changes a setting in the "Download Options" dialog. Outlook puts back the upper size of 999999 KB and its own message, and doesn't say so.

**Versions.** Outlook 2000 and 2002. The other versions don't have the dialog ([Storage §2.4](Storage.md#24-the-download-options-rule)).

**What to do.** Make every change to the rule in the Rules Wizard, or look at the rule again after using the dialog.

**How it happens.** The dialog has no boxes for these two values. It locks itself when the rule has an element that it doesn't know, but it doesn't compare the values of the elements that it does know. When a setting has changed, OK writes all the elements again.

**Checked.** A rule for messages of 200 to 300 KB with its own message was opened in both versions, and the size changed to 250.

**Evidence.** [Decompilation §22.45](Decompilation.md#2245-the-download-options-dialog).

## 82. Outlook 2021 and later show no rules while the server can't be reached

**What goes wrong.** An Exchange mailbox has a rule that is turned off. While the server can't be reached, or Outlook works offline, "Rules and Alerts" lists no rules at all, and Outlook doesn't say why.

**Versions.** Outlook 2021, 2024 and Microsoft 365. Outlook 2019 does this only when a feature that is off by default is on.

**What to do.** Don't make new rules in the empty window. The rules come back when the server can be reached.

If a rule was made there, the next opening asks which set of rules to keep. Answer "Server", and make the new rule again. "Client" keeps only the new rule, and OK then removes the others from the server.

**How it happens.** When a rule that is off goes to the server, Outlook deletes its usual rules message and keeps only the `ClientRules` message ([Storage §1.1](Storage.md#11-the-clientrules-message)). The window doesn't load that message by itself: it takes the server's rules, and only adds those that the server can't hold. Without the server there is nothing to show.

**Checked.** The window was opened with only the `ClientRules` message in the store, with the server's rules out of reach, and with Outlook working offline. OK changed nothing.

**Evidence.** [Decompilation §22.46](Decompilation.md#2246-the-rules-message-in-every-version).

## 83. Outlook 97 ends when a long export doesn't fit on the disk

**What goes wrong.** The user exports rules that take more than 4,096 bytes, and the disk fills up before the last part is written. Outlook ends with "Runtime Error! … abnormal program termination". Changes made in the Rules Wizard window since it opened are lost.

**Versions.** Outlook 97. Later versions show a message and keep the window open ([§27](#27-export-rules-and-import-rules-misreport-file-errors)).

**What to do.** Export to a disk with enough space.

**How it happens.** Export Rules writes 4,096 bytes at a time.

1. A write in the middle of the export fails, and Outlook raises an exception.
2. While Outlook handles it, the object that writes the file tries to write the same part again. That raises a second exception.
3. The C++ run-time ends a program that raises an exception at that point.

When only the last part doesn't fit, there is no second try, and Outlook shows its message.

**Checked.** Outlook 97 exported 41 rules with long names to a disk with no space, and to one with room for 4,096 bytes. It ended both times. With 17 rules, whose export needs two parts, it showed the message. The other versions were run with the same rules.

**Evidence.** [Decompilation §22.49](Decompilation.md#2249-exports-update-now-and-the-computers-id).

## 84. Update Now in Outlook 97 uploads a rule's state from before the space bar

**What goes wrong.** The user turns a rule on or off with the space bar, and then clicks Options and Update Now. Outlook 97 uploads the rules as if the key hadn't been pressed. A rule that was just turned off goes to the server and runs there. One that was turned off and on again is missing there.

**Versions.** Outlook 97. Outlook 98 and 2000 upload the new state. Later versions have no Update Now.

**What to do.** Turn the rule on or off with a click on its box, or click the window's OK before using Update Now.

**How it happens.** The space bar changes the tick in the list. The window copies the tick to the rule only when the list reports that a rule was selected, and a click does that. OK and Export Rules read every tick again, so they aren't affected.

**Checked.** A rule was turned off, and off and on again, with the space bar and with clicks, in Outlook 97, 98 and 2000. Update Now followed each time.

**Evidence.** [Decompilation §22.49](Decompilation.md#2249-exports-update-now-and-the-computers-id).

## 85. Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed

**What goes wrong.** A rule has the condition "uses the *form name* form" (`0x00E4`) or its exception (`0x0210`), and one of its forms isn't installed on this computer. The user clicks the form's name to look at it, and then clicks Close. That form is gone from the rule. If it was the only one, the value isn't set any more.

**Versions.** Outlook 2000 to 2024 and Microsoft 365. Outlook 97 and 98 have another dialog, which never shows the rule's form.

**What to do.** Leave the dialog with Escape, which keeps the forms. A program that reads rules can find a rule with fewer forms than its user chose.

**How it happens.** The dialog lists the forms that the forms registry knows. It says nothing about the others. Close then takes the list as the new value.

**Checked.** A rule for a form that isn't installed, alone and beside one that is, was opened in the dialog in each of these versions. Close dropped the form each time, and Escape kept it.

**Evidence.** [Decompilation §22.54](Decompilation.md#2254-choosing-forms).

## 86. Outlook 2002 garbles the names of custom actions and can end

**What goes wrong.** The "Select Custom Action" dialog shows the wrong name for each action whose name has two letters or more. The start of the name is followed by the action's registration, as in "Print it4.0;C:\RULEACT.DLL;3" for "Print it". OK can store that name in the rule, and a Location with wrong letters in it. In one test, Cancel left a wrong letter in the Location that the rule already had. With two actions registered, Outlook ended when the second one was chosen.

**Versions.** Outlook 2002. The other versions with this dialog, Outlook 97 to 2000 and 2003 to 2010, show the names as they are.

**What to do.** Don't rely on the Name and the Location in a "perform *a custom action*" rule (`0x013F`) that Outlook 2002 made.

**How it happens.** Outlook 2002 reserves one byte for each letter of the longest name, and one more. Windows writes the name in UTF-16, which takes two bytes for each letter. So the name runs into the memory behind it. In the test, that memory was the place for the action's registration. Windows wrote the registration after the name and so replaced the name's end.

**Checked.** Outlook 2002's own functions were run with names of one, eight and 33 letters, and with one and two actions. The name of one letter was right. When the test doubled the size that Outlook reserves, all names and stored values were right, also with two actions. The same tests were run in the other six versions.

**Evidence.** [Decompilation §22.55](Decompilation.md#2255-choosing-a-custom-action).

## 87. Outlook 97 can store another action's DLL for a custom action

**What goes wrong.** The user chooses an action in the "Select Custom Action" dialog. The rule gets that action's name and the registration of another action. When the rule runs, it runs the other action. This needs two registered actions whose order in the registry isn't the order of their names.

**Versions.** Outlook 97. Outlook 98 to 2010 store the action that the user chose.

**What to do.** A program that reads a "perform *a custom action*" rule (`0x013F`) from Outlook 97 should trust the Location, which is what Outlook 97 runs, and not the Name.

**How it happens.** The dialog's list sorts the names. Outlook 97 keeps the registrations in a separate list, in the order in which the registry gives them. When the user chooses the third name, it takes the third registration. Setup registers AddSenderToContacts first, so an action whose name comes before it in the alphabet is enough.

**Checked.** Two actions, "Archive it" and "Print it", were registered in both orders, beside AddSenderToContacts, in each version from Outlook 97 to 2010. With "Print it" registered first, Outlook 97 stored it with Archive it's DLL.

**Evidence.** [Decompilation §22.55](Decompilation.md#2255-choosing-a-custom-action).

## 88. Outlook 98 does nothing with an export or import path of 130 characters or more

**What goes wrong.** The user picks a file whose whole path has 130 characters or more, and clicks Save or Open. The file dialog closes and nothing else happens. Export Rules writes no file, Import Rules adds no rules, and Outlook shows no message. In the same way, the action "play *a sound*" (`0x0136`) keeps the sound that it had.

**Versions.** Outlook 98. The other versions take 255 characters or more ([Rules Wizard §3.3](RulesWizard.md#33-export-rules-and-import-rules-by-version)).

**What to do.** Keep the path of a file for Outlook 98 below 130 characters.

**How it happens.** Outlook 98 reserves 260 bytes for the path and asks Office's file dialog for it in UTF-16, where each character takes two bytes. The dialog refuses a path that doesn't fit. Outlook then treats the dialog as if the user had cancelled it.

The function that does this serves most of Outlook 98's file dialogs. The three here were run. That the others have the same limit was read from the code.

**Checked.** Export Rules and Import Rules were run with paths of 129, 130, 255, 256, 259 and 260 characters in every version. Outlook 98 used the one of 129 characters. For an export with 256 or more, Office's dialog itself says that the path is too long. A sound was chosen with paths of 129, 130 and 255 characters in every version.

**Evidence.** [Decompilation §22.56](Decompilation.md#2256-the-file-of-an-export-or-import) and [§22.57](Decompilation.md#2257-on-this-computer-only-and-the-files-of-a-sound-and-a-program).

## 89. Outlook 2003 and later take "on this computer only" out of a rule

**What goes wrong.** The user ticks the condition "on this computer only" (`0x00EF`, "on this machine only" up to Outlook 2007), and then chooses a folder to move messages to, or a person to forward them to. The condition is gone from the rule, and Outlook says nothing. The rule then runs on every computer where the user's rules are used.

**Versions.** Choosing a folder does this in Outlook 2003 to 2024 and Microsoft 365. Choosing people for "forward it to", "forward it as an attachment to", "redirect it to" or "Cc the message to" does it in Outlook 2007 to 2024 and Microsoft 365. Outlook 2002 keeps the condition.

**What to do.** Choose the folder and the people first, and tick the condition last. A program can't tell from a rule without the condition whether its user had ticked it.

**How it happens.** Outlook uses the same condition for its own purpose. It adds it to a rule that needs something on this computer, such as a folder in a file on its disk. Each time a folder or people are chosen, it works out whether the rule needs the condition, and adds it or takes it out. It doesn't look at who added it.

**Checked.** A rule with the condition was changed in the rules window of each version from Outlook 2002. Folders in the rules' own store and in another one were chosen, in Personal Folders and in mailboxes, and so were people with the address types `SMTP` and `MOBILE`. The condition was also ticked in a new rule in the wizard before "forward it to", and its tick was gone afterwards from Outlook 2007.

**Evidence.** [Decompilation §22.57](Decompilation.md#2257-on-this-computer-only-and-the-files-of-a-sound-and-a-program). [ProfileStampParameter](Parameters/ProfileStampParameter.md#what-adds-the-condition-and-takes-it-out) has what adds the condition and takes it out.

## 90. Create Rule can make a rule that never runs

**What goes wrong.** The user chooses Create Rule on a message and ticks "Play a selected sound", or in Outlook 2003 "Move e-mail to folder". Outlook says "The rule "Bob Jones" has been created.", but the rule never does anything. Running it at once from the same dialog does nothing either.

This happens when Outlook hasn't needed this computer's ID yet since it was started. Rules and Alerts then lists the rule with "(For other machine)" after its name, or "(For other computer)" from Outlook 2010.

**Versions.** Outlook 2003 to 2024 and Microsoft 365 for a sound, and Outlook 2003 for a folder in a Personal Folders file.

**What to do.**

* Open Rules and Alerts once before using Create Rule. That makes Outlook read the ID.
* To repair such a rule, open it with Change Rule, untick "on this computer only" (`0x00EF`) and tick it again.
* A program can find these rules: the 16 bytes of the condition's ID ([ProfileStampParameter](Parameters/ProfileStampParameter.md)) are all `0`.

**How it happens.** Outlook reads the computer's ID from the registry or the user's profile when it first needs it, and then keeps it in memory. Opening Rules and Alerts reads it, and so does testing a rule that has the condition ([When Outlook reads it](Elements/0x00EF.md#when-outlook-reads-it)). The dialog "Create Rule" doesn't. It copies the ID from memory into the new rule, and gets zeros. No computer has that ID, so the condition never matches.

Outlook 2007 reads the ID when a folder is chosen, so its move rules are right. Later versions don't add the condition to a move rule.

**Checked.** In each version, a rule with a sound and one with a folder were made from the dialog and run on the folder, once with the ID already read and once without. The sound was played and the message moved only when the rule had the ID. The repair was also done in each version.

**Evidence.** [Decompilation §22.61](Decompilation.md#2261-the-office-assistant-and-create-rule).

## 91. Outlook 98 doesn't forward a message that has no text

**What goes wrong.** A rule with "forward it to *people or public group*" (`0x012E`) runs on a message without a body. Outlook 98 sends nothing. No error is shown, the rule stays on, and its other actions and the rules below still run.

**Versions.** Outlook 98. Outlook 97 forwards such a message. Later versions weren't checked, because their forward runs only in a started Outlook.

**What to do.** A program that runs rules should forward these messages too. In Outlook 98, a rule on the Exchange server isn't affected, because the server forwards the message itself.

**How it happens.** Outlook 98 puts a header with the sender and the subject before the text, so it opens the original's `PR_BODY` (`0x1000001E`) to copy it. If the message doesn't have that property, opening it fails, and Outlook gives up the forward without reporting an error. A message whose `PR_BODY` is there but empty is forwarded.

**Checked.** Both versions were started, and a message without `PR_BODY` arrived from the Exchange server. Their own functions were also run on messages with no `PR_BODY` and with an empty one, with another action after the forward and another rule below.

**Evidence.** [Decompilation §22.69](Decompilation.md#2269-forwarded-text-in-outlook-97-and-98).

## 92. Outlook 2002 and later crash on an address value far outside its block

**What goes wrong.** An address list has a value whose offset is far outside its block. Outlook uses it as an address and ends with an access violation while it loads the rules. This happens for an imported file and for the rules in the user's own store, so with such rules the rules window can't be opened.

**Versions.** Which values do this depends on the version:

| Versions | Value | What happens |
|---|---|---|
| Outlook 97, 98 and 2000 | Any | The rules load, and can't be saved ([§16](#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block)) |
| Outlook 2002–2016 | A string or binary value that points at memory that isn't there | Crash |
| Outlook 2019–2024 and Microsoft 365 | A string that starts outside the block, if another property follows it in the list | Crash, unless there happens to be memory at the address that the offset gives |
| Outlook 2019–2024 and Microsoft 365 | A binary value, or a string in the last property | The rules are refused with `0x8004011B` |

**What to do.** Writers MUST keep every value inside its block. Readers SHOULD reject a file with such a value, and shouldn't pass it on to Outlook.

**How it happens.** Each string or binary value is stored as an offset into the block ([AddressParameter](Parameters/AddressParameter.md)), and MAPI turns the offsets into addresses.

* **Outlook 2002–2016** don't compare the offset with the size of the block. They then copy the value from an address that isn't there.
* **Outlook 2019 and later** have MAPI compare it. When a string starts outside the block, MAPI leaves the offset as it is and goes on. It returns the error only if no other property follows. Outlook sees no error and copies the string, with the offset as its address. Windows never gives a program the first 64 KB of memory, so an offset below `0x10000` always crashes.

**Checked.** Each version's own functions loaded rules in its own format, with offsets of `0x7000` and `0x60000000` for the name, the address type, the address and the search key. The rules window was opened with such rules in the store. Whether a started Outlook catches the access violation wasn't seen.

**Samples.** Each file has a rule for mail from one person, in version 1000000, with one offset changed to `0x7000`. Outlook 2019–2024 and Microsoft 365 crash when they import any of them:

* `Bugs/Bug_Outlook365_NameOutsideItsBlock.rwz`: the person's name.
* `Bugs/Bug_Outlook365_AddressTypeOutsideItsBlock.rwz`: the address type.
* `Bugs/Bug_Outlook365_EmailAddressOutsideItsBlock.rwz`: the address.

**Evidence.** [Decompilation §22.72](Decompilation.md#2272-damaged-address-lists).

## 93. Outlook 2002 loses a rule that was turned on or off with the space bar

**What goes wrong.** The user turns a rule on or off with the space bar in the Rules Wizard window, and then chooses another folder in the list at the top. Outlook doesn't ask whether to save, and the change is lost.

**Versions.** Outlook 2002. Earlier versions don't have the list of folders, and Outlook 2003 and later ask.

**What to do.** Turn the rule on or off with a click on its box, or click OK before choosing another folder.

**How it happens.** Outlook asks only if it has noted that something was changed. In Outlook 2002 a click on the box does that, and so does deleting a rule, but the space bar doesn't.

OK saves the rules either way, so a change made with the space bar is kept if the user closes the window with OK.

**Checked.** The window was opened in Outlook 2002–2024 and Microsoft 365 with two folders in the list. A rule was turned off with the space bar, turned off with the mouse, or deleted. Then the other folder was chosen, and the question was answered with Yes and with No.

**Evidence.** [Decompilation §22.79](Decompilation.md#2279-choosing-another-folder).

## 94. Outlook 2003 and later crash after Server when the server has fewer rules

**What goes wrong.** Another computer saves its rules while the rules window is open here. The user changes a rule and clicks OK or Apply, and Outlook asks which rules to keep. If the user picks Server and the server has fewer rules than the window had, Outlook can end with an access violation.

**Versions.** Outlook 2003–2024 and Microsoft 365. Outlook 2002 asks too, and doesn't crash. Outlook 97, 98 and 2000 don't ask at this point ([Server rules §6.2](ServerRules.md#62-when-outlook-asks)).

**What to do.** Click Cancel in the question and in the rules window, and open the window again. The question then comes before the window opens, and Server works. After a crash nothing has to be repaired, because Outlook has already saved the server's rules.

**How it happens.** Outlook replaces the window's rules with the server's, but keeps the number of the row that was selected. It then looks up the rule of that row to set the buttons. When the list has become too short to have that row, there is no rule, and Outlook reads from an address near 0.

So it depends on the row that was selected. With three rules in the window and two on the server:

| Selected rule | After Server |
|---|---|
| First or second | Works |
| Third | Outlook ends |

Outlook 2007 and 2010 usually have their own rule "Clear categories on mail (recommended)" in the first row. If the server doesn't have that rule, every other row counts as one further down.

**Checked.** The rules window was opened with three rules in every version from Outlook 2002. The server's rules were replaced by one, two and three others. Each of the three rules was turned off in turn, with OK and with Apply.

**Evidence.** [Decompilation §22.80](Decompilation.md#2280-two-computers-and-the-same-mailbox).

## 95. Outlook 2013 and later turn off a reply rule when they close during a run

**What goes wrong.** Outlook closes while its rules are running on a new message. If a rule with "reply using *a specific template*" is due, no reply is sent, and the rule is turned off as if the template couldn't be used.

**Versions.** Outlook 2013–2024 and Microsoft 365. "Have server reply using" does the same when Outlook runs it. Outlook 2010 makes the reply without its main thread, so closing doesn't affect it in this way.

**What to do.** Turn the rule on again in Rules and Alerts.

**How it happens.** Outlook runs the rules on one thread and has its main thread make the reply. When Outlook is closing, the main thread doesn't do it any more. For forwarding, printing, permanently deleting, scripts and the New Item Alert window, Outlook doesn't count that as an error. For a reply it does. It turns the rule off, and Rules in Error gets "Cannot reply to message."

**Checked.** A rule with each action was run in Outlook 2010 and later while Outlook's own functions were told that Outlook is closing. The reply rule was then off, and the rule below it still ran. When they were told that the reply had been made, the rule stayed on. Outlook itself wasn't started, so it wasn't seen whether the rule is still off the next time Outlook starts.

**Evidence.** [Decompilation §22.95](Decompilation.md#2295-actions-on-the-main-thread).

## 96. Turning a moderated folder off can leave its rules

**What goes wrong.** The user sets a public folder up as a moderated folder and clicks OK. Then, with the folder's Properties still open, they open the dialog again and turn it off. The reply template is removed, but the two rules stay on the server. New posts are still forwarded and deleted, although the dialog had been told to stop that.

**Versions.** Outlook 2002, 2003 and 2007. Outlook 97, 98 and 2000 remove the rules. Outlook 2010 and later don't have the dialog.

**What to do.** Close Properties and open it again. The dialog then shows the folder as moderated, and turning it off removes both rules.

**How it happens.** While Properties is open, Outlook keeps its own list of the folder's rules. The rules it has just saved don't have the server's rule IDs in that list, and it sends the server no request to delete them.

**Checked.** The folder was set up and turned off in one visit and in two visits, in Outlook 97 to 2007. After each OK the rules on the server were counted.

**Evidence.** [Decompilation §22.98](Decompilation.md#2298-the-folder-pages-and-moderated-folders).

## 97. An address with smtp: in small letters ends Outlook

**What goes wrong.** In the moderated folder dialog, the user picks an Exchange address in "Forward new items to". If the address has no entry that starts with `SMTP:` in capitals and has one that starts with `smtp:`, Outlook ends with an access violation at OK.

**Versions.** Outlook 97 to 2007. Outlook 2010 and later don't have the dialog.

**What to do.** Give the mailbox a primary SMTP address, which Exchange writes with `SMTP:` in capitals, or pick another address.

**How it happens.** The dialog refuses an address without any SMTP entry, but accepts `smtp:` in small letters. When it then writes the rules it has no address to use, and reads from address 0.

**Checked.** Addresses with `SMTP:`, with `smtp:` and with both were used in Outlook 97 to 2007. With both, Outlook used the one in capitals.

**Evidence.** [Decompilation §22.98](Decompilation.md#2298-the-folder-pages-and-moderated-folders).

## 98. The Exchange assistants delete rules they can't show

**What goes wrong.** Another program has written a rule in the Inbox Assistant's, Out of Office Assistant's or Folder Assistant's name, with a condition that the assistant can't show. The user opens the assistant's window to look at another rule and clicks OK. The rule is deleted from the server.

**Versions.** Outlook 98 and later. Outlook 97 keeps the rule, but its window can't be opened at all while the rule is on the server.

**What to do.** Click Cancel, which leaves the rule on the server. A program that writes rules for the assistants SHOULD use only the conditions that their dialogs write.

**How it happens.** The window reads every rule as it opens, and leaves out one that it can't show. It says "Some of your rules were corrupted and have been deleted. Check your rules and recreate any that are missing.", although the rule is still there. OK then removes it.

One condition is worse. A `RES_OR` whose second test is `RES_EXIST` or `RES_SIZE` ends Outlook as the window opens, in every version from Outlook 97.

**Checked.** A rule with each of 17 refused conditions was put between two others in all three windows. The rules on the server were read after OK and after Cancel. The conditions are listed in [Exchange assistants §4](ExchangeAssistants.md#reading-a-rule-back).

**Evidence.** [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 99. The Exchange assistants of Outlook 2013 and 2016 lose people's names

**What goes wrong.** A rule of the Out of Office Assistant or the Folder Assistant tests a sender or a recipient by name. The user opens it with Edit Rule. The From or Sent To box is empty, and OK writes the rule without the test, or with an empty one. The rule can then match messages from anyone.

**Versions.** Outlook 2013 and 2016. The other versions show the name and write it again.

**What to do.** Type the name again before clicking OK in Edit Rule, or click Cancel.

**How it happens.** The two boxes show a name that isn't linked to an address book entry as an empty text. This is a name that was typed and not found, one that another program wrote, or a person whose entry can no longer be opened.

* A name kept as text (`RES_CONTENT` on `PR_SENDER_NAME` or `PR_DISPLAY_NAME`) is dropped.
* A person whose entry can't be opened becomes a `RES_AND` with no tests, which every message passes. Outlook doesn't ask whether the rule should be for every message.

**Checked.** Rules with each kind of name were opened and saved with OK in every version.

**Evidence.** [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 100. Outlook 2003's Advanced dialog has no boxes for a form's texts and numbers

**What goes wrong.** In the assistants' Advanced dialog, the user picks a form and ticks one of its text or number properties. There is no box to type the value in. OK refuses the property with "field must be filled in" or "numeric value out of range", so the rule can't be made.

**Versions.** Only Outlook 2003.

**What to do.** Make the rule in another version, or test another property. Yes/no properties, dates and properties with a list of values work.

**How it happens.** The dialog shows the tick box and leaves out the box beside it.

**Checked.** Forms with a property of each type were picked in every version.

**Evidence.** [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 101. "Custom" gives a new delegate every right

**What goes wrong.** The user adds a delegate and picks Custom for one of the folders in Delegate Permissions. OK gives the delegate every right on that folder, more than Editor gives.

**Versions.** Outlook 97 to Microsoft 365.

**What to do.** Pick Reviewer, Author or Editor for a new delegate. Other rights can be set on the Permissions page of the folder's Properties.

**How it happens.** Custom stands for the rights that the delegate already has. A new delegate has none saved, and the page writes `0xFFFFFFFF` as `PidTagMemberRights` (`0x66730003`). For a delegate who was saved before, Custom keeps their rights, even after another role was picked in between.

**Checked.** The rights that OK writes were read in every version, for a new and a saved delegate. The server used for these runs kept the number as it came. What a real Exchange server does with the unknown bits wasn't checked.

**Evidence.** [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 102. Outlook 98 says it can't forward meeting messages when nothing is wrong

**What goes wrong.** The user adds a delegate who gets no copies of meeting messages, and clicks OK. Outlook says "Unable to forward meeting-related messages. There may be too many rules on the server. On the Tools menu, click Inbox Assistant or Rules Wizard, remove some rules, and then try again.  Unable to modify folder rule.", although there was nothing to forward or change.

**Versions.** Outlook 98, when the Inbox has no rules on the server. Outlook 97, 2000 and later show no message.

**What to do.** Ignore the message. The delegate and their permissions are saved.

**How it happens.** No delegate rule is needed, so Outlook 98 removes the old one, by the rule's ID. When there is no old one either, it reports a failure.

**Checked.** The page was run in every version, with and without a delegate who gets copies.

**Evidence.** [Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version).

## 103. Choosing a form with its own kind of list field ends Outlook 97 to 2007

**What goes wrong.** The user picks a form for a rule in Select Forms. If the form has a field with a list of values, and the field belongs to the form's own set of properties, Outlook ends with an access violation. The rule being made is lost.

**Versions.** Outlook 97 to 2007. Outlook 2010 and later read the form correctly.

**What to do.** A form's designer can put the field's properties in the public set (`PS_PUBLIC_STRINGS`), which every version reads.

**How it happens.** A field with a list of values has two named properties: one for the text, and one for the chosen value's number. A form's description gives the GUID of each as a fixed number for a well-known set, or as an offset. Outlook turns the offset of the second GUID into a wrong pointer, and reads from address `4` ([Exchange assistants §5](ExchangeAssistants.md#forms-libraries)).

**Checked.** The same form was installed and chosen in every version. A form whose field is in the public set was chosen as a control, and works in all of them.

**Evidence.** [Decompilation §22.100](Decompilation.md#22100-forms-libraries-in-every-version).

## 104. Outlook 2010 and later count a move on a full disk as made

**What goes wrong.** A rule moves a message to a Personal Folders file on a disk that is full. Outlook says that the move worked, although the message isn't in the file yet.

* **Outlook 2010** then removes the original. The only copy is in Outlook's memory. **[Inferred]** The message is lost if Outlook ends before there is room to write it.
* **Outlook 2013 and later** can't remove the original, so the message is in both folders. Rules in Error has "Cannot remove messages from the folder."

**Versions.** Outlook 2010 to Microsoft 365. In Outlook 97 to 2007 the move fails, the message stays where it was, and the rule is turned off and listed.

**What to do.** Keep room on the disk that holds the Personal Folders file.

**How it happens.** From Outlook 2010, Personal Folders keep what is written in memory for a while before they write it to the file. The rule's code is told that the copy worked, and goes on to remove the original.

**Checked.** A message with a body of 6,000,000 characters was moved and copied on a full disk in every one of these versions. The file didn't grow. What happens when Outlook then closes wasn't checked.

**Evidence.** [Decompilation §22.93](Decompilation.md#2293-moves-and-copies-that-the-folder-refuses).

## 105. Outlook 97 can delete mail for good that the server's rule only moved

**What goes wrong.** The server runs a "delete it" rule, which moves new mail to Deleted Items. Outlook 97 can then run the same rule on the message again. As the message is in Deleted Items by now, it is deleted for good.

**Versions.** Outlook 97. Outlook 98 and 2000 leave the message in Deleted Items.

**What to do.** After Update Now, close the Rules Wizard window with OK. After Client, change something in the list before you click OK, for example turn a rule off and on again. In a file, a rule that is on the server should have ServerRule `1` ([Rules §5.1](Rules.md#51-ruleheader)).

**How it happens.**

1. Outlook 97 uploads the rules, and keeps in memory that the server has them.
2. This isn't saved when the window is closed with Cancel after Update Now. It also isn't saved when the rules were uploaded as the window opened, or by the answer Client in a conflict, and nothing was changed, even after OK. ServerRule stays `0`.
3. New mail arrives, and the server's rule moves it to Deleted Items. The server tells Outlook about the new message there.
4. Outlook 97 runs every rule with ServerRule `0` on new mail, so "delete it" runs again. In Outlook 97, "delete it" on a message in Deleted Items deletes it, and no copy is left ([0x012D](Elements/0x012D.md#running)).

The third step depends on the server. MS-OXCNOTIF doesn't say whether a server announces new mail that a rule has moved to another folder. If it doesn't, Outlook 97 never runs the rule on that message.

**Checked.** Outlook 97, 98 and 2000 were run with a model of an Exchange server that does announce it. The same rule on a message that is in Deleted Items was also run in every version, and only Outlook 97 deleted the message for good.

**Evidence.** [Decompilation §22.102](Decompilation.md#22102-when-the-rules-are-uploaded) and [§22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules). [§7](#7-outlook-97-forwards-a-message-twice) has another effect of ServerRule `0`.

## 106. Outlook 97 to 2002 lose a copied rule that was never on the server

**What goes wrong.** The user copies a rule that is on the server while Outlook can't reach the server. Later the server is back, Outlook asks which rules to keep, and the user chooses Server. The copy is lost. A new rule made at the same time stays.

**Versions.** Outlook 97, 98, 2000 and 2002. From Outlook 2003, Server keeps none of Outlook's own rules ([Server rules §6.3](ServerRules.md#63-what-each-answer-does)).

**What to do.** Export the rules before you choose Server, or make a new rule instead of a copy.

**How it happens.** Server removes the rules whose ServerRule is `1`, because the server is meant to have them. Copy keeps the ServerRule of the original, although the copy was never uploaded. It is still `1` in the file after OK, as nothing could be uploaded.

**Checked.** Outlook 97, 98 and 2000 were started without the server, a rule was copied, and Outlook was started again with the server up. In Outlook 2002, the window was opened with a rule that was off and had ServerRule `1`, and Server was chosen. The copy's ServerRule was read in every version.

**Evidence.** [Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules).

## 107. Outlook 98 and 2000 don't upload a first rule that was made while the server was down

**What goes wrong.** The user makes their first rule while Outlook can't reach the server, clicks OK and closes Outlook. The rule isn't uploaded in later sessions, although the server is back and "Update Exchange server" is set to Automatically. Opening the Rules Wizard window and clicking OK doesn't upload it.

A rule that the server should run then doesn't run at all, because Outlook leaves such rules to the server.

**Versions.** Outlook 98 and 2000. Outlook 97 uploads the rule when the window next opens. For later versions, see [§78](#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached).

**What to do.** Change something in the window, for example turn a rule off and on again, and click OK. That uploads every rule.

**How it happens.**

1. OK without the server sets ServerRulesOutOfDate to `1`. It also saves ServerRule `0` for Outlook's own rule `#NET FOLDERS#`.
2. In the next session, Outlook loads the file and finds that this number doesn't match a mailbox that takes server rules. It corrects the number, and sets ServerRulesOutOfDate to `0` in memory.
3. The window then has no reason to upload the rules.

If some of the user's rules were uploaded before, Outlook asks which rules to keep instead, and Client uploads them all.

**Checked.** Outlook 97, 98 and 2000 were started without a rules file. A rule was made, the server was stopped, and OK was clicked. Outlook was then started again with the server up. The file was also tried with ServerRule `1` for `#NET FOLDERS#`, and then the rule was uploaded.

**Evidence.** [Decompilation §22.104](Decompilation.md#22104-when-the-server-goes-down-in-outlook-97-98-and-2000).

## 108. Outlook 2010 to 2019 upload an old forward rule without its address

**What goes wrong.** A rule that was made in Outlook 97, 98 or 2000 forwards messages to an internet address, such as bob@example.com. When Outlook 2010, 2013, 2016 or 2019 uploads the rule, the server gets the name `=SMTP:bob@example.com` without an address. Outlook shows no message.

The server then has no address to forward to. The same upload is used for "redirect it to" and "forward it as an attachment".

**Versions.** Outlook 2010 to 2019. Outlook 2002 to 2007 upload the whole address, and so do Outlook 2021, 2024 and Microsoft 365.

A person in the organisation's address book isn't affected. Neither is a rule whose address was chosen in Outlook 2002 or later.

**What to do.** Edit the rule in the Rules Wizard, choose the address again and click OK. The rule then has an entry ID in the newer form.

**How it happens.**

1. Outlook 97, 98 and 2000 give an internet address an entry ID with 8-bit strings. Outlook 2002 and later make one with UTF-16 strings.
2. Outlook 2010 and later keep the old entry ID when they load the rule, and pass it to the Exchange client unchanged.
3. During the upload, the client asks the address book for the person's properties. For the old kind of entry ID, the address book looks the address up on the server.
4. An address outside the organisation isn't found there. The address book then replaces the person's name with the text it looked for, and removes the address, the entry ID and the search key.

Outlook 2021 and later keep the person's own properties at step 4.

**Checked.** Every version from Outlook 2002 uploaded such a rule from its Rules and Alerts window. Each version's own Exchange client then wrote the rule to a model of an Exchange server, once for each kind of entry ID. It wasn't tried with a real Exchange server.

**Evidence.** [Decompilation §22.107](Decompilation.md#22107-the-recipients-of-a-forward-on-the-server).

## 109. Outlook 97, 98 and 2000 turn a server reply into one that needs Outlook

**What goes wrong.** A rule on the server answers mail with a template, and the server sends the reply itself, also while Outlook is closed. After Outlook 97, 98 or 2000 has read the rule from the server, Outlook sends the reply instead. Mail that arrives while Outlook is closed isn't answered until it is started. Outlook shows no message.

This happens in two cases:

* The user picks Server when Outlook asks which rules to keep. In Outlook 2000 this changes its own rules with "have server reply using *a specific message*".
* Outlook converts a rule that the Inbox Assistant made with "Reply with".

**Versions.** Outlook 97, 98 and 2000. Outlook 2002 and later make "have server reply using" from such a rule, so the server goes on replying.

**What to do.** In Outlook 2000, edit the rule after picking Server. Replace "reply using" with "have server reply using" and write the reply again.

**How it happens.**

1. Outlook opens the reply's template, which is a hidden message in the Inbox, and saves it as an Outlook template file named `INBOX`, three digits and `.OFT`.
2. The rule gets the action "reply using *a specific template*" (`0x012F`) with that file's path.
3. That action only works in Outlook. When the user clicks OK, the rule is uploaded with an `OP_DEFER_ACTION`, which leaves the reply to Outlook.

Outlook 97 and 98 save the file in the folder for temporary files. If the file is deleted there, the rule has no template any more. Outlook 2000 saves it with the user's other templates.

**Checked.** Outlook 97, 98 and 2000 were started with such a rule on a model of an Exchange server, once under Outlook's own provider and once under the Inbox Assistant's. The functions of Outlook 2002 to Microsoft 365 that read server rules were run on the same rule.

**Evidence.** [Decompilation §22.108](Decompilation.md#22108-reading-server-rules-back-in-every-version).

## 110. Outlook 97 loses the Inbox Assistant's rules when the user cancels after converting them

**What goes wrong.** Outlook 97 offers to convert the Inbox Assistant's rules. The user clicks Yes, and then Cancel in the rules window. The converted rules are discarded, and the original rules on the server have already been turned off. Outlook shows no message. From then on nothing runs those rules, and mail that they moved or deleted stays in the Inbox.

**Versions.** Outlook 97.

**What to do.** After Yes, click OK in the rules window. To leave the Inbox Assistant's rules alone, answer No to the question. After Cancel, the rules are still on the server, turned off. A program that can write to the server's rules table can turn them on again by setting `ST_ENABLED` in `PR_RULE_STATE` (`0x66770003`).

**How it happens.** Outlook 97 turns off each rule on the server as soon as it has read it ([Server rules §7.2](ServerRules.md#72-converting-in-outlook-97)). It keeps the converted rules in memory until OK. The next opening doesn't offer to convert them again, because it only looks for rules that are on.

**By version.**

* **Outlook 98** deletes the originals during the conversion. Cancel asks "Are you sure you want to cancel now and permanently delete your converted rules?", and No keeps them.
* **Outlook 2000 to 2007** change nothing on the server before OK, so Cancel does no harm.
* **Outlook 2010–2024 and Microsoft 365** don't convert these rules.

**Checked.** The rules window of Outlook 97 to 2007 was opened with one rule in Outlook and one of the Inbox Assistant's on a model of the server. Cancel was clicked after the conversion, and then the server's rules and Outlook's own were read.

**Evidence.** [Decompilation §22.109](Decompilation.md#22109-converting-the-inbox-assistants-rules-in-outlook-97-to-2007).

## 111. Outlook 98 and later lose a mail's rule when they can't load their own copy

**What goes wrong.** The Exchange server hands a mail back to Outlook because one of its rules needs Outlook. If Outlook can't load its own copy of the rules at that moment, it deletes the server's message without running the rule. The mail stays in the Inbox as if no rule matched it, and Outlook never tries again.

**Versions.** Outlook 98–2024 and Microsoft 365. Outlook 97 keeps the server's message.

**What to do.** When Outlook asks which rules to keep, choose Client or Server, not Cancel. For mail that has already missed its rule, use Run Rules Now. If the rules can't be loaded at all, make them again or import an export.

**How it happens.** Outlook loads its own copy before it runs the rule that the server handed back. When the load fails, it skips the rule, but still goes on to delete the deferred action message.

**By version.**

| Version | When the rule is lost |
|---|---|
| Outlook 98 and 2000 | The rules file is damaged or missing. For a damaged one, Outlook says "There was an error reading your rules: bad schema" |
| Outlook 2002 | The rules are damaged, or the user clicks Cancel in the question which rules to keep |
| Outlook 2003–2024 and Microsoft 365 | The same as Outlook 2002. It is also lost when Outlook would have to ask on another thread than its main one, because it can't ask there ([Server rules §6.4](ServerRules.md#64-when-the-check-is-skipped)) |

Outlook 2002 and later show no message about the lost rule. With no stored rules at all, they still run it.

**Checked.** Outlook 97, 98 and 2000 were started with a mail waiting on a model of the server. In Outlook 2002 and later, their own function for one deferred action message was called, without starting Outlook. Which thread a started Outlook uses for this wasn't checked.

**Evidence.** [Decompilation §22.110](Decompilation.md#22110-the-question-about-the-rules-and-outlooks-own-copy).

## 112. Outlook 97 to 2000 don't delete mail when the mailbox isn't the default store

**What goes wrong.** The profile has an Exchange mailbox, but its default store is Personal Folders. A rule such as "with *Hello* in the subject, delete it" does nothing: the mail is downloaded to the Inbox of Personal Folders and stays there. Outlook shows no message, and the rule stays on.

**Versions.** Outlook 97, 98 and 2000. Later versions run their rules on downloaded mail, also when the server has them ([Running §2.1](Running.md#21-rules-left-to-the-server)).

**What to do.** Make the mailbox the default store. Otherwise add an action that only Outlook can carry out, such as "clear the Message Flag", because Outlook then runs the rule itself.

**How it happens.**

1. Outlook uploads "delete it" as a move to the default store's Deleted Items ([Server rules §3](ServerRules.md#3-server-forms-of-elements)). That folder is in Personal Folders, on the user's computer.
2. The server can't reach the folder, so it leaves the move to Outlook. The mail is then downloaded to Personal Folders.
3. Outlook runs its rules on the downloaded mail. It leaves out a rule that is on the server (ServerRule `1`) and has nothing for Outlook to do, when the mail was received at an Exchange address (`PR_RECEIVED_BY_ADDRTYPE`, `0x0075001E`, is `EX`).

So the server leaves the move to Outlook, and Outlook leaves it to the server.

**By version.** Outlook 97, 98 and 2000 gave the same results:

| ServerRule | Address type | "Delete it" alone | With "clear the Message Flag" |
|---|---|---|---|
| `1` | `EX` | Stays in the Inbox | Goes to Deleted Items |
| `1` | `SMTP` | Goes to Deleted Items | Goes to Deleted Items |
| `0` | Either | Goes to Deleted Items | Goes to Deleted Items |

Outlook 2002, 2003 and 2007 also name the default store's folder on the server. Outlook 2010 and later name the mailbox's own, which the server can reach.

**Checked.** Outlook 97, 98 and 2000 were started with the Exchange client from the CD and a model of the server. The upload of Outlook 2002 and later was run without starting Outlook.

**Evidence.** [Decompilation §22.111](Decompilation.md#22111-delete-it-and-the-default-store).

## 113. Outlook 2010 offers to import Outlook Express rules, but imports none

**What goes wrong.** The Import and Export Wizard offers to import rules from "Outlook Express 4.x, 5.x, 6.x or Windows Mail". The user ticks "Import Rules" and goes on. No rule is imported, and no message about the rules comes back to the wizard.

**Versions.** Outlook 2010. Earlier versions import the rules, and later ones no longer offer it ([Import §5](Import.md#5-later-versions-of-outlook)).

**What to do.** Import the rules in Outlook 2007 or earlier, and export them from there to a rules file. Otherwise make them again by hand.

**How it happens.** Outlook 2010's `IMPMAIL.DLL` no longer has the function that reads the rules. Outlook's own part looks for it and fails with the error `0x800401F9`. `IMPMAIL.DLL` doesn't look at that error.

**Checked.** The function that does the user's import was run with "Import Rules" ticked, in Outlook 98 to 2010, each with its own files. The wizard's windows weren't opened. Outlook 2010's stored rules were the same before and after.

**Evidence.** [Decompilation §9.5](Decompilation.md#95-import), [§22.118](Decompilation.md#22118-the-import-with-outlook-2003s-2007s-and-2010s-own-impmaildll).

## 114. Outlook 2002 can't load the rules of a damaged older file after upgrading them

**What goes wrong.** Outlook 2002 takes over the rules of an older version from a file that is damaged at its end. It asks whether to upgrade them. The user answers Yes and saves the rules. From then on Outlook can't load them, so it has no rules, and the Rules Wizard doesn't open. Nothing on the screen says why.

**Versions.** Outlook 2002. Outlook 2003 and 2007 can load the rules they upgraded, but ask about the upgrade again each time the window opens. Later versions don't take over an older file.

**What to do.** Answer No when Outlook 2002 asks about upgrading rules from a damaged file, or make the rules again in Outlook 2002.

**How it happens.** Outlook writes rules in the format of the stream they came from. It raises that to its own when it takes over an older file, but not when the file ends too early ([Storage §1](Storage.md#1-the-rules-message)). The upgrade then gives each rule the version 1000000, and the stream keeps the older one.

Outlook 2002 writes such a rule in the older layout. When it loads the rule, it goes by the rule's version and expects the newer layout. Outlook 2003 and 2007 go by the rule's version both times.

**Checked.** The rules window was opened with cut files of Outlook 97, 98 and 2000 in Outlook 2002, 2003 and 2007. The rules were upgraded, changed and saved, and the window was opened again. With an undamaged file, or after No, Outlook 2002 opened it as usual.

**Evidence.** [Decompilation §21.3](Decompilation.md#213-an-older-versions-rules).

## 115. Importing an older version's rules that the server still has ends Outlook

**What goes wrong.** A mailbox still has rules that Outlook 97, 98 or 2000 put on the server. The user opens the rules window in a new version of Outlook, imports a file with the same rules, which the old version exported, and clicks OK. Outlook ends with an error.

**Versions.** Outlook 2021, 2024 and Microsoft 365. Outlook 2002–2019 don't end. Outlook 2007 and 2010 then have both copies of the rule, but the server has only one.

**What to do.** Don't import the rules, because Outlook has already read them from the server. To import the file anyway, click OK in the rules window first, open the window again and then import. After the error nothing has to be repaired, because Outlook hasn't changed the server's rules.

**How it happens.** Outlook 97, 98 and 2000 don't number the rules they put on the server. Later versions match such a rule by its name, so the rule read from the server and the imported one both match the same server rule ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).

Outlook 2021 and later remove a server rule without a number and write it again with one. For the second rule, the server rule has already been removed. Outlook then looks something up in a table that has no entry for it, and nothing handles the error.

**Checked.** Files were exported from Outlook 97, 98 and 2000, and each was imported in every version from Outlook 2002. Only the rules window was run, so it isn't known whether a running Outlook shows a message before it ends.

**Evidence.** [Decompilation §22.123](Decompilation.md#22123-two-rules-that-match-one-server-rule).

## 116. A form's property can lose the end of its name in the assistants

**What goes wrong.** In the Exchange assistants' Advanced dialog, the user chooses a form and ticks one of its properties. Outlook can cut the property's name short, for example to "Do" for "Done". The rule then tests a property that no message has, so it never matches, and Outlook shows no message about it.

**Versions.** Outlook 2010–2024 and Microsoft 365. The Rules Wizard isn't affected.

**What to do.** Use "with *selected properties* of documents or forms" in the Rules Wizard instead. For a form of your own, a single property whose name has an odd number of letters isn't affected.

**How it happens.** Outlook clears one byte to end the form's list of names, but counts its position in characters. Each character has two bytes, so the cleared byte is halfway through the list.

* With one property, a name with an even number of letters loses its second half. A name with an odd number of letters stays whole.
* With several properties, at most one name is cut. It can also become empty, as "Done" does in a form with "Due" and "Done".

**Checked.** Forms with one or two properties were installed in every version, and the property in the finished rule was compared with the form's. Outlook 97 to 2007 kept every name. The rule wasn't run on a message, because the server runs it.

**Evidence.** [Decompilation §22.126](Decompilation.md#22126-lines-of-moved-messages-and-property-names-of-forms).

## 117. Outlook 97 to 2002 end when a rule on the server has no provider data

**What goes wrong.** A rule on the server is marked as one of Outlook's own, but has no `PR_RULE_PROVIDER_DATA` (`0x66840102`). Outlook ends when the rules window opens and reads the server's rules.

**Versions.** Outlook 97, 98, 2000 and 2002. Later versions leave the rule out of the window and say nothing.

**What to do.** Outlook always writes this property, so only another program can leave a rule like this. A program that writes rules with the provider `RuleOrganizer` MUST set the property. To repair a mailbox, delete the rule with another program.

**How it happens.** The server gives an error in place of the missing property. Outlook doesn't check for the error, and reads the rule's data from an address that it was never given. The Inbox Assistant's rules have no provider data either. [§13](#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules) says what happens to those.

**After OK in later versions.**

* **Outlook 2003–2016** delete the rule from the server.
* **Outlook 2019–2024 and Microsoft 365** leave it there.

**When the property is there but empty,** no version ends:

* **Outlook 97 and 98** read the rule as usual.
* **Outlook 2000** leaves the rule out, and OK deletes it from the server.
* **Outlook 2002–2016** say "There was an error reading the rules from the server. The format of the server rules was not recognized." They list only the rules before it. OK changes nothing.
* **Outlook 2019–2024 and Microsoft 365** leave the rule out of the window, and keep it on the server.

**Checked.** Every version opened its window on a model server with three rules, the second without the property or with an empty one. On a real computer, Outlook 97, 98 and 2000 may not always end, because it depends on what is in memory.

**Evidence.** [Decompilation §22.127](Decompilation.md#22127-a-rules-wizard-rule-without-provider-data-in-the-window).
