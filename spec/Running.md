# Running Outlook Rules

This document describes how Outlook runs rules on the client: when it runs them, how it tests each condition, and what each action does to a message. It is a companion to the [file format specification](Rules.md), which defines the rules themselves. Rules that the Exchange server runs are described in [Exchange server rules](ServerRules.md).

As in the format specification, a statement about an Outlook version was read from that version's code, or seen by running Outlook or its own functions ([Rules §1.5](Rules.md#15-conventions)). The text says which where it matters. The evidence, with addresses, is in the [decompilation notes](Decompilation.md).

## Contents

* [1. When rules run](#1-when-rules-run)
  * [1.1 Cached Exchange Mode](#11-cached-exchange-mode)
* [2. Processing the rules](#2-processing-the-rules)
  * [2.1 Rules left to the server](#21-rules-left-to-the-server)
  * [2.2 What each version does](#22-what-each-version-does)
* [3. Condition tests](#3-condition-tests)
* [4. Actions](#4-actions)
  * [4.1 Rules for sent messages](#41-rules-for-sent-messages)
  * [4.2 Mail that isn't answered or forwarded](#42-mail-that-isnt-answered-or-forwarded)
* [5. Errors](#5-errors)
  * [5.1 What counts as a failure](#51-what-counts-as-a-failure)
  * [5.2 Failures in Outlook 97](#52-failures-in-outlook-97)
  * [5.3 Failures in Outlook 98 and 2000](#53-failures-in-outlook-98-and-2000)
  * [5.4 Failures in Outlook 2002 and later](#54-failures-in-outlook-2002-and-later)
* [6. Unsafe actions](#6-unsafe-actions)

## 1. When rules run

Outlook runs its rules when:

* a message arrives;
* a message is sent;
* it handles a deferred action message from the Exchange server;
* the user asks for it on a folder, from Outlook 2000 on.

Each of these sets a **run mode**, which says what kind of message is being processed:

| Mode | Messages | Rules that match |
|---|---|---|
| `0` | A received message | Rules on received messages (event `0x1`). |
| `2` | A sent message | Rules on sent messages (event `0x4`). Outlook first saves the message, even when it has no rules to run. |
| `4` | Messages already in a folder | Both kinds of rule. |

The events are the flags of `0x0190` ("apply this rule *after the message arrives*"), described in [EventParameter](Parameters/EventParameter.md):

* From Outlook 2000 on, the flag "arrives" (`0x1`) matches only in modes `0` and `4`, and "sent" (`0x4`) only in modes `2` and `4`.
* Outlook 97 and 98 have no mode `4`, and run no rule when it is given to them.
* No version runs a rule in any other mode.

The modes each version uses:

| Versions | New mail | A sent message | A deferred action message | Messages already in a folder |
|---|---|---|---|---|
| Outlook 97 and 98 | `0` | `2` | `0` | Not in these versions |
| Outlook 2000–2003 | `0` | `2` | `0` | `4` |
| Outlook 2007–2024 and Microsoft 365 | `0` | `2` | `0`, or `4` when Outlook's cleanup has marked the message ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)) | `4` |

Each version's modes for new mail, sent messages and deferred action messages were run ([Decompilation §22.94](Decompilation.md#2294-run-modes-and-outlooks-cleanup)).

In Outlook 2003, the run that Cached Exchange Mode starts also uses mode `0` ([§1.1](#11-cached-exchange-mode)).

**Messages already in a folder.** The run goes through a folder, and through its subfolders if you ask for them. It reads the folder's list of messages 500 at a time until there are no more. Outlook 2000 and every later version do this ([Decompilation §22.70](Decompilation.md#2270-folder-runs-marked-rules-and-the-offline-state)).

From Outlook 2000 on, the run starts from the Run Now button of Run Rules Now, and from the box on the wizard's last page that offers to run the rule on messages that are already in the folder.

**Outlook 97.**

* It skips new mail when no enabled rule is for received messages, and a sent message when no enabled rule is for sent ones. With only rules for sent messages, it didn't open new mail at all.
* A sent message's rules run once Outlook has finished writing the message. Outlook then saves the message and submits it.
* New mail is what the default store reports as new ([Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard)). This includes mail that Internet Mail collects by POP3. [§3.3](#33-what-each-version-does) says which properties that mail has.
* When a server rule had moved mail out of the Inbox, the mail was reported in its new folder, and the rules ran on it there.
* A deferred action message makes Outlook run all its rules on the original message, except uploaded rules that the server runs by itself. Outlook does this only for the messages waiting when its main window opens. It deletes one that arrives later without running the rules ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
* No other bit of the event flags matches, and no rule runs in any mode but `0` and `2`.

This was seen by running Outlook 97 ([Decompilation §22.96](Decompilation.md#2296-which-mail-starts-a-run)), on Windows Messaging's Personal Folders and Internet Mail (for POP3, and for a message sent by SMTP) and with the CD's Exchange client.

**Outlook 98.**

* It skips mail that no enabled rule is for, and runs a sent message's rules at the same point as Outlook 97 ([Decompilation §22.96](Decompilation.md#2296-which-mail-starts-a-run)).
* It asks its default store for new-mail notifications when an idle task first runs, about 6 seconds after its window opens. Check for New Mail makes it ask at once. No rule runs in Personal Folders on mail that arrives before Outlook has asked.
* Its rules also run on mail that Internet Mail collects by POP3 ([Decompilation §22.97](Decompilation.md#2297-mail-collected-by-internet-mail)).
* It handles deferred action messages that arrive while it is running as well as those waiting when it starts.

Outlook 98 was run with rules for received messages on mail that the Exchange client downloaded to Personal Folders as the default store, and on deferred action messages. Its rules for sent messages were run on mail sent from its own message form through the mailbox ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

**Outlook 2000.**

* It skips mail that no enabled rule is for, and runs a sent message's rules at the same point as Outlook 97 ([Decompilation §22.96](Decompilation.md#2296-which-mail-starts-a-run)).
* It asks its default store for new-mail notifications 5 seconds after its window opens. No rule runs in Personal Folders on mail that arrives before that.
* Its rules also run on mail that Internet Mail collects by POP3 ([Decompilation §22.97](Decompilation.md#2297-mail-collected-by-internet-mail)).
* Its rules ran on mail downloaded to Personal Folders, on deferred action messages, including one that was waiting when it started, and on mail sent through its object model ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). Mail sent from its own message form wasn't run.
* Its functions were also run by themselves on a message already in a folder, where rules for received messages ran, and on a sent message, where they didn't ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)).
* The functions that run rules on deferred action messages match Outlook 98's ([Decompilation §5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter)).

**Outlook 2002–2024 and Microsoft 365.** Which rules run in each mode was seen by running each version's own functions ([§2](#2-processing-the-rules)). What starts a run, and with which mode, was read from the code ([Decompilation §7.4](Decompilation.md#74-running-client-rules), [§11.4](Decompilation.md#114-running-client-rules), [§12.5](Decompilation.md#125-running-client-rules), [§13.5](Decompilation.md#135-running-client-rules), [§14.5](Decompilation.md#145-running-client-rules), [§15.5](Decompilation.md#155-running-client-rules)).

### 1.1 Cached Exchange Mode

* **Outlook 2003** exports a function, `HrTriggerCachedExchangeRules`, that Office 2003's Exchange store provider (`EMSMDB32.DLL`) calls. Outlook then goes through the waiting deferred action messages on its main thread, and runs the rules they name in mode `0`.
  * Outlook deletes each message once it has run its rule, or when the original message is gone. It leaves other providers' messages alone.
  * The store provider calls the function only when such messages are waiting: when the Deferred Action Folder's contents table has rows as synchronization starts, or when the table reports a new row or has to be read again.
  * The store provider restricts that table to the messages of three rule providers: Outlook's own rules (`RuleOrganizer`), the Out of Office Assistant's (`MSFT:TDX OOF Rules`) and the Inbox Assistant's (`MSFT:TDX Rules`).
  * For each provider it matches the name (`RuleOrganizer2` for Outlook's rules) followed by exactly this computer's ID, or any shorter name that starts with the plain name. A name with another computer's ID is as long, so it isn't matched. Upper and lower case count as different.
  * The store provider gets this computer's ID from Outlook's `HrGetRulesMachineID`. The ID is 32 hexadecimal digits and a null. [`0x00EF`](Elements/0x00EF.md#this-computer) says where Outlook keeps it.
  * The rules themselves are stored and read exactly as in online mode.
* **Outlook 2007** no longer exports `HrTriggerCachedExchangeRules`, but still exports `HrGetRulesMachineID`. It already handles cached mode as Outlook 2010 does.
* **Outlook 2010–2024 and Microsoft 365** export neither function, and nothing starts a run for Cached Exchange Mode alone. What they do in cached mode is part of how they handle deferred action messages ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

## 2. Processing the rules

Outlook goes through the rules in list order. For each rule, Outlook 2002–2024 and Microsoft 365 take these steps:

1. The run stops if it was aborted, or if an earlier rule stopped it. A rule that was already acting on the message when the run was aborted still finishes. Outlook 97, 98 and 2000 do the same.
2. Outlook skips a rule newer than its own version, which it keeps unparsed ([Rules §5.5](Rules.md#55-rules-from-newer-versions)).
3. Outlook skips a rule that it leaves to the server ([§2.1](#21-rules-left-to-the-server)).
4. Outlook skips a rule that is turned off.
5. Outlook tests the conditions and then the exceptions, and stops at the first that fails, so they are combined with AND ([§3.1](#31-the-order-of-the-tests)).
6. If they all pass, the actions run one after the other, in the order below. Outlook updates RunError and Enabled after each one ([Rules §5.1](Rules.md#51-ruleheader)).
7. The run stops if one of the actions set the stop flag. Otherwise Outlook goes on to the next rule.

**The order of the actions** is Outlook's own, whatever order the file has them in. It is the order in [Rules §5.4](Rules.md#54-element-order). For example, "mark it as *importance*" runs before "move a copy to the *specified* folder", so the copy has the importance even when the file lists the copy first. Every version does this ([Decompilation §22.20](Decompilation.md#2220-the-order-in-which-a-rules-actions-run)).

These actions set the stop flag:

* "stop processing more rules" (`0x0142`);
* "delete it" (`0x012D`), which also marks the message as gone, so no rule runs after a message is deleted;
* "permanently delete it" (`0x014A`), in the same way, except in Outlook 2000, where the rules below still run;
* in Outlook 2000–2007, the Net Folders action (`0x0141`).

When the run finishes, Outlook 2002 and later save the rules if an action failed. The stored rule is then off, with RunError `1`. Outlook 97, 98 and 2000 don't save them ([Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests)).

The order of the steps was read from the code of Outlook 2003 and 2010–2016. In Outlook 2019–2024, steps 3 to 5 were read and are the same, and the rest of the run matches Outlook 2016's. So does Microsoft 365's ([Decompilation §12](Decompilation.md#12-outlook-2019), [§15](Decompilation.md#15-microsoft-365)). What each step does was seen by running every version from 2002 ([§2.2](#22-what-each-version-does)).

### 2.1 Rules left to the server

The rules file marks a rule that is on the server with ServerRule `1` ([Rules §5.1](Rules.md#51-ruleheader)). Outlook 2002–2024 and Microsoft 365 use the mark in two cases:

| What started the run | ServerRule `0` | ServerRule `1`, and the server can do the whole rule | ServerRule `1`, and part of it is for the client |
|---|---|---|---|
| New mail | Runs | Runs | Runs |
| Sent mail or Run Rules Now, in an Exchange mailbox | Runs | Left out | Runs |
| Sent mail or Run Rules Now, in another store such as a PST | Runs | Runs | Runs |
| A deferred action message that holds one byte ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)) | Left out | Runs only when Outlook is offline, and only if it moves or copies the message (`0x012C` or `0x0139`) | Runs |

So a rule that the server has already carried out on new mail runs again in Outlook, if Outlook runs its rules on that mail at all ([Outlook bugs §7](OutlookBugs.md#7-outlook-97-forwards-a-message-twice)).

[Server rules §1](ServerRules.md#1-which-rules-run-on-the-server) says which rules the server can do by itself. Outlook is online when the MAPI offline state has the bit `MAPIOFFLINE_STATE_ONLINE` ([`IMAPIOffline::GetCurrentState`](https://learn.microsoft.com/en-us/office/client-developer/outlook/mapi/imapioffline-getcurrentstate)). In the first three rows, being online made no difference.

Outlook 2003 and later also have two marks for a rule in memory, "(OOF)" and "(External)". No rules file was found that sets them ([Rules Wizard §3](RulesWizard.md#the-marks-oof-and-external)). A marked rule isn't left to the server:

| What started the run | A marked rule |
|---|---|
| New mail | Runs |
| Sent mail or Run Rules Now | Runs, also when the server has the rule and can do all of it |
| A deferred action message that holds one byte | Left out |

The table was seen by running each version's own functions with "move it", "delete it" and a category, and in the last row "move a copy" too ([Decompilation §22.11](Decompilation.md#2211-rules-on-new-mail-that-are-on-the-server)). That the second and third rows are for sent mail and Run Rules Now was matched by reading Outlook 2007's code.

**Outlook 97, 98 and 2000.** Outlook 97 leaves out a rule with ServerRule `1` that the server can do, on new mail too, when the message is in an Exchange mailbox. All three versions do the same with mail that was received at an Exchange address and downloaded to Personal Folders ([Outlook bugs §112](OutlookBugs.md#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store)). Outlook 98 and 2000 run their rules in the mailbox only for deferred action messages. They then leave out a rule with ServerRule `0`, and one that has nothing for the client to do ([Outlook bugs §7](OutlookBugs.md#7-outlook-97-forwards-a-message-twice)). Outlook 97 runs every rule for a deferred action message ([Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests)).

### 2.2 What each version does

**Outlook 97.**

* It first saves the message, then goes through the rules in list order.
* It skips a rule whose Enabled is `0`. Any other value counts as enabled.
* A rule for arriving messages ("apply this rule after the message arrives") runs only on arriving ones, and a rule for sent messages only on sent ones.
* A rule's conditions are combined with AND, and an exception is its condition inverted.
* "Delete it" and "move it to the *specified* folder" end the run: the rules after them don't run, and those before them keep their effect. In Outlook 98 and later, "move it" doesn't end the run.
* The actions' changes to the message are collected and written once, at the end of the run, and only if the message was opened for writing (`PR_ACCESS_LEVEL` = `1`). So two "assign it to the *category*" rules give one write with both categories.

This was seen by running Outlook 97's own rules code on test messages ([Decompilation §3.4](Decompilation.md#34-the-rule-evaluator)). Outlook 97 itself was also run, with rules made in its Rules Wizard ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)):

* "Delete it" moved a message that arrived in the Inbox to Deleted Items.
* "Move it to the specified folder" moved one to the folder chosen.
* A rule for sent messages with "move a copy to the specified folder" copied a message sent from Outlook's own message form to the folder chosen, before Outlook submitted it.

**Outlook 98 and 2000.** Running both on mail in Personal Folders and in the mailbox showed ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server)):

* A rule with "assign it to the *category*" and "stop processing more rules" keeps the rule below it from running.
* "Delete it" moves the message to Deleted Items.

In Outlook 2000, "delete it" and the Net Folders action also kept the rule below from running ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)).

**Outlook 2002–2024 and Microsoft 365.** In each of these versions:

* a rule for received messages runs in modes `0` and `4`, and a rule for sent messages in modes `2` and `4`;
* a rule that is turned off doesn't run;
* an exception gives the opposite result to its condition;
* "stop processing more rules", "delete it" and, in Outlook 2002–2007, the Net Folders action keep the rules below from running. After "stop processing more rules", the other actions of the same rule still run;
* a rule whose action fails doesn't keep the rules below from running.

This was seen by calling the functions that run their rules on test messages, without starting Outlook ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). "Permanently delete it" was run to the end only in Outlook 2002 and 2003, where it also kept the rules below from running. In Outlook 2010 and later the rules below stopped once the main thread reported the message as deleted ([Decompilation §22.95](Decompilation.md#2295-actions-on-the-main-thread)).

**RSS items.** Outlook 2007–2024 and Microsoft 365 skip a message whose class is `IPM.Post.Rss`, or starts with `IPM.Post.Rss.`, unless "Enable rules on all RSS Feeds" is on ([Rules Wizard §3](RulesWizard.md#3-dialogs-by-version)). No rule then runs on it, not even one without conditions. Outlook 2002 and 2003 don't have the setting, and run their rules on such a message as on any other.

## 3. Condition tests

Each condition is a test on the message being processed. An exception is the same test with the result inverted. Each condition's page gives its test in each version ([Elements](Elements/README.md)). This section compares the versions.

**Identifiers that no version defines** can't be in a rule that Outlook has loaded ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)). Given to a loaded rule in memory, `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` match no message in any version ([Decompilation §22.27](Decompilation.md#2227-identifiers-that-no-version-defines)).

**A condition without its value** ends Outlook with an access violation in many cases, such as an importance that isn't set. Otherwise it matches no message, and an exception lets every message through. [Outlook bugs §73](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) lists the elements for each version.

### 3.1 The order of the tests

Outlook tests a rule's conditions first, then its exceptions, and stops at the first that fails. Within each group it uses an order of its own, whatever order the file has them in. It isn't the order in [Rules §5.4](Rules.md#54-element-order).

* Words in the recipient's address (`0x00E5`) are tested after the importance (`0x00D2`), for example.
* "Except if from *people or public group*" (`0x01F7`) is tested before anything else, even the conditions.

Every version gave the same results for the pairs of tests it was given. [Decompilation §22.39](Decompilation.md#2239-the-order-of-the-tests-and-what-outlook-reads-for-them) has the whole order in Outlook 2003.

The order makes a difference only when a test crashes. A rule with a condition that has no value ends Outlook only if every test before it passes ([Outlook bugs §73](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value)).

### 3.2 What Outlook reads for the tests

**The body.** Outlook fetches the message's body once, before the first rule, when any rule that is on needs it. That includes rules the run never gets to, such as those below "delete it", and rules for sent messages.

| Versions | What needs the body |
|---|---|
| Outlook 97 | Nothing in particular. It always fetches the body |
| Outlook 98–2002 | Words in the body (`0x00CE`), words in the subject or body (`0x00CF`), their exceptions, and the junk-mail conditions (`0x00E9`–`0x00EC`) |
| Outlook 2003–2024 and Microsoft 365 | Words in the body, words in the subject or body, and their exceptions |

**The recipients.** Outlook reads the message's recipient table when the first of these tests runs, and uses the same rows for the rest of the run:

* `0x00C8` ("where my name is in the To box");
* `0x00C9` ("sent only to me");
* `0x00CA` ("where my name is not in the To box");
* `0x00CC` ("sent to *people or public group*");
* `0x00E2` ("where my name is in the Cc box");
* `0x00E3` ("where my name is in the To or Cc box");
* `0x00E5` ("with *specific words* in the recipient's address");
* the exceptions of these seven.

**The address book.** Outlook then asks the address book (`IAddrBook::PrepareRecips`) to fill in these properties of each row:

| Versions | Properties |
|---|---|
| Outlook 97 | `PR_ENTRYID`, `PR_SEARCH_KEY`, `PR_RECIPIENT_TYPE`, `PR_DISPLAY_NAME` and `PR_ADDRTYPE` |
| Outlook 98–2002 | Outlook 97's five, and `PR_EMAIL_ADDRESS` |
| Outlook 2003–2024 and Microsoft 365 | Outlook 98's six, and `PR_SMTP_ADDRESS` (`0x39FE001F`) |

No other condition uses the address book while rules run. Neither does any action that could be run without starting Office. If the address book returns an error, the first of these tests gets a wrong result ([Outlook bugs §75](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails)).

**The user.** Outlook recognises the user by a recipient's `PR_SEARCH_KEY` (`0x300B0102`). The name and the e-mail address make no difference.

* **Outlook 97, 98 and 2000** compare it with the search key of the address entry that `IMAPISession::QueryIdentity` gives. They also use what the mail service says about the user in the message ([§3.3](#33-what-each-version-does)).
* **Outlook 2002 and later** compare it with the search keys of the user's own addresses.
* **From Outlook 2003** the address book gives each row the search key of the recipient's address book entry. So the row's `PR_ENTRYID` (`0x0FFF0102`) decides, and the search key that the message had is lost.

### 3.3 What each version does

**Outlook 97** has a test for every element in its table. It also has one for each of the four conditions in [Rules §7.6](Rules.md#76-identifiers-outside-the-tables), although it refuses to load a file that has one of those four.

* "Is a meeting" means `IPM.Appointment` or `IPM.Schedule.Meeting.Request`, and "is a task" means `IPM.Task` or `IPM.TaskRequest`.
* The conditions on the user (`0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`) use `PR_MESSAGE_TO_ME` and `PR_MESSAGE_CC_ME`, and also look for the user among the recipients.
  * When `PR_RECEIVED_BY_ADDRTYPE` (`0x0075001E`) is "EX", an Exchange mailbox received the mail, and only properties count. "Where my name is in the To or Cc box" (`0x00E3`) then also needs `PR_MESSAGE_RECIP_ME` (`0x0059000B`) to be true.
  * For other mail, a recipient with no address type ends Outlook 97 ([Outlook bugs §10](OutlookBugs.md#10-outlook-97-crashes-on-a-recipient-with-no-address-type)).
  * Outlook 98 and 2000 do the same ([Decompilation §22.19](Decompilation.md#2219-the-conditions-on-the-user)).

**Mail collected by Internet Mail.** Internet Mail is the POP3 and SMTP service in Outlook 97, 98 and 2000. Each version has its own, and they don't store the same properties ([Decompilation §22.97](Decompilation.md#2297-mail-collected-by-internet-mail)):

| Property | Outlook 97 | Outlook 98 and 2000 |
|---|---|---|
| `PR_MESSAGE_CLASS` (`0x001A001E`) | `IPM.Note.RFC822` | `IPM.Note` |
| `PR_IMPORTANCE` (`0x00170003`) | Always `1` (Normal) | From the `Importance` or `X-Priority` header |
| `PR_SENSITIVITY` (`0x00360003`) | Always `0` (Normal) | From the `Sensitivity` header |
| Categories | None | From the `Keywords` header |
| `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME`, `PR_MESSAGE_RECIP_ME` | Not set | Not set |

* **The user.** The three properties about the user are missing, so the recipient rows decide the conditions on the user in all three versions.
* **Outlook 97.** The conditions on importance, sensitivity and categories don't see what the sender chose. A rule that "uses the Message form" (`IPM.Note`, [`0x00E4`](Elements/0x00E4.md)) doesn't match this mail.
* **Outlook 98 and 2000.** All of these conditions work on this mail.

**Outlook 98** has the same design.

* Document properties are matched with MatchIfMissing pairs ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).
* A size is rounded down to whole kilobytes, where Outlook 97 rounds it up ([`0x00E0`](Elements/0x00E0.md#running)).
* A person in the rule matches without a `PR_RECIPIENT_TYPE` (`0x0C150003`), which Outlook 97 needs ([AddressParameter](Parameters/AddressParameter.md#properties-that-the-conditions-need)).
* The date span (`0x00E1`, "received *in a specific date span*") is compared in UTC, where Outlook 97 uses local time ([Outlook bugs §5](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc)).
* Two of the hidden conditions that only a file can bring in were run in Personal Folders ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)). `0x00E7` (Net Folders) matched a message whose subject starts with `#NET FOLDERS#`, and `0x00E9` ("from senders on my *Exception List*") matched every message ([`0x00E7`](Elements/0x00E7.md#running), [`0x00E9`](Elements/0x00E9.md#running)).
* Each of the 25 conditions the wizard offers for received messages was run in Personal Folders. Each matched the message it was given to match and not the other, and each of the 23 exceptions did the opposite ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)). Some of them were also run on sent mail.

**Outlook 2000** has the same design. Its tests are the same except for "with *specific words* in the sender's address" (`0x00E6`, `0x0212`), which also looks at Exchange senders ([Outlook bugs §40](OutlookBugs.md#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address)).

* A condition with several words matches when any one of them is there.
* Each condition and exception its wizard offers was run on a message it matches and one it doesn't, in Personal Folders and in the mailbox. Those offered for sent messages were also run on mail being sent ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).
* The size conditions ([`0x00E0`](Elements/0x00E0.md)) and the ones the wizard doesn't offer were run by themselves ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)).

**Outlook 2002** has the same design too, with these differences:

* `0x00E9` matches every message.
* The conditions on the user (`0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`) use only the recipient table. They don't use `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME` or `PR_MESSAGE_RECIP_ME`.

**The later versions** differ from Outlook 2002 in a few tests:

* **Outlook 2003** has the same tests as Outlook 2002 for the conditions on the user, on addresses and on the date span, and adds one on meeting invitations ([`0x00F1`](Elements/0x00F1.md#running)).
* **Outlook 2007** adds tests for its new conditions, each described on its page.
* **Outlook 2010** has the same tests as Outlook 2007, except that the Net Folders condition ([`0x00E7`](Elements/0x00E7.md)) never matches.
* **Outlook 2013** is the same as Outlook 2010, except that `0x00ED` ("with a relevance *in a specific range*") never matches.
* **Outlook 2016** tests every condition as Outlook 2013 does, with two differences ([Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element)):
  * It no longer tests the InfoPath form type (`0x00F4`), which never matches.
  * When it compares two e-mail addresses for "from *people or public group*" (`0x00CB`) and "sent to *people or public group*" (`0x00CC`), a domain name with characters outside ASCII and its encoded form (`xn--…`) count as the same. Outlook 2013 treats them as different.
* **Outlook 2019–2024 and Microsoft 365** are the same as Outlook 2016, and also compare domain names in this way ([Decompilation §12.10](Decompilation.md#1210-evidence-for-each-element), [§13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)). The date span (`0x00E1`) is the exception: they compare it in local time, unless an Office setting turns this off ([Outlook bugs §5](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc)).

**Outlook 2002–2024 and Microsoft 365** were run with rules for 38 of the conditions and 29 of their exceptions on 80 messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). Outlook 2016, 2019, 2021, 2024 and Microsoft 365 gave the same result for every rule and message. The other results differed only where a version changed:

* the junk-mail conditions (`0x00E9`–`0x00EC`) match only in Outlook 2002;
* RSS items are skipped from Outlook 2007 on ([§2](#2-processing-the-rules));
* the Net Folders condition (`0x00E7`) matches in Outlook 2002–2007 only;
* the relevance range (`0x00ED`) works in Outlook 2002–2010 only;
* the InfoPath form type (`0x00F4`) matches in Outlook 2007–2013 only.

### 3.4 Where Outlook and the server disagree

The same condition can match a message when the Exchange server tests it and not when Outlook does, or the other way round. These conditions do:

| Condition | Outlook's test | The server's test |
|---|---|---|
| Size (`0x00E0`) | Whole kilobytes, with both bounds included | Bytes. Outlook 97's form includes the bounds, and the later ones leave them out |
| Date span (`0x00E1`) | To the nearest minute, with both bounds included. In UTC in Outlook 98–2016, and in local time in Outlook 97 and from Outlook 2019 | To the second, without the bounds, and at the right time |
| Form (`0x00E4`), from Outlook 2002 | The form's class, or that class followed by "." and more | Any class that starts with the form's class, such as `IPM.Note.Vacations` for `IPM.Note.Vacation` |
| Words in the message header (`0x00E8`), from Outlook 2002 | The case must be the same | The case doesn't matter |
| Meeting invitation (`0x00F1`), from Outlook 2003 | One of two classes, or one of them followed by "." and more | Any class that starts with one of the two |

Outlook 2000's own test of a form is the server's: it matches `IPM.Note.Vacations` too. Outlook 97 rounds dates and sizes in its own way ([`0x00E0`](Elements/0x00E0.md#running), [`0x00E1`](Elements/0x00E1.md#running)).

Some conditions have no form that the server can test. The server then hands every message to Outlook, which tests the condition itself ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). These are the words in the recipient's address, categories, document properties, the account, the relevance range, the InfoPath form type and the junk-mail conditions, and from Outlook 2010 the Net Folders condition.

The other conditions matched the same messages on both sides in every version ([Decompilation §22.40](Decompilation.md#2240-outlooks-tests-and-the-servers)).

## 4. Actions

The actions collect their changes to the message and save them together. Each action's page says what it does in each version ([Elements](Elements/README.md)).

**Hidden actions.** Outlook has nothing to do for some of the hidden actions. Such an action does nothing, and Outlook reports no error ([§5](#5-errors)):

| Versions | Actions with nothing to do |
|---|---|
| Outlook 98 | `0x0134`, `0x0135`, `0x013D` and `0x0140` |
| Outlook 2000 and 2002 | `0x0134`, `0x0135`, `0x013D`, `0x0140` and `0x0143` |
| Outlook 2003 and 2007 | `0x0134`, `0x0135`, `0x013D`, `0x0140`, `0x0143` and `0x014E` |
| Outlook 2010–2024 and Microsoft 365 | `0x0134`, `0x0135`, `0x013D`, `0x0140`, `0x0143`, `0x014D` and `0x014E` |

`0x0134`, `0x0135`, `0x013D` and `0x0140` have no text. Some of these actions can't be in a rule that Outlook has loaded:

* No version defines `0x0134`, `0x0135` or `0x013D`, so a rule that has one doesn't load ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)).
* Outlook 2010–2024 and Microsoft 365 don't load a rule with `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification") either ([Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions), [§11.9](Decompilation.md#119-running-its-load-and-save-functions), [§12.9](Decompilation.md#129-running-its-load-and-save-functions), [§13.9](Decompilation.md#139-running-its-load-and-save-functions), [§14.9](Decompilation.md#149-running-its-load-and-save-functions), [§15.9](Decompilation.md#159-running-its-load-and-save-functions)).

**Outlook 97** carries out each action in its table.

**Outlook 98** carries out the actions from `0x012C` ("move it to the *specified* folder") to `0x0142` ("stop processing more rules"), except the four in the table above.

* It puts a rule's actions in an order of its own. Started with a rules file whose rule had "move a copy to" before "assign it to the *category* category", it exported the category first.
* The hidden actions `0x0140`, `0x0141` (Net Folders) and `0x0143` ("Do not search message for commercial or adult content"), loaded from a file, left the messages as they were and showed nothing ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)). When the profile has a Net Folders folder, `0x0141` moves the message into it ([`0x0141`](Elements/0x0141.md#running)).
* Microsoft's AdContac custom action ended Outlook 98 ([Outlook bugs §37](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010)).
* Each action the wizard offers for received messages was run in Personal Folders and from deferred action messages. Each action for sent messages was run on mail being sent ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

**Outlook 2000** adds the actions up to `0x014A` ("permanently delete it").

* "Redirect it to" (`0x0144`) fails with "The redirect action is not currently supported with Run Rules Now."
* "Have server reply using" (`0x0146`) fails outside an Exchange mailbox, and "add *number* to relevance" (`0x0145`) fails unless the registry has the `Relevance` key ([`0x0145`](Elements/0x0145.md#running)). Both give "This action is not available in the current mode." ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)).
* A failing action turns the rule off, unless a later action succeeds ([§5](#5-errors)).
* Each action the wizard offers was run on mail that arrived or mail being sent ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). The server ran move, copy, delete, forward, redirect, forward as attachment and server reply. Outlook ran the others from the deferred action message.

**In Outlook 2002** these actions fail with "This action is not available in the current mode.":

* "redirect it to" (`0x0144`) and "have server reply using" (`0x0146`), because only the server can carry them out;
* "add *number* to relevance" (`0x0145`), unless the registry has the `Relevance` key ([`0x0145`](Elements/0x0145.md#running)).

**Outlook 2003** adds `0x014F` ("display a Desktop Alert") and `0x0150` ("flag message with *a colored flag*").

* "Redirect it to" (`0x0144`) fails with "The redirect action is not currently supported with Run Rules Now."
* "Have server reply using" (`0x0146`) runs like "reply using *a specific template*" (`0x012F`).

**Outlook 2007** adds `0x0151` ("flag message for *follow up at this time*") and `0x0152` ("clear message's categories"). Otherwise it is as Outlook 2003. On a meeting request or cancellation, the flag actions leave the flag's status and its reminder alone, and "clear the Message Flag" (`0x0132`) leaves the flag's text alone too. Outlook 97–2003 treat such a message like any other.

**Outlook 2010** adds `0x0153` ("apply retention policy: *retention policy*"). Otherwise it is as Outlook 2007, with these differences:

* The Net Folders action (`0x0141`) also does nothing, and no longer ends the run.
* Outlook runs the rules on another thread, and hands some actions to its main thread. These are forwarding, forwarding as attachment, printing, permanently deleting, the New Item Alert window and scripts. If Outlook is closing, they aren't carried out. That doesn't count as an error, and the rules below still run ([Decompilation §22.95](Decompilation.md#2295-actions-on-the-main-thread)).
* "Print it" (`0x0148`) skips a message whose rights don't allow printing, without an error.
* The category actions (`0x0133`, `0x0152`) also change the categories of the calendar item that belongs to a meeting request. The main thread does this part too.

**Outlook 2013** runs the actions as Outlook 2010 does, with these differences:

* "Perform *a custom action*" ([`0x013F`](Elements/0x013F.md)) is no longer run, and fails with an error ([§5](#5-errors)).
* "Add *number* to relevance" ([`0x0145`](Elements/0x0145.md)) does nothing.
* The reply of "reply using *a specific template*" (`0x012F`) and "have server reply using" (`0x0146`) is made on Outlook's main thread. Outlook 2010 makes it on the thread that runs the rules. If Outlook is closing, the reply isn't made and the rule is turned off ([Outlook bugs §95](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run)).

**Outlook 2016–2024 and Microsoft 365** run every action as Outlook 2013 does.

**What was run.** In Outlook 2002–2024 and Microsoft 365, the actions were run on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). Each page says what was seen. These actions weren't seen to finish, so what they do on success was read from the code:

* "forward it to" and "print it", in every version;
* "permanently delete it", in Outlook 2007 and later;
* "reply using", "forward it to *people or public group* as an attachment" and "run *a script*", which need a running Outlook, so only failures were run.

### 4.1 Rules for sent messages

The Rules Wizard offers fewer conditions and actions for sent messages, but a rules file can hold any of them. Outlook runs them all as the message is sent. The conditions match the same messages as in a rule for received ones. Two actions work differently:

| Action | Received message | Message being sent |
|---|---|---|
| "move it to the *specified* folder" (`0x012C`) | Moves the message. The rules below still run on it, except in Outlook 97. | Copies the message to the folder. The message is still sent, and no rule below runs. |
| "delete it" (`0x012D`) | Moves the message to Deleted Items. No rule below runs. | Copies the message to Deleted Items, or in Outlook 97 moves it there. The message is still sent, and no rule below runs. |

The mode also decides how the "move it" (`0x012C`) and "move a copy" (`0x0139`) actions work:

| Versions | Action | Received message | Message being sent | Message already in a folder |
|---|---|---|---|---|
| Outlook 97 | "move it" | Makes a new message in the folder, then deletes the original | New message | Not in this version |
| Outlook 97 | "move a copy" | New message | New message | Not in this version |
| Outlook 98 | Both | One call to the folder | New message | Not in this version |
| Outlook 2000–2003 | Both | One call to the folder | New message | One call to the folder |
| Outlook 2007–Microsoft 365 | "move it" | One call to the folder | New message | One call to the folder |
| Outlook 2007–Microsoft 365 | "move a copy" | New message | New message | One call to the folder |

For a new message, Outlook creates one in the folder and copies the original into it. The one call is `IMAPIFolder::CopyMessages` ([Decompilation §22.94](Decompilation.md#2294-run-modes-and-outlooks-cleanup)).

An action after "move it" in the same rule changes the message being sent. In every version but Outlook 2002 it changes the copy too, because the copy is made last ([Decompilation §22.14](Decompilation.md#2214-rules-for-sent-messages)).

**"Delete it" in Outlook 97** takes the message that is being sent out of the Outbox and puts it in Deleted Items. It is still sent, and Sent Items still gets a copy ([Decompilation §22.29](Decompilation.md#2229-conditions-and-actions-in-outlook-97-and-98)).

### 4.2 Mail that isn't answered or forwarded

"Reply using" (`0x012F`), "forward it to" (`0x012E`) and "forward it to *people or public group* as an attachment" (`0x0147`) leave out some messages. Outlook shows nothing, and the rule's other actions and the rules below still run. This applies only when Outlook runs the action itself, not when the Exchange server does.

**Reports.** All three actions leave out four kinds of report, in every version. Their classes start with `REPORT.` and end with:

| End of the class | Report |
|---|---|
| `.DR` | The message was delivered |
| `.NDR` | It couldn't be delivered |
| `.IPNRN` | It was read |
| `.IPNNRN` | It was deleted without being read |

A delay notification (`REPORT.IPM.Note.Delayed`) isn't one of them, so it is answered and forwarded.

**Senders.** No version replies to an Internet sender with one of these names: `Postmaster`, `Postman`, `Postoffice`, `Mailer`, `daemon`, `mmdf`, `root`, `uucp`, `services`, `owner`, `request` or `bounce`. The whole display name has to match, in the same case. So `POSTMASTER` and `Mailer-Daemon` get a reply, and so does `postmaster@example.com` under any other name. Outlook does forward these senders' messages.

**Repeats.** Outlook remembers what it has answered and forwarded until it closes:

| Versions | Replies | Forwards, as a message or an attachment |
|---|---|---|
| Outlook 97 | Once to each sender for each subject | Once for each subject |
| Outlook 98 | Once to each sender | Every message, except a repeat whose subject has two prefixes, such as "RE: FW: Budget" |
| Outlook 2000 and 2002 | Once to each sender | Once for each subject |
| Outlook 2003–2024 and Microsoft 365 | Once to each sender | Every message without a prefix. One with a prefix, such as "RE: Budget", is left out when "Budget" has been forwarded, with or without a prefix. |

So in Outlook 97, 2000 and 2002, a rule that forwards a daily "Backup report" forwards only the first ([Outlook bugs §56](OutlookBugs.md#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject)).

**How messages are compared:**

* **Subjects** are the same when their last 20 characters are, leaving out the prefix. A prefix is one to three letters and ": ", so "AW: " is one and "ABCD: " isn't.
* **Senders** are the same when the last 40 characters of their addresses are, in the same case. Outlook 97 uses the last 20.
* **Forwards** count separately for each list of people. Outlook compares the last 20 characters of the names shown in the rule, not the addresses.
* **A failed forward or reply** counts too, so Outlook 2000 and later don't try the message again.

All of this was run in each version ([Decompilation §22.16](Decompilation.md#2216-mail-that-isnt-answered-or-forwarded)).

## 5. Errors

When an action fails, Outlook turns the rule off, sets its RunError ([Rules §5.1](Rules.md#51-ruleheader)), and adds it to the "Rules in Error" window, which lists the client rules that failed while running. In Outlook 97, 98 and 2000, a later action of the same rule that succeeds turns the rule on again and clears RunError. From Outlook 2002 it clears only RunError. The rules below the failed one still run ([Decompilation §22.37](Decompilation.md#2237-a-failing-action-in-every-version)).

**What stays in the rule.** These points hold in every version, except where one is named ([Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests)):

* **The folder.** A rule whose folder is gone still names it when Outlook saves the rules after the failure. The rules window finds that the folder is lost. Outlook 97–2002 then unset the folder and turn the rule off as the window opens, and Outlook 2003 and later only mark the rule with an error.
* **RunError.** Turning the rule on again in the rules window doesn't clear it. Neither does renaming the rule, changing another one or exporting them. It goes back to `0` when the rule next runs without an error.
* **The stored rules.** Outlook 2002 and later save the rules at the end of a run in which an action failed. Outlook 97, 98 and 2000 leave their rules file as it was until the rules are next saved from the Rules Wizard.
* **Run Rules Now.** A rule that fails there stays on, with RunError `0`, both in the rules window and in an export made then. The message stays where it is. This holds from Outlook 2000 to Microsoft 365 ([Decompilation §22.120](Decompilation.md#22120-failures-in-run-rules-now-and-the-question-in-download-options)).
* **An imported rule.** When a rule's folder doesn't exist, Outlook 97–2002 import the rule with Enabled `0`, RunError `1` and the folder unset. Outlook 2003 and later don't look for the folder. The rule is on, with the folder's name from the file. OK then says that some rules don't have all their options set, and Yes saves this one with Enabled `0`, RunError `0` and the folder unset.

### 5.1 What counts as a failure

**An action Outlook has nothing to do for** ([§4](#4-actions)) isn't a failure. Outlook 2003–2024 and Microsoft 365 have a message for this case, but give it only for an action they may not use:

* In Outlook 2003, 2007 and 2010, no action is both, so nothing is reported.
* In Outlook 2013–2024 and Microsoft 365, "perform *a custom action*" (`0x013F`) is both. It fails with "This action is not available in the current mode.", so the rule is turned off and listed in "Rules in Error".

Running the actions in Outlook 97 ([`0x0140`](Elements/0x0140.md#running)) and in Outlook 2002–2024 and Microsoft 365 ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)) showed the same.

**The texts.** Outlook 2002–2024 and Microsoft 365 add these texts to "Rules in Error" when an action fails:

| Action | Text |
|---|---|
| "Play *a sound*", with no such file | `The sound file "C:\ding.wav" doesn't exist or is invalid.` |
| "Reply using", with no such template | "Unable to reply to message." in Outlook 2002 and 2003, "Cannot reply to message." in Outlook 2007 and later |
| "Redirect it to" | "This action is not available in the current mode." in Outlook 2002, "The redirect action is not currently supported with Run Rules Now." in Outlook 2003 and later |
| "Have server reply using" | "This action is not available in the current mode." in Outlook 2002, "Unable to reply to message." in Outlook 2003, "Cannot reply to message." in Outlook 2007 and later |
| "Start *application*", with no such program | An empty text in Outlook 2000–2016 |
| "Run *a script*", with no VBA project | "The operation failed." in Outlook 2002–2016 |
| An unsafe action that is refused ([§6](#6-unsafe-actions)) | "This action is not available in the current mode." in Outlook 2019–2024 and Microsoft 365 |

Outlook 2010 and 2013 have their main thread add the line to Rules in Error. Outlook 2016 and later add it from the thread that runs the rules.

**A move or copy that times out** (`0x800CCC19`) doesn't turn the rule off from Outlook 2002 on, and nothing is shown. The message stays, and the rules below run. The code of Outlook 2019–2024 and Microsoft 365 puts the move or copy in a queue to try it again later. Outlook 97, 98 and 2000 treat a timeout like any other failure ([Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests)).

**A folder that can't take the message**, such as one in Personal Folders on a full disk, or in a mailbox whose server can't be reached, makes a move or copy fail like a folder that was deleted. The message stays where it was, the rule is turned off and listed, and the rules below run.

* **A full disk from Outlook 2010** is different. Personal Folders take a message in memory before they write it to the file, so the copy counts as made and the rule stays on, although the file hasn't grown ([Outlook bugs §104](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made)):
  * Outlook 2010 then removes the original of a move.
  * Outlook 2013 and later can't remove it. The message is in both folders, and Rules in Error has "Cannot remove messages from the folder."
* When the server hands the move or copy to Outlook ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)), the row is for "Server-Requested Client Action", and its text depends on the version:

| Versions | Text in Rules in Error |
|---|---|
| Outlook 97–2002 | "  MoveCopy, Unable to create dest msg." |
| Outlook 2003 | " Unable to find destination folder.  The folder may be deleted or in a PST Outlook could not open." |
| Outlook 2007–2013 | " Cannot find destination folder. The folder may be deleted or in a PST Outlook cannot open." |

Outlook 2002 also leaves the deferred action message in its folder. The other versions delete it. These texts weren't run in Outlook 2016 and later ([Decompilation §22.93](Decompilation.md#2293-moves-and-copies-that-the-folder-refuses)).

**Protected messages.** In Outlook 2019–2024 and Microsoft 365, Windows Information Protection can refuse to let a message leave the organization's stores ([Rules Wizard §3](RulesWizard.md#outlook-2019)). A rule that moves or copies such a message then fails. The message stays where it is, the rule is turned off, and Rules in Error has "Cannot move to the "*folder*" folder. This is work content only.", or "Cannot copy to …" ([Decompilation §22.60](Decompilation.md#2260-lost-folders-work-data-and-refused-forwarding)).

### 5.2 Failures in Outlook 97

When an action fails, Outlook 97 sets RunError to `1` and Enabled to `0`, and adds the rule to its Rules in Error window with a message, for example "Cannot move to the '*folder*' folder." The rule is off from then on, so the next message doesn't run it and adds no row. This was seen with a "move it to" rule whose folder wasn't in the store.

New rules have RunError `0`. Outlook 97 copies and saves the field but doesn't read it. This was seen by running it on Windows Messaging's own MAPI and Internet Mail, and with an Exchange mailbox ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**What the file holds.** These changes are made only to the rules in memory. Outlook 97 doesn't save the rules after a failure or when it exits, so the file keeps Enabled `1` and RunError `0` until the rules are next saved from the Rules Wizard. The file then gets RunError `1`.

**The Rules in Error window** is made, hidden, when Outlook's main window opens. At the first failure it is shown, and each time it gets a row it is brought to the front and activated.

* Its list has a row for each failure, with the rule's name and the message. Close empties the list and hides the window.
* Each new row goes on top, so the newest failure comes first. That holds for a client rule's action, a deferred error from the server, and a deferred action that failed on the client.
* Within one message the rules run from the top of the Rules Wizard's list, so the lowest failing rule ends up on top.
* It is minimised, not hidden, when Outlook's main window is activated. Outlook 97's New Messages of Interest window is too.

The order of the rows was seen with three failing client rules and a failing server rule, and with a failed deferred action followed by three client failures.

Outlook 98 and later make the window at the first failure instead. Its rows, its order and its Close button are the same as in Outlook 97 ([Decompilation §22.101](Decompilation.md#22101-the-alert-window-rules-in-error-and-full-disks)). Outlook 98 and 2000 also minimise it when the main window is activated, but leave New Messages of Interest as it is ([Decompilation §22.92](Decompilation.md#2292-new-mail-in-an-exchange-mailbox)).

**A message that is gone** before the rules run adds a row for the rule name "all", with "Could not apply the rules;  the message may have been deleted or moved." (two spaces after the semicolon). For a rule that the server hands back, later versions show nothing. Outlook 98 to 2003 delete the deferred action message, and Outlook 2007 and later leave it in its folder until they clean the folder up ([Decompilation §22.101](Decompilation.md#22101-the-alert-window-rules-in-error-and-full-disks)).

**A server that can't be reached.** A "move it to" rule whose folder is in the Exchange mailbox fails when the server can't be reached as its actions run. Rules in Error lists the rule's name, such as "To Projects", with "Cannot move to the 'Projects' folder.", and the mail stays in the Inbox ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)).

**A full disk.** A client-only "move it to" rule whose folder is in Personal Folders fails when the disk is full and the Personal Folders file would have to grow to hold the message.

* Rules in Error lists "Server-Requested Client Action" with "  MoveCopy, Unable to create dest msg." (two leading spaces). A deferred action's move of an original that was deleted gives the same row ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
* The mail stays in the Inbox. The rule isn't turned off: the Rules Wizard window opened afterwards still had it on.
* With room on the disk, the same message, with a body of 520,000 characters, was moved, and the Personal Folders file grew from 32,768 to 655,360 bytes.
* Outlook 98 and 2000 do the same with a full disk and with room ([Decompilation §22.92](Decompilation.md#2292-new-mail-in-an-exchange-mailbox)).

**A failed save of the message.** The changes a run makes to the message itself, such as a category, are saved once when the run ends ([§2](#2-processing-the-rules)). That save can fail, as when the message is in the Exchange mailbox and the server can't be reached.

Outlook ignores the failure in every version. The message keeps none of the changes, no row is added to Rules in Error, no message is shown, and the rule stays on ([Outlook bugs §32](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved)).

**Open in the New Item Alert window** can also fail ([`0x0130`](Elements/0x0130.md#running)):

* For a message it can't open, Outlook says "That message is no longer available;  it may have been deleted." (two spaces after the semicolon), and the row stays in the list. Outlook 98, 2000 and 2002 say "This message is no longer available. It may have been moved or deleted." The message may be in a mailbox whose server can't be reached, or deleted from Personal Folders.
* For a message whose class it doesn't open there, such as a meeting request or a task request, Outlook 97 says "The selected item cannot be opened from the New Messages of Interest dialog box. Please open the request from the message list." Outlook 98 and 2000 open a meeting request in its form.

### 5.3 Failures in Outlook 98 and 2000

**Outlook 98** runs the actions one by one and, after each, sets RunError and Enabled from whether that action succeeded. The remaining actions still run, and a later success resets both fields. This was read from the code. The rest was seen by running it with actions that fail, in Personal Folders and in the mailbox ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)).

**A folder that was deleted:**

* "Move it to" left the message in the Inbox and added the rule to the Rules in Error window, with `Cannot move to the "Archive" folder.` "Move a copy to" gave `Cannot copy to the "Archive" folder.` Outlook 97 has single quotes around the folder's name.
* When the server ran that rule, the window showed the server's deferred error instead, "Folder to move/copy to doesn't exist", for a move and for a copy ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
* The rule "move it to Projects and assign it to the Business category" has a client-only action, so Outlook ran it from the deferred action message. The window showed `Cannot move to the "Projects" folder.`, and the message still got the category. Personal Folders gave the same result.

In each case, the next Export Rules wrote the rule with Enabled `0`, RunError `1` and the folder unset. Outlook's own copy wasn't written again after the failure, so it kept Enabled `1` and RunError `0`. Because the folder is unset, the Rules Wizard then says "A value in the 'Rule description' box has not been set." ([Rules Wizard §12.6](RulesWizard.md#126-values-that-arent-set-and-rules-with-no-action)).

**A later action that succeeds.** Two runs in Personal Folders agree with what the code says. Each had a rule on two messages, "Budget review" and then "Budget again", and the folder Archive had been deleted:

* With "move a copy to Archive" and "delete it", the copy failed, the first message was still deleted, and so was the second. So the rule was on when the second message came.
  * The Rules in Error window had one row.
  * The export made afterwards still had Enabled `0`, RunError `1` and the folder unset.
* With only "move a copy to Archive", both messages stayed in the Inbox and the Rules in Error window had one row, for the first message.

**Failures that Outlook 98 doesn't report:**

* Three actions did nothing and showed nothing, and the rule stayed on with RunError `0`:
  * "reply using" with its template file deleted;
  * "play *a sound*" with its file deleted;
  * "perform *a custom action*" with its DLL deleted before Outlook started.
* "Forward it to" a contact that had been deleted since still sent the forward, to the address kept in the rule. Outlook 97 and 2000 do this too ([Decompilation §22.92](Decompilation.md#2292-new-mail-in-an-exchange-mailbox)).
* "Forward it to" with an X.500 address the Exchange server doesn't have put the forward in the Outbox and then in Sent Items, and Outlook showed nothing. The rule stayed on. Outlook 97 and 2000 show nothing either.

**Outlook 2000** also sets RunError and Enabled in memory after each action: `1` and `0` after a failure, `0` and `1` after a success. The remaining actions still run, so a later success turns the rule on again. It was run with actions that fail, in Personal Folders and in the mailbox ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)):

* With "move a copy to", "print it" and "notify me using", the first two failed and the third succeeded. The rule was then on, with RunError `0`, and the window had a row for each failure.
* With "move it to" and "assign it to the Business category", the category was set first and the move then failed, so the rule was left off.
* A folder that had been deleted gave Outlook 98's messages: `Cannot move to the "Archive" folder.` or `Cannot copy to the "Archive" folder.`, and "Folder to move/copy to doesn't exist" when the server ran the rule. The message stayed in the Inbox.
* "Redirect it to" and "have server reply using" fail when Outlook runs the rule itself. In Personal Folders both say "This action is not available in the current mode." In an Exchange mailbox the redirect says "The redirect action is not currently supported with Run Rules Now.", and the server reply does nothing and the rule stays on ([Decompilation §22.41](Decompilation.md#2241-failed-rules-lost-folders-and-meeting-requests)).
* "Reply using" a template that doesn't exist sent nothing and showed nothing. Outlook counts it as a success, so the rule stays on. "Play *a sound*" with no such file also did nothing and showed nothing.

A file saved or exported after a failure holds these values: the failed rule was off, with RunError `1`, and the rule below it was on ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)). When the folder is gone, an export from the window also has the folder unset, as in Outlook 98, because the window empties the folder as it lists the rule.

### 5.4 Failures in Outlook 2002 and later

**Outlook 2002–2007** run the actions one by one and, after each, set RunError to whether that action failed.

* When an action fails they also turn the rule off and add it to the "Rules in Error" window instead of showing a message.
* A later action that succeeds sets RunError back to `0`, because the field is set after every action. The rule stays off, because these versions don't turn a rule back on when it later runs without error.
* In Outlook 2002, a missing sound or template file counts as a failure, unlike in Outlook 2000. "Delete it" reports none when the move to Deleted Items fails, and neither does a custom action whose DLL can't be loaded.

**Outlook 2010–2024 and Microsoft 365** do the same, but no longer keep RunError as a separate number. Like Enabled, it is a bit of the rule's state in memory. Loading sets the bit for any non-zero value, and saving writes `1` or `0`. So any other non-zero value, such as an error code, is written back as `1`.

**Versions that refuse unsafe actions** also mark a rule as failed when it contains an element they don't allow ([§6](#6-unsafe-actions)). Such a rule is saved with RunError `1`, and gets the RunError bit when it is loaded. They are Outlook 2010's updates (14.0.7261), Outlook 2016's (16.0.5149.1000), Outlook 2019–2024 and Microsoft 365.

## 6. Unsafe actions

Later versions refuse the actions "perform *a custom action*" (`0x013F`), "start *application*" (`0x0149`) and "run *a script*" (`0x014B`) unless a registry value, `EnableUnsafeClientMailRules`, is non-zero. The value is under Outlook's `Security` key. Unless it is non-zero:

* Outlook refuses those actions;
* the wizard won't use them;
* a rule that contains one is saved with RunError `1`, and gets the RunError bit when it is loaded ([Rules §5.1](Rules.md#51-ruleheader)).

The fields written are unchanged. Which versions have the value:

| Version | Has the value | Doesn't have it |
|---|---|---|
| Outlook 2010 | Later updates (14.0.7261.5000 was run) | RTM |
| Outlook 2013 | Later updates, as in Outlook 2010 | RTM and the update 15.0.4517.1509 |
| Outlook 2016 | The update 16.0.5149.1000 (March 2021) | RTM (16.0.4266.1001) |
| Outlook 2019 | The build studied (16.0.12026.20320) | |
| Outlook 2021 | The build studied (16.0.14334.21048) | |
| Outlook 2024 | The build studied (16.0.17932) | |
| Microsoft 365 | The build studied | |

* **Outlook 2010**'s updates read the value once.
  * They also refuse the relevance elements (`0x00ED`, `0x0145`), whatever the value is. Outlook 2010 RTM refuses those too, but only the updates save a rule that has one with RunError `1`.
* **"Perform a custom action"** is allowed by the value in Outlook 2010's updates, and stays refused in Outlook 2016's.
* **Outlook 2016**'s update doesn't need to refuse relevance, because Outlook 2013 already switched those elements off. It can also tell whether a rule contains one of the three actions, but nothing in it was found to ask ([Decompilation §11.7](Decompilation.md#117-the-2021-update)).
* **Outlook 2019–2024 and Microsoft 365** treat the value as Outlook 2016's update does.
  * One of Office's own feature settings, off by default, also allows "start application" and "run a script". "Perform a custom action" stays refused.
  * They log a diagnostic event when they load or save a rule with an unsafe element, and when another action of such a rule is added or changed ([Decompilation §12.3](Decompilation.md#123-definitions-and-parameters), [§13.3](Decompilation.md#133-definitions-and-parameters), [§14.3](Decompilation.md#143-definitions-and-parameters), [§15.3](Decompilation.md#153-definitions-and-parameters)).
  * Outlook 2021 and later also log an event when they run such a rule ([Decompilation §14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).
  * Each event says whether the action was refused.

All three later builds in the table were run, with the value missing and set to `0`, `1` and `2` ([Decompilation §22.125](Decompilation.md#22125-the-later-builds-of-outlook-2010-2013-and-2016)). The setting and the events of Outlook 2019 and later were run ([Decompilation §22.70](Decompilation.md#2270-folder-runs-marked-rules-and-the-offline-state)). The RunError values were also seen by running the functions of Outlook 2019–2024 and Microsoft 365 that load and save rules ([Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions), [§13.9](Decompilation.md#139-running-its-load-and-save-functions), [§14.9](Decompilation.md#149-running-its-load-and-save-functions), [§15.9](Decompilation.md#159-running-its-load-and-save-functions)):

* Without the value, rules with any of the three actions were saved with RunError `1`.
* With it set to `1`, the rules with "start application" and "run a script" were saved with `0`, and the rule with "perform a custom action" still with `1`.
