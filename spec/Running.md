# Running Outlook Rules

This document describes how Outlook runs rules on the client: when it runs them, how it tests each condition, and what each action does to a message. It is a companion to the [file format specification](Rules.md), which defines the rules themselves. Rules that the Exchange server runs are described in [Exchange server rules](ServerRules.md).

As in the format specification, a statement about an Outlook version was read from that version's code, and the addresses are in [Decompilation notes](Decompilation.md).

## Contents

* [1. When rules run](#1-when-rules-run)
  * [1.1 Cached Exchange Mode](#11-cached-exchange-mode)
* [2. Processing the rules](#2-processing-the-rules)
* [3. Condition tests](#3-condition-tests)
* [4. Actions](#4-actions)
* [5. Errors](#5-errors)
* [6. Unsafe actions](#6-unsafe-actions)

## 1. When rules run

Every trigger first sets a **run mode**, which says what kind of message is being processed (Outlook 2003):

| Mode | Messages | Rules that match |
|---|---|---|
| `0` | A received message | Rules on received messages (event `0x1`). |
| `2` | A sent message | Rules on sent messages (event `0x4`). Outlook first saves the message. |
| `4` | Messages already in a folder | Both kinds of rule. |

The event test matches a rule whose `0x0190` ("apply this rule *after the message arrives*") flags have "arrives" (`0x1`) only in modes `0` and `4`, and "sent" (`0x4`) only in modes `2` and `4` ([EventParameter](Parameters/EventParameter.md)). The move and copy actions also check the message's store, but only in modes `0` and `4`.

* **Outlook 97 and 98** have three triggers and only two modes: new mail (mode `0`), a message being sent (`2`) and deferred action messages (`0`).
  * Running Outlook 97 showed that a deferred action message runs all its rules on the original message (except uploaded rules the server runs by itself), and only for the messages waiting when its main window opens; one that arrives later is deleted without running them ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
  * Their event test matches "arrives" only in mode `0` and "sent" only in mode `2`. Running Outlook 97 showed that no other bit matches, and that it runs no rule in any other mode.
  * Running Outlook 98 showed the same triggers. Its rules for received messages ran on mail the Exchange client downloaded to Personal Folders as the default store, and on deferred action messages, both those that arrived while it was running and those waiting when it started. Its rules for sent messages ran on mail sent from its own message form through the mailbox ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
  * Outlook 98 asks its default store for new-mail notifications only when an idle task first runs, which was about 6 seconds after it started. No rule runs in Personal Folders on mail that arrives before that ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
  * Running Outlook 2000 showed the same triggers: mail downloaded to Personal Folders, deferred action messages, including one that was waiting when it started, and mail sent through its object model ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). Rules were also run on messages already in a folder ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)). Mail sent from its own message form wasn't run. The functions that run rules on deferred action messages match Outlook 98's ([Decompilation §5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter)).
  * Outlook 97 and 98 skip new mail when no enabled rule is for received messages, and Outlook 97 skips a sent message when none is for sent ones.
  * A sent message's rules run once Outlook has finished writing the message, and Outlook first saves it, which Outlook 2003 also does in mode `2`.
  * In Outlook 97, new mail comes from the default store's new-mail notifications ([Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard)). Running Outlook 97 on Windows Messaging's Personal Folders and Internet Mail showed the same for mail collected by POP3, which arrives with the class `IPM.Note.RFC822`, and for a message sent by SMTP. So a rule that "uses the Message form" (`IPM.Note`, [`0x00E4`](Elements/0x00E4.md)) doesn't match that mail. With the CD's Exchange client, mail a server rule had moved out of the Inbox was reported in its new folder, and the rules ran on it there. With only rules for sent messages, Outlook didn't open new mail at all.
* **Outlook 2000 and 2002** have the same three triggers, and add the folder run with mode `4`: it goes through a folder and its subfolders, 500 messages at a time, and **[Inferred]** is used by Run Rules Now and by the wizard's last page, as in Outlook 2010. Their event test is Outlook 2003's: "arrives" in modes `0` and `4`, "sent" in modes `2` and `4`.
* **Outlook 2003**'s folder run passes `4`, the trigger for sent messages passes `2`, and the others `0`, including the one for Cached Exchange Mode ([§1.1](#11-cached-exchange-mode)).
* **Outlook 2007–2013** have four triggers:
  * new mail (mode `0`);
  * a sent message (`2`);
  * deferred action messages (`0`, or `4` when the cleanup has marked them, [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions));
  * messages already in a folder (`4`). The folder run goes through a folder and its subfolders, 500 messages at a time. It is used by the Run Now button of Run Rules Now, and by "Run this rule on messages already in the current folder." on the wizard's last page (read from Outlook 2010's code).
* **Outlook 2016–2024** have the same four triggers, passing the same modes, and the same folder run. Microsoft 365 has the same four triggers and modes ([Decompilation §15.5](Decompilation.md#155-running-client-rules)).

### 1.1 Cached Exchange Mode

* **Outlook 2003** exports a function, `HrTriggerCachedExchangeRules`, that Office 2003's Exchange store provider (`EMSMDB32.DLL`) calls. Outlook then goes through the waiting deferred action messages on its main thread, and runs the rules they name in mode `0`. It deletes each message once it has run its rule, or when the original message is gone, and leaves other providers' messages alone.
  * The store provider also gets this computer's ID from Outlook's `HrGetRulesMachineID`: 32 hexadecimal digits and a null. Outlook makes it on first use and keeps it in the profile. The store provider uses it to restrict the Deferred Action Folder's contents table to the messages of three rule providers: Outlook's own rules (`RuleOrganizer`), the Out of Office Assistant's (`MSFT:TDX OOF Rules`) and the Inbox Assistant's (`MSFT:TDX Rules`).
  * For each provider it matches the name (`RuleOrganizer2` for Outlook's rules) followed by the computer ID exactly, or any shorter name that starts with the plain name. So a name with another computer's ID, which is as long, isn't matched. Upper and lower case count as different.
  * It calls the trigger only when such messages are waiting: when the table has rows as synchronization starts, or when the table reports a new row or has to be read again.
  * The rules themselves are stored and read exactly as in online mode.
* **Outlook 2007** no longer exports the trigger, but still exports `HrGetRulesMachineID`. It already handles cached mode as Outlook 2010 does.
* **Outlook 2010–2024 and Microsoft 365** export neither function and have no separate trigger for Cached Exchange Mode. Their cached-mode work is in their handling of deferred action messages ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

## 2. Processing the rules

Outlook goes through the rules in list order. For each rule (Outlook 2003):

1. The run stops if it was aborted or a rule stopped processing.
2. Rules Outlook can't run are skipped: rules newer than its own version, which it keeps unparsed ([Rules §5.5](Rules.md#55-rules-from-newer-versions)), and rules it has marked in memory (not in the file's Flags).
3. A rule that can run entirely on the server ([Server rules §1](ServerRules.md#1-which-rules-run-on-the-server)) is normally left to it.
   * Such a rule is skipped while Outlook is online.
   * When Outlook is offline, the rule runs on the client only if it moves or copies the message (`0x012C` or `0x0139`).
   * Outlook 98 and 2000 don't have this check in this form; Outlook 2002–2024 have it.
   * "Online" is the `MAPIOFFLINE_STATE_ONLINE` bit of the MAPI offline state ([`IMAPIOffline::GetCurrentState`](https://learn.microsoft.com/en-us/office/client-developer/outlook/mapi/imapioffline-getcurrentstate)), in Outlook 2003 as in Outlook 2010–2024.
4. Disabled rules are skipped.
5. The conditions and exceptions are tested in order, and testing stops at the first that fails, so they are combined with AND ([§3](#3-condition-tests)). If they all pass, the actions run in order ([§4](#4-actions)), with RunError and Enabled updated after each ([Rules §5.1](Rules.md#51-ruleheader)).
6. After the rule, the run stops if one of its actions set the stop flag, and otherwise moves to the next rule. "Stop processing more rules" (`0x0142`) and, in Outlook 2002–2007, the Net Folders action (`0x0141`) set it. So do "delete it" and "permanently delete", which also mark the message as gone, so deleting a message always ends processing.

When the run finishes, Outlook saves the rules if any action failed and reported its own error, as the script and redirect actions do, so that the save records the changed RunError.

**Outlook 97** was checked by running its own rules code on test messages ([Decompilation §3.4](Decompilation.md#34-the-rule-evaluator)):

* It runs the rules when a message arrives, and when one is sent.
  * Outlook 97 itself was also run: rules made in its Rules Wizard acted on a message that arrived in the Inbox. "Delete it" moved it to Deleted Items, and "move it to the specified folder" moved it to the folder chosen.
  * A rule for sent messages with "move a copy to the specified folder" copied a message sent from Outlook's own message form to the folder chosen, before Outlook submitted it ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).
  * A rule for arriving messages ("apply this rule after the message arrives") runs only on arriving ones, and a rule for sent messages only on sent ones.
* It first saves the message, then goes through the rules in list order.
* It skips a rule whose Enabled is `0`; any other value counts as enabled.
* A rule's conditions are combined with AND, and an exception is its condition inverted.
* "Delete it" ends the run: the rules after it don't run, and those before it keep their effect.
* The actions' changes to the message are collected and written once, at the end of the run, and only if the message was opened for writing (`PR_ACCESS_LEVEL` = `1`). So two "assign it to the *category*" rules give one write with both categories.

**Outlook 98** was run on mail in Personal Folders and in the mailbox ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)). A rule with "assign it to the *category*" and "stop processing more rules" kept the rule below it from running, and "delete it" moved the message to Deleted Items.

**Outlook 2000** did the same with "assign it to the *category*" and "stop processing more rules", in Personal Folders and in the mailbox ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).

Outlook 2010 and 2013 run the same steps. Outlook 2016 makes the same checks in the same order as Outlook 2013, so all six steps are the same. In Outlook 2019–2024, steps 3, 4 and 5 were checked and are the same, and the rest of the run matches Outlook 2016's; so does Microsoft 365's ([Decompilation §12](Decompilation.md#12-outlook-2019), [§15](Decompilation.md#15-microsoft-365)).

**Outlook 2002–2024 and Microsoft 365** were checked by calling the functions that run their rules on test messages, without starting Outlook ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). In each version:

* a rule for received messages runs in modes `0` and `4`, and a rule for sent messages in modes `2` and `4`;
* a rule that is turned off doesn't run;
* an exception gives the opposite result to its condition;
* "stop processing more rules", "delete it" and, in Outlook 2002–2007, the Net Folders action keep the rules below from running. "Permanently delete it" did so too in Outlook 2002 and 2003, the versions it was run in. After "stop processing more rules", the other actions of the same rule still run;
* a rule whose action fails doesn't keep the rules below from running.

**RSS items.** Outlook 2007–2024 and Microsoft 365 skip a message whose class starts with `IPM.Post.Rss` unless "Enable rules on all RSS Feeds" is on ([Rules Wizard §3](RulesWizard.md#3-dialogs-by-version)). No rule then runs on it, not even one without conditions. Outlook 2002 and 2003 don't have the setting, and run their rules on such a message as on any other.

## 3. Condition tests

Each condition is a test on the message being processed. Exceptions are tested as their condition with the result inverted. Each condition's page gives its test in each version ([Elements](Elements/README.md)). How the versions compare:

* **Outlook 2002–2024 and Microsoft 365** were run with rules for 38 of the conditions and 29 of their exceptions on 80 messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). Outlook 2016, 2019, 2021, 2024 and Microsoft 365 gave the same result for every rule and message. The other results differed only where a version changed:
  * the junk-mail conditions (`0x00E9`–`0x00EC`) match only in Outlook 2002;
  * RSS items are skipped from Outlook 2007 on ([§2](#2-processing-the-rules));
  * the Net Folders condition (`0x00E7`) matches in Outlook 2002–2007 only;
  * the relevance range (`0x00ED`) works in Outlook 2002–2010 only;
  * the InfoPath form type (`0x00F4`) matches in Outlook 2007–2013 only.
* **Outlook 97** has a test for every element in its table, and for the four conditions in [Rules §7.6](Rules.md#76-identifiers-outside-the-tables), although it refuses to load a file that has one of those four.
  * "Is a meeting" means `IPM.Appointment` or `IPM.Schedule.Meeting.Request`, and "is a task" means `IPM.Task` or `IPM.TaskRequest`.
  * What each condition reads is on its page ([Elements](Elements/README.md)).
  * The conditions on recipients and on the user (`0x00C8`, `0x00C9`, `0x00CA`, `0x00CC`, `0x00E2`, `0x00E3` and `0x00E5`, and their exceptions) read the message's recipient table once. They then ask the address book (`IAddrBook::PrepareRecips`) to fill in each row's `PR_ENTRYID`, `PR_SEARCH_KEY`, `PR_RECIPIENT_TYPE`, `PR_DISPLAY_NAME` and `PR_ADDRTYPE`. If it can't, they use the table as it is.
  * The user is the address entry `IMAPISession::QueryIdentity` gives, recognised by its `PR_SEARCH_KEY` ([`0x00C8`](Elements/0x00C8.md#running)).
  * No other condition or action uses the address book while rules run.
  * Internet Mail, Windows Messaging's transport, sets none of `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME` and `PR_MESSAGE_RECIP_ME`, so on mail it collects the recipient rows decide. It keeps no importance, sensitivity or categories from the message's headers, so the conditions on those never match such mail ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).
* **Outlook 98** has the same design. `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` have no test. Document properties are matched with MatchIfMissing pairs ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)).
  * Run in Personal Folders, each of the 25 conditions the wizard offers for received messages matched the message it was given to match and not the other, and each of the 23 exceptions did the opposite ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)). Some of them were also run on sent mail.
  * The hidden conditions that only a file can bring in were run in Personal Folders too ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)). `0x00E7` matched a message whose subject starts with `#NET FOLDERS#`, and `0x00E9` matched every message ([`0x00E7`](Elements/0x00E7.md#running), [`0x00E9`](Elements/0x00E9.md#running)).
  * The date span (`0x00E1`) matches a few seconds more on the client than on the server at each end ([`0x00E1`](Elements/0x00E1.md#running)).
* **Outlook 2000** has the same design, and the same tests except for "with *specific words* in the sender's address" (`0x00E6`, `0x0212`), which also looks at Exchange senders ([Outlook bugs §40](OutlookBugs.md#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address)).
  * Each condition and exception its wizard offers was run with a message it matches and one it doesn't, in Personal Folders and in the mailbox, and on mail being sent for those offered there. The size conditions and the ones the wizard doesn't offer were run by themselves ([`0x00E0`](Elements/0x00E0.md), [Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)) ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).
  * A condition with several words matches when any one of them is there.
* **Outlook 2002** fetches the message body only if a rule needs it: word conditions on the body (`0x00CE`, `0x00CF` and their exceptions) or the junk-mail conditions (`0x00E9`–`0x00EC`). `0x00D1`, `0x00D6`, `0x00D8`, `0x00D9` and `0x00DD` count as no match, and `0x00E9` matches every message.
  * The conditions on the user (`0x00C8`, `0x00C9`, `0x00CA`, `0x00E2` and `0x00E3`) use only the recipient table. They don't use `PR_MESSAGE_TO_ME`, `PR_MESSAGE_CC_ME` or `PR_MESSAGE_RECIP_ME`.
  * Three conditions give a different result on the client than on the server: the size bounds (`0x00E0`) are inclusive on the client only, the date span (`0x00E1`) is compared in UTC on the client ([Outlook bugs §5](OutlookBugs.md#5-outlook-2002-to-2016-compare-the-date-span-in-utc)), and words in the message header (`0x00E8`) must have the same case on the client only.
* **Outlook 2003** has the same tests as Outlook 2002 for the conditions on the user, on addresses and on the date span, with the same three differences from the server. A fourth is in its new condition on meeting invitations ([`0x00F1`](Elements/0x00F1.md#running)).
* **Outlook 2007** adds tests for its new conditions, each described on its page.
* **Outlook 2010** has the same tests as Outlook 2007, except that the Net Folders condition ([`0x00E7`](Elements/0x00E7.md)) never matches.
* **Outlook 2013** is the same as Outlook 2010, except that `0x00ED` ("with a relevance *in a specific range*") never matches.
* **Outlook 2016** puts every condition into the same groups as Outlook 2013, but no longer tests the InfoPath form type. When it compares two e-mail addresses for "from *people or public group*" (`0x00CB`) and "sent to *people or public group*" (`0x00CC`), a domain name with characters outside ASCII and its encoded form (`xn--…`) count as the same. Outlook 2013 treats them as different ([Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element)).
* **Outlook 2019–2024** are the same as Outlook 2016. Outlook 2019, 2021, 2024 and Microsoft 365 also compare domain names as Outlook 2016 does ([Decompilation §12.10](Decompilation.md#1210-evidence-for-each-element), [§13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)). Microsoft 365 tests every condition as Outlook 2024 does, and converts the time in the same way.

## 4. Actions

The actions collect their changes to the message and save them together. Each action's page says what it does in each version ([Elements](Elements/README.md)). How the versions compare:

* **Outlook 97** has a handler for each action in its table. What each action does is on its page ([Elements](Elements/README.md)).
* **Outlook 98** has a handler for each action from `0x012C` ("move it to the *specified* folder") to `0x0142`. `0x0134`, `0x0135` and `0x013D` have no handler, as in Outlook 2003.
  * Each action the wizard offers for received messages was run in Personal Folders and from deferred action messages, and each action for sent messages on mail being sent ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)). What each did is on its page. Microsoft's AdContac custom action ended Outlook 98 ([Outlook bugs §37](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010)).
  * The hidden actions `0x0140`, `0x0141` and `0x0143`, loaded from a file, left the messages as they were and showed nothing ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)).
  * Outlook 98 puts a rule's actions in an order of its own. Started with a rules file whose rule had "move a copy to" before "assign it to the *category* category", it exported the category first.
* **Outlook 2000** has a handler for each action from `0x012C` to `0x014A`, except that `0x0134`, `0x0135`, `0x013D`, `0x0140` and `0x0143` do nothing and report no error, and "redirect it to" (`0x0144`) fails with a message.
  * Each action the wizard offers was run on mail that arrived or mail being sent ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). What each did is on its page. The server ran move, copy, delete, forward, redirect, forward as attachment and server reply, and Outlook ran the others from the deferred action message.
  * A failing action turns the rule off ([§5](#5-errors)).
* **Outlook 2002**: `0x0134`, `0x0135`, `0x013D`, `0x0140` and `0x0143` do nothing and report no error. "Redirect it to" (`0x0144`) and "have server reply using" (`0x0146`) fail with "This action is not available in the current mode.", because only the server can carry them out. "Add *number* to relevance" (`0x0145`) fails with the same message unless the registry has the `Relevance` key ([`0x0145`](Elements/0x0145.md#running)).
* **Outlook 2003** adds `0x014F` and `0x0150`. Its actions without a handler do nothing and report no error. "Redirect it to" (`0x0144`) fails with "The redirect action is not currently supported with Run Rules Now.", and "have server reply using" (`0x0146`) runs like "reply using *a specific template*" (`0x012F`).
* **Outlook 2007** adds `0x0151` and `0x0152`. Otherwise it is as Outlook 2003: its actions without a handler do nothing and report no error, and "redirect it to" (`0x0144`) fails with the same message. The flag actions leave the flag's status and its reminder alone on a meeting request or cancellation.
* **Outlook 2010** adds `0x0153`. `0x0134`, `0x0135`, `0x013D`, `0x0140`, `0x014D` and `0x014E` have no handler, and do nothing without an error ([§5](#5-errors)). "Redirect it to" (`0x0144`) fails with Outlook 2007's message.
  * Forwarding, forwarding as attachment, printing, permanently deleting, the New Item Alert window, scripts and part of the category actions run on Outlook's main thread. If Outlook is closing, they aren't carried out, and that doesn't count as an error.
  * "Print it" (`0x0148`) skips a message whose rights don't allow printing, without an error.
  * The category actions (`0x0133`, `0x0152`) also change the categories of the calendar item that belongs to a meeting request.
* **Outlook 2013** no longer runs "perform *a custom action*" ([`0x013F`](Elements/0x013F.md)), which fails with an error ([§5](#5-errors)), or "add *number* to relevance" ([`0x0145`](Elements/0x0145.md)), which does nothing. It runs the other actions as in Outlook 2010.
  * It also makes the reply of "reply using *a specific template*" (`0x012F`) on its main thread, where Outlook 2010 makes it on the thread that runs the rules.
  * A rule with `0x0134`, `0x0135`, `0x013D`, `0x014D` or `0x014E` doesn't load in Outlook 2010, 2013, 2016, 2019, 2021, 2024 or Microsoft 365 ([Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions), [§11.9](Decompilation.md#119-running-its-load-and-save-functions), [§12.9](Decompilation.md#129-running-its-load-and-save-functions), [§13.9](Decompilation.md#139-running-its-load-and-save-functions), [§14.9](Decompilation.md#149-running-its-load-and-save-functions), [§15.9](Decompilation.md#159-running-its-load-and-save-functions)).
* **Outlook 2016–2024** run every action as Outlook 2013 does. Microsoft 365 sends every action to the same case as Outlook 2024.

In Outlook 2002–2024 and Microsoft 365, the actions were also run on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)). Each page says what was seen. These actions weren't seen to finish, so what they do on success is as read from the code:

* "forward it to" and "print it", in every version;
* "move a copy to" in Outlook 2010 and later, and "permanently delete it" in Outlook 2007 and later;
* "reply using", "forward it to *people or public group* as an attachment" and "run *a script*", which need a running Outlook, so only failures were run.

## 5. Errors

When an action fails, Outlook turns the rule off, sets its RunError ([Rules §5.1](Rules.md#51-ruleheader)), and adds it to the "Rules in Error" window, which lists the client rules that failed while running.

* Outlook 2010 and 2013 post the update to their main thread when needed.
* An action that has no handler does nothing in Outlook 2003, 2007 and 2010, and reports no error. They have a message for this case, but give it only for an action they may not use, and no such action is without a handler. Outlook 2013, 2016, 2019, 2021, 2024 and Microsoft 365 are the same except for "perform *a custom action*" (`0x013F`), which they may not use and have no handler for. That action fails with "This action is not available in the current mode.", so the rule is turned off and listed in "Rules in Error". Outlook 97 skips the action without an error ([`0x0140`](Elements/0x0140.md#running)). Running the actions showed the same ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365)).
* Outlook 2002–2024 and Microsoft 365 add these texts to "Rules in Error" when an action fails:

  | Action | Text |
  |---|---|
  | "Play *a sound*", with no such file | `The sound file "C:\ding.wav" doesn't exist or is invalid.` |
  | "Reply using", with no such template | "Unable to reply to message." in Outlook 2002 and 2003, "Cannot reply to message." in Outlook 2007 and later |
  | "Redirect it to" | "This action is not available in the current mode." in Outlook 2002, "The redirect action is not currently supported with Run Rules Now." in Outlook 2003 and later |
  | "Start *application*", with no such program | An empty text in Outlook 2002–2016 |
  | "Run *a script*", with no VBA project | "The operation failed." in Outlook 2002–2016 |
  | An unsafe action that is refused ([§6](#6-unsafe-actions)) | "This action is not available in the current mode." in Outlook 2019–2024 and Microsoft 365 |
* In Outlook 2019, 2021, 2024 and Microsoft 365, a move or copy that times out (`0x800CCC19`) doesn't turn the rule off. Outlook puts it in a queue and tries it again later.
* In Outlook 2019, 2021, 2024 and Microsoft 365 with Windows Information Protection on, a rule fails when it moves or copies a protected message to a store that belongs to another identity. The Rules in Error window gets a message for this case.
* The points on time-outs and Windows Information Protection were read from the code ([Decompilation §12.10](Decompilation.md#1210-evidence-for-each-element), [§13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).

How RunError ([Rules §5.1](Rules.md#51-ruleheader)) is set has changed over time:

* **Outlook 97** gives new rules `0`.
  * When an action fails while running, it sets RunError to `1` and Enabled to `0`, and adds the rule to its Rules in Error window with a message, for example "Cannot move to the '*folder*' folder." The window is made, hidden, when Outlook's main window opens, and shown at the first failure. Checked by running a "move it to" rule whose folder wasn't in the store.
  * Its list has a row for each failure: the rule's name and the message. Close empties the list and hides the window.
  * Each new row goes on top, so the newest failure comes first, whatever its source: a client rule's action, a deferred error from the server, or a deferred action that failed on the client. Within one message the rules run from the top of the Rules Wizard's list, so the lowest failing rule ends up on top. Seen with three failing client rules and a failing server rule, and with a failed deferred action followed by three client failures.
  * When it gets a row, the window is brought to the front and activated.
  * The rule is off from then on, so the next message doesn't run it and adds no row.
  * These changes are made only to the rules in memory. Outlook 97 doesn't save the rules after a failure or when it exits, so the file keeps Enabled `1` and RunError `0` until the rules are next saved from the Rules Wizard. Run on Windows Messaging's own MAPI and Internet Mail ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).
  * When the rules are next saved from the Rules Wizard, the file gets RunError `1`. Turning the rule back on there doesn't clear it: the file then has Enabled `1` and RunError `1`. A failed move also leaves the rule's folder unset, as the Rules Wizard shows it.
  * Importing a rule whose folder no longer exists gives it Enabled `0` and RunError `1`, with the folder unset.
  * A message that is gone before the rules run adds a row to Rules in Error for the rule name "all", with "Could not apply the rules;  the message may have been deleted or moved." (two spaces after the semicolon).
  * A "move it to" rule whose folder is in the Exchange mailbox fails when the server can't be reached as its actions run. Rules in Error lists the rule's name, such as "To Projects", with "Cannot move to the 'Projects' folder.", and the mail stays in the Inbox ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)).
  * A client-only "move it to" rule whose folder is in Personal Folders fails when the disk is full and the Personal Folders file would have to grow to hold the message. Rules in Error lists "Server-Requested Client Action" with "  MoveCopy, Unable to create dest msg." (two leading spaces), the same row as for a deferred action's move of an original that was deleted ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). The mail stays in the Inbox. The rule isn't turned off: the Rules Wizard window opened afterwards still had it on. With room on the disk, the same message, with a body of 520,000 characters, was moved, and the Personal Folders file grew from 32,768 to 655,360 bytes.
  * The changes a run makes to the message itself, such as a category, are saved once when the run ends ([§2](#2-processing-the-rules)). When that save fails, as when the message is in the Exchange mailbox and the server can't be reached, Outlook 97 ignores the failure: the message keeps none of the changes, no row is added to Rules in Error, no message is shown, and the rule stays on ([Outlook bugs §32](OutlookBugs.md#32-outlook-97-and-2002-to-microsoft-365-lose-a-category-when-the-server-goes-down-as-a-rule-runs)).
  * Open in the New Item Alert window, for a message Outlook can't open, such as one in the Exchange mailbox while the server can't be reached, or one deleted from Personal Folders, says "That message is no longer available;  it may have been deleted." (two spaces after the semicolon). The row stays in the list ([`0x0130`](Elements/0x0130.md#running)).
  * Open also refuses a message whose class it doesn't open there, such as a meeting request or a task request, with "The selected item cannot be opened from the New Messages of Interest dialog box. Please open the request from the message list." ([`0x0130`](Elements/0x0130.md#running)).
  * The Rules in Error and New Messages of Interest windows are minimised, not hidden, when Outlook's main window is activated.
  * Outlook 97 copies and saves the field but doesn't read it.
* **Outlook 98** was run with actions that fail, in Personal Folders and in the mailbox ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)):
  * A "move it to" rule whose folder had been deleted left the message in the Inbox and added the rule to the Rules in Error window, with `Cannot move to the "Archive" folder.`. The folder's name is in double quotes, where Outlook 97 has single ones. "Move a copy to" gave `Cannot copy to the "Archive" folder.`
  * When the server ran that rule, the window showed the server's deferred error instead, "Folder to move/copy to doesn't exist", for a move and for a copy ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
  * A rule with a client-only action too, "move it to Projects and assign it to the Business category", was run by Outlook from the deferred action message. The window then showed `Cannot move to the "Projects" folder.`, and the message still got the category. The same rule did the same in Personal Folders.
  * In each case, the next Export Rules wrote the rule with Enabled `0`, RunError `1` and the folder unset. Outlook's own copy wasn't written again after the failure, so it kept Enabled `1` and RunError `0`. Because the folder is unset, the Rules Wizard then says "A value in the 'Rule description' box has not been set." ([Rules Wizard §12.6](RulesWizard.md#126-values-that-arent-set-and-rules-with-no-action)).
  * A "reply using" rule whose template file had been deleted sent no reply and showed nothing, and the rule kept Enabled `1` and RunError `0`.
  * Read from the code: it runs the actions one by one and, after each, sets RunError and Enabled from whether that action succeeded. The remaining actions still run, and a later success resets both fields. Two runs in Personal Folders agree with this for a rule on two messages, "Budget review" and then "Budget again":
    * With "move a copy to Archive" and "delete it", and Archive deleted, the copy failed, the message was still deleted, and so was the second message. So the rule was on when the second message came. The Rules in Error window had one row. The export made afterwards still had Enabled `0`, RunError `1` and the folder unset.
    * With only "move a copy to Archive", both messages stayed in the Inbox and the Rules in Error window had one row, for the first message.
  * "Play *a sound*" with its file deleted, and "perform *a custom action*" with its DLL deleted, did nothing and showed nothing. The rule stayed on, with RunError `0`. The custom action's DLL was deleted before Outlook started.
  * "Forward it to" a contact that had been deleted since still sent the forward, to the address kept in the rule.
  * "Forward it to" with an X.500 address the Exchange server doesn't have put the forward in the Outbox and then in Sent Items, and Outlook showed nothing. The rule stayed on.
* **Outlook 2000** was run with actions that fail, in Personal Folders and in the mailbox ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)):
  * A move or copy to a folder that had been deleted left the message in the Inbox, and the Rules in Error window listed the rule with `Cannot move to the "Archive" folder.` or `Cannot copy to the "Archive" folder.` When the server ran the rule, the window said "Folder to move/copy to doesn't exist". These are Outlook 98's messages.
  * After each action, Outlook sets the rule's RunError and Enabled in memory from whether that action succeeded: `1` and `0` after a failure, `0` and `1` after a success. The remaining actions still run, so a later success turns the rule on again. With "move a copy to", "print it" and "notify me using", the first two failed and the third succeeded. The rule was then on, with RunError `0`, and the window had a row for each failure.
  * With "move it to" and "assign it to the Business category", the category was set first and the move then failed, so the rule was left off.
  * "Reply using" a template that doesn't exist sent nothing and showed nothing. Outlook counts it as a success, so the rule stays on. "Play *a sound*" with no such file also did nothing and showed nothing.
  * A file saved or exported after a failure holds these values: the failed rule was off, with RunError `1`, and the rule below it was on ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)). Outlook 98's exports after a failure also have the folder unset. Whether Outlook 2000's do wasn't settled.
* **Outlook 2002–2007** run the actions one by one and, after each, set RunError to whether that action failed.
  * When an action fails they also turn the rule off and add it to the "Rules in Error" window instead of showing a message.
  * Because the field is set after every action, a later action that succeeds sets it back to `0`, though the rule stays off: Outlook doesn't turn a rule back on when it later runs without error.
  * In Outlook 2002, a missing sound or template file counts as a failure, unlike in Outlook 2000. "Delete it" reports none when the move to Deleted Items fails, and neither does a custom action whose DLL can't be loaded.
* **Outlook 2010–2024** do the same, but no longer keep RunError as a separate number. Like Enabled, it is a bit of the rule's state in memory. Loading sets the bit for any non-zero value, and saving writes `1` or `0`. So any other non-zero value, such as an error code, is written back as `1`.
* **Outlook 2010 updates** (14.0.7261), **Outlook 2016 updates** (16.0.5149.1000), **Outlook 2019**, **Outlook 2021** and **Outlook 2024** also mark a rule as failed when it contains an element that the update no longer allows ([§6](#6-unsafe-actions)): such a rule is saved with RunError `1`, and gets the RunError bit when it is loaded.

## 6. Unsafe actions

Later updates to Outlook 2010 (14.0.7261.5000 was studied) added a registry value, `EnableUnsafeClientMailRules`, under Outlook's `Security` key. Outlook reads it once.

* Unless it is non-zero, Outlook refuses "perform a custom action" (`0x013F`), "start application" (`0x0149`) and "run a script" (`0x014B`), as well as relevance (`0x00ED`, `0x0145`), which Outlook 2010 RTM already refuses.
* The wizard won't use a refused element.
* A rule that contains one is saved with RunError `1`, and gets the RunError bit when it is loaded ([Rules §5.1](Rules.md#51-ruleheader)).
* The fields written are unchanged.

Outlook 2013 RTM and its update 15.0.4517.1509 don't have the value. It came with later updates, as in Outlook 2010.

Outlook 2016 RTM (16.0.4266.1001) doesn't have it either. Its update 16.0.5149.1000 (March 2021) does, and treats it as Outlook 2010's updates do for "perform a custom action", "start application" and "run a script". Unless the value is non-zero:

* Outlook refuses them;
* the wizard won't use them;
* a rule that contains one is saved with RunError `1` and gets the RunError bit when it is loaded.

It doesn't need to refuse relevance, because Outlook 2013 already switched those elements off. The update can also tell whether a rule contains one of these three actions, but nothing in it was found to ask ([Decompilation §11.7](Decompilation.md#117-the-2021-update)).

Outlook 2019 (16.0.12026.20320) already has the value and handles it as Outlook 2016's update does. Running its functions that load and save rules showed this. Without the value, rules with any of the three actions were saved with RunError `1`. With it set to `1`, the rules with "start application" and "run a script" were saved with `0`, and the rule with "perform a custom action" still with `1` ([Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions)). One of Office's own feature settings, off by default, also allows "start application" and "run a script". Outlook 2019 also logs a diagnostic event when it loads, saves or edits a rule with an unsafe element ([Decompilation §12.3](Decompilation.md#123-definitions-and-parameters)). Outlook 2021 (16.0.14334.21048), Outlook 2024 (16.0.17932) and Microsoft 365 do the same ([Decompilation §13.3](Decompilation.md#133-definitions-and-parameters), [§14.3](Decompilation.md#143-definitions-and-parameters), [§15.3](Decompilation.md#153-definitions-and-parameters)). Running Outlook 2021's, 2024's and Microsoft 365's functions that load and save rules gave the same RunError values as in Outlook 2019 ([Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions), [§14.9](Decompilation.md#149-running-its-load-and-save-functions), [§15.9](Decompilation.md#159-running-its-load-and-save-functions)). Outlook 2024 and Microsoft 365 also log an event when they run such a rule, whether the action was refused or allowed ([Decompilation §14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).
