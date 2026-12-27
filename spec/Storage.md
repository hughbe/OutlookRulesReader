# Outlook's Copy of the Rules

This document describes where Outlook keeps its own copy of the rules, how it finds and migrates it, and the rules Outlook creates, keeps or deletes by itself. It is a companion to the [file format specification](Rules.md), which defines the stream stored in the rules message.

| Versions | Where the rules are | Section |
|---|---|---|
| Outlook 97 | A file in the Windows directory, `<Windows directory>\<profile name>.RWZ` | [§3](#3-outlook-97s-rules-file) |
| Outlook 98–2000 | A file in the user's application data folder, `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ` | [§4](#4-outlook-98s-rules-file), [§5](#5-outlook-2000s-rules-file) |
| Outlook 2002–Microsoft 365 | A hidden message in each store | [§1](#1-the-rules-message) |

Unless a section says otherwise, a statement about an Outlook version was read from that version's code. The addresses are in [Decompilation notes](Decompilation.md). Much of what §1 and §2.2 say about Outlook 2002, 2003, 2007 and 2010 was also seen by running those versions' own functions on a Personal Folders file, without starting Outlook. [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) lists what was run.

## Contents

* [1. The rules message](#1-the-rules-message)
  * [1.1 The ClientRules message](#11-the-clientrules-message)
* [2. Rules Outlook creates itself](#2-rules-outlook-creates-itself)
  * [2.1 By version](#21-by-version)
  * [2.2 The "Clear categories on mail" rule](#22-the-clear-categories-on-mail-rule)
  * [2.3 The junk filter in Outlook 98, 2000 and 2002](#23-the-junk-filter-in-outlook-98-2000-and-2002)
  * [2.4 The Download Options rule](#24-the-download-options-rule)
* [3. Outlook 97's rules file](#3-outlook-97s-rules-file)
  * [3.1 The file name](#31-the-file-name)
  * [3.2 Reading](#32-reading)
  * [3.3 The profile section](#33-the-profile-section)
  * [3.4 Saving](#34-saving)
  * [3.5 A file it can't read](#35-a-file-it-cant-read)
* [4. Outlook 98's rules file](#4-outlook-98s-rules-file)
  * [4.1 The file and its name](#41-the-file-and-its-name)
  * [4.2 The layout](#42-the-layout)
  * [4.3 The `#NET FOLDERS#` rule](#43-the-net-folders-rule)
  * [4.4 Saving](#44-saving)
  * [4.5 Missing and damaged files](#45-missing-and-damaged-files)
  * [4.6 Saves that fail](#46-saves-that-fail)
* [5. Outlook 2000's rules file](#5-outlook-2000s-rules-file)
  * [5.1 Missing and damaged files](#51-missing-and-damaged-files)
  * [5.2 Saves that fail](#52-saves-that-fail)

## 1. The rules message

Outlook 2002 and later keep the rules in a hidden message in each store ([Rules §1.2](Rules.md#12-where-rules-are-stored)). Each store has its own rules, and saving them writes only that store's message.

**Finding it.** Outlook opens the Inbox's associated contents table and looks for a message whose `PR_MESSAGE_CLASS` (`0x001A001E`) is `IPM.RuleOrganizer`. It reads the rules from that message's `PR_RW_RULES_STREAM` (`0x68020102`) in its own-copy mode ([Rules §9.2](Rules.md#92-a-rules-own-version)). When a store holds several rules messages:

* Outlook 2002 asks for no order, so it uses whichever message the table gives first. In a Personal Folders file that was the one created first.
* Outlook 2003 and later use the message that was changed last. They sort the messages by `PR_LAST_MODIFICATION_TIME` (`0x30080040`).

A rules message without `PR_RW_RULES_STREAM` counts as no rules message. Outlook writes the stream into it at the next save.

**Creating it.** If there is no rules message and Outlook needs one, it creates an associated message with subject `Outlook Rules Organizer` and writes the stream to `PR_RW_RULES_STREAM`. It does so only when rules are first saved, so opening the Rules Wizard in a store without rules doesn't create it. Outlook 2007 and 2010 create it at once, because they add a rule of their own ([§2.2](#22-the-clear-categories-on-mail-rule)).

**Saving.** OK and Apply first update the Exchange server, and then write the rules message. What happens when one of them fails is the same in Outlook 2002 to Microsoft 365:

* **The server can't be reached, or refuses the rules.** Outlook still writes the message. [Server rules §2.3](ServerRules.md#23-recording-the-upload) and [§2.6](ServerRules.md#26-when-the-server-cant-be-reached) say what is in it.
* **The message can't be written.** Outlook shows the error and leaves the window open.
  * The server already has the new rules.
  * A rules message that was there keeps its old rules. When there was none, a rules message without a stream can be left, which does no harm.
  * The window keeps the changes, and a rule that was deleted stays out of the list.
  * The next OK saves the rules, once the cause is gone.

**Rules that can't be read.** Loading fails with `0x800300FD` for a stream that is empty or cut short, and with `0x8007000E` for random bytes. Some rules can be left in memory. Each version from Outlook 2002 to Microsoft 365 was given four damaged streams.

Outlook then doesn't look for an older version's rules, because it does so only when there is no rules message. The rules message stays as it is.

The Rules Wizard's window doesn't open for such rules, and nothing on the screen says why. Outlook 2003 and later write a line to the Windows event log.

| Versions | What is left in memory | The line in the event log |
|---|---|---|
| Outlook 2002 | The whole rules, and the part that was read of the damaged one | None |
| Outlook 2003–2016 | As in Outlook 2002 | "The operation failed." |
| Outlook 2019–2024 and Microsoft 365 | The whole rules only | "An unexpected error has occurred." |

For example, a stream of three rules that ends inside the second leaves two rules in Outlook 2016 and one in Outlook 2019.

**Migrating older rules** (Outlook 2002, 2003 and 2007). When a store has no rules message, and the "already migrated" setting is still clear, Outlook looks for older rules to import. The setting is `0x0396000B` in Outlook's section of the profile (`{0a0d0200-0000-0000-c000-000000000046}`). There is one for the whole profile, so the rules go to the first store whose rules are loaded, and other stores don't get them.

1. It reads the profile's name, `PR_PROFILE_NAME` (`0x3D12001E`), from the profile section and opens `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`, the file Outlook 2000 and earlier keep.
2. If it can't get the profile name, it opens `PR_RW_RULES_STREAM` on the profile section itself instead.

Outlook loads what it found in import mode, which clears every ServerRuleId, and raises the stream's stamp:

* Outlook 2002 raises it to at least 1000000.
* Outlook 2003 raises it to at least 1100000.
* Outlook 2007 raises it to at least 1200000.

WriterVersion keeps the file's stamp, so the Rules Wizard's window then asks whether to upgrade the rules.

As part of the same load, Outlook then sets the "already migrated" setting and writes the rules into the store's rules message. The `.RWZ` file isn't changed. Outlook reads a damaged file up to the damage, and shows no message. The stamp isn't raised then, so rules from a damaged Outlook 98 file stay at 970812 in the store ([Outlook bugs §53](OutlookBugs.md#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule)).

The store keeps that older format in every later save, also after the user has the rules upgraded:

* Outlook 2003 and 2007 ask about the upgrade again each time the window opens, because the older format has no WriterVersion.
* Outlook 2002 can't load the rules any more once it has upgraded them ([Outlook bugs §114](OutlookBugs.md#114-outlook-2002-cant-load-the-rules-of-a-damaged-older-file-after-upgrading-them)).

In some cases the migration is tried again, or isn't done:

* When the old file can't be opened, or can't be read to its end, Outlook 2002 and 2003 leave the setting clear, so they try again the next time the rules load.
* Outlook 2007 saves what it could read, and its own "Clear categories" rule when it could read none, so it doesn't try again. This also happens when another program only has the file open ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)).
* Once the store has a rules message, or the setting is `1`, the old file isn't read.
* The second step finds nothing in any of the three versions, because MAPI refuses to open a stream on the profile section. The `.RWZ` file isn't read either, so the store starts without rules.

**Outlook 2010–2024 and Microsoft 365 no longer migrate older rules.** When a store has no rules message, they start with an empty rule list and don't look for the `.RWZ` file or the profile section's stream.

* Outlook 2010 then compares the empty list with the server's rules as usual, and takes the server's rules without asking when there are any ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
* Outlook 2013–2024 and Microsoft 365 don't contain the `.RWZ` file name at all.
* Outlook 2019 and later can load the `ClientRules` message instead ([§1.1](#11-the-clientrules-message)).

How Outlook runs rules in Cached Exchange Mode is described in [Running §1.1](Running.md#11-cached-exchange-mode).

### 1.1 The ClientRules message

Outlook 2019–2024 and Microsoft 365 can keep a second hidden message next to the rules message. Its class is `IPM.RuleOrganizer.ClientRules`, its subject is also `Outlook Rules Organizer`, and it holds a rules stream in the same format.

Outlook uses it only when two Office feature flags are on:

* `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` (`RulesWizard.BatchedUpdate` for short);
* `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` (`RulesWizard.ReliableUpdate`).

| Versions | The two flags | The `ClientRules` message |
|---|---|---|
| Outlook 2019 | `RulesWizard.BatchedUpdate` is on by default, and `RulesWizard.ReliableUpdate` is off | Not used by default |
| Outlook 2021 | Both are on by default | Used by default |
| Outlook 2024 | Always on. `OLMAPI32.DLL` no longer has their names, and always answers that they are on | Always used |
| Microsoft 365 (November 2026) | Always on. Its build numbers the two features differently, and gives the same answer ([Decompilation §15.2](Decompilation.md#152-the-clientrules-message)) | Always used |

With the defaults, Outlook 2019 sends the same rules to the server as Outlook 2016, but writes them in one batch ([Server rules §2.5](ServerRules.md#25-writing-the-rules-in-one-batch)). With both flags off, it works as Outlook 2016 does.

**Changing the flags in Outlook 2019 and 2021.** Office's settings can change either flag. Those settings are feature gates of Office's experimentation framework, looked up by the flag's name.

* The framework keeps its data in the registry under `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common` (for example `FeatureFlightMapping` and `ExperimentEcs`), and fills it from configuration that Office downloads from Microsoft ([Decompilation §12.2](Decompilation.md#122-the-clientrules-message)).
* In Outlook 2019, until Office has set the framework up, every lookup returns the flag's default.
* No file in Office 2019 links to the step that sets the framework up. So **[Inferred]** Outlook 2019 gets the defaults unless something finds that step at run time; the code alone can't settle which.
* Which of the framework's data stores decides the two flags wasn't traced either ([Decompilation §12.2](Decompilation.md#122-the-clientrules-message)).

With both flags on:

* **Writing to the server.** As before, Outlook doesn't send the rules the server can't hold. These are the rules that don't apply to received messages and can't run on the server, in practice rules on sent messages. Unlike before, rules that are off go to the server too. Their `PR_RULE_STATE` is `0x10`, or `0` for a rule that only Outlook can run.
* **Saving.** Outlook writes the same stream to both messages. When a rule that is off has gone to the server, it deletes the `IPM.RuleOrganizer` message instead of saving it.
* **Loading.** This depends on which part of Outlook asks for the rules, when the store has no `IPM.RuleOrganizer` message:
  * The Rules Wizard's window takes the server's rules without a question. It puts the rules of the `ClientRules` message that the server can't hold before them.
  * The window stays empty when the server can't be reached ([Outlook bugs §82](OutlookBugs.md#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached)).
  * Parts of Outlook that load the rules without comparing them with the server's use the `ClientRules` message, with every rule in its order.
* **Taking the server's rules after a conflict** ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). Outlook first loads the `ClientRules` message, keeping only the rules the server can't hold and clearing their ServerRuleIds. It then adds the server's rules. So a rule for sent messages that the user has just deleted in the window is back in the list after Server.
* **Keeping Outlook's rules after a conflict, when it has none.** Outlook loads every rule of the `ClientRules` message. This was seen when Outlook's comparison was called on its own, and the rules window didn't get that far:
  * With no rules, the window takes the server's without a question as it opens.
  * When the user deletes every rule and OK asks which rules to keep, the deleted rules still count, so Outlook doesn't load the message. Client then leaves no rules at all, in Outlook, in the `ClientRules` message or on the server.

So once a rule is off, the server's rules table is the main copy of every rule on received messages, and the `ClientRules` message keeps the rest. A rule on sent messages moves to the top of the list then.

## 2. Rules Outlook creates itself

Outlook creates some rules by itself:

| Rules | Versions |
|---|---|
| Junk-mail rules | Outlook 98–2002 |
| A Download Options rule ([§2.4](#24-the-download-options-rule)) | Outlook 2000–2002 |
| A Net Folders rule | Outlook 98–2000 |
| A "Clear categories on mail" rule | Outlook 2007–2010 |

It marks most of them with bits of the rule's Flags field. [Rules §5.2](Rules.md#52-rule-flags) lists the flags and the elements each rule has.

### 2.1 By version

* **Outlook 98** makes up to three junk-mail rules when the user turns on its junk filter, and finds them again by their flags. These rules are saved in the file. The filter itself is a hidden rule in memory, which isn't saved ([§2.3](#23-the-junk-filter-in-outlook-98-2000-and-2002)).
* **Outlook 98 and 2000** have a feature named Net Folders, which adds a hidden rule named `#NET FOLDERS#` ([§4.3](#43-the-net-folders-rule)). The rule has the Net Folders condition `0x00E7` and action `0x0141`, which have no text. Outlook finds it again by its name ([Rules §7.3](Rules.md#73-conditions)).
* **Outlook 2000 and 2002** create the four rules listed in [Rules §5.2](Rules.md#52-rule-flags), and find them again by their flags.
* **Outlook 2003** replaces the junk-mail rules with its Junk E-mail Filter, and deletes the older junk-mail rules (next list). It keeps a Download Options rule (`0x40`), but at version 1100000 writes it with no element list ([Rules §5.5](Rules.md#55-rules-from-newer-versions)).
* **Outlook 2007** deletes the same junk-mail rules and keeps the Download Options rule, writing its elements at 1200000. It also creates the "Clear categories on mail" rule, which it finds by its elements rather than by a flag ([§2.2](#22-the-clear-categories-on-mail-rule)).
* **Outlook 2010–2024 and Microsoft 365** delete the same junk-mail rules and keep the Download Options rule.

The junk-mail rules that Outlook 2003 and later delete are below. The Rules Wizard window deletes them as it opens and saves that at once, so they are gone even when the user clicks Cancel.

* each rule with Flags `0x08`, `0x10` or `0x20`;
* each rule with condition `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` ("containing adult content or from *Adult Content Senders*"), whatever its Flags.

A rule named `#NET FOLDERS#` is an ordinary rule in Outlook 97. The window of later versions doesn't list it:

* **Outlook 98–2007** delete it when OK saves a change. In Outlook 98 and 2000 this doesn't apply to the first rule of the list, which takes the place of their own ([§4.3](#43-the-net-folders-rule)).
* **Outlook 2010–2024 and Microsoft 365** delete it as the window opens, also when the user clicks Cancel.

### 2.2 The "Clear categories on mail" rule

Outlook 2007 and 2010 create this rule once, and record that they have done so in bit `0x1` of the header's ClearCategoriesRuleCreated field ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)).

**Outlook 2007** checks the bit and the registry value `AcceptCategories` after loading the rules:

| `AcceptCategories` | The bit | What Outlook 2007 does |
|---|---|---|
| `0` (the default) | Clear | Adds the rule, sets the bit and saves the rules at once, which makes the rules message when there is none |
| `0` | Set | Only raises an existing rule of that shape to VersionStamp 1200000 |
| Not `0` | Set | Deletes the rule, clears the bit and saves the rules |
| Not `0` | Clear | Changes nothing |

The rule it adds is named "Clear categories on mail (recommended)". It has "assigned to any category" (`0x00F6`) and "clear message's categories" (`0x0152`), and VersionStamp 1200000, and becomes the first in the list.

In these cases Outlook doesn't add the rule, but still sets the bit, so the rule isn't added later:

* WriterVersion is below 1000000. This is so for rules that Outlook 2007 has just taken over from an older version's file ([§1](#1-the-rules-message)).
* A rule with exactly those elements already exists. Its name doesn't matter, but with one element more it isn't the same rule, and Outlook adds its own.
* The store's 8-byte server version property (`0x66570014`) has a top word of `8` or more. The top word is Exchange's major version, and `8` is Exchange 2007.

`AcceptCategories` is a DWORD under `HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Outlook\Preferences` (`14.0` in Outlook 2010).

So a user who deletes the rule doesn't get it back, because the bit stays set. Outlook finds the rule by its elements, `0x0064` ("for each *message*"), `0x00F6` and `0x0152`, and not by its name or Flags.

**Outlook 2010** does the same. It creates the same rule, still with VersionStamp 1200000, and sets, keeps or clears the bit in the same cases.

**Outlook 2013–2024 and Microsoft 365** still load and save the field, but no longer make the rule, and don't have the registry value `AcceptCategories`. So they only keep a `1` they find ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)). The rule's name is gone from Outlook 2013 too.

### 2.3 The junk filter in Outlook 98, 2000 and 2002

Outlook 98, 2000 and 2002 can look for junk e-mail and adult content in the mail that arrives, and mark the messages they find. The user turns this on for "Junk" messages, for "Adult Content" messages, or for both, on the Junk E-mail page of the Organize pane. Outlook then colours the messages of that kind or moves them to a folder.

Outlook 2003 no longer has this page, and it removes the rules that the older versions made ([Rules Wizard §12.13](RulesWizard.md#1213-the-junk-filters-rules)).

All three versions were run, except where this section says that something was read from the code ([Decompilation §22.44](Decompilation.md#2244-the-junk-filters-rules-and-lists-in-three-versions)). The page needs Internet Explorer 4 and wasn't shown. Outlook was given the commands that the page's links send.

The three versions differ in these points:

| | Outlook 98 | Outlook 2000 | Outlook 2002 |
|---|---|---|---|
| The filter's DLL | `OUTLAS.DLL` | `OUTLAS9.DLL` | `OUTLAS.DLL` |
| Lines in its lists of words | 88 | 87 | 87 |
| A message with junk words from a sender in Adult Content Senders | Marked `1` | Marked `2` | Marked `2` |
| A message whose sender has no address, or an empty one | Not marked for that | Marked `1` | Marked `1` |
| A sender's address that starts with eight or more digits | Marked `1` | Not marked for that | Not marked for that |
| Runs when no rule is there | No | No | Yes, if the feature is on |
| The Actions menu when the filter is disabled in the registry | Keeps "Junk E-mail" | Leaves it out | Not checked, because the menu needs Outlook's main window |

#### The Junk E-mail page

This was read from the page itself, which is the same in all three versions. It has one sentence for each kind, with a Turn on button that becomes Turn off:

* "Automatically *color* **Junk** messages *Gray*", and "Automatically *color* **Adult Content** messages *Maroon*". These are the values the page starts with.
* The first list has "move" and "color". With "move", the sentence ends in a list of folders: "Junk E-Mail", "Deleted Items" and "Other Folder...". "Junk E-Mail" is the value it starts with.
* The colours are Auto, Black, Maroon, Green, Olive, Navy, Purple, Teal, Gray, Silver, Red, Lime, Yellow, Blue, Fuchsia, Aqua and White. Auto is the system's window text colour. Gray is RGB(128, 128, 128) and Maroon is RGB(128, 0, 0).
* When a kind is on, the page says "New **Junk** messages will appear *Gray*." or "New **Junk** messages will be moved to *'Junk E-Mail'*."
* "For more options click here" leads to the links "Edit Junk Senders", "Edit Adult Content Senders" and "Outlook Web Site".

#### The rules it makes

Turning the feature on adds these rules to Outlook's own, turned on, with the Flags of [Rules §5.2](Rules.md#52-rule-flags):

| Rule | Flags | Elements | Made when |
|---|---|---|---|
| Exception List | `0x20` | [`0x00E9`](Elements/0x00E9.md) ("from senders on my *Exception List*"), [`0x0143`](Elements/0x0143.md) ("Do not search message for commercial or adult content") | Either kind is turned on, with "color" or "move" |
| Junk E-mail Rule | `0x08` | [`0x00EB`](Elements/0x00EB.md) ("suspected to be junk e-mail or from *Junk Senders*"), [`0x012C`](Elements/0x012C.md) ("move it to the *specified* folder") | Junk messages are turned on with "move" |
| Adult Content Rule | `0x10` | [`0x00EC`](Elements/0x00EC.md) ("containing adult content or from *Adult Content Senders*"), [`0x012C`](Elements/0x012C.md) | Adult Content messages are turned on with "move" |

* **Order.** The newest "move" rule is first and Exception List is last.
* **Turning a kind off** keeps its rule with Enabled `0`. When both are off, Exception List is off too.
* **Turning a kind on again** turns the same rule on, and asks for no folder.
* **Changing from "move" to "color"** turns the kind's rule off.
* **Finding them again.** Outlook finds the rules by their Flags, so a renamed rule is still turned on and off with the feature. A deleted rule is made again.
* **Exports** hold the three rules with the same Flags, and importing such a file keeps them (Outlook 98 and 2000).
* **Uploads.** With an Exchange mailbox, the rules are uploaded like other client-only rules ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). The Flags are only in the copy of the rule in the provider data. `PR_RULE_USER_FLAGS` (`0x66780003`) is `0` in Outlook 98 and 2000, and Outlook 2002 doesn't write it.

**The folder.** "move" with "Junk E-Mail" uses the folder "Junk E-mail" if there is one. Otherwise Outlook 98 and 2000 open Create New Folder:

* They then ask "Would you like a shortcut to this folder added to your Outlook Bar?" in the Office Assistant's balloon.
* Cancelling Create New Folder leaves the feature off, and Exception List in the list, turned off.
* When the user gives the new folder another name ("Spam"), Outlook's file still calls it "Junk E-mail", with the right entry ID. An export that Outlook 98 made later had the name "Spam".

What the Rules Wizard does with these rules is in [Rules Wizard §12.13](RulesWizard.md#1213-the-junk-filters-rules).

#### What "color" does

Outlook adds an automatic formatting rule to the folder's current view, which gives the messages' font the chosen colour. This was run in Outlook 98 and 2000. The formatting rule isn't one of the user's rules, and the rules file doesn't hold it:

| Name | Condition | Colour the page starts with |
|---|---|---|
| Commercial e-mail | "Junk E-mail Type" equals "Junk E-mail" | Gray |
| Adult Content | "Junk E-mail Type" equals "Adult Content" | Maroon |

"Junk E-mail Type" is the field for the junk-mail property (`0x10830003`), which the filter sets.

#### What it marks

The filter sets the junk-mail property (`0x10830003`) on a message: `1` for junk e-mail, `2` for adult content. It sets nothing on other messages. The conditions `0x00EB` and `0x00EC` then test that property ([`0x00EB`: Junk mail](Elements/0x00EB.md#junk-mail)).

It goes through these tests and stops at the first that gives an answer:

| Step | Outlook 98 | Outlook 2000 and 2002 |
|---|---|---|
| 1 | Sender in Exception List: no mark | Sender in Exception List: no mark |
| 2 | Sender in Junk Senders: `1` | Sender in Junk Senders: `1` |
| 3 | Words for junk e-mail: `1` | Sender in Adult Content Senders: `2` |
| 4 | Sender in Adult Content Senders: `2` | Words for junk e-mail: `1` |
| 5 | Words for adult content: `2` | Words for adult content: `2` |

* It looks for both kinds, whichever of the two is turned on. With only Junk messages turned on, a message marked `2` stays where it is.
* Words are compared without regard to case. A word that the list has for the body isn't found in the subject.
* Some tests need two words, and a message with one of them isn't marked.
* A message that arrives with the property already set keeps its value, unless the filter finds something in it.

#### The lists of senders

The lists are text files in the folder that holds Outlook's rules file ([§4](#4-outlook-98s-rules-file)): `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt`.

* They have one entry on each line, in 8-bit characters, and Outlook ends each line with CRLF. It also reads a file whose lines end with LF, that has empty lines, or whose last line has no end.
* An entry matches every sender's address that contains it, in capitals or small letters. So an entry can be an address, a domain, or any part of one.
* The rules hold only the list's name. Outlook reads `Exception List.txt` even when the rule named Exception List is turned off.

The user has two ways to change the lists. Both were run in all three versions:

* **The dialogs** "Edit Junk Senders", "Edit Adult Content Senders" and "Edit Exception List". The Organize page opens the first two. Clicking *Exception List* in its rule's description in the Rules Wizard opens the last one. OK writes the file and Cancel doesn't.
* **The menu.** Actions, Junk E-mail has "Add to Junk Senders list" and "Add to Adult Content Senders list". They add the selected message's sender at once, without showing the sender, and then say "The senders of the selected messages have been added to your Junk E-mailers list.", with the advice where to find the feature.

Two texts name the wrong list. The note in "Edit Adult Content Senders" and the message after "Add to Adult Content Senders list" both speak of the junk list, though the right file is changed.

Before the feature has been turned on, both menu commands refuse:

* **Outlook 98 and 2000** say "You must first turn on the junk e-mail feature. To set this option, click Organize, and then click Junk E-mail."
* **Outlook 2002** says "You must first turn on the Junk E-mail feature. To set this option, click Organize in Tools menu, and then click Junk E-mail."

#### When it runs

Outlook 98 and 2000 run the filter on new mail in these two cases:

* The feature is on, and a rule for received messages is turned on, whatever the rule does. Exception List is such a rule. When the user turns off or deletes the only one, the filter stops, though the feature is still on.
* The feature is off or has never been turned on, but a rule that is turned on has the condition `0x00E9`, `0x00EA` (the older form of `0x00EB`), `0x00EB` or `0x00EC`.

Rules that are turned off and rules for sent messages don't start the filter.

Outlook 2002 filters a message before it runs its rules on it, in these two cases:

* The feature is on. This is so even when there are no rules, or none is turned on.
* The feature is off, but a rule that is turned on has one of the same four conditions.

Outlook 2002 runs its rules on new mail only when a rule for received messages is turned on (read from the code). So without such a rule, it doesn't filter new mail.

#### Its settings

**The feature's switch** is a true or false property (`0x0371000B`) in the profile section `0a0d020000000000c000000000000046`, one for both kinds.

**Turned on once.** When the feature is turned on for the first time, Outlook sets a DWORD value to `1` under `HKEY_CURRENT_USER\Software\Microsoft\Office\<version>\Outlook\Options\General`. It stays `1` when the feature is turned off again.

| Version | `<version>` | Value |
|---|---|---|
| Outlook 98 | `8.0` | `FiddledWithJunkEmail` |
| Outlook 2000 | `9.0` | `FiddledWithJunkMail` |
| Outlook 2002 | `10.0` | `FiddledWithJunkMail` |

**Disabling it.** An administrator can disable the filter with the DWORD value `Disable`, set to `1`, under `HKEY_CURRENT_USER\Software\Microsoft\Office\<version>\Outlook\JunkEmail`. The version is `8.0` for Outlook 98, `9.0` for Outlook 2000 and `10.0` for Outlook 2002, and each version ignores the others' keys. Then:

* the filter never runs;
* the Rules Wizard doesn't offer `0x00EB` and `0x00EC`;
* a rule that has one of them still matches a message that arrives with the property set.

#### The filter itself

The filter is a hidden rule that Outlook builds in memory rather than saving, and runs before the user's rules. The rule has one "perform *a custom action*" element (`0x013F`). Its location is `4.0;<Office path>\outlas.dll;1;00000101001100` in Outlook 98 and 2002, and names `outlas9.dll` in Outlook 2000. Its name is `AntiSpam` (read from the code).

The DLL is an Exchange client extension that exports `ScanMessage` and `HrGetAntiSpamList`. It turns two lists of words, one for junk and one for adult content, into MAPI restrictions:

* `SUBJECT` tests `PR_NORMALIZED_SUBJECT` (`0x0E1D001F`), `BODY` tests `PR_BODY` (`0x1000001F`), `HEADER` tests `PR_TRANSPORT_MESSAGE_HEADERS` (`0x007D001F`) and `FROM` tests `PR_SENDER_EMAIL_ADDRESS` (`0x0C1F001F`).
* `BEGIN_AND` and `BEGIN_OR` lines group the tests.

Outlook 98 has 58 lines for junk e-mail and 30 for adult content. Outlook 2000 and 2002 have them as strings in `OUTLLIBR.DLL`, without the line `BODY:Dear friend`. Each entry was tried alone, and each gave its mark. The file `filters.txt` on Outlook 98's CD describes the same lists in prose.

### 2.4 The Download Options rule

Outlook 2000 and 2002 can keep large messages out of the Inbox. The user sets this in the "Download Options" dialog, and Outlook makes a rule for it, named "Large Message Rule" (Flags `0x40`).

* **In Outlook 2000** the button is "Download Options..." in the settings for offline folders.
* **In Outlook 2002** it is "Limit Message Size..." in the settings of a send/receive group.
* **Outlook 2003 and 2007** still contain the dialog, but no button opens it and no code uses the rule's name.

The dialog was run in both versions ([Decompilation §22.45](Decompilation.md#2245-the-download-options-dialog)).

#### The rule

| Element | Value |
|---|---|
| `0x00E0` ("with a size *in a specific range*") | At least the dialog's number, which is 50 at first, and at most 999999 KB |
| `0x0130` ("display *a specific message* in the New Item Alert window") | "These messages have been moved to the Large Messages folder. To view the messages, go online or synchronize the Large Messages folder." |
| `0x012C` ("move it to the *specified* folder") | "Large Messages", which Outlook makes in the user's own Exchange mailbox |
| `0x01F7` ("except if from *people or public group*") | The people in the dialog's From box |
| `0x01FE` ("except if it is marked as *importance*") | High importance |
| `0x01FC` ("except if it is flagged for *action*") | The text beside "Flagged to" |

The three exceptions are there only when the user ticks their boxes.

#### What the dialog accepts

* **The size** is a number from 1 to 999,999. For `0`, Outlook says "Please enter a size between 1 and 999,999 Kilobytes". When the user empties the box, the tick beside "Don't download messages larger than" goes, and OK saves the rule turned off with the size 50.
* **A name typed in the From box** isn't looked up in the address book. The rule gets the name and no address.
* **The list of people** is saved with five places, or more if there are more people. The places left over are [entries with no properties](Parameters/AddressParameter.md#adrentry). They make no difference when the rule runs, and the rule's description leaves them out.
* **"Flagged to" without a text** adds no exception.
* **Without an Exchange mailbox** OK makes no rule. Outlook says "The operation could not be completed. Please check your parameters. If the problem persists, try with the Rules Wizard on the Tools menu.".

#### When the rule is already there

Outlook finds the rule by its flag. A renamed rule is still found, and another rule named "Large Message Rule" isn't.

* **A rule with anything else in it** can only be turned on or off, or restored. Outlook shows the line '"*name*" rule has additional exceptions which were not set here. To edit this rule, use the Rules Wizard on the Tools menu.' and turns the other boxes off. It does so when an element was added, when the size, the message or the folder is missing, and when the importance isn't high.
* **A changed setting** makes Outlook write all the elements again. The rule keeps its name and its folder, but loses an upper size and a message that the user had set ([Outlook bugs §81](OutlookBugs.md#81-outlook-2000-and-2002-undo-changes-to-the-large-message-rule)). OK without a change saves nothing.
* **"Restore Default Rule"** deletes the rule and makes a new one at once. Cancel doesn't bring the old rule back.
  * When the rules had been sent to an Exchange server, Outlook 2000 first asked which rules to keep. After Client or Server it made the new rule. After Cancel the old rule was gone and there was no new one.
  * Outlook 2002 asks as the dialog opens. After Client, "Restore Default Rule" doesn't ask again. After Server, when the server has no such rule, the button can't be used. After Cancel the dialog opens too, and the button asks once more. When the user cancels that as well, the old rule stays.

## 3. Outlook 97's rules file

Outlook 97 keeps its rules in a file in the **Windows directory**, named after the profile: `<Windows directory>\<profile name>.RWZ`, for example `C:\WINDOWS\Outlook.RWZ` for the profile `Outlook`. The file holds Outlook 97's own copy, a G1 stream at version 970102 ([Rules §3.1](Rules.md#31-generations)). What follows was seen by running Outlook 97's Rules Wizard ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

### 3.1 The file name

Outlook 97 makes the profile name a safe file name first, in two steps:

1. If the name is a device name, it replaces the name's last character with `_`. So `CON` gives `CO_.RWZ` and `LPT1:` gives `LPT1_.RWZ`.
2. It replaces each `.`, `,`, `:`, `"`, `*`, `?`, `/`, `\`, `<`, `>` and `|` with a space. So the profile `Mr. Smith, Jr.` gives `Mr  Smith  Jr .RWZ`.

The device names are `CON`, `AUX`, `COM1`–`COM4`, `LPT1`–`LPT4`, `PRN` and `NUL`, alone or followed by `:` or `::`. The test is case-sensitive: `nul` is kept as it is.

**Double-byte code pages.** On a code page such as 932 (Japanese), the second step means to skip each lead byte's trail byte. It can still replace a trail byte that has the value of one of these characters ([Outlook bugs §35](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name)). For the profile 漾烟 (`E0 40 E0 7C`), Outlook 97 created `C:\WINDOWS\` followed by `E0 40 E0 20` and `.RWZ`.

**Names MAPI refuses.** MAPI itself refuses a profile name with any of the bytes `0x01`–`0x1F`, `;`, `=`, `[`, `\`, `]` and `0x7F`–`0xA0`. It says "The profile name contains characters that are not valid. Type a valid profile name." It tests byte by byte, on code page 932 too, so on Japanese Windows:

* a profile name can't hold hiragana, katakana or the kanji whose lead byte is `0x88`–`0x9F` (山田, 日本 and 予定表 were refused);
* kanji whose lead byte is `0xE0`–`0xFC`, and half-width katakana, are accepted (漾烟 and ｱｲｳ were).

### 3.2 Reading

Outlook 97 reads the file when it starts. It opens the file for reading, letting other programs read it but not write it, and reads it whole in one read.

When it can't open or read the file, Outlook 97 has no rules, and shows no message ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)). It then tries the rules property (`0x60030102`) of the Rules Wizard's profile section instead, but Outlook 97 never writes that property ([§3.4](#34-saving)). When the property has rules, the window shows them. With a file that it can open, even a damaged one, Outlook 97 doesn't look at the property. Outlook 98 and 2000 never read it.

* A file another program has open for writing can't be opened, even when that program lets others write it too.
* A file part of which another program has locked can be opened but not read.
* A read-only file loads as usual.

Outlook 97 then goes on as if the profile had no rules, and the Rules Wizard window shows none. When Outlook's rules were uploaded to an Exchange server, the window asks about the conflict when it opens ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)):

* Choosing Client, and then Yes to "There are no rules in your current selection. Do you wish to proceed?", keeps no rules and takes Outlook's rules off the server.
* Choosing Server brings back the rules the server runs, with "delete it" as "move it to the Deleted Items folder" and an empty template name ([Server rules §5](ServerRules.md#5-reading-server-rules-back)). The rules for sent messages don't come back, because Outlook 97 doesn't upload them.

What the window's next save does depends on the other program:

* If it has closed the file, the save replaces the file with the rules made since, and every older rule is gone.
* If it still has the file open, the save can't delete it ([§3.4](#34-saving)), and the file keeps the rules it had.

### 3.3 The profile section

Before it reads the file, Outlook 97 opens its rules' profile section (`f86ed290-3a4a-11cf-b57e-524153480001`) without asking to change it.

* In a profile that has never saved rules, the section doesn't exist. Outlook 97 then starts with no rules and doesn't open the file, even when one is there.
* It makes the section the first time it saves rules. From then on the file is read.

This was seen with Windows Messaging's own MAPI.

**Keys the user can read but not write.** MAPI opens a profile's registry key, and each profile section's key, with full access (`KEY_ALL_ACCESS`), whatever Outlook asks for.

* **The whole profile's key.** The profile can't be used at all. Outlook 97 says "An unexpected error has occurred." and then "Unable to open the Outlook window. You don't have appropriate permission to perform this operation.", and ends.
* **Only the Rules Wizard's section.** Outlook 97 starts but can't open the section. The Rules Wizard window asks about the conflict with the server's rules every time it opens, and its OK doesn't write the rules file ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

### 3.4 Saving

Outlook 97 saves the rules file only in two cases: when the Rules Wizard window's OK saves changed rules, and when Create Rule makes a rule ([Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)). It doesn't save when it starts or exits, or after rules run ([Running §5](Running.md#5-errors)).

To save, Outlook 97 deletes the file, creates it again, letting no other program open it while it writes, and writes the whole stream in one write. It uses no temporary file, and it never writes the rules to the profile. When the save fails, Outlook 97 says nothing.

**A file it can't delete.** A read-only file, or one another program has open without letting others delete it, can be neither deleted nor created again. The file keeps the rules it had.

**A full disk.** Deleting the old file frees its space first, so a save that needs no more disk clusters than the old file took works. A save that needs more clusters, or the first save of a profile, can't write the whole file, and the rules saved before are lost ([Outlook bugs §25](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk)):

* **On Windows NT** it leaves a file of 0 bytes. The next start reports the empty file as a stream that ends early ([§3.5](#35-a-file-it-cant-read)).
* **On Windows 95**, a write to a full disk writes the part that fits and reports success, so the file holds the part of the stream that fits. The first save of a profile left 0 bytes, as on Windows NT.

A save on Windows 95 that grew the file from 621 to 4506 bytes left its first 4096 bytes. The next start reports the cut file as a stream that ends early, and the next save writes a new file.

### 3.5 A file it can't read

Outlook 97 reads its own copy only at versions 960706 to 970102 ([Rules §3.2](Rules.md#32-identifying-the-format)). For any other version, and so for an exported file (G0) put in the file's place, and for a stream it can't read, it:

1. drops the rules it has read;
2. deletes the file;
3. sets its version to 970102 and the header fields back to `0`, except ServerUpdateMode, which becomes `2` (Automatically), and both Inbox Assistant fields, which become `1` ([Rules §4](Rules.md#4-rulesheader));
4. takes its own rules off the server, if the profile has an Exchange mailbox, default store or not;
5. shows "There was an error reading your rules:" followed by what went wrong (table below).

It then goes on with no rules. OK in the Rules Wizard writes no file while nothing has changed. The next save after a change writes a file with those header fields and the rules made since.

**Taking its rules off the server.** Outlook 97 shows the "Updating the server" dialog. The server rules whose provider is `RuleOrganizer` go, and other clients' rules stay. If the server's rules table drops each removed row at once, some of Outlook's rules stay ([Server rules §2](ServerRules.md#2-uploading-rules)). The Rules Wizard window then asks which rules to keep ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

**The messages.** Two of them leave a place for a file name that isn't there, so they have extra spaces.

| The message ends in | Shown for |
|---|---|
| "your rules contains an incorrect schema." | A version outside the range |
| "has a bad format.", after three spaces | An element identifier it doesn't know, or an object tag that names a class entry that doesn't exist |
| "Out of memory." | An object tag that names an object where a class should be |
| "An attempt was made to access  past its end.", after two spaces and with two before "past" | A read past the end of the stream |

A read past the end happens, for example, in a file of 0 bytes, in a file whose count of rules is wrong, or in a stream at a version before 970102 whose DocumentProperty records have MatchIfMissing.

**A stream that ends early** doesn't always get a message. Depending on where it ends, Outlook 97 refused it with one of these messages or with "contained an unexpected object.", accepted it, or failed without a message. The result depends only on the stream and where it ends. With other bytes left in memory, every length gave the same result.

* Some reads past the end get nothing, and Outlook goes on with the values it already holds.
* A read of a 4-byte value that finds only 2 or 3 of its bytes gets no message either. Outlook builds the value from those bytes and the bytes before them in its read buffer, and every later 4-byte read gives the same value.

For example, a file cut after 6 bytes holds the stamp and half of the next value. It loaded with no rules and no message, and the next save wrote each of the eight header values after the stamp as `0x000E0000`. That value is the 2 bytes `00 00` followed by the stamp's last 2 bytes, `0E 00`.

**Import Rules** says "The file you are trying to import has an improper format. No rules were added." for a damaged export. A cut one can also load with rules that have no name, or end Outlook ([Outlook bugs §18](OutlookBugs.md#18-outlook-97-reads-past-the-end-of-a-rules-file)). A file whose count of rules is too small, and one with more bytes at its end, load without a message.

## 4. Outlook 98's rules file

Outlook 98 keeps its rules in a file in the user's application data folder, named after the profile: `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. It takes the folder from Windows (`CSIDL_APPDATA`) and the name from the profile's `PR_PROFILE_NAME` (`0x3D12001E`), and adds `.RWZ`. No registry value or profile property names the file.

This section describes what Outlook 98 did when it was run with an Exchange mailbox ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it)) and with Personal Folders as the profile's default store ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)). [Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures) covers the file's name, damaged files and saves that fail. Where the path comes from was read from the code.

### 4.1 The file and its name

**When the file is made.** Outlook 98 doesn't make the file when it starts. Besides OK in the Rules Wizard window ([§4.4](#44-saving)), these write it:

* **The Rules Wizard window opens, there is no file, and the profile has an Exchange mailbox.** Outlook writes a file of 162 bytes, which holds only the `#NET FOLDERS#` rule ([§4.3](#43-the-net-folders-rule)). It is there even if the user then cancels the window. Without a mailbox, there is no file until rules are saved.
* **The user finishes Create Rule** in a message's window ([Rules Wizard §12.10](RulesWizard.md#1210-create-rule)).

When the file is already there, Outlook reads its rules as the Rules Wizard window opens, and shows them.

**The file's name.** Outlook changes the profile's name where a file name can't hold it:

* Each of `"`, `*`, `,`, `.`, `/`, `:`, `<`, `>`, `?`, `\` and `|` becomes a space. `+` and `-` are kept. The profile `A"B*C/D:E<F>G?H|I+J-K` has the file `A B C D E F G H I+J-K.RWZ`, and `Mr. Smith, Jr.` has `Mr  Smith  Jr .RWZ`.
* The code does the same for `;`, `=`, `[` and `]`, which MAPI doesn't accept in a profile's name.
* The device names `CON`, `AUX`, `PRN`, `NUL`, `COM1` to `COM4` and `LPT1` to `LPT4` get `_` in place of their last character: `CO_.RWZ`, `NU_.RWZ`, `COM_.RWZ`. `LPT1:` becomes `LPT1_`. Only names in capitals are tested, so the profile `nul` has the file `nul.RWZ`.
* A name of 64 characters, the longest MAPI takes, is kept whole.
* Each profile has its own file. A second profile of the same user starts with no rules.

Of the device names, `CON`, `NUL`, `COM1`, `LPT1:` and `nul` were run, and the others were read from the code.

**Outlook 97's file.** When Outlook 98 has no file of its own and Outlook 97's file for the profile is in the Windows folder ([§3](#3-outlook-97s-rules-file)), Outlook 98 copies it to its own folder and reads its rules. Outlook 97's file stays where it was. When Outlook 98 has a file of its own, it doesn't use Outlook 97's.

### 4.2 The layout

The file is a G1 stream at version 970812, the same layout as Outlook 98's exports ([Rules §3.1](Rules.md#31-generations)). Its header has VersionStamp 970812, and Unknown1–3 and ClearCategoriesRuleCreated `0` ([Rules §4.7](Rules.md#47-values-written-by-each-version)). The other fields depend on the user's settings and on the server:

* With "Update Exchange server" set to Automatically, ServerUpdateMode is `2` and ServerRulesOutOfDate is `0`. ServerRulesOutOfDate is `1` when the server couldn't be updated ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)).
* With Manually, both fields are `1` ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)).
* Both Inbox Assistant fields are `1` until the user answers the question about converting the Inbox Assistant's rules. No makes ConvertInboxAssistantRules `0`, and "Do not prompt me again" makes PromptToConvertInboxAssistantRules `0` ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

Every rule has Flags `0` except the ones the junk filter makes ([§2.3](#23-the-junk-filter-in-outlook-98-2000-and-2002)), and RunError `0` except in exports made after an action has failed ([Running §5](Running.md#5-errors)).

### 4.3 The `#NET FOLDERS#` rule

Outlook 98's copy starts with a rule of its own, unless the window's OK wrote it with "Update Exchange server" set to Manually:

| Field | Value |
|---|---|
| Name | `#NET FOLDERS#` |
| Enabled | `0`: turned off |
| RunError, Flags | `0` |
| ServerRule | `1` once the rules have been uploaded ([§4.4](#44-saving)) |
| Elements | `0x0190` ("apply this rule *after the message arrives*", event `0x1`), `0x0064` ("for each *message*", item type `1`), [`0x00E7`](Elements/0x00E7.md) and [`0x0141`](Elements/0x0141.md) (Net Folders), the last two with no parameter |

An Outlook 2000 sample holds the same rule turned on and with ServerRule `0` ([`0x00E7`](Elements/0x00E7.md#samples)).

**Which copies have it.** The update mode decides, and the store doesn't: with Manually, OK uploads none of the user's rules and leaves this rule out, with Personal Folders as the default store and with the mailbox. Every other copy has it ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)):

* one that OK writes with Automatically;
* one written after Update Now or after a return to Automatically;
* one that Outlook writes after starting with a copy that has it.

**When Outlook adds it.** Outlook 98's code looks only at the name of the first rule, and adds the rule when that name isn't `#NET FOLDERS#`. So a copy that already starts with it doesn't get a second one. A rule the user names `#NET FOLDERS#` takes its place: Outlook doesn't add its own, and its file holds the user's rule turned off.

**On the server.** The server's rules table always has a row for the rule, also with Manually. The row is turned off, tests for `#NET FOLDERS#` at the start of the subject, and has one deferred action ([Server rules §2](ServerRules.md#2-uploading-rules)).

**In exports and the window.** Export Rules leaves it out, and the Rules Wizard window doesn't show it, except after a save that failed. The rule then stays at the head of the window's rules, and the next export holds it ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)).

**The rest of the copy.** Apart from this rule, Outlook's copy is byte for byte the export of the same rules, with two exceptions:

* An export made before the window's OK differs in ServerRule and in the footer's Timestamp, because the upload at OK sets those two fields ([§4.4](#44-saving)).
* An export made later shows what has happened since the save. This can be a failed action ([Running §5](Running.md#5-errors)), a recipient that a forward or a Cc has changed ([AddressParameter](Parameters/AddressParameter.md)), Update Now ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)) or the start-up conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

### 4.4 Saving

The window's OK writes the file. With "Update Exchange server" set to Automatically, OK also uploads the rules to the server. In the copy that OK then writes:

* each rule for received messages has ServerRule `1`, including client-only rules and the turned-off `#NET FOLDERS#` rule;
* each rule for sent messages has ServerRule `0`;
* a rule of the user's that is turned off isn't uploaded, and has ServerRule `0`;
* the footer's Timestamp is the time of the upload ([Rules §6](Rules.md#6-rulesfooter)).

With Manually, OK writes the file without the `#NET FOLDERS#` rule and uploads none of the user's rules. Every rule has ServerRule `0`, and the footer's Timestamp is the time of the Outlook session that wrote the file ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

OK with nothing changed doesn't write the file. A rule that was turned off and on again counts as a change.

**How the file is written.** Outlook 98 empties the file it has and writes each value on its own. Outlook 97 deletes the file and writes it in one piece. While Outlook 98 reads or writes the file, other programs can read and delete it.

### 4.5 Missing and damaged files

**The file is missing.** Outlook shows no message, and the Rules Wizard window opens empty. When the server has rules, the conflict dialog comes first ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

**The file can't be read.** Outlook shows nothing when it starts, and leaves the file alone. It finds the damage the first time it needs the rules:

* **Mail arrives in the Exchange mailbox.** Outlook reads its rules only when the server hands a message back to it, and then says "bad schema" too ([Outlook bugs §111](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy)). For other mail it shows nothing.
* **Mail is downloaded to Personal Folders.** Outlook reads its rules to run them on the mail. It says "There was an error reading your rules: bad schema", runs no rule, and puts a file with only the `#NET FOLDERS#` rule in the damaged one's place.
* **The user opens the Rules Wizard**, as described here.

Opening the Rules Wizard:

1. says "There was an error reading your rules: bad schema";
2. deletes the file ([Outlook bugs §47](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read));
3. shows the conflict dialog when the server has rules.

The window has none of the file's rules, and the next save makes a new file.

**Another program has the file open for writing, or open without sharing it, when Outlook starts.** Outlook has no rules and shows no message. OK then fails ([§4.6](#46-saves-that-fail)) and the file is kept.

**Another program has locked a part of the file.** Outlook takes the file for a damaged one, and says "bad schema". It deletes the file if the other program lets others do that ([Outlook bugs §47](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)).

**The file is read-only.** The rules load, and OK fails.

**Damaged files.** This table shows what Outlook 98 does with the same damage in a file given to Import Rules and in its own file. "Refused" for Import Rules means "The file you are trying to import has an improper format. No rules were added.", and for Outlook's own file "bad schema" and no rules, as above.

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

### 4.6 Saves that fail

**The file is read-only, or another program has it open.** The window's OK says "The operation failed. An object could not be found." and the file is kept as it was. The save works only when the other program doesn't write the file itself and lets others write it.

**The disk is full.** OK says "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used.", and the window stays open.

* The file is left cut short (3,950 of 4,514 bytes when this was run), so if Outlook is closed at that point, it can't read the file afterwards. The first save of a profile without a mailbox leaves 0 bytes.
* By then the rules have been uploaded to the server.
* A save that needs no more disk clusters than the old file works on a full disk.

**The profile's settings can't be written.** OK doesn't write the file and says nothing ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

After a failed save, the rules in the window take each other's on/off states ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)).

## 5. Outlook 2000's rules file

Outlook 2000 keeps its rules where Outlook 98 does, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ` ([§4](#4-outlook-98s-rules-file)). This was seen by running Outlook 2000 with an Exchange mailbox and automatic updates ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)). What it does with missing and damaged files, and when a save fails, was seen in its Rules Wizard window ([Decompilation §22.47](Decompilation.md#2247-the-rules-file-of-outlook-97-98-and-2000)).

* **The layout.** A G1 stream, stamped 970812 or, once the rules need it, with a later stamp ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* **Compared with Outlook 98's file.** For the same rules at 970812, the file is the same byte for byte, except for the footer's Timestamp and values that belong to the mailbox, such as entry IDs.
* **The `#NET FOLDERS#` rule.** Every copy saved with "Update Exchange server" set to Automatically starts with this rule, turned off. No copy saved with Manually has it ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). As in Outlook 98 ([§4.3](#43-the-net-folders-rule)), exports and the window leave it out, and a copy never gets a second one.
* **Saving.** OK in the Rules Wizard window writes the file. The footer's Timestamp is the time of the upload. Exports made before OK have ServerRule `0` and the Timestamp for "never saved" ([Rules §6](Rules.md#6-rulesfooter)).
* **ServerRule.** With automatic updates, every rule for received messages in the file has ServerRule `1`, including the `#NET FOLDERS#` rule, and every rule for sent messages has `0`. With Manually, every rule has `0`.
* **Reading.** When Outlook 2000 starts and the file is there, the Rules Wizard window shows its rules.
* **Other stamps.** Outlook 2000 reads its own file stamped 980412 or 980414 instead without asking about versions. The export and its own copy then have that stamp.

### 5.1 Missing and damaged files

* **The file is missing.** There are no rules and no message. With an Exchange mailbox, Outlook 2000 writes a file of 162 bytes as it starts, with only the `#NET FOLDERS#` rule. Outlook 98 does that when the Rules Wizard window opens.
* **The file is damaged.** Outlook says "There was an error reading your rules: bad schema", deletes the file and has no rules ([Outlook bugs §47](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read)). A damaged file that is read-only is kept. With an Exchange mailbox this happens as Outlook starts, and a file with only the `#NET FOLDERS#` rule takes the damaged one's place. Without one it happens as the Rules Wizard window opens.
* **Another program has the file open for writing**, whether or not it shares the file. There are no rules and no message, and the file is kept ([Outlook bugs §26](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open)).
* **Another program has locked a part of the file.** Outlook 2000 takes the file for a damaged one, as Outlook 98 does.
* **The file is read-only.** The rules load.

**The file is stamped 1000000 or later.** Outlook says "Outlook has detected existing rules created by an unsupported version.", and asks whether to delete the rules. Yes deletes the file without another message. No keeps the file, and Outlook has no rules. A text file gets the same question, because its first four characters are read as the stamp.

**Damaged files.** This table shows what Outlook 2000 does with the files of [§4.5](#45-missing-and-damaged-files)'s table, as an import and as its own file. "Refused" for an import means that Import Rules says "The file you are trying to import has an improper format. No rules were added." "Deleted" means that Outlook shows the "bad schema" message and deletes the file.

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

The files in this table have two or three rules. A file with only one rule can load with a stamp that is too old, but the rule then has no conditions and no actions ([Rules §3.2](Rules.md#32-identifying-the-format)). As Outlook 2000's own file it loads in this way at `0` and 960705, and is deleted at 970102.

For a file stamped 1000000, Import Rules says "Could not import rules.  The rules were created with a later version."

### 5.2 Saves that fail

The Rules Wizard's window says the same as in Outlook 98 ([§4.6](#46-saves-that-fail)), and stays open:

* **The file is read-only, or another program has it open.** The file is kept. The save works only when the other program doesn't write the file itself and lets others write it.
* **The disk is full.** When the file has to grow, it is left cut short, and the next start can't read it. The first save leaves 0 bytes. A save of the same size works.
* **The profile's settings can't be written.** Outlook writes nothing and gives no error ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

OK works once there is room, or once the file can be written ([Outlook bugs §25](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk)).
