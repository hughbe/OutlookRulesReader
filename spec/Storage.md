# Outlook's Copy of the Rules

This document describes where Outlook keeps its own copy of the rules, how it finds and migrates it, and the rules Outlook creates, keeps or deletes by itself. It is a companion to the [file format specification](Rules.md), which defines the stream stored in the rules message.

As in the format specification, a statement about an Outlook version was read from that version's code, and the addresses are in [Decompilation notes](Decompilation.md). Much of what §1 and §2.2 say about Outlook 2002, 2003, 2007 and 2010 was also seen by running their own functions, without starting Outlook, on a Personal Folders file. [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) lists what was run.

## Contents

* [1. The rules message](#1-the-rules-message)
  * [1.1 The ClientRules message](#11-the-clientrules-message)
* [2. Rules Outlook creates itself](#2-rules-outlook-creates-itself)
  * [2.1 By version](#21-by-version)
  * [2.2 The "Clear categories on mail" rule](#22-the-clear-categories-on-mail-rule)
  * [2.3 Outlook 98's junk filter](#23-outlook-98s-junk-filter)
* [3. Outlook 97's rules file](#3-outlook-97s-rules-file)
* [4. Outlook 98's rules file](#4-outlook-98s-rules-file)
* [5. Outlook 2000's rules file](#5-outlook-2000s-rules-file)

## 1. The rules message

From Outlook 2002 the rules live in a hidden message in each store ([Rules §1.2](Rules.md#12-where-rules-are-stored)). Each store has its own rules, and Outlook saves the rules of every store whose rules have changed.

**Finding it** (Outlook 2003). Outlook opens the Inbox's associated contents table, keeps the rows whose `PR_MESSAGE_CLASS` is `IPM.RuleOrganizer`, sorts them by `PR_LAST_MODIFICATION_TIME`, newest first, and uses the first. So if a store holds several rules messages, the most recently modified wins. It reads the rules from that message's `PR_RW_RULES_STREAM` in its own-copy mode ([Rules §9.2](Rules.md#92-a-rules-own-version)). Outlook 2007 does the same. Outlook 2002 looks for the same class of message but asks for no order, so with several it uses whichever the table gives first. In a Personal Folders file that was the one created first. A rules message without `PR_RW_RULES_STREAM` counts as no rules message, and Outlook 2002 writes the stream into it at the next save.

**Creating it.** If there is no rules message and Outlook needs one, it creates an associated message with subject `Outlook Rules Organizer` and writes the stream to `PR_RW_RULES_STREAM`. Outlook 2002 creates it only when rules are first saved: loading the rules of a store that has none makes nothing.

**Saving** (Outlook 2002). Outlook updates the Exchange server first, then drops the rules marked as deleted and writes the stream. An error at any step ends the save. So when the update fails, the message isn't written. When the stream or the message can't be written, the server already has the new rules ([Decompilation §6.8](Decompilation.md#68-where-the-rules-are-kept)).

When a save fails:

* A rules message that was there keeps its old stream.
* When there was none, Outlook may leave a new rules message without a stream, which does no harm.
* The rules marked as deleted are already gone from the list in memory.
* The same save works once the cause is gone.

**Rules that can't be read** (Outlook 2002). The load function gives an error (`0x800300FD` for a damaged stream) and leaves the message as it is. Outlook looks for an older version's rules only when there is no rules message. What Outlook shows for the error wasn't followed.

**Migrating older rules** (Outlook 2002, 2003 and 2007). When a store has no rules message, and an "already migrated" setting is still clear (kept for each store by Outlook 2003 and 2007, and once for the profile by Outlook 2002), Outlook looks for older rules to import:

1. It reads the profile name (`PR_PROFILE_NAME`) from the profile section and opens `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`, the file Outlook 2000 and earlier keep.
2. If it can't get the profile name, it opens `PR_RW_RULES_STREAM` on the profile section itself instead.

It loads what it found in import mode, which clears every ServerRuleId, and Outlook 2003 raises the stream's stamp to at least 1100000. Outlook 2002 raises it to at least 1000000, and WriterVersion keeps the file's stamp. Outlook 2007 raises it to at least 1200000. It then sets the "migrated" setting and writes the rules into the store's rules message, as part of the same load. The `.RWZ` file isn't changed. A file that is damaged is read as far as it goes, with no message ([Outlook bugs §53](OutlookBugs.md#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)).

* When the old file can't be opened, or can't be read to its end, Outlook 2002 and 2003 leave the setting clear, so they try again the next time the rules load.
* Outlook 2007 saves what it could read, and its own "Clear categories" rule when it could read none, so it doesn't try again. This also happens when another program only has the file open ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)).
* Once the store has a rules message, or the setting is `1`, the old file isn't read.
* The second step finds nothing in Outlook 2002: its profile provider refuses to open a stream on the profile section.

Outlook 2010 and 2013 no longer migrate (read from the code, and seen in Outlook 2010). When a store has no rules message, they start with an empty rule list and don't look for the `.RWZ` file or the profile section's stream. Outlook 2010 then compares the empty list with the server's rules as usual, and takes the server's rules without asking when there are any ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). Outlook 2013 no longer contains the `.RWZ` file name at all, and neither do Outlook 2016–2024 and Microsoft 365.

How Outlook runs rules in Cached Exchange Mode is described in [Running §1.1](Running.md#11-cached-exchange-mode).

### 1.1 The ClientRules message

Outlook 2019–2024 and Microsoft 365 can keep a second hidden message next to the rules message. Its class is `IPM.RuleOrganizer.ClientRules`, its subject is also `Outlook Rules Organizer`, and it holds a rules stream in the same format.

Outlook uses it only when two Office feature flags are on. Outlook 2019's `OLMAPI32.DLL` defines them as:

* `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` (`RulesWizard.BatchedUpdate` for short), which is on by default;
* `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` (`RulesWizard.ReliableUpdate`), which is off by default.

Office's settings can change either.

* In Outlook 2019 and 2021 those settings are feature gates of Office's experimentation framework, looked up by the flag's name.
* The framework keeps its data in the registry under `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common` (for example `FeatureFlightMapping` and `ExperimentEcs`), and fills it from configuration that Office downloads from Microsoft ([Decompilation §12.2](Decompilation.md#122-the-clientrules-message)).
* In Outlook 2019, until Office has set the framework up, every lookup returns the flag's default. No file in Office 2019 links to the step that sets it up, so **[Inferred]** Outlook 2019 gets the defaults unless something finds that step at run time; the code alone can't settle which.
* Which of its stores decides the two flags wasn't traced either ([Decompilation §12.2](Decompilation.md#122-the-clientrules-message)).

With the defaults, Outlook 2019 sends the same rules to the server as Outlook 2016, through a new routine that writes them in one batch ([Server rules §2.5](ServerRules.md#25-writing-the-rules-in-one-batch)), and doesn't use the `ClientRules` message. With both flags off, it works as Outlook 2016 does.

* **In Outlook 2021 both flags are on by default** (Office's settings can still turn them off). So by default Outlook 2021 works as described below: the `ClientRules` message is part of how it keeps its rules.
* **In Outlook 2024 they are always on**: its `OLMAPI32.DLL` no longer has their names, and answers their IDs with a gate that is always true.
* **Microsoft 365** (November 2026) is the same: its build numbers the two features differently, but answers them through the same always-true gate ([Decompilation §15.2](Decompilation.md#152-the-clientrules-message)).

With both flags on:

* **Writing to the server.** As before, Outlook doesn't send the rules the server can't hold: rules that don't apply to received messages and can't run on the server, in practice rules on sent messages. Unlike before, disabled rules go to the server too.
* **Saving.** Outlook also writes all its rules to the `ClientRules` message, exactly as it writes them to the rules message ([Rules §9.2](Rules.md#92-a-rules-own-version)). When a disabled rule has gone to the server, it deletes the `IPM.RuleOrganizer` message instead of saving it.
* **Loading.** If the store has no `IPM.RuleOrganizer` message, Outlook loads the `ClientRules` message. When it takes the server's rules after a conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), it first loads the `ClientRules` message, keeping only the rules the server can't hold and clearing their ServerRuleIds, and then adds the server's rules. When the local rules win but there are none, it loads the `ClientRules` message.

**[Inferred]** So with these features on, the server's rules table becomes the main copy of every rule on received messages, and the `ClientRules` message keeps the rest.

## 2. Rules Outlook creates itself

Outlook creates some rules by itself: junk-mail rules (Outlook 98, 2000 and 2002), a Download Options rule (Outlook 2000 and 2002), a Net Folders rule (Outlook 98 and 2000) and a "Clear categories on mail" rule (Outlook 2007 and 2010). It marks most of them with bits of the rule's Flags field; [Rules §5.2](Rules.md#52-rule-flags) lists the flags and the elements each rule has.

### 2.1 By version

* **Outlook 98** makes up to three junk-mail rules when the user turns on its junk filter, and finds them again by their flags. They are in the file. The filter itself is a hidden rule in memory, which isn't ([§2.3](#23-outlook-98s-junk-filter)). Outlook 98's and 2000's Net Folders feature adds a hidden rule named `#NET FOLDERS#`, with condition `0x00E7` and action `0x0141`, which Outlook finds again by its name ([Rules §7.3](Rules.md#73-conditions)). When run, Outlook 98 put this rule, turned off, first in every copy of the rules it saved, and left it out of its exports ([§4](#4-outlook-98s-rules-file)).
* **Outlook 2000 and 2002** create the four rules listed in [Rules §5.2](Rules.md#52-rule-flags), and find them again by their flags.
* **Outlook 2003** replaces the junk-mail rules with its Junk E-mail Filter.
  * Every time it saves the rules, it first deletes each rule with Flags `0x08`, `0x10` or `0x20`, and each rule containing condition `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` ("containing adult content or from *Adult Content Senders*").
  * It keeps the Download Options rule (`0x40`), but at version 1100000 writes it with no element list ([Rules §5.5](Rules.md#55-rules-from-newer-versions)).
* **Outlook 2007** deletes the same junk-mail rules on every save and keeps the Download Options rule, writing its elements at 1200000. It also creates one new rule of its own, which it finds by its elements rather than by a flag ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)). It doesn't delete rules by name when it saves.
* **Outlook 2010** deletes the same junk-mail rules and keeps the Download Options rule. When it saves, it also deletes every rule named `#NET FOLDERS#`.
* **Outlook 2013–2024** do the same as Outlook 2010.

### 2.2 The "Clear categories on mail" rule

Outlook 2007 and 2010 create this rule once, and record that they have done so in bit `0x1` of the header's ClearCategoriesRuleCreated field ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)).

**Outlook 2007** checks the bit and the registry value `AcceptCategories` after loading the rules:

* If `AcceptCategories` is `0` (the default) and the bit is clear, Outlook adds a rule named "Clear categories on mail (recommended)" with "assigned to any category" (`0x00F6`) and "clear message's categories" (`0x0152`), and VersionStamp 1200000. The rule becomes the first in the list. Outlook then sets the bit and saves the rules at once, which makes the rules message when there is none. It doesn't add the rule in these cases:
  * WriterVersion is below 1000000. This is so for rules that Outlook 2007 has just taken over from an older version's file ([§1](#1-the-rules-message)).
  * A rule with exactly those elements already exists.
  * The store's 8-byte server version property (`0x66570014`) has a top word of `8` or more. The top word is Exchange's major version, and `8` is Exchange 2007.
* It sets the bit in those cases too, so the rule isn't added later.
* If the bit is already set, Outlook only raises an existing rule of that shape to VersionStamp 1200000.
* If `AcceptCategories` is non-zero and the bit is set, Outlook deletes the rule, clears the bit and saves the rules. If the bit is clear, it changes nothing.

`AcceptCategories` is a DWORD under `HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Outlook\Preferences` (`14.0` in Outlook 2010).

So a user who deletes the rule doesn't get it back, because the bit stays set. Outlook finds the rule by its elements (`0x0064`, `0x00F6` and `0x0152`), not by its name or Flags.

**Outlook 2010** does the same. It creates the same rule, still with VersionStamp 1200000, and sets, keeps or clears the bit in the same cases.

**Outlook 2013** still loads and saves the field, but no longer makes the rule: the registry value `AcceptCategories` and the rule's name are gone from it. Nothing in Outlook 2013 sets the bit, so it only keeps a `1` it finds. Outlook 2016–2024 are the same: they load and save the field, have no `AcceptCategories` value and don't make the rule. Microsoft 365 has no `AcceptCategories` value either.

### 2.3 Outlook 98's junk filter

Outlook 98 can look for junk e-mail and adult content in the mail that arrives, and mark the messages it finds. The user turns this on, separately for "Junk" and "Adult Content" messages, on the Junk E-mail page of the Organize pane, and chooses between "color" and "move". What follows was seen by running Outlook 98 ([Decompilation §4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)), except where it says it was read from the code. The Organize pane is a web page that needs Internet Explorer 4, and it wasn't shown in the runs: Outlook was given the commands that the page's links send. The page itself was read from the CD.

**The rules it makes.** Turning the feature on adds these rules to Outlook's own, turned on, with the Flags of [Rules §5.2](Rules.md#52-rule-flags):

| Rule | Flags | Elements | Made when |
|---|---|---|---|
| Exception List | `0x20` | [`0x00E9`](Elements/0x00E9.md), [`0x0143`](Elements/0x0143.md) | Either kind is turned on, with "color" or "move" |
| Junk E-mail Rule | `0x08` | [`0x00EB`](Elements/0x00EB.md), [`0x012C`](Elements/0x012C.md) | Junk messages are turned on with "move" |
| Adult Content Rule | `0x10` | [`0x00EC`](Elements/0x00EC.md), [`0x012C`](Elements/0x012C.md) | Adult Content messages are turned on with "move" |

* The newest "move" rule is first and Exception List is last.
* Exports hold the three rules with the same Flags, and importing such a file keeps them.
* "move" offers Deleted Items, a "Junk E-mail" folder or another folder. When there is no "Junk E-mail" folder, Outlook opens Create New Folder, then asks "Would you like a shortcut to this folder added to your Outlook Bar?". Cancelling Create New Folder leaves the feature off, and Exception List in the list, turned off.
* When the user gave the new folder another name ("Spam"), Outlook's file still called it "Junk E-mail", with the right entry ID. An export made later had the name "Spam".
* Turning a kind off keeps its rule with Enabled `0`. When both are off, Exception List is off too. Turning a kind on again turns the same rule on, and asks for no folder. Changing from "move" to "color" turns the kind's rule off.
* Outlook finds the rules by their Flags: a renamed rule was still turned off with the feature. A deleted rule is made again.
* With an Exchange mailbox, they are uploaded like other client-only rules ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). `PR_RULE_USER_FLAGS` is `0`, and the Flags are in the copy of the rule in the provider data.

What the Rules Wizard does with these rules is in [Rules Wizard §12.13](RulesWizard.md#1213-the-junk-filters-rules).

**The Junk E-mail page** (read from the page and the code). It has one sentence for each kind, with a Turn on button that becomes Turn off:

* "Automatically *color* **Junk** messages *Gray*", and "Automatically *color* **Adult Content** messages *Maroon*". These are the values the page starts with.
* The first list has "move" and "color". With "move", the sentence ends in a list of folders: "Junk E-Mail", "Deleted Items" and "Other Folder...". "Junk E-Mail" is the value it starts with.
* The colors are Auto, Black, Maroon, Green, Olive, Navy, Purple, Teal, Gray, Silver, Red, Lime, Yellow, Blue, Fuchsia, Aqua and White. Auto is the system's window text color. Gray is RGB(128, 128, 128) and Maroon is RGB(128, 0, 0).
* When a kind is on, the page says "New **Junk** messages will appear *Gray*." or "New **Junk** messages will be moved to *'Junk E-Mail'*."
* "For more options click here" leads to the links "Edit Junk Senders", "Edit Adult Content Senders" and "Outlook Web Site".

**What "color" does** (read from the code). Outlook adds an automatic formatting rule to the folder's current view, which gives the messages' font the chosen color. It isn't one of the user's rules, and the rules file doesn't hold it. The two are:

| Name | Condition |
|---|---|
| Commercial e-mail | "Junk E-mail Type" equals "Junk E-mail" |
| Adult Content | "Junk E-mail Type" equals "Adult Content" |

"Junk E-mail Type" is the field for the junk-mail property (`0x10830003`), which the filter sets.

**What it marks.** The filter sets the junk-mail property (`0x10830003`) on a message: `1` for junk e-mail, `2` for adult content. It sets nothing on other messages. The conditions `0x00EB` and `0x00EC` then test that property ([`0x00EB`: Junk mail](Elements/0x00EB.md#junk-mail)).

* It looks for both kinds, whichever of the two is turned on. With only Junk messages turned on, a message marked `2` stays where it is.
* A message that has both kinds of word is marked `1`.
* Words are compared without regard to case. A word that the list has for the body isn't found in the subject. Some tests of the subject need two words, and a subject with one of them isn't marked.
* A sender's address that starts with eight digits is marked `1`, and one that starts with seven isn't.
* A message that arrives with the property already set keeps its value, unless the filter finds something in it.

**The lists of senders** are text files in the folder that holds Outlook's rules file ([§4](#4-outlook-98s-rules-file)): `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt`.

* They have one entry on each line, in 8-bit characters, and Outlook ends each line with CRLF. It also reads a file whose lines end with LF, that has empty lines, or whose last line has no end.
* An entry matches every sender's address that contains it, in capitals or small letters. So an entry can be an address, a domain, or any part of one.
* The filter tests Exception List first, and marks nothing from a sender it matches. Next come Junk Senders and the words for junk e-mail, which give `1`, and then Adult Content Senders and the words for adult content, which give `2`.
* It reads `Exception List.txt` even when the rule Exception List is turned off.
* The user edits them in the dialogs "Edit Junk Senders", "Edit Adult Content Senders" and "Edit Exception List", which the Organize page opens. Clicking *Exception List* in its rule's description in the Rules Wizard opens the last one too. OK writes the file and Cancel doesn't. The rules hold only the list's name.
* Actions, Junk E-mail has "Add to Junk Senders list" and "Add to Adult Content Senders list", which add the selected message's sender. Before the feature has been turned on, both say "You must first turn on the junk e-mail feature. To set this option, click Organize, and then click Junk E-mail."

**When it runs.** Outlook runs the filter on new mail in these two cases:

* The feature is on, and Outlook has at least one rule. That rule can be any rule, or one that is turned off. When Exception List was the only rule and was deleted, the filter stopped, though the feature was still on.
* The feature has never been turned on, but a rule that is turned on has the condition `0x00EB` or `0x00EC`. The code does the same for `0x00E9`. A rule that is turned off, or a client-only rule without these conditions, doesn't start it.

The feature's switch is a true or false property (`0x0371000B`) in the profile section `0a0d020000000000c000000000000046`, one for both kinds. Once the feature has been turned on, the value `FiddledWithJunkEmail` under `HKEY_CURRENT_USER\Software\Microsoft\Office\8.0\Outlook\Options\General` is `1`.

**Disabling it.** With the DWORD value `Disable` set to `1` under `HKEY_CURRENT_USER\Software\Microsoft\Office\8.0\Outlook\JunkEmail`, the filter never runs, and the Rules Wizard doesn't offer `0x00EB` and `0x00EC`. A rule that has one of them still matches a message that arrives with the property set. The commands on the Actions menu stay.

**The filter itself.** What follows was read from the code. Outlook 98 keeps the filter as a hidden rule that it builds in memory rather than saving. The rule has one "perform a custom action" element (`0x013F`), whose location is `4.0;<Office path>\outlas.dll;1;00000101001100` and whose name is `AntiSpam`.

`OUTLAS.DLL` is an Exchange client extension that exports `ScanMessage` and `HrGetAntiSpamList`. It turns its built-in keyword lists, one for junk and one for adult content, into MAPI restrictions:

* `SUBJECT` tests `PR_NORMALIZED_SUBJECT`, `BODY` tests `PR_BODY`, `HEADER` tests `PR_TRANSPORT_MESSAGE_HEADERS` and `FROM` tests `PR_SENDER_EMAIL_ADDRESS`.
* `BEGIN_AND` and `BEGIN_OR` tokens group the tests.

The file `filters.txt` on the CD describes the same lists in prose.

**Outlook 2000 and 2002.** Both filters were run by themselves (Outlook 2000: [Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook); Outlook 2002: [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010)). Both build the same hidden rule and run it before the user's rules, with the same tests of whether to run it. These things are different:

* The DLL is `OUTLAS9.DLL` in Outlook 2000 and `OUTLAS.DLL` in Outlook 2002.
* The keyword lists are strings in `OUTLLIBR.DLL`. They have 97 entries where Outlook 98's have 98: `BODY:Dear friend` is gone. Outlook 2002's entries are the same as Outlook 2000's.
* Outlook 2000 reads `Disable` under `HKEY_CURRENT_USER\Software\Microsoft\Office\9.0\Outlook\JunkEmail`, and Outlook 2002 under `...\Office\10.0\Outlook\JunkEmail`.

What Outlook 2000's filter does differently from Outlook 98's, on the same kinds of message:

* It tests both lists of senders before any words. So a sender in Adult Content Senders whose message has junk words is marked `2`, where Outlook 98 marks it `1`. A sender in Junk Senders whose message has adult words is marked `1`.
* A message with no sender's address, or an empty one, is marked `1` whatever it says.
* A sender's address that starts with eight or nine digits isn't marked for that.

Outlook 2002's filter does the same as Outlook 2000's, with one difference: a message with no sender's address isn't marked for that, as in Outlook 98. One with an empty address is marked `1`. Each of the 58 entries of its keyword list that were tried alone, 36 for junk and 22 for adult content, gave its mark.

When Outlook 2002 runs its rules on a message, it filters the message first in these cases:

* The feature is on. This is so even when there are no rules, or none is turned on.
* The feature is off, but a rule that is turned on has the condition `0x00E9`, `0x00EA`, `0x00EB` or `0x00EC`.

Outlook 2002 runs its rules on new mail only when a rule for received messages is turned on (read from the code). So without such a rule, it doesn't filter new mail.

The rest was the same in both as in Outlook 98: the marks, the test of Exception List first, matching part of an address in any case, a property that is already set, and, in Outlook 2000, when the filter runs.

The files with the lists of senders have the same names.

## 3. Outlook 97's rules file

Outlook 97 keeps its rules in a file in the **Windows directory**, named after the profile: `<Windows directory>\<profile name>.RWZ`, for example `C:\WINDOWS\Outlook.RWZ` for the profile `Outlook`. The file holds Outlook 97's own copy, a G1 stream at version 970102 ([Rules §3.1](Rules.md#31-generations)). What follows was seen by running Outlook 97's Rules Wizard ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**The file name.** Outlook 97 makes the profile name a safe file name first, in two steps:

1. If the name is a device name (`CON`, `AUX`, `COM1`–`COM4`, `LPT1`–`LPT4`, `PRN` or `NUL`, alone or followed by `:` or `::`), it replaces the name's last character with `_`. So `CON` gives `CO_.RWZ` and `LPT1:` gives `LPT1_.RWZ`. The test is case-sensitive: `nul` is kept as it is.
2. It replaces each `.`, `,`, `:`, `"`, `*`, `?`, `/`, `\`, `<`, `>` and `|` with a space. So the profile `Mr. Smith, Jr.` gives `Mr  Smith  Jr .RWZ`.

On a double-byte code page such as 932 (Japanese), the second step means to skip each lead byte's trail byte, but it can replace a trail byte that has the value of one of these characters ([Outlook bugs §35](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name)). For the profile 漾烟 (`E0 40 E0 7C`), Outlook 97 created `C:\WINDOWS\` followed by `E0 40 E0 20` and `.RWZ`.

MAPI itself refuses a profile name with any of the bytes `0x01`–`0x1F`, `;`, `=`, `[`, `\`, `]` and `0x7F`–`0xA0`, with "The profile name contains characters that are not valid. Type a valid profile name." It tests byte by byte, on code page 932 too. So on Japanese Windows a profile name can't hold hiragana, katakana or the kanji whose lead byte is `0x88`–`0x9F` (山田, 日本 and 予定表 were refused). Kanji whose lead byte is `0xE0`–`0xFC`, and half-width katakana, are accepted (漾烟 and ｱｲｳ were).

**Reading.** Outlook 97 reads the file when it starts. It opens the file for reading, letting other programs read it but not write it, and reads it whole in one read. Only if it can't open or read it does Outlook 97 read the rules from the profile instead: the profile's rules property (`0x60030102`) of the profile section. Outlook 97 never writes that property (see Saving, below), so a file it can't open or read gives no rules, with no message ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)):

* A file another program has open for writing can't be opened, even when that program lets others write it too.
* A file part of which another program has locked can be opened but not read.
* A read-only file loads as usual.

Outlook 97 then goes on as if the profile had no rules, and the Rules Wizard window shows none. When Outlook's rules were uploaded to an Exchange server, the window asks about the conflict when it opens ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)):

* Client, and Yes to "There are no rules in your current selection. Do you wish to proceed?", keeps no rules and takes Outlook's rules off the server. If the other program has closed the file by the time the window next saves, the save replaces the file with the rules made since, and every older rule is gone.
* Server brings back the rules the server runs, with "delete it" as "move it to the Deleted Items folder" and an empty template name ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The rules for sent messages don't come back, because Outlook 97 doesn't upload them.
* If the other program still has the file open when the window saves, the save can't delete it (below), and the file keeps the rules it had.

**The profile section first.** Before it reads the file, Outlook 97 opens its rules' profile section (`f86ed290-3a4a-11cf-b57e-524153480001`) without asking to change it.

* In a profile that has never saved rules, the section doesn't exist. Outlook 97 then starts with no rules and doesn't open the file, even when one is there.
* It makes the section the first time it saves rules. From then on the file is read.
* This was run on Windows Messaging's own MAPI.
* MAPI opens a profile's registry key, and each profile section's key, with full access (`KEY_ALL_ACCESS`), whatever Outlook asks for. A profile whose key the user can read but not write can't be used at all: Outlook 97 says "An unexpected error has occurred." and then "Unable to open the Outlook window. You don't have appropriate permission to perform this operation.", and ends.
* When only the Rules Wizard's section can't be written, Outlook 97 starts but can't open the section. The Rules Wizard window asks about the conflict with the server's rules every time it opens, and its OK doesn't write the rules file ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

**Saving.** Outlook 97 saves the rules file only when the Rules Wizard window's OK saves changed rules and when Create Rule makes a rule ([Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)). It doesn't save when it starts or exits, or after rules run ([Running §5](Running.md#5-errors)).

To save, Outlook 97 deletes the file, creates it again, letting no other program open it while it writes, and writes the whole stream in one write. It uses no temporary file, and it never writes the rules to the profile. When the save fails, Outlook 97 says nothing:

* A read-only file, or one another program has open without letting others delete it, can be neither deleted nor created again. The file keeps the rules it had.
* On a full disk, deleting the old file frees its space first. A save that needs no more disk clusters than the old file took works.
* On a full disk, a save that needs more clusters than the old file, or the first save of a profile, leaves a file of 0 bytes. The rules saved before are lost ([Outlook bugs §25](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk)), and the next start reports the empty file as a stream that ends early (below).
* On Windows 95, where a write to a full disk writes the part that fits and reports success, such a save leaves the part of the stream that fits instead. A save that grew the file from 621 to 4506 bytes left its first 4096 bytes. The next start reports the cut file as a stream that ends early, and the next save writes a new file. The first save of a profile left 0 bytes, as on Windows NT.

**A file it can't read.** Outlook 97 reads its own copy only at versions 960706 to 970102 ([Rules §3.2](Rules.md#32-identifying-the-format)). For any other version, and so for an exported file (G0) put in the file's place, and for a stream it can't read, it:

1. drops the rules it has read;
2. deletes the file;
3. sets the header fields back to `0`, except ServerUpdateMode, which becomes `2` (Automatically), and both Inbox Assistant fields, which become `1` ([Rules §4](Rules.md#4-rulesheader)), and sets its version to 970102;
4. if the profile has an Exchange mailbox, default store or not, shows the "Updating the server" dialog and takes its own rules off the server: the server rules whose provider is `RuleOrganizer` go, and other clients' rules stay ([Server rules §2](ServerRules.md#2-uploading-rules)); with no Exchange mailbox it skips this step;
5. shows "There was an error reading your rules:" followed by what went wrong:
   * "your rules contains an incorrect schema." for a version outside the range;
   * "has a bad format." for an element identifier it doesn't know, or an object tag that names a class entry that doesn't exist. The message has no file name, so it reads "There was an error reading your rules:   has a bad format.", with three spaces;
   * "Out of memory." for an object tag that names an object where a class should be;
   * "An attempt was made to access  past its end." when it reads past the end of the stream, for example in a stream at a version before 970102 whose DocumentProperty records have MatchIfMissing, or in a file of 0 bytes. The message has no file name either, so it reads "There was an error reading your rules:  An attempt was made to access  past its end.", with two spaces after the colon and two before "past".

It then goes on with no rules. OK in the Rules Wizard writes no file while nothing has changed. The next save after a change writes a file with those header fields and the rules made since.

A stream that simply ends early doesn't always get a message. Depending on where it ends, Outlook 97 refused it with one of these messages or with "contained an unexpected object.", accepted it, or failed without a message. Some reads past the end get nothing, and Outlook goes on with the values it already holds. A read of a 4-byte value that finds only 2 or 3 of its bytes gets no message either. Outlook builds the value from those bytes and the bytes before them in its read buffer, and every later 4-byte read gives the same value. A file cut after 6 bytes, the stamp and half of the next value, loaded with no rules and no message, and the next save wrote each of the eight header values after the stamp as `0x000E0000`: the 2 bytes `00 00` and the stamp's last 2 bytes, `0E 00`. The result depends only on the stream and where it ends: with other bytes left in memory, every length gave the same result.


## 4. Outlook 98's rules file

Outlook 98 keeps its rules in a file in the user's application data folder, named after the profile: `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. It takes the folder from Windows (`CSIDL_APPDATA`) and the name from the profile's `PR_PROFILE_NAME` (`0x3D12001E`), and adds `.RWZ`. No registry value or profile property names the file. What follows was seen by running Outlook 98 with an Exchange mailbox ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it)), and with Personal Folders as the profile's default store ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)), apart from where the path comes from, which was read from its code. The file's name, damaged files and failed saves were seen in the runs that [Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) describes.

**When the file is made.** Outlook 98 doesn't make the file when it starts. When the Rules Wizard window opens and there is no file, Outlook writes one of 162 bytes, which holds only the `#NET FOLDERS#` rule (below). It is there even if the user then cancels the window. Finishing Create Rule in a message's window ([Rules Wizard §12.10](RulesWizard.md#1210-create-rule)) also writes the file. Started with a file that an earlier run had written, Outlook read the file's rules and showed them in the Rules Wizard window.

**The file's name.** Outlook changes the profile's name where a file name can't hold it:

* Each of `"`, `*`, `,`, `.`, `/`, `:`, `<`, `>`, `?`, `\` and `|` becomes a space. `+` and `-` are kept. The profile `A"B*C/D:E<F>G?H|I+J-K` has the file `A B C D E F G H I+J-K.RWZ`, and `Mr. Smith, Jr.` has `Mr  Smith  Jr .RWZ`. The code does the same for `;`, `=`, `[` and `]`, which MAPI doesn't accept in a profile's name.
* The device names `CON`, `AUX`, `PRN`, `NUL`, `COM1` to `COM4` and `LPT1` to `LPT4` get `_` in place of their last character: `CO_.RWZ`, `NU_.RWZ`, `COM_.RWZ`. `LPT1:` becomes `LPT1_`. Only names in capitals are tested, so the profile `nul` has the file `nul.RWZ`. `CON`, `NUL`, `COM1`, `LPT1:` and `nul` were run, and the other names were read from the code.
* A name of 64 characters, the longest MAPI takes, is kept whole.
* Each profile has its own file. A second profile of the same user starts with no rules.

**Outlook 97's file.** When Outlook 98 has no file of its own and Outlook 97's file for the profile is in the Windows folder ([§3](#3-outlook-97s-rules-file)), Outlook 98 copies it to its own folder and reads its rules. Outlook 97's file stays where it was. When Outlook 98 has a file of its own, it doesn't use Outlook 97's.

**The layout.** The file is a G1 stream at version 970812, the same layout as Outlook 98's exports ([Rules §3.1](Rules.md#31-generations)). With "Update Exchange server" set to Automatically, the header of every file of the runs was VersionStamp 970812, Unknown1–3 `0`, ClearCategoriesRuleCreated `0`, ServerRulesOutOfDate `0`, ServerUpdateMode `2` (Automatically), and both Inbox Assistant fields `1` ([Rules §4.7](Rules.md#47-values-written-by-each-version)). With Manually, the files had ServerRulesOutOfDate `1` and ServerUpdateMode `1` ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)). Every rule had Flags `0` except the ones the junk filter makes ([§2.3](#23-outlook-98s-junk-filter)), and RunError `0` except in exports made after an action had failed ([Running §5](Running.md#5-errors)).

**The `#NET FOLDERS#` rule.** Outlook 98's copy starts with a rule of its own, except when it was saved with "Update Exchange server" set to Manually (below):

| Field | Value |
|---|---|
| Name | `#NET FOLDERS#` |
| Enabled | `0`: turned off |
| RunError, Flags | `0` |
| ServerRule | `1` once the rules have been uploaded (below) |
| Elements | `0x0190` ("apply this rule *after the message arrives*", event `0x1`), `0x0064` ("for each *message*", item type `1`), [`0x00E7`](Elements/0x00E7.md) and [`0x0141`](Elements/0x0141.md) (Net Folders), the last two with no parameter |

* In the runs, the copies without it were exactly those the window's OK wrote with "Update Exchange server" set to Manually, which uploaded none of the user's rules. That was so with Personal Folders as the default store and with the mailbox, so the update mode decided it, not the store. Every other copy had it: those OK wrote with Automatically, those written after Update Now or a return to Automatically, and those of a second session that started from a copy with it ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
* The server's rules table had a row for the rule in every run, including those with Manually: turned off, testing for `#NET FOLDERS#` at the start of the subject, with one deferred action ([Server rules §2](ServerRules.md#2-uploading-rules)).
* A copy that already starts with it doesn't get a second one. Outlook 98's code looks only at the name of the first rule, and adds the rule when that name isn't `#NET FOLDERS#`.
* Export Rules leaves it out, and the Rules Wizard window doesn't show it, except after a save that failed. The rule then stays at the head of the window's rules, and the next export holds it ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)).
* A rule the user names `#NET FOLDERS#` takes its place. Outlook doesn't add its own, and its file holds the user's rule turned off.
* Apart from this rule, every copy of the corpus's first round was byte for byte the export made in the same run, except for ServerRule and the footer's Timestamp in exports made before the window's OK. The upload at OK sets those two fields (below).
* In the second round the exports were made after mail had arrived. Apart from this rule, each copy was byte for byte its export, except when the export showed what had happened since: a failed action ([Running §5](Running.md#5-errors)), a recipient that a forward or a Cc had changed ([AddressParameter](Parameters/AddressParameter.md)), Update Now ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)) or the start-up conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
* An Outlook 2000 sample holds the same rule turned on and with ServerRule `0` ([`0x00E7`](Elements/0x00E7.md#samples)).

**Saving.** The window's OK wrote the file. With "Update Exchange server" set to Automatically, OK also uploaded the rules to the server. In the copy OK wrote:

* each rule for received messages, including client-only rules and the turned-off `#NET FOLDERS#` rule, had ServerRule `1`;
* each rule for sent messages had ServerRule `0`;
* the footer's Timestamp was the time of the upload ([Rules §6](Rules.md#6-rulesfooter)).

With Manually, OK wrote the file without the `#NET FOLDERS#` rule and uploaded none of the user's rules. Every rule had ServerRule `0`, and the footer's Timestamp was the time of that session ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

A rule that is turned off isn't uploaded, and has ServerRule `0`. OK with nothing changed doesn't write the file.

**A file that is missing or can't be read.**

* Missing: Outlook shows no message, and the Rules Wizard window opens empty. When the server has rules, the conflict dialog comes first ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
* Unreadable: Outlook shows nothing when it starts or when mail arrives, runs no client rules, and leaves the file alone. Opening the Rules Wizard says "There was an error reading your rules: bad schema", deletes the file ([Outlook bugs §47](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)), and then shows the conflict dialog when the server has rules. The window has none of the file's rules, and the next save makes a new file.
* Open for writing in another program, or open in one that shares nothing, when Outlook starts: Outlook has no rules and shows no message. OK then fails (below) and the file is kept.
* Read-only: the rules load, and OK fails.

**Damaged files.** The same damage was given to Import Rules and to Outlook's own file. "Refused" for Import Rules means "The file you are trying to import has an improper format. No rules were added.", and for Outlook's own file "bad schema" and no rules, as above.

| Damage | Import Rules | Outlook's own file |
|---|---|---|
| Empty, or text in place of the stream | Refused | Refused |
| Cut in the header, after the count of rules, in a rule, or in a rule's name | Refused | Refused |
| VersionStamp 960705, 970813 or 1000000 | Refused | Refused |
| VersionStamp 970102 on a file otherwise at 970812 | Refused | Refused |
| VersionStamp `0` | No message, and no rules added | Refused |
| Footer missing, or its last 4 bytes missing | All the rules imported, with no message | Refused |
| RuleCount one too few | That many rules imported, with no message | Refused |
| RuleCount one too many | The rules imported, and an extra rule with no name, turned off, read from the footer's bytes | Refused |
| 11 more bytes at the end | Imported | Loaded |
| An element Outlook 98 doesn't define ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)) | Refused | Refused |

Outlook 98 takes the stamps 960706 to 970812 ([Rules §3.2](Rules.md#32-identifying-the-format)), so 960705 and 970813 are the nearest ones it refuses.

**Saves that fail.**

* **The file is read-only, or another program has it open without sharing it for writing.** The window's OK says "The operation failed. An object could not be found." and the file is kept as it was. When the other program shares reading and writing, the save works.
* **The disk is full.** OK says "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used.", and the window stays open. The file is left cut short, at 3,950 of 4,514 bytes in the run, so Outlook can't read it if it is closed then. The rules had been uploaded to the server all the same. A save that needs no more disk clusters than the old file works on a full disk.
* **The profile's settings can't be written.** OK doesn't write the file and says nothing ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

After a failed save, the rules in the window take each other's on/off states ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)).

## 5. Outlook 2000's rules file

Outlook 2000 keeps its rules where Outlook 98 does, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ` ([§4](#4-outlook-98s-rules-file)). This was seen by running it with an Exchange mailbox and automatic updates ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)). Missing and damaged files and saves that fail were run with Outlook 2000's own load and save functions, without starting Outlook ([Decompilation §5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter)).

* **The layout.** A G1 stream, stamped 970812 or, once the rules need it, with a later stamp ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)). For the same rules at 970812, the file is the same as Outlook 98's byte for byte, except for the footer's Timestamp and values that belong to the mailbox, such as entry IDs.
* **The `#NET FOLDERS#` rule.** Every copy saved with "Update Exchange server" set to Automatically started with it, as in Outlook 98, and none saved with Manually had it ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)): turned off, for received messages, with [`0x00E7`](Elements/0x00E7.md) and [`0x0141`](Elements/0x0141.md) and no values. Export Rules leaves it out, and the Rules Wizard window doesn't show it. A copy that already has it doesn't get a second one.
* **Saving.** OK in the Rules Wizard window writes the file. With automatic updates, every rule for received messages in it had ServerRule `1`, the `#NET FOLDERS#` rule included, and every rule for sent messages `0`. With Manually, every rule had `0`. The footer's Timestamp was the time of the upload. Exports made before OK had ServerRule `0` and the Timestamp for "never saved" ([Rules §6](Rules.md#6-rulesfooter)).
* **Reading.** Outlook 2000 started with a copy that an earlier run had written, and the Rules Wizard window showed its rules.
* **Other stamps.** Outlook 2000 started with its own file restamped 980412 or 980414 and read it without asking about versions. The export and its own copy then had that stamp.

**A file that is missing or can't be read.**

* Missing: there are no rules and no message. The first save writes a file of 162 bytes with only the `#NET FOLDERS#` rule, as Outlook 98 does.
* Damaged: Outlook says "There was an error reading your rules: bad schema", deletes the file and has no rules ([Outlook bugs §47](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)). A damaged file that is read-only is kept.
* Stamped 1000000 or later: Outlook says "Outlook has detected existing rules created by an unsupported version.", and asks whether to delete the rules. Yes deletes the file without another message. No keeps the file, and Outlook has no rules. A text file gets the same question, because its first four characters are read as the stamp.
* Open for writing in another program, whether or not it shares the file: there are no rules and no message, and the file is kept ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)).
* Read-only: the rules load.

**Damaged files.** The files of [§4](#4-outlook-98s-rules-file)'s table were given to the load function, both as an import and as Outlook's own file. "Refused" for an import is an error, for which Import Rules says "The file you are trying to import has an improper format. No rules were added." "Deleted" is the "bad schema" message and the loss of the file.

| Damage | Import | Outlook's own file |
|---|---|---|
| Empty | Refused | Deleted |
| Text in place of the stream | Refused | The question about an unsupported version |
| Cut in the header, after the count of rules, in a rule, or in a rule's name | Refused | Deleted |
| VersionStamp 970813 on a file otherwise at 970812 | Loaded | Loaded |
| VersionStamp 1000000 | Refused | The question about an unsupported version |
| VersionStamp `0`, 960705 or 970102 on a file otherwise at 970812 | Refused | Deleted |
| Footer missing, or its last 4 bytes missing | All the rules loaded | Deleted |
| RuleCount one too few | That many rules loaded | Deleted |
| RuleCount one too many | The rules loaded, and an extra rule read from the footer's bytes | Deleted |
| 11 more bytes at the end | Loaded | Loaded |
| An element Outlook 2000 doesn't define | Refused | Deleted |

A low stamp isn't refused for itself. A file with one rule, "where my name is in the To box", loaded as Outlook's own with the stamps `0` and 960705. The stamp changes how some fields are read, so a file is refused when one of its rules has such a field.

**Saves that fail.**

* **The file is read-only, or another program has it open without sharing it for writing.** The save function gives an error and the file is kept. When the other program shares reading and writing, the save works.
* **The disk is full.** When the file has to grow, the save function gives an error and leaves the file with 0 bytes. A save of the same size works.
* **The profile's settings can't be written.** The save function writes nothing and gives no error ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

What the Rules Wizard window says for these errors wasn't seen.
