# Exchange Server Rules

This document describes how Outlook shares rules with an Exchange server: which rules it uploads, what the server copy looks like, how the server hands work back to Outlook, and how Outlook reads server rules back into its own rules. It is a companion to the [file format specification](Rules.md). How Outlook runs rules itself is in [Running rules](Running.md).

Unless the text says that a version was run, a statement about it was read from its code. The addresses and the tests are in [Decompilation notes](Decompilation.md).

## Contents

* [1. Which rules run on the server](#1-which-rules-run-on-the-server)
* [2. Uploading rules](#2-uploading-rules)
  * [2.1 Provider data](#21-provider-data)
  * [2.2 Provider name](#22-provider-name)
  * [2.3 Recording the upload](#23-recording-the-upload)
  * [2.4 Keeping the server up to date](#24-keeping-the-server-up-to-date)
  * [2.5 Writing the rules in one batch](#25-writing-the-rules-in-one-batch)
  * [2.6 When the server can't be reached](#26-when-the-server-cant-be-reached)
* [3. Server forms of elements](#3-server-forms-of-elements)
* [4. Client-only parts and deferred actions](#4-client-only-parts-and-deferred-actions)
  * [Deferred action messages in Outlook 97, 98 and 2000](#deferred-action-messages-in-outlook-97-98-and-2000)
  * [Whose messages each version handles](#whose-messages-each-version-handles)
  * [Deferred error messages](#deferred-error-messages)
  * [Running deferred actions](#running-deferred-actions)
* [5. Reading server rules back](#5-reading-server-rules-back)
  * [5.1 Outlook 97](#51-outlook-97)
  * [5.2 Outlook 98 and 2000](#52-outlook-98-and-2000)
  * [5.3 Outlook 2002 to 2007](#53-outlook-2002-to-2007)
  * [5.4 Outlook 2010 and later](#54-outlook-2010-and-later)
  * [5.5 The same rules in each version](#55-the-same-rules-in-each-version)
* [6. Client and server rules conflict](#6-client-and-server-rules-conflict)
  * [6.1 The question](#61-the-question)
  * [6.2 When Outlook asks](#62-when-outlook-asks)
  * [6.3 What each answer does](#63-what-each-answer-does)
  * [6.4 When the check is skipped](#64-when-the-check-is-skipped)
  * [6.5 The time in Outlook's copy](#65-the-time-in-outlooks-copy)
* [7. Inbox Assistant and Out of Office rules](#7-inbox-assistant-and-out-of-office-rules)
  * [7.1 The settings in the header](#71-the-settings-in-the-header)
  * [7.2 Converting in Outlook 97](#72-converting-in-outlook-97)
  * [7.3 How Outlook 97 converts conditions and actions](#73-how-outlook-97-converts-conditions-and-actions)
  * [7.4 Converting in Outlook 98](#74-converting-in-outlook-98)
  * [7.5 How Outlook 98 converts conditions and actions](#75-how-outlook-98-converts-conditions-and-actions)
  * [7.6 Converting in Outlook 2000 to 2007](#76-converting-in-outlook-2000-to-2007)
  * [7.7 How Outlook 2000 to 2007 convert conditions and actions](#77-how-outlook-2000-to-2007-convert-conditions-and-actions)
  * [7.8 Out of Office rules](#78-out-of-office-rules)
* [8. Rules Outlook can't show](#8-rules-outlook-cant-show)

## 1. Which rules run on the server

A rule can run on the Exchange server only if all three of these hold (Outlook 97):

* it has at least one action;
* none of its elements is client-only ([Rules Wizard §1](RulesWizard.md#1-element-definitions)); and
* it doesn't run "after I send the message" (event flag `0x4`).

Otherwise Outlook 97 warns that the rule "is a client-only rule, and will process only when Outlook is running".

In Outlook 97 and every later version, such a rule still goes to the server, which hands each message it matches back to Outlook ([§4](#4-client-only-parts-and-deferred-actions)). Rules that run "after I send the message" aren't uploaded, and in most versions neither are rules that are turned off ([§2](#2-uploading-rules)).

Outlook 2002 and later use the same three tests to decide which rules the server can run entirely by itself ([Running §2.1](Running.md#21-rules-left-to-the-server)).

**Outlook 98**'s wizard gives a shorter warning: "This rule, "*name*,' is a client-only rule, and will process only when Outlook is running." The text closes the quote around the name with a single quote ([Outlook bugs §36](OutlookBugs.md#36-outlook-98s-client-only-warning-has-mismatched-quotes)). When it was run, the wizard warned for:

* every rule for sent messages;
* a rule for received messages with an element that its definitions mark client-only ([Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule));
* a rule with no action ([Rules Wizard §12.6](RulesWizard.md#126-values-that-arent-set-and-rules-with-no-action));
* with Personal Folders as the profile's default store, every rule that moves or copies to a folder in Personal Folders, whatever its conditions.

With Personal Folders as the default store, a rule whose only actions were "delete it", "forward it to" or "stop processing more rules" got no warning. With the mailbox as the default store, a move or copy to a folder in the mailbox got none ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

## 2. Uploading rules

Outlook writes each rule to the Inbox's server rules table as a MAPI rule ([MS-OXORULE](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxorule)) with these properties (Outlook 98):

* `PR_RULE_SEQUENCE` (`0x66760003`), from a running counter;
* `PR_RULE_STATE` (`0x66770003`), with `ST_EXIT_LEVEL` added when the rule stops processing;
* `PR_RULE_CONDITION` (`0x667900FD`) and `PR_RULE_ACTIONS` (`0x668000FE`) ([§3](#3-server-forms-of-elements));
* `PR_RULE_PROVIDER` (`0x6681001E`), `PR_RULE_LEVEL` (`0x66830003`) and `PR_RULE_NAME` (`0x6682001E`);
* `PR_RULE_PROVIDER_DATA` (`0x66840102`), laid out as in [§2.1](#21-provider-data).

**Which rules are uploaded.** All are, except for these two kinds:

| Rule | Outlook 97–2019 | Outlook 2021, 2024 and Microsoft 365 |
|---|---|---|
| Runs only "after I send the message" (its `0x0190` flags have `0x4` without `0x1`) | Not uploaded | Not uploaded |
| Turned off | Not uploaded | Uploaded without `ST_ENABLED`, after the rules that are on |

* A rule that is turned off and has "delete it" or "stop processing more rules" keeps `ST_EXIT_LEVEL` on the server.
* Outlook 2002 and later also leave out a rule newer than their own version ([§2.3](#23-recording-the-upload)).
* A rule with a part only Outlook can run is uploaded, and the server hands its messages back to Outlook ([§4](#4-client-only-parts-and-deferred-actions)).

**Outlook 97.** Running its Rules Wizard showed how it uploads:

* **Where.** Only to an Exchange mailbox: the first message store in the profile whose `PR_MDB_PROVIDER` (`0x34140102`) is Exchange's private store (`{5494A1C0-297F-101B-A587-08002B2A2517}`). It can be any store of the profile, also when Personal Folders are the default. The rules are uploaded even when the mailbox has no Deferred Action Folder (`PR_IPM_DAF_ENTRYID`, `0x661F0102`). Outlook 98 and 2000 do the same.
* **When.** Only the Rules Wizard window and Create Rule upload, and only if ServerUpdateMode isn't `0`. Nothing in the Rules Wizard uploads when Outlook starts. The rules are uploaded:
  * when the window opens, if ServerRulesOutOfDate is set, updates are automatic and the rules are in step with the server's. If they aren't, the window asks about the conflict first ([§6](#6-client-and-server-rules-conflict));
  * when the user clicks OK after changing the rules and updates are automatic. The rules are uploaded, then saved;
  * when the user clicks Update Now;
  * after Create Rule makes a rule, if updates are automatic ([§2.4](#24-keeping-the-server-up-to-date), [Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)).
* **What counts as a change.** Outlook doesn't compare a rule with the server's copy. So any change in the window, such as an import that changes only a rule's date flags, uploads every rule again.
* **Old rules.** It first removes every server rule whose `PR_RULE_PROVIDER` is `RuleOrganizer` (the whole name, ignoring case), one at a time. Other providers' rules, including the Inbox Assistant's, are left alone. It then adds each of its rules with a change of its own.
* **Properties.**
  * `PR_RULE_SEQUENCE` numbers the uploaded rules in their order in the file. The count starts at `0` when Outlook starts and is never reset. So each later upload of a session, from the same window or another, carries on where the last stopped.
  * `PR_RULE_STATE` is `ST_ENABLED`, with `ST_EXIT_LEVEL` for a rule with "delete it".
  * `PR_RULE_PROVIDER` is `RuleOrganizer`, `PR_RULE_LEVEL` is `0` and `PR_RULE_NAME` is the rule's name.
* **Condition and actions.** Their server forms are in [§3](#3-server-forms-of-elements). A rule with a client-only element, or with no action the server can take, is handed back to Outlook ([§4](#4-client-only-parts-and-deferred-actions)).

**Old rules are removed by position.** Outlook 97 opens the table once and removes row 0, then row 1, and so on, until the position reaches the number of rows. So it removes all of its rules only if the table keeps its rows while it is open:

* Against a table that kept them, it removed them all.
* Against a table that dropped each removed row at once, it removed the first and third of three rules ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

MS-OXCTABL says tables are dynamic. Whether Exchange 5.0's rules table dropped a removed row at once wasn't checked.

**The profile GUID.** Outlook gives each profile a GUID (`0x60020048`), which it keeps in the profile section that holds its rules. When it does so depends on the version ([Decompilation §22.102](Decompilation.md#22102-when-the-rules-are-uploaded)):

| Versions | When the profile gets its GUID | "Show rules for all profiles" (`0x6001000B`) |
|---|---|---|
| Outlook 97 | As Outlook starts. The Inbox Assistant's section of the profile gets one too | Set to true |
| Outlook 98 and 2000 | As Outlook starts, if the profile has an Exchange mailbox | Set to true |
| Outlook 2002 | Never | Not set |
| Outlook 2003 and 2007 | As the rules window opens | Set to true |
| Outlook 2010–2024 and Microsoft 365 | As the rules window opens | Not set |

Uploading the rules doesn't make one.

Outlook 97 uses the GUID, as 32 uppercase hex digits of its 16 bytes in order, to tell this profile's deferred action messages from another's ([§4](#4-client-only-parts-and-deferred-actions)). It never adds the GUID to a provider name itself. Outlook 2002 and later add an ID to the name only for a rule with "on this computer only" (`0x00EF`), and it is the ID in that rule ([0x00EF](Elements/0x00EF.md)).

**The code page.** The Exchange client sends the rule's strings, such as `PR_RULE_NAME` and the words of a condition, as `PtypString8` in the computer's ANSI code page. It tells the server that code page when it connects.

This was run with Japanese Windows' code page, 932, and a rule named 経理報告 that looks for 「経理報告書」 in the subject. In Outlook 97, 98 and 2000 the name and the words reached the server as bytes of code page 932. A server that read them as 932 kept the name and words, and ran the rule on mail with 「経理報告書」について in the subject.

Outlook 2002 and later send both as Unicode strings (`PtypString`), whatever the code page is.

**Outlook 98.** Running it showed ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)):

* **When.** With "Update Exchange server" set to Automatically, the Rules Wizard window's OK uploaded the rules. With Manually, OK uploaded none of the user's rules, and Update Now did ([§2.4](#24-keeping-the-server-up-to-date)). Outlook 98 and 2000 also upload the rules as the window opens, in the same cases as Outlook 97. They don't do this for rules that have never been uploaded, and Outlook 97 does.
* **Other providers.** The rules of the providers `Example Client` and `MSFT:TDX OOF Rules` stayed on the server as they were.
* **Properties.** `PR_RULE_PROVIDER` was `RuleOrganizer`. `PR_RULE_STATE` was `ST_ENABLED`, with `ST_EXIT_LEVEL` added for "delete it" and for "stop processing more rules".
* **Provider data.** A rule the server runs by itself had version `1` with no rule after it. A rule handed back to Outlook had `970812` followed by the rule ([§4](#4-client-only-parts-and-deferred-actions)). The timestamp at offset 8 was the time of the upload, the same as the own copy's footer Timestamp.
* **Old rules.** Outlook 98 removes them by position, as Outlook 97 does ([Decompilation §4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)).
  * Against a server whose table dropped each removed row at once, it skipped the row after each one it removed. The rows it skipped stayed on the server beside the ones it then added, so the same rule was there twice.
  * Against a server whose table kept its rows while it was open, it removed them all, and each rule was there once.
  * Which of the two Exchange 5.5 did isn't known ([§7](#7-inbox-assistant-and-out-of-office-rules)).

**Outlook 2000.** It uploads its rules with the same function as Outlook 98 ([§2.6](#26-when-the-server-cant-be-reached)). Running that function on its own showed that:

* it removes the rules whose whole provider name is `RuleOrganizer`, ignoring case, one at a time and by position, as Outlook 97 and 98 do. It leaves the rules of `RuleOrganizer2` and other providers alone;
* `PR_RULE_SEQUENCE` starts at `0` and carries on in the next upload, as in Outlook 97;
* the copy of a rule that is handed back to Outlook has version `980413`.

**`#NET FOLDERS#`.** After every run of Outlook 98 and 2000 the server's rules table also had a row named `#NET FOLDERS#`, the rule these versions keep first in their own copy ([Storage §4](Storage.md#4-outlook-98s-rules-file)). With Manually, it was there even when nothing else had been uploaded. Outlook writes it as the window opens and it first loads its rules ([§2.6](#26-when-the-server-cant-be-reached)). The row had:

* the state `ST_EXIT_LEVEL` without `ST_ENABLED`;
* the restriction `RES_CONTENT` with `FL_PREFIX` on `PR_SUBJECT` (`0x0037001E`) for `#NET FOLDERS#`;
* one action, `OP_DEFER_ACTION` with the byte `"1"`;
* provider data of version `970812` in Outlook 98 and `980413` in Outlook 2000, with the rule after it.

A rule that the user makes with the Net Folders condition (`0x00E7`) has the same restriction and action. Its state is `ST_ENABLED` with `ST_EXIT_LEVEL`.

**Outlook 2002–2024 and Microsoft 365.** Running the functions that write the rules to the server showed ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)):

* **A rule the server can run by itself** has provider `RuleOrganizer` and provider data version `1`. The row holds no copy of Outlook's rule, only its restriction and actions.
* **Any other rule** has provider `RuleOrganizer2` for a rule of version 1000000 or later, and its own version in the provider data. Its one action is `OP_DEFER_ACTION`, whose data is the whole rule. The restriction still has every condition with a server form.
* **`PR_RULE_STATE`** is `ST_ENABLED`, with `ST_EXIT_LEVEL` for "delete it", "stop processing more rules" and, in Outlook 2002 to 2007, the Net Folders condition (`0x00E7`).
* **`PR_RULE_SEQUENCE`** counts from 10 in every upload, in the order of Outlook's list.
* **Calls.** Outlook 2002 to 2016 write each rule in a call of its own. Outlook 2019 and later write them all in one ([§2.5](#25-writing-the-rules-in-one-batch)).
* **ServerRule** in the deferred action's copy of the rule is `1` in Outlook 2002 to 2016, and `0` in Outlook 2019 and later.

**What happens to rules that are on the server already.** This is for Outlook 2002 and later:

| Rule | Outlook 2002–2016 | Outlook 2019–2024 and Microsoft 365 |
|---|---|---|
| Has a server copy | The copy is written again in full | Only its sequence, ServerRuleId and timestamp change, unless the user edited the rule |
| Was deleted | Its copy is removed, and its ServerRuleId is cleared | The same |
| Was turned off | Its copy is removed, and its ServerRuleId is cleared | The same in Outlook 2019. Later versions keep the copy, without `ST_ENABLED` |
| Has the same ServerRuleId as another rule | Both are written to one copy, so one of them is lost ([Outlook bugs §63](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid)) | The second is written as a new rule |
| Is on the server only, or belongs to another provider | Left as it is | Keeps its place in the order and gets a new sequence |

After "Client" was chosen in a conflict ([§6](#6-client-and-server-rules-conflict)), Outlook first removes every server rule whose provider name starts with `RuleOrganizer`, ignoring case. Outlook 2002 to 2016 do so after "Server" too. Other providers' rules always stay.

**When the server refuses a rule:**

* **Outlook 97 and 98** are described in [§2.3](#23-recording-the-upload).
* **Outlook 2007 and 2010** try a second time ([Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules)):
  * Outlook first removes its own "Clear categories on mail" rule from the server and turns it off, if that rule is above the refused one. Then it sends the refused rule again.
  * If the server refuses it again, Outlook turns it off. Its own rule stays off in either case, and keeps ServerRule `1`.
  * If Outlook's own rule is below the refused one, there is no second try.
* **Outlook 2013 and 2016** no longer make the "Clear categories on mail" rule. They turn a refused rule off at once and go on with the next one ([Decompilation §10.9](Decompilation.md#109-evidence-for-each-element), [§11.10](Decompilation.md#1110-evidence-for-each-element)).
* **Outlook 2019–2024 and Microsoft 365** have no second try either ([§2.5](#25-writing-the-rules-in-one-batch)).

### 2.1 Provider data

| Offset | Size | Field |
|---|---|---|
| `0x00` | 4 | Version. `1` when the server rule holds no copy of Outlook's rule. Otherwise the version the copy was written with: `2` from Outlook 97, `970812` from Outlook 98, `980413` from Outlook 2000, and from Outlook 2002 the rule's own version stamp (for example `1000000`). |
| `0x04` | 4 | `0` before Outlook 2002. From Outlook 2002, the rule's ServerRuleId ([Rules §5.1](Rules.md#51-ruleheader)). |
| `0x08` | 8 | A timestamp (OLE date), which equals the footer Timestamp of Outlook's own copy ([Rules §6](Rules.md#6-rulesfooter)). [§2.3](#23-recording-the-upload) says which time it is. |
| `0x10` | variable | Versions other than `1` only: the whole rule serialized in this file format (a RuleHeader and its elements, [Rules §5](Rules.md#5-rule)), in the layout of that version. Which rules have it is below. |
| `0x18` | 4 | The rule's Flags, only when they are non-zero and no rule is embedded at `0x10`. The property is then `0x1C` bytes. |

* **Version `1`.** The property is `0x18` bytes in Outlook 97 and `0x10` in every later version, or `0x1C` with the Flags.
* **Outlook 97, 98 and 2000** embed the rule at `0x10` when it has parts the server can't run.
  * Outlook 97's is the rule as in its exports, starting with its RuleHeader, with the class descriptor before the first element ([Rules §2.5](Rules.md#25-object-tag)).
  * The property's size is `0x18` + the rule's length, so 8 zero bytes follow the rule.
* **Outlook 2002 and later** embed only a rule below version 1000000. For a rule of a later version, the whole rule is in the deferred action's data ([§4](#4-client-only-parts-and-deferred-actions)), and the provider data ends after the timestamp (`0x10` bytes), or is `0x1C` bytes with the Flags.

From Outlook 2002, a change to a row that is on the server already also has its `PR_RULE_ID` (`0x66740014`).

### 2.2 Provider name

`PR_RULE_PROVIDER` is `RuleOrganizer`. From Outlook 2002 it is `RuleOrganizer2` for a rule of version 1000000 or later that has parts the server can't run. When reading the server's rules, Outlook treats any provider that starts with `RuleOrganizer` as its own and compares the machine ID.

The Inbox Assistant's rules use the provider `MSFT:TDX Rules`, and the Out of Office Assistant's `MSFT:TDX OOF Rules` ([§7](#7-inbox-assistant-and-out-of-office-rules)).

**"On this computer only"** (`0x00EF`). A rule with this condition carries the computer's ID to the server. From Outlook 2002, the GUID of that condition ([ProfileStampParameter](Parameters/ProfileStampParameter.md)) follows the name as 32 uppercase hex digits, byte by byte in the order the file has them.

In a run of Outlook 2002 to Microsoft 365, such a rule had `RuleOrganizer2` and the 32 digits. When the condition's GUID was all zeros, as in a rule imported before Outlook had made the computer's ID, the provider was `RuleOrganizer2` alone ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

What each version uses the ID for:

* **Outlook 2002** handles a deferred action from such a rule only on the machine whose ID matches ([§4](#4-client-only-parts-and-deferred-actions)).
* **Outlook 2003**'s Exchange store provider uses this computer's ID to pick out its rules in Cached Exchange Mode ([Running §1.1](Running.md#11-cached-exchange-mode)).
* **Outlook 2007** still exports `HrGetRulesMachineID`, which gives this computer's ID to other components.
* **Outlook 2010** no longer exports it. Its only rules export is `HrImportRules`. Its rules list marks a rule whose GUID isn't this computer's.
* **Outlook 2013–2024 and Microsoft 365** export no rules functions at all.

### 2.3 Recording the upload

After writing a rule, Outlook sets its ServerRule field, and its ServerRuleId when it is new ([Rules §5.1](Rules.md#51-ruleheader)).

**A rule newer than Outlook.** Outlook 2002 and every later version don't upload a new rule whose version is newer than their own, and show no error. Its ServerRule becomes `0`.

* Outlook 2002 to 2016 also turn the rule off ([Outlook bugs §62](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook)). Outlook 2019 and later leave it on.
* If the rule has a server copy, every version keeps the copy and gives it a new sequence.

This was seen by running each version with rules one step and more newer than it.

**When the server refuses a rule**, Outlook 97, 98 and 2000 leave its ServerRule at `0`. They turn the rule off if the server would have run it by itself, and leave a rule that only Outlook can run on. Then they show "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated."

* **No default store.** The same message comes when the profile has no default store and a rule needs the default store's Deleted Items, as "delete it" does ([§3](#3-server-forms-of-elements)). Outlook 97, 98 and 2000 were run with a profile that had a mailbox and Personal Folders, where neither was the default store.
  * Outlook opened on Public Folders, the first store, and OK with "sent directly to me, delete it" failed to upload.
  * The rules were saved turned off, with ServerRulesOutOfDate `0`.
  * Outlook 2002, 2003 and 2007 also turn the rule off and show their message below. Outlook 2010 and later upload it ([Decompilation §22.111](Decompilation.md#22111-delete-it-and-the-default-store)).
* **Another default store.** When the mailbox isn't the default store, every version uploads "delete it" without a message. Which store's Deleted Items the server rule names depends on the version:
  * Outlook 97–2007 name those of the default store. The server can't reach them, so it hands the mail back to Outlook. In Outlook 97, 98 and 2000 the mail can then stay in the Inbox ([Outlook bugs §112](OutlookBugs.md#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store)).
  * Outlook 2010–2024 and Microsoft 365 name those of the store with the rules.
* **A rule with only the hidden action `0x0140`,** loaded from a file, can't be uploaded, so this happens to it in Outlook 98 too ([`0x0140`](Elements/0x0140.md)).

**Later versions** also turn off the rules that only Outlook can run. What they do depends on whether the server had the rules before:

| Versions | The server refuses the first upload | The server refuses a change to rules it has |
|---|---|---|
| Outlook 2002–2016 | Every rule is turned off, with ServerRule `0`, and a message is shown | Every rule is turned off, with ServerRule `0`, and a message is shown. A rule that the user turned off keeps ServerRule `1` |
| Outlook 2019–2024 and Microsoft 365 | Every rule is turned off, with ServerRule `0`, and a message is shown | Nothing is shown, and the rules keep ServerRule `1` ([Outlook bugs §79](OutlookBugs.md#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change)) |

* Outlook 2002 and 2003 say "One or more rules could not be uploaded to Exchange server and have been deactivated. This could be because some of the parameters are not supported or there is insufficient space to store all of your rules."
* Outlook 2007–2024 and Microsoft 365 say "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. This could be because some of the parameters are not supported, or there is insufficient space to store all of your rules."

**ServerRule** ([Rules §5.1](Rules.md#51-ruleheader)). Outlook 97 writes the rule into `PR_RULE_PROVIDER_DATA`, writes `PR_RULE_STATE` and the other server-rule properties through MAPI, and then sets this field to `1`. It clears the field again if saving fails or the server rules are reset.

Every later version reads and writes the field in the same place, and changes it only in the code for server rules:

* it sets `1` once a rule's server copy has been written;
* it sets `0` when that fails, or when the rule isn't uploaded, for example because its version is newer than Outlook's own;
* after **Client** in a conflict ([§6](#6-client-and-server-rules-conflict)), Outlook 98 to 2016 set `0` on a rule that says `1` but can't be on the server, such as a rule for sent messages. Outlook 97, Outlook 2019–2024 and Microsoft 365 leave the wrong `1`;
* from Outlook 2000, it sets `1` on a rule it rebuilds from a server rule ([§5](#5-reading-server-rules-back)). Outlook 2000 also enables the rule there when the server rule is enabled, and Outlook 2002 does so for rules it didn't create.

A copied rule keeps the ServerRule of the original up to Outlook 2016, although the copy isn't on the server ([Outlook bugs §106](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server)). Outlook 2019–2024 and Microsoft 365 set it to `0`. The copy's ServerRuleId is `0` in every version.

**ServerRuleId** ([Rules §5.1](Rules.md#51-ruleheader)) matches Outlook's rules with the server's.

* When Outlook 2002 first saves a rule to the server, it gives the rule the next number from a counter.
  * It stores the number at offset 4 of the rule's `PR_RULE_PROVIDER_DATA` too, and uses it to match local rules with server rules.
  * The counter isn't stored anywhere. When Outlook reads the server's rules, it sets the counter to the highest ID found in their provider data ([§2.1](#21-provider-data)).
  * Importing a rules file clears the field.
* Outlook 2003–2016 work the same way: a rule with ServerRuleId `0` gets the next number when its server rule is built, importing clears the field, and reading the server's rules resets the counter to `0` and raises it to the highest ID ([Decompilation §2.5](Decompilation.md#25-ruleheader)).
* **By name.** A rule without a ServerRuleId can also match a server rule with the same name, in the same capitals.
  * Outlook 2002 does this for any rule. Later versions do it only for a rule below version 1000000.
  * Outlook 2019 and later also need the rule's ServerRule to be `1`.
  * Two of Outlook's rules can match one server rule in this way, for example after an import of rules that the server still has from Outlook 97–2000. In Outlook 2002–2016 the server can then end up with only one of them. Outlook 2021 and later end instead ([Outlook bugs §115](OutlookBugs.md#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook)).
* Outlook 2002 and later also use ServerRuleId to find the stored rule that a deferred action message's rule was made from, when they have to turn that rule off ([§4](#4-client-only-parts-and-deferred-actions)).

**ServerRuleId in Outlook 2019.** Outlook 2019 gives out numbers differently.

* When it reads the server's rules, it notes every ID in use. A new server rule gets the lowest number that no server rule has, or the number after the highest when there is no gap. So the ID of a deleted rule goes to the next new rule.
* A rule without a ServerRuleId (`0`) is matched to its server rule by the server's `PR_RULE_SEQUENCE` instead. Outlook keeps the sequence in memory after saving the rule, or when it rebuilds the rule from the server, and never writes it to the file.
* Importing still clears ServerRuleId, and so does loading the `ClientRules` message ([Storage §1.1](Storage.md#11-the-clientrules-message)). Later versions do the same. The rules of the usual message keep theirs.

**ServerRuleId in Outlook 2021.** Outlook 2021 gives out numbers in the same way, and adds a step when it writes the rules to the server ([Decompilation §13.10](Decompilation.md#1310-evidence-for-each-element)).

* A rule can match a server rule whose provider data has no ServerRuleId. This happens when the two were matched only by `PR_RULE_SEQUENCE` or, for a rule below version 1000000, by name.
* Outlook then removes that server rule and writes the rule again as a new server rule with a new ServerRuleId, so the next match is by ServerRuleId.
* The step also logs a diagnostic event. An Office setting named "Rules conflict server bug fix" can turn the step off, and it is on by default. With the step off, Outlook only changes the server's copy.

**ServerRuleId in Outlook 2024 and Microsoft 365.** Outlook 2024 does the same as Outlook 2021, except that this step no longer depends on the setting and always runs. So does Microsoft 365 (November 2026), where two of the step's early exits now also write a trace message ([Decompilation §15.4](Decompilation.md#154-exchange-server-rules)).

**Timestamp.** When OK uploads the rules, every version writes the current local time into the provider data of each row, and the same value as the footer Timestamp of its own copy ([Rules §6](Rules.md#6-rulesfooter)).

When Outlook 97, 98 or 2000 uploads the rules as the window opens, it writes the footer Timestamp that its own copy already has. Outlook 97 writes `0` for rules that were never saved.

Outlook compares the two to notice changes made elsewhere ([§6](#6-client-and-server-rules-conflict)).

### 2.4 Keeping the server up to date

The rules header records how Outlook 97–2000 keep the server up to date ([Rules §4.4](Rules.md#44-server-settings)).

**ServerRulesOutOfDate** says that the server's copy needs updating. Running Outlook 97, 98 and 2000 showed:

* It is set when the user clicks OK in the Options dialog, when an update can't open an Exchange mailbox's rules table, and when the upload after Create Rule fails.
* It is cleared after an update that reaches the mailbox, even if rules failed to upload.
* It is read only when the Rules Wizard window opens: if it is set and updates are automatic, the window updates the server then.
* Closing the window after changing the rules doesn't set it, even with updates set to Manually. Outlook 98 and 2000 even clear it when OK saves a change with Manually, though the server doesn't have the change.

**Create Rule** ([Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97)) works in the same way in Outlook 97, 98 and 2000:

* If updates are automatic and the profile has an Exchange mailbox, Outlook uploads the new rule and then saves the rules. The rules that are on the server already aren't uploaded again. This clears ServerRulesOutOfDate.
* If that upload fails, Outlook shows the longer message of [§7.2](#72-converting-in-outlook-97) and sets ServerRulesOutOfDate. The new rule stays on.
* With Manually it uploads nothing, and ServerRulesOutOfDate stays as it was.
* Without an Exchange mailbox it uploads nothing. In Outlook 97, ServerRulesOutOfDate stays as it was. Outlook 98 and 2000 clear it if updates are automatic.

**ServerUpdateMode** is the "Update server" setting of the Options dialog in Outlook 97–2000, which also has an Update Now button:

* `1` = Manually (only when the user clicks "Update Now");
* `2` = Automatically;
* `0` = not set, as written by Outlook 2002 and later.

Update Now uploads at once in all three versions. In Outlook 97 it can upload the wrong state of a rule ([Outlook bugs §84](OutlookBugs.md#84-update-now-in-outlook-97-uploads-a-rules-state-from-before-the-space-bar)). Switching from Manually to Automatically doesn't, in any of the three. OK in the Options dialog then sets ServerRulesOutOfDate, so the window uploads when it next opens, or when OK saves a change.

**What Outlook 98 and 2000 write.** Both were run with the mailbox as the default store ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server), [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server)). The two numbers are ServerRulesOutOfDate and ServerUpdateMode:

| What the user did | Uploaded | Outlook's own copy | An export |
|---|---|---|---|
| Chose Manually, then clicked the window's OK | None of the user's rules | `1`, `1` | `1`, `1` |
| Chose Manually, then clicked Update Now | The rules | `0`, `2` | `1`, `1` |
| Chose Manually, then Automatically again, then clicked the window's OK | The rules | `0`, `2` | `0`, `2` in Outlook 98; `1`, `2` in Outlook 2000 |

* With Manually and OK, every rule had ServerRule `0`. After Update Now, Outlook 98's own copy and its export had ServerRule `1` on the rule.
* In Outlook 98, Update Now uploaded the rules at once, and the export was made afterwards. Outlook 2000's exports were made before the window's OK.
* With Manually, Outlook 2000's OK uploaded only the `#NET FOLDERS#` rule. New mail that the user's rule matches stayed in the Inbox.
* With Personal Folders as the default store and a mailbox as another store, all three versions saved the rules with Manually and didn't upload them. With Automatically they uploaded them to the mailbox.
* After Update Now and Cancel, Outlook 97's own copy still has ServerRule `0` on the rules, and Outlook 98 and 2000 have `1`. In Outlook 97 this can cost the user mail ([Outlook bugs §105](OutlookBugs.md#105-outlook-97-can-delete-mail-for-good-that-the-servers-rule-only-moved)).

### 2.5 Writing the rules in one batch

Outlook 2019 added a second way of writing the rules to the server, which sends all the changes in one call. Outlook uses it when the first of the two `ClientRules` feature flags, `RulesWizard.BatchedUpdate`, is on, which is the default ([Storage §1.1](Storage.md#11-the-clientrules-message)). Outlook 2021, 2024 and Microsoft 365 have the same steps. Outlook 2021 changed the timestamps (below).

**The older way.** Outlook 2019 and 2021 keep it for when the flag is off. Outlook 2024 and Microsoft 365 still have it but never use it, because the flag is always on ([Decompilation §14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)):

* After "Client" or "Server" was chosen in a conflict ([§6](#6-client-and-server-rules-conflict)), Outlook first removes every server rule whose provider name starts with `RuleOrganizer`.
* Otherwise it removes the server copy of each deleted or disabled rule that has a ServerRuleId, and clears that rule's ServerRuleId.
* It then writes each rule to the server on its own. The sequence, `PR_RULE_SEQUENCE`, is the rule's position in Outlook's list plus 10. A rule that isn't sent leaves a gap in the numbers.
  * An enabled rule whose version is at most `0x140000` is built again, whether or not it has changed. Outlook removes its server copy and adds a new one, in one call.
  * For a newer rule, only the server copy's sequence is changed. One without a server copy is turned off.
  * A rule without a ServerRuleId is always added as a new rule. It isn't matched by name.
* A rule whose write fails is turned off at once, and Outlook shows an error message at the end. The rule's ServerRule stays `1`, which no other way of writing does.
* Rules on the server that Outlook doesn't have are left alone.

**The batch way:**

1. Only after "Client" was chosen in a conflict, Outlook first removes every server rule whose provider name starts with `RuleOrganizer`.
2. Outlook reads the server's rules again and works out which server rule belongs to which of its own rules: by ServerRuleId, by `PR_RULE_SEQUENCE` for a rule without one, and by name for a rule below version 1000000 whose ServerRule is `1`.
3. A deleted rule, or a disabled rule when the two `ClientRules` flags aren't both on, isn't sent. If it has a server copy, Outlook removes that copy and clears the rule's ServerRuleId.
4. If two of Outlook's rules match the same server rule, the second is treated as a new rule.
5. Server rules that none of Outlook's rules matched are kept. These are rules that exist only on the server. Outlook puts each one just before the first of its own rules whose server copy came after it on the server.
6. Outlook numbers the whole list, its own rules in their order with the kept server rules among them. The first gets `PR_RULE_SEQUENCE` 10, the next 11, and so on. Each kept server rule gets its new sequence and nothing else.
7. Outlook's own rules are written in two passes: enabled rules first, then, only when both flags are on, disabled ones.
   * A rule whose version is at most `0x140000` is built again in full when the user has edited it, or when it has no server copy. Otherwise Outlook updates only the server copy's sequence, ServerRuleId and timestamp.
   * When the user has renamed the rule, Outlook removes the server copy and adds a new one. When the name is the same, it changes the copy without sending the name.
   * A newer rule with a server copy only gets its new sequence. One without a server copy isn't sent.
8. All of these changes go to the server together, in one call. Outlook doesn't look at the result of that call.
9. Outlook reads the server's rules once more. A rule that should be on the server but isn't is turned off, its ServerRule is set to `0`, and Outlook shows the same error message as the older way.

So with the batch way, rules that only the server has keep their place in the order, and every rule on the server is numbered again from 10.

**Which rules count as edited.** Outlook keeps a mark in memory for each rule, and never writes it to the file. Loading the rules doesn't set it. A rule gets the mark:

* when the wizard is closed with Finish, even if nothing was changed;
* when it is renamed. Outlook then removes the server's copy and adds a new one;
* when its check box is used, also when it ends up as it was;
* when the Change Rule menu adds an action to it;
* when the user clicks an underlined value in the description box and closes the value's dialog with OK. Cancel doesn't mark the rule. In Outlook 2019, one of Office's own feature settings can turn this off. It is on by default.

The evidence is in [Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules).

**Timestamps in the batch way:**

* **Outlook 2019** puts the current time in the provider data of every rule it writes, even when only the rule's order changes.
* **Outlook 2021** does so only for a rule it builds again in full. When it writes only new orders, the rules get the footer Timestamp of Outlook's own copy ([Rules §6](Rules.md#6-rulesfooter)), which doesn't change either.
  * After the upload, Outlook 2021 takes the newest timestamp from the rules it has read back, and uses it in place of its own.
  * Both changes are on by default, and an Office setting can turn each off ([Decompilation §13.10](Decompilation.md#1310-evidence-for-each-element)).
* **Outlook 2024 and Microsoft 365** do the same as Outlook 2021, but have no setting to turn either change off ([Decompilation §14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).

**When the write fails**, neither way tries again. In the batch way:

* When the server can't be reached, the next step fails too. That ends the upload and turns no rule off.
* When only the write fails, the rules it should have added aren't in the table when Outlook reads it back, and those with a ServerRuleId are turned off.

From Outlook 2007, an upload that fails can return an error instead of showing the message. The part of Outlook that starts the upload chooses which.

### 2.6 When the server can't be reached

This was seen by running Outlook 97 with the CD's Exchange client, with the Exchange server stopped at different moments. The Exchange client handles the server's absence at logon. After logon it shows no message when a call to the server fails, and it connects again by itself when the server is back.

| When the server is down | What Outlook 97 does |
|---|---|
| When Outlook starts | The Exchange client asks whether to retry or work offline |
| When OK is clicked in the Rules Wizard window | Saves the rules file, and uploads the rules when the window next opens |
| During the upload | Turns off the rules the server would have run by itself, and says that the server is out of space |

**When Outlook starts.** The Exchange client shows a dialog titled "Microsoft Exchange Server", with the buttons Retry, Work Offline and Help and these texts:

* "Your Microsoft Exchange Server is unavailable."
* "You can retry connecting to the server using the network, or work offline and connect using dial-up networking."
* "Network problems are preventing connection to the Microsoft Exchange Server computer. Contact your system administrator if this condition persists."

What each choice does:

* **Retry** while the server is still down shows the dialog again. Retry once the server is back connects, and Outlook starts as usual, with its handling of deferred action messages ([§4](#4-client-only-parts-and-deferred-actions)).
* **Work Offline** opens Outlook on Personal Folders, titled "Personal Folders - Microsoft Outlook". The Rules Wizard finds no Exchange mailbox, sets up no handling of deferred action messages, and shows no message. Its window opens as usual.
* After Work Offline, the Rules Wizard keeps the answer that there is no mailbox until Outlook exits. Opening a second Outlook window doesn't clear it. So after the server comes back, a change saved with OK still can't update the server:
  * The update fails with no message, ServerRulesOutOfDate is set to `1`, and the new rule's ServerRule stays `0`.
  * Each later opening of the window tries the update again and fails in the same way, and the server keeps the rules it had.

**Starting Outlook again when the server is back.** Outlook 97, 98 and 2000 upload nothing as they start. Opening the window asks about the conflict ([§6](#6-client-and-server-rules-conflict)), because the rules that were saved without the server have a new footer Timestamp ([Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules)).

| Version | After Client | After Server |
|---|---|---|
| Outlook 97 | All the rules are uploaded at once. OK with nothing changed doesn't write the file | The rule made offline stays and is uploaded at once |
| Outlook 98 | All the rules are uploaded at once, and OK saves that | The rule made offline stays, and OK uploads it |
| Outlook 2000 | OK uploads all the rules | The rule made offline stays, and OK uploads it |

Server also removes a rule that was copied offline from one on the server ([Outlook bugs §106](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server)).

**The same in Outlook 97, step by step.** The Rules Wizard finds the mailbox as Outlook starts and sets up its handling of deferred action messages. ServerRulesOutOfDate is read only when the window opens.

In the run, the rules file held two rules, and ServerRulesOutOfDate was `1`. "Two exceptions" had been uploaded before the server went down and had ServerRule `1`. "First" was made while the server was down and had ServerRule `0`.

* **Client** uploads both rules, and the server then holds both. That upload clears ServerRulesOutOfDate in memory, so the window doesn't upload again for it. OK with nothing changed writes no file ([Outlook bugs §15](OutlookBugs.md#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client)), so the rules file keeps ServerRulesOutOfDate `1`.
* **Server** deletes "Two exceptions" and reads the server's copy back, with no reply template. "First" stays.
  * The answer itself uploads nothing, so ServerRulesOutOfDate is still `1`. The window, set to update the server automatically, then uploads the rules it has just read back.
  * OK, after that change, uploads them again and saves ServerRulesOutOfDate `0`.
  * Each upload removes Outlook's old rules by their position in the table ([§2](#2-uploading-rules)). Against a server whose rules table drops a removed row at once, the server ended with three `RuleOrganizer` rules: "Two exceptions", "First" and "Two exceptions".

**Outlook 2002 and later.** When Outlook can't open the server's rules, OK saves the change in Outlook's copy and shows no message. The versions differ once the server is back ([Outlook bugs §78](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached)):

* **Outlook 2002–2010** ask nothing at the next opening, and OK uploads nothing. The next change uploads every rule.
* **Outlook 2013–2024 and Microsoft 365** compare how many rules are on with the server's rules, and ask which rules to keep when the numbers differ.

If the rules had never been uploaded, all of these versions ask which rules to keep at the next opening, and Client uploads them.

**Down when OK is clicked.** Outlook saves the rules file, the update can't open the mailbox, and no message is shown. ServerRulesOutOfDate is set to `1`, and ServerRule stays `0` ([§2.4](#24-keeping-the-server-up-to-date)).

Once the server is back, opening the window uploads the rules. The window's OK saves only when its rules have changed, so Outlook 97's own copy still has ServerRulesOutOfDate `1` and ServerRule `0` after that upload.

**Down during the upload.** When the server goes down while the window's OK uploads the rules, each rule's write fails. Outlook 97 then does what it does when the server refuses rules ([§2.3](#23-recording-the-upload)):

* It shows "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated.", although the server's space had nothing to do with it.
* A rule the server would have run by itself is saved turned off, with ServerRule `0`. A client-only rule stays on, with ServerRule `0`.
* ServerRulesOutOfDate is saved as `0`, as after any update that reached the mailbox. But the server now has none of Outlook's rules, because the upload had removed the old ones before the server went down.

Once the server is back, opening the window uploads nothing. The rule the outage turned off stays off, and stays off the server, until the user turns it on again ([Outlook bugs §28](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)).

The same happens when the server goes down as the upload looks up the named property of a "flagged for *action*" rule ([`0x00D0`](Elements/0x00D0.md)). The lookup fails with `MAPI_E_NETWORK_ERROR` (`0x80040115`), the upload goes on, the rule's write fails, and the same message follows. The rule is saved turned off.

**Outlook 98.** The same was run with Outlook 98 and the Exchange 5.5 client its setup installs ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)).

* **Down when Outlook starts.** Outlook 98 showed no message and started on the mailbox's offline folder file. It stayed offline until it was closed, even when the server came back before the Rules Wizard opened.
  * A rule made then was saved and not uploaded, with no message.
  * Outlook's rules file had ServerRulesOutOfDate `1`, and the new rule had ServerRule `0`.
* **Down when the window opens, or when OK is clicked.** No message was shown. OK saved the rules file with ServerRulesOutOfDate `1` and ServerRule `0`. When the window was opened again in the same session with the server up, it uploaded the rules.
  * An export made then had ServerRulesOutOfDate `0` and ServerRule `1`.
  * The rules file wasn't written again, because OK with nothing changed doesn't write it.
* **Down during the upload.** Outlook 98 did what Outlook 97 does ([Outlook bugs §28](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)):
  * It showed the message about the server's space.
  * It saved the rule the server could run turned off, and left the client-only rule on. Both had ServerRule `0`, and ServerRulesOutOfDate was `0`.
  * Once the server was back, opening the window uploaded nothing.
* **Down as a client-only rule runs.** No message was shown. When the server was back, the mail got the category the rule assigns. Outlook 97 loses the category ([Outlook bugs §29](OutlookBugs.md#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it), [§32](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved)). Both hold in two cases:
  * the server went down as Outlook started on the rule's actions;
  * it went down after the mail was delivered and before Outlook was told of it.

**Outlook 2000.** The function that uploads the rules is the same as Outlook 98's. Its upload was run by itself ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)), and OK was clicked in a started Outlook 2000 with the server down ([Decompilation §22.73](Decompilation.md#2273-the-server-goes-down-at-ok)). The rest was read from the code ([Decompilation §5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter)). When the server goes down during the upload, each rule whose upload fails is turned off, and the message about the server's space follows ([Outlook bugs §28](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)).

* **Down when the window opens.** The window opens with no message, and doesn't look for a conflict.
* **Down when OK is clicked.** No message is shown. The file is saved with ServerRulesOutOfDate `1`. The table below has what the next session does.
* **Down when Outlook starts.** Outlook shows "The information store could not be opened." The Rules Wizard window still opens, and OK saves the rules with ServerRulesOutOfDate `1` ([Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules)).
* **ServerRulesOutOfDate after such a start.** It stays as it was in the file, so the window still uploads the rules when it next opens with the server up. Outlook 98 was started this way, and Outlook 2000's function was called by itself:
  * When Outlook first loads its rules, it changes the rule `#NET FOLDERS#` if that rule's ServerRule doesn't match what the store can do. With the server down, a store whose rules had been uploaded counts as one that takes no server rules, so this always happens.
  * Outlook can't open the server's rules, and shows no message.
  * It sets ServerRulesOutOfDate to `0` in memory and tries to save the file. The save fails, because Outlook still has the file open for reading, so the file doesn't change. A `1` left by an earlier OK is therefore kept.
* **Down as a client-only rule runs.** The deferred action message stays, and the rule runs again when Outlook next reads that folder ([Outlook bugs §29](OutlookBugs.md#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)).

**The session after an OK without the server.** Outlook was closed after OK, and started again with the server up ([Decompilation §22.104](Decompilation.md#22104-when-the-server-goes-down-in-outlook-97-98-and-2000)):

| The user's rules | Outlook 97 | Outlook 98 and 2000 |
|---|---|---|
| Uploaded before | The window asks about the conflict | The window asks about the conflict |
| Never uploaded | The window uploads them | Nothing is uploaded until the next change ([Outlook bugs §107](OutlookBugs.md#107-outlook-98-and-2000-dont-upload-a-first-rule-that-was-made-while-the-server-was-down)) |

**Mail that waits as Outlook starts without the server.** Outlook 97, 98 and 2000 leave its deferred action message in the mailbox for that whole session, also after the server is back. The next session that starts with the server runs the rule.

**Outlook 2002 to Microsoft 365.** The upload and the rules window were run, without starting Outlook ([Decompilation §22.73](Decompilation.md#2273-the-server-goes-down-at-ok)). When the server fails during it, Outlook 2002 to 2016 turn off every rule they were uploading. Outlook 2019–2024 and Microsoft 365 do so only when they can read the server's rules afterwards and a rule isn't there ([Outlook bugs §28](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload)).

**Deferred action messages and rules that run** while the server is down are described in [§4](#4-client-only-parts-and-deferred-actions) and [Running §5](Running.md#5-errors).

## 3. Server forms of elements

Each condition becomes a MAPI restriction and each server action a MAPI action (Outlook 2002):

* An exception uses the restriction of its matching condition ([Rules §7.5](Rules.md#75-exceptions)), wrapped in `RES_NOT`.
* The rule's restriction is `RES_AND` of every condition and negated exception. A rule with just one becomes that restriction alone.
* In Outlook 97 and 98, a rule with no condition gets a restriction that matches every message: `RES_EXIST` on `PR_MESSAGE_CLASS` (`0x001A001E`).

Elements without a server form say so on their pages ([Elements](Elements/README.md)).

**Outlook 97** sends move (`0x012C`), copy (`0x0139`), delete (`0x012D`, as a move to Deleted Items) and forward (`0x012E`) as actions. This was seen by running it, and each element's page gives the form.

* It builds a restriction for every condition it can create except the client-only `0x00D7` ("assigned to *category* category"), `0x00DF` ("with *selected properties* of documents or forms") and `0x00E5` ("with *specific words* in the recipient's address").
* Every exception becomes `RES_NOT` around its condition's restriction, except that the size range's exception negates a strict range ([Outlook bugs §6](OutlookBugs.md#6-outlook-97s-size-exception-misses-the-bounds)).
* The hidden action `0x0140` becomes `OP_DEFER_ACTION` with the one byte `"0"`, and the rule isn't embedded.

**Outlook 98** has no server form for the same conditions as Outlook 2002. It sends only move (`0x012C`), delete (`0x012D`), forward (`0x012E`), copy (`0x0139`) and stop processing (`0x0142`) as actions. Running it showed the form of every condition and action its wizard offers for received messages, and each element's page gives it ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)):

* The conditions without a server form were `0x00D7`, `0x00DF`, `0x00E5`, `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") and `0x00EC` ("containing adult content or from *Adult Content Senders*").
* Move became `OP_MOVE`, delete `OP_MOVE` to Deleted Items with `ST_EXIT_LEVEL`, forward `OP_FORWARD` with flavor `0`, and copy `OP_COPY`.
* Its forms differ from Outlook 97's in a few places:
  * The size range (`0x00E0`) has strict bounds, and its exception negates the same strict range.
  * The date span (`0x00E1`) compares with 23:59 on the After day, where Outlook 97 uses 23:59:59.
  * A flag condition (`0x00D0`) with "Any" tests only `PR_FLAG_STATUS` (`0x10900003`).

**Outlook 2000 and 2002** add redirect, server reply and forward as attachment. Running Outlook 2000 showed the server form of every condition and action its wizard offers for received messages ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)):

* Redirect (`0x0144`) became `OP_FORWARD` with flavor `3`, forward as attachment (`0x0147`) `OP_FORWARD` with flavor `4`, and server reply (`0x0146`) `OP_REPLY` with flavor `0`.
* Outlook 2000's other forms are Outlook 98's, except for the form condition (`0x00E4`, "uses the *form name* form"), which is now a prefix test of the class.
* A condition with several words becomes `RES_OR` of the test for each word. Later versions do the same.

**Later versions** add forms for their new elements. Outlook 2003 adds the meeting and Alert E-mail conditions. Outlook 2007 adds the category and RSS conditions and "clear message's categories". Outlook 2010 adds the retention policy.

**Outlook 2002 to Microsoft 365** were run on every condition and action that a rules file for each version can hold, apart from `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

Each version gave the same forms for the elements it has, and each element's page gives the form. The one exception is the Net Folders condition (`0x00E7`), which has a server form only up to Outlook 2007. The actions with a server form are:

* move, copy, delete, forward, redirect, forward as attachment and server reply;
* "clear message's categories" from Outlook 2007;
* the retention policy from Outlook 2010.

Other actions on the server:

* "Stop processing more rules" sets `ST_EXIT_LEVEL`, and a rule with no other server action is still handed back to Outlook.
* `0x013C` ("Cc the message to *people or public group*") and the hidden `0x0140` become an action whose type is `0` and that has no data. MS-OXORULE defines no such action.

**A rule with several actions.** One action that only Outlook can do is enough for the server to hand the whole message back ([§4](#4-client-only-parts-and-deferred-actions)). Otherwise each action is sent, in this order:

| Version | The order of the server's actions |
|---|---|
| Outlook 97 | An order of its own. Move, forward and "Cc" come before a copy, and delete comes after it |
| Outlook 98–2016 | The rule's order |
| Outlook 2019–2024 and Microsoft 365 | An order of its own. Move, forward, redirect, server reply, forward as attachment and "clear message's categories" come before a copy, and delete and the retention policy come after it |

"Cc" (`0x013C`) and `0x0140` aren't actions that a server knows. Beside another action:

* Outlook 97 sends an `OP_DEFER_ACTION` in its place.
* Outlook 98 and 2000 don't upload the rule.
* Outlook 2002 and later pass over it, and leave an empty action of type `0` at the end of the list.

This was seen by running every version on a rule with a copy and one more action, in both orders ([Decompilation §22.67](Decompilation.md#2267-several-actions-and-messages-handed-back)).

**Identifiers outside the definition tables.** No version loads a file with one of these, and none of them has a text ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)). Outlook still has server forms for some of them. Each was tried in every version by giving it to an element of a rule that was already loaded ([Decompilation §22.27](Decompilation.md#2227-identifiers-that-no-version-defines)).

| Identifier | What Outlook sends | Versions |
|---|---|---|
| [`0x00D4`](Elements/0x00D4.md#on-the-exchange-server), [`0x00D5`](Elements/0x00D5.md#on-the-exchange-server) | A meeting request that is sent to the user, or that isn't | 97–2003 |
| `0x0200`, `0x0201` | Their exceptions. Outlook 97 leaves out the `RES_NOT`, so it sends the conditions instead | 97–2003 |
| `0x00D6`, `0x00D8` | "from" (`0x00CB`) | All |
| `0x0202`, `0x0204` | "except if from" (`0x01F7`) | All |
| `0x00D9` | "with *specific words* in the body" (`0x00CE`) | All |
| `0x0205` | "except with *specific words* in the body" (`0x01FA`) | All |
| [`0x00DA`](Elements/0x00DA.md#on-the-exchange-server), [`0x00DB`](Elements/0x00DB.md#on-the-exchange-server) | "sent to" (`0x00CC`) | 97 |
| `0x0206` | "except where my name is in the Cc box" (`0x020E`) | 97 |
| `0x0207` | "except if sent to" (`0x01F8`) | 97 |
| `0x00DD` | No test. The rule becomes one that needs the client | All |
| `0x0134` | A move | All |
| `0x0135` | A forward | All |

* **Without a form.** Outlook 97, 98 and 2000 don't upload a rule that has one of the others, such as `0x00D1` or `0x0209`. They say "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated." Outlook 2002 and later still send the rule, with an empty test in that place.
* **Reading back.** Rebuilding a rule from a server rule can ask for `0x00DD` ([§5](#5-reading-server-rules-back)), which then fails.
* The action `0x013D`, which Outlook 98 makes when it converts an Inbox Assistant rule whose action it can't express ([§7.5](#75-how-outlook-98-converts-conditions-and-actions)). Outlook 2002 and later send it as an action whose type is `0`. Outlook does nothing for it when it runs a rule ([Running §4](Running.md#4-actions)).

## 4. Client-only parts and deferred actions

A rule with client-only parts still goes to the server, which hands each message it matches back to Outlook as a *deferred action message*. The server rule has a single action, `OP_DEFER_ACTION`, in place of all the rule's own actions:

| Versions | Data of the deferred action | Where the whole rule is |
|---|---|---|
| Outlook 97, 98 and 2000 | The one byte `"1"` | In the provider data ([§2.1](#21-provider-data)) |
| Outlook 2002 and later, a rule below version 1000000 | The one byte `"1"` | In the provider data |
| Outlook 2002 and later, a rule of version 1000000 or later | The whole rule | In the deferred action |

**Client-only elements.** Outlook 98 marks a rule as needing the client when it has a client-only element, or no action the server can carry out. Its client-only elements are:

* the conditions `0x00D7` ("assigned to *category* category"), `0x00DD`, which no definition table has, `0x00DF` ("with *selected properties* of documents or forms"), `0x00E5` ("with *specific words* in the recipient's address") and the junk-mail conditions `0x00E9`–`0x00EC`;
* the exceptions `0x0203`, `0x020B` and `0x0211`, which belong to `0x00D7`, `0x00DF` and `0x00E5`;
* these actions:

| Action | Text |
|---|---|
| `0x012F` | "reply using *a specific template*" |
| `0x0130` | "display *a specific message* in the New Item Alert window" |
| `0x0131` | "flag message for *action in a number of days*" |
| `0x0132` | "clear the Message Flag" |
| `0x0133` | "assign it to the *category* category" |
| `0x0136` | "play *a sound*" |
| `0x0137` | "mark it as *importance*" |
| `0x0138` | "mark it as *sensitivity*" |
| `0x013A` | "notify me when it is read" |
| `0x013B` | "notify me when it is delivered" |
| `0x013E` | "defer delivery by *a number of* minutes" |
| `0x013F` | "perform *a custom action*" |
| `0x0141` | Net Folders, which has no text |
| `0x0143` | "Do not search message for commercial or adult content" |

Every version was run on every element. The others differ from Outlook 98 like this:

| Versions | Difference from the row above |
|---|---|
| Outlook 97 | It has none of `0x00E9`–`0x00EC`, `0x0141` and `0x0143`. The actions `0x013C` ("Cc the message to *people or public group*") and `0x0140` are client-only |
| Outlook 98 | The lists above. A rule whose only action is "stop processing more rules" (`0x0142`) also needs the client |
| Outlook 2000 | Adds the condition `0x00ED` and the actions `0x0145` and `0x0148`–`0x014A`. It doesn't upload a rule with the condition `0x00EE` or its exception `0x0214` |
| Outlook 2002 | Adds the conditions `0x00EE`–`0x00F0`, the exceptions `0x0214` and `0x0215`, and the actions `0x014B` and `0x014C` |
| Outlook 2003 | Adds the actions `0x014F` and `0x0150` |
| Outlook 2007 | Adds the condition `0x00F4`, its exception `0x0218` and the action `0x0151` |
| Outlook 2010–2024 and Microsoft 365 | Adds the Net Folders condition `0x00E7` |

**Outlook 97** defers every action of such a rule, even those the server could take, such as "delete it".

* It puts the whole rule in its provider data, at version `2` ([§2.1](#21-provider-data)).
* The rule's condition is the server form of its conditions, leaving out the client-only ones. A rule left with no condition gets `RES_EXIST` on `PR_MESSAGE_CLASS` (`0x001A001E`), which every message passes.
* `PR_RULE_STATE` (`0x66770003`) still has `ST_EXIT_LEVEL` when the rule deletes.
* A rule with no client-only part and at least one action gets the server forms of its actions, and provider data version `1`. A rule with no action counts as one with client-only parts.

**Outlook 98** also drops the server actions of such a rule, leaves the client-only elements out of the server rule, and runs the rule itself when the deferred action arrives. Running it showed this ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)):

* Each rule with a client-only element, and each rule whose only action was "stop processing more rules", had one `OP_DEFER_ACTION` with the byte `"1"` and provider data version `970812` with the rule after it.
* A client-only condition added nothing to the restriction, so a rule left with no condition got `RES_EXIST` on `PR_MESSAGE_CLASS`. `ST_EXIT_LEVEL` stayed when the rule stopped processing.
* Outlook ran the rule's actions on the message from each deferred action message that arrived while it was running. It also ran one that was waiting when it started, after which the Deferred Action Folder was empty.
* A "move it to" rule whose folder had been deleted gave a [deferred error](#deferred-error-messages). The server's row for the rule then had `PR_RULE_STATE` `3` (`ST_ENABLED` and `ST_ERROR`) ([Running §5](Running.md#5-errors)).
* For a deferred action message, Outlook ran only the rules marked as uploaded (ServerRule `1`), whichever rule the message was for, and Outlook 2000 did the same. All three early versions test the rules' conditions again ([Decompilation §22.67](Decompilation.md#2267-several-actions-and-messages-handed-back)).
* Mail in the mailbox that had no deferred action message ran no rules, whether it stayed in the Inbox or a rule of another program moved it.
* When the folder's table reported `TABLE_CHANGED`, Outlook read the folder again and ran its rules for its own messages before deleting them. Outlook 97 deletes them without running any rules.

**Outlook 2002** also replaces the rule's whole action list with a single deferred action. Only its own Download Options rule (Flags `0x40`, [Rules §5.2](Rules.md#52-rule-flags)) keeps its other actions.

* When the rule fires, Exchange delivers a deferred action message (class `IPC.Microsoft Exchange 4.0.Deferred Action`). Outlook matches it to the rule by `PR_RULE_PROVIDER` (`0x6681001E`) and runs the client-only parts from the copy of the rule.
* A deferred action whose data is a whole rule runs that rule alone ([Running deferred actions](#running-deferred-actions)). One whose data is one byte runs all the stored rules once, except those with ServerRule `0`.
* A rule with "on this computer only" is handled only on the computer whose ID is in its provider name ([ProfileStampParameter](Parameters/ProfileStampParameter.md)).

**Outlook 2003 and 2007** match deferred action messages to rules as Outlook 2002 does. For data of one byte, they run only the stored rules below version 1000000.

**Outlook 2010–2024 and Microsoft 365** run the rule that the message's data holds, for rules from version 1000000 to `0x140000`, and don't run any other. For an older rule, whose data is one byte, they run the stored rules below version 1000000 once ([Running deferred actions](#running-deferred-actions)).

**When a rule from a message fails**, Outlook 2002 and later turn off the stored rule that it was made from ([Decompilation §22.103](Decompilation.md#22103-the-servers-numbers-in-outlooks-rules)).

* This is the first enabled rule with the same ServerRuleId, whatever its name is. When no rule has the ID, none is turned off.
* Outlook 2010 and later also set that rule's RunError to `1`. Outlook 2002 to 2007 leave it at `0`.
* Rules in Error shows the name from the message.
* Outlook 2002 to 2019 then remove the rule from the server. Outlook 2021, 2024 and Microsoft 365 leave it there, turned off.
* If two stored rules have the same ServerRuleId, Outlook 2019 turns off the second one too, because the server's rule with that ID is gone by then.
* A ServerRuleId of `0` is matched like any other. If the message's rule has `0`, Outlook turns off the first enabled rule that also has `0`, which may not be the rule that failed. An upload gives every rule a number, so this needs a message whose rule was written without one.

### Deferred action messages in Outlook 97, 98 and 2000

The three versions read the messages in the same way, and differ in when they run their rules. All of this was seen by running them ([Decompilation §22.105](Decompilation.md#22105-deferred-action-messages-in-outlook-97-98-and-2000)).

| What happens | Outlook 97 | Outlook 98 and 2000 |
|---|---|---|
| A message is waiting when Outlook starts | Runs the rules, then deletes the message | Runs the rules, then deletes the message |
| New mail arrives while Outlook runs | Has already run the rules on the mail as new mail, and only deletes the message | Runs the rules for the message, then deletes it |
| Another client deletes the message before Outlook handles it | The rules have already run on the mail | The rules don't run |
| Outlook reads the folder again (Rescans, below) | Deletes the message without running any rules | Runs the rules, then deletes the message |
| Another client has deleted or moved the mail | Lists the failure in Rules in Error | Shows nothing |

Exchange puts the messages in the mailbox's Deferred Action Folder (`PR_IPM_DAF_ENTRYID`, `0x661F0102`). Their class is `IPC.Microsoft Exchange 4.0.Deferred Action`.

**When.** Outlook handles the messages already waiting when its main window opens. Then it watches the folder. If the main window hasn't done this, Outlook 97 does it when it next writes rules to the server, and Outlook 98 and 2000 do it when the rules window opens.

**What it runs.** It reads the message's `PR_CLIENT_ACTIONS` (`0x66450102`) and opens the original message (`PR_DAM_ORIGINAL_ENTRYID`, `0x66460102`). Then it runs all its rules on the original, testing their conditions again, as for new mail. Afterwards it deletes the deferred action message.

* It doesn't look at the data of an `OP_DEFER_ACTION`, or at which rule the message is for (`PR_RULE_ID`, `0x66740014`, and `PR_RULE_IDS`, `0x66750102`).
* When the message asks for an `OP_MOVE` or `OP_COPY`, Outlook moves or copies the mail to that folder itself. It then didn't run its own rule for the mail.
* It leaves out a rule that the server can run by itself. Outlook 97 does this only when the rule has been uploaded (ServerRule set), and the message's store is an Exchange mailbox or the message's `PR_RECEIVED_BY_ADDRTYPE` (`0x0075001E`) is `EX`.
* Outlook 98 and 2000 also leave out a rule whose ServerRule is `0`.
* On mail that was downloaded to Personal Folders, Outlook 98 and 2000 do as Outlook 97 does: they leave out a rule that the server can run by itself when its ServerRule is `1` and the mail's `PR_RECEIVED_BY_ADDRTYPE` is `EX` ([Decompilation §22.111](Decompilation.md#22111-delete-it-and-the-default-store)).
* In Outlook 97, other rules that the server could run by itself run again. When such a rule's ServerRule is `0`, a message the server forwarded is forwarded a second time ([Outlook bugs §7](OutlookBugs.md#7-outlook-97-forwards-a-message-twice)).

**A deferred action message it can't read.** Outlook deletes it without running any rules, and shows nothing. This happens in three cases:

* The message has no `PR_RULE_IDS` or `PR_CLIENT_ACTIONS`, as another client could leave it. In the runs, the mail stayed in the Inbox without the category the rule would have given it.
* Another client deletes the message before Outlook handles it, so Outlook can't read its `PR_CLIENT_ACTIONS`. Outlook 97 had already run its rules on the mail as new mail, so the mail got its category. In Outlook 98 and 2000 it didn't.
* The message's `PR_RULE_IDS` doesn't have 8 bytes for each action in `PR_CLIENT_ACTIONS`. The Exchange client refuses such a property, and Outlook then can't read the actions.
  * MS-OXORULE 2.2.6.7 has the rule ID repeated once for each rule that contributed actions, which gives the same length only when each rule contributed one action.
  * **[Inferred]** A server that writes it once per rule, for a rule with two actions, makes Outlook 97, 98 and 2000 delete the message without running their rules.

The Exchange client reads the server's own properties in place of `PR_DAM_ORIGINAL_ENTRYID` and `PR_RULE_FOLDER_ENTRYID` (`0x66510102`). So another client that deletes those two documented properties from the message doesn't change what Outlook sees.

**An original that is gone.** Outlook opens the original with `MAPI_DEFERRED_ERRORS`, so an original that another client has deleted still opens, and the failure comes when an action uses it.

* **Outlook 97** lists the failure in Rules in Error:
  * for a move to Personal Folders, "Server-Requested Client Action" with "  MoveCopy, Unable to create dest msg." (two leading spaces);
  * for a rule that assigns a category, "all" with "Could not apply the rules;  the message may have been deleted or moved."
* **Outlook 98 and 2000** show nothing.
* In all three, the action isn't carried out and the deferred action message is deleted.
* It is the same when another client has moved the original to another folder, such as Deleted Items, because `PR_DAM_ORIGINAL_ENTRYID` still names the copy that was in the Inbox. The mail stays where the other client put it.

**While the server can't be reached.** Outlook handles deferred action messages only while the Exchange server answers ([§2.6](#26-when-the-server-cant-be-reached)):

* With the server down when Outlook starts and a deferred action message waiting, Outlook can't read the message's `PR_CLIENT_ACTIONS`. It doesn't run its rules, and the deferred action message stays on the server.
* When the server goes down after mail is delivered but before Outlook has been told of it, Outlook never runs its rules on that mail.
  * Once the server is back, the Exchange client connects again and the folder is read again (Rescans, below). That rescan deletes the deferred action message without running any rules.
  * A client-only action is then lost ([Outlook bugs §29](OutlookBugs.md#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)).
  * In the run, the mail stayed in the Inbox and the New Item Alert window was never shown.

**Only back-patched messages.** When the profile downloads mail and its default store isn't the mailbox, Outlook handles only deferred action messages whose `PR_DAM_BACK_PATCHED` (`0x6647000B`) is true. It handles error messages at once. Outlook 98 to Microsoft 365 do the same. A profile downloads mail when it has `TRANSPORT_DOWNLOAD` in `PR_PROFILE_TRANSPORT_FLAGS` (`0x66050003`) of the global profile section.

* The others stay in the folder. Outlook then also handles a message whose row changes (`TABLE_ROW_MODIFIED`), so it handles each message once it has been back-patched. Outlook 97 to 2002 delete such a message without running any rules. Outlook 2003 and later run its rule first.
* In any other profile `PR_DAM_BACK_PATCHED` makes no difference, and a changed row does nothing.

Running it showed where back-patching starts:

1. The Exchange transport in the spooler copies new mail to the default store. When the message has `PR_HAS_DAMS` (`0x3FEA000B`) set, the transport doesn't delete the server's copy.
2. Instead the transport sends `RopUpdateDeferredActionMessages`, with the message's server ID and the new copy's entry ID.
3. MS-OXORULE says the server then puts the new entry ID in `PR_DAM_ORIGINAL_ENTRYID` and sets `PR_DAM_BACK_PATCHED`.
4. Outlook ran the rule on the new copy, as new mail, and deleted the deferred action message without running any rules.

**[Inferred]** Exchange also removes its own copy of the message, since the transport never deletes it.

**Forwarding from a deferred action message.** Outlook makes the forward in the mailbox's Outbox and has the Exchange server send it. It doesn't leave it to the client's spooler. Outlook 98 doesn't forward a message that has no text ([Outlook bugs §91](OutlookBugs.md#91-outlook-98-doesnt-forward-a-message-that-has-no-text)).

When Outlook 97's default store was Personal Folders and its profile had no `PR_PROFILE_TRANSPORT_FLAGS`, the Exchange client left the forward for the client's spooler. With no spooler running for that mailbox, it stayed in the spooler queue (MS-OXOMSG 3.3.5.1.2).

**Another user's mailbox.** Only the profile's own mailbox is watched. With another user's Inbox open and Outlook's uploaded rules on it, mail reaching that user left a deferred action message in that user's Deferred Action Folder. Outlook left it there and didn't run its rules on the mail.

**Rescans.** When the folder's contents table reports that it changed or was reloaded (`TABLE_CHANGED`, `TABLE_RELOAD`), Outlook reads the folder again. Other table notifications, apart from a new row and the changed row above, do nothing.

* **Its own messages.** On a rescan, Outlook 97 deletes its own deferred action and error messages without running any rules. Outlook 98 and 2000 run their rules for a deferred action message first.
* **Old messages.** It also deletes old messages whose provider starts with `RuleOrganizer` but has another suffix, such as another profile's GUID. Later messages and other providers stay.
  * A message is old when its `PR_CREATION_TIME` (`0x30070040`) is no later than 1,440 hours (60 days), in local time, before Outlook set up its handling of deferred action messages.
  * Exchange's assistants work out the same 60-day limit with the same code, and use it to turn off another profile's rules ([Exchange assistants §8](ExchangeAssistants.md#8-running-actions-on-the-client)).
* **The Inbox Assistant's messages.** Outlook itself leaves them. In Outlook 97, in a profile with an Exchange mailbox, Exchange's Inbox Assistant is there too. It deletes a `MSFT:TDX Rules` message on the same rescan, as its own ([Exchange assistants §8](ExchangeAssistants.md#8-running-actions-on-the-client)).
* **When `TABLE_CHANGED` comes.** An Exchange server sends it only when it can't send the changed row itself (MS-OXCNOTIF 3.1.4.3). Outlook sets the table's columns, so the server sends the rows instead.
* **When `TABLE_RELOAD` comes.** MS-OXCNOTIF has no table event for a reload. The Exchange client raises it when it reconnects after the server lost its session (MS-OXCRPC 3.2.4.5). So Outlook 97 and 98 read the folder again when the information store restarts while they run. Neither showed a message. Outlook 2000 wasn't checked.

### Whose messages each version handles

Outlook goes by the `PR_RULE_PROVIDER` (`0x6681001E`) of a message in the Deferred Action Folder. It compares names with case. Every version was run.

| Provider | Outlook 97, 98 and 2000 | Outlook 2002 and 2003 | Outlook 2007 to Microsoft 365 |
|---|---|---|---|
| `RuleOrganizer` | Handled | Handled | Handled |
| `RuleOrganizer2` | Left in the folder | Handled | Handled |
| `MSFT:TDX Rules` and `MSFT:TDX OOF Rules`, the Exchange assistants' names | Left to the [assistants' extension](ExchangeAssistants.md#8-running-actions-on-the-client) | Left to the extension | Handled |
| One of the version's names, followed by this profile's GUID as 32 uppercase hex digits ([§2](#2-uploading-rules)) | Handled | Handled | Handled |
| One of the version's names, followed by fewer than 32 characters | Left in the folder until it is old | Handled | Handled |
| One of the version's names, followed by another profile's GUID or by this one's in lower case | Left in the folder until it is old | Left in the folder until it is old | Left in the folder until it is old |
| Any other name, such as `ruleorganizer` | Left in the folder | Left in the folder | Left in the folder |

* **Old messages.** When Outlook reads the whole folder, it deletes the messages marked "until it is old" that were created up to a time limit, whatever their class. The limit is 60 days in Outlook 97 and 98. Later versions also have a limit, but its length wasn't checked.
* **Other classes.** A message of any other class with one of the names, such as `IPC.Note`, stays in the folder.

### Deferred error messages

When a rule fails on the server, Exchange leaves a message of the class `IPC.Microsoft Exchange 4.0.Deferred Error` in the Deferred Action Folder. Every version of Outlook does the same with it:

1. It adds a row to its [Rules in Error window](Running.md#5-errors), with the rule's name and a text for the error.
2. It deletes the message.

This applies to messages that are waiting when Outlook starts and to those that arrive later. The rules themselves aren't changed.

* **The name** is the `PR_RULE_NAME` (`0x6682001E`) of the server rule that has the message's `PR_RULE_ID` (`0x66740014`). It is empty when no rule has that ID, as after another client removed the rule and added it again.
* **The text** depends on `PR_RULE_ERROR` (`0x66480003`). The meanings below are from MS-OXORULE 2.2.7.2.

| Error | Meaning | Outlook 97–2002 | Outlook 2007–365 |
|---|---|---|---|
| `1` | Any other error | Unknown error | Unknown error |
| `2` | The rules folder can't be opened | Unable to load folder rules | Your rules can’t be loaded because an error occurred on the server. |
| `3` | The message can't be delivered | Temporarily unable to deliver message | The message affected by this rule cannot be delivered. Verify the conditions, actions, and templates in the rule are correct. |
| `4` | The rule's format can't be read | Error while parsing | An error occurred on the server while processing this rule. |
| `5` | The rule can't be processed | Error creating deferred action error | An error occurred on the server while creating a deferred action error. |
| `6` | The message can't be moved or copied to the folder | Folder to move/copy to doesn't exist | The folder you are trying to move or copy the message to can’t be found. Verify the rule refers to a valid folder. |
| `7` | No permission to move or copy to the folder | No rights to move/copy into folder | You don’t have permission to move or copy items to the folder named in this rule. |
| `8` | The deferred action message can't be made | Error creating DAM | An error occurred on the server while creating a deferred action message. |
| `9` | Can't send as another user | Can not send as another user | The message affected by this rule cannot be sent on behalf of another user. |
| `10` | The reply template can't be read | Reply template is missing | The Reply message template referred to in this rule can’t be found. Verify the conditions and actions in the rule are correct. |
| `11` | Any error as the rule runs on the server | Error in rule execution | An error occurred on the server while applying this rule. |
| `12` | The mailbox is over its quota | Quota exceeded | Your mailbox quota has been exceeded. Your rules won’t work properly until you delete some items from your mailbox. |
| `13` | Too many recipients | Error processing deferred action | The message affected by this rule cannot be processed because it has too many recipients. |
| `14` | The folder is over its quota | No text | The destination folder has exceeded its storage quota.  The rule will not work until you delete some items from the destination folder. |
| `0`, or above `14` | Not defined | No text | No text in Outlook 2007, "Unknown error" from Outlook 2010 |

In Outlook 97 to 2007, Windows looks at the low 16 bits of the error only. So `0x80000001` shows the text of `1`.

**Outlook 2003** has the texts of Outlook 2007 for most errors. These differ:

| Error | Outlook 2003 |
|---|---|
| `3` | The message affected by this rule can't be delivered. Make sure the conditions, actions, and templates in the rule are correct. |
| `6` | The folder you are trying to move or copy the message to can’t be found. Make sure the rule refers to a valid folder. |
| `9` | The message affected by this rule can't be sent on behalf of another user. |
| `10` | The Reply message template referred to in this rule can’t be found. Make sure the conditions and actions in the rule are correct. |
| `13` | The message affected by this rule can't be processed because it has too many recipients. |
| `14` | No text |

The tests are in [Decompilation §22.26](Decompilation.md#2226-the-messages-the-server-leaves-for-outlook).

### Running deferred actions

This is what Outlook 2002–2024 and Microsoft 365 do with a rule that the server matched and handed back. It was seen by running each version's own functions, without starting Outlook, with a deferred action message made from the row that the same version had uploaded ([Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365)).

**What is tested again.** The server has already matched the parts it can test.

* When the rule has no client-only condition or exception, Outlook runs its actions without testing anything.
* When it has one, Outlook tests all the rule's conditions and exceptions again, also those the server has tested. A rule with "with *specific words* in the subject" and "assigned to *category* category" didn't run on a message that had the category and not the words.
* "On this computer only" (`0x00EF`) doesn't count as client-only here. The computer was already checked by the ID in the provider name, before the message was handled.
* From Outlook 2007 on, two RSS conditions and their exceptions count as client-only here. They are `0x00F5` ("from RSS Feeds with *specified text* in the title") with `0x0219`, and `0x00F7` ("from any RSS Feed") with `0x021B`.

**What runs:**

* These actions ran on the original message: "assign it to the *category* category", "mark it as read", "display *a specific message* in the New Item Alert window", "stop processing more rules" and a move followed by another action.
* An action that failed, such as "play *a sound*" with a missing file, was listed in Rules in Error.
* A rule that is off isn't run.
* Afterwards Outlook deletes the deferred action message, also when an action failed or nothing ran. When the message or its mail can't be opened, Outlook 2007 and later can keep it ([Outlook bugs §29](OutlookBugs.md#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it)).

**Outlook loads its own copy of the rules first.** What it finds decides whether the rule runs ([Decompilation §22.110](Decompilation.md#22110-the-question-about-the-rules-and-outlooks-own-copy)):

| Outlook's own copy | What happens to the mail's rule |
|---|---|
| As it was uploaded, or none at all | It runs |
| Older than the server's rules | Outlook asks which rules to keep ([§6](#6-client-and-server-rules-conflict)). The rule runs after Client or Server, and doesn't after Cancel |
| Damaged | It doesn't run, and Outlook says nothing |

Outlook deletes the deferred action message in all these cases, so a rule that didn't run is never tried again ([Outlook bugs §111](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy)).

**When Outlook handles a message.** While Outlook runs, MAPI tells it about changes to the Deferred Action Folder's table. Every version from 2002 handles the same changes ([Decompilation §22.106](Decompilation.md#22106-changes-to-the-deferred-action-folder-from-outlook-2002)):

| Change | What Outlook does |
|---|---|
| A new row (`TABLE_ROW_ADDED`) | Handles that message |
| `TABLE_CHANGED` or `TABLE_RELOAD` | Reads the whole folder and handles every message in it |
| A changed row (`TABLE_ROW_MODIFIED`) | Nothing, except in a profile that downloads mail |
| Any other change, such as a deleted row | Nothing |

* **A profile that downloads mail.** Outlook leaves a deferred action message in the folder until it has been back-patched, and also handles a changed row. Outlook 2002 then deletes the message without running its rule. Outlook 2003 and later run the rule first.
* **A deferred error message** is listed in Rules in Error after the same changes, whether or not it has been back-patched.
* **A message that another client has deleted** by the time Outlook opens it runs no rule, and Outlook shows nothing.

**An assistant's name with one of Outlook's own rules.** A message with `MSFT:TDX Rules`, whose data was one of Outlook's own rules, stayed in the folder in Outlook 2002 and 2003. Outlook 2007–2024 and Microsoft 365 deleted it without running the rule.

**The server's own actions.** Outlook 2002 to 2013 also carry out an `OP_MOVE` or `OP_COPY` in a deferred action message. In Outlook 2016 and later, these two weren't seen to finish, because the runs didn't start Outlook. No version did anything for an `OP_FORWARD`. All of them deleted the message.

**Cleaning up** (Outlook 2007–2024 and Microsoft 365). In Cached Exchange Mode, Outlook's cleanup (`HrCleanupDAM` in its debug messages) opens the message that a deferred action message refers to (`PR_DAM_ORIGINAL_ENTRYID`).

* If the message can't be found, Outlook keeps the deferred action message until it is old, and then deletes it. In the code, it is old when it was created more than 7 days before a delivery time that Outlook reads first. Only one of the three places that start the cleanup looks at the age. The other two always keep the message.
* Otherwise Outlook reads the message's stale flags (`0x0E2E0003`):
  * When bit `0x1` of those flags is clear, it runs the deferred actions with run mode `4` ([Running §1](Running.md#1-when-rules-run)), and deletes the deferred action message. In this mode, rules for sent messages run too.
  * When bit `0x1` is set, it leaves the message and the deferred action message alone. Its debug message calls it a "stale hidden message".

The cleanup's own function was run in each version ([Decompilation §22.94](Decompilation.md#2294-run-modes-and-outlooks-cleanup)). The 7 days, and the places that start it, were read from the code.

## 5. Reading server rules back

When Outlook reads the server's rules, it turns them back into its own rules. A rule whose server copy holds the whole rule comes back whole. Any other is rebuilt from its restriction and actions, so some of its elements change.

### 5.1 Outlook 97

Outlook 97 rebuilds its own rules from the server when the user picks Server in the conflict dialog ([§6](#6-client-and-server-rules-conflict)). It converts them as it converts the Inbox Assistant's rules ([§7.3](#73-how-outlook-97-converts-conditions-and-actions)).

* A rule whose provider data holds the rule (version `2`) comes back whole.
* Any other is rebuilt from its restriction and actions, named from `PR_RULE_NAME` (`0x6682001E`), with an empty template name and ServerRule `1`.

**What comes back unchanged.** Running it on rules it had uploaded showed that these came back as they went:

* these conditions, and "sent to" two people:
  * on the user: `0x00C8` ("where my name is in the To box"), `0x00C9` ("sent only to me"), `0x00CA` ("where my name is not in the To box"), `0x00E2` ("where my name is in the Cc box") and `0x00E3` ("where my name is in the To or Cc box");
  * on words: `0x00CD` ("with *specific words* in the subject"), `0x00CE` ("with *specific words* in the body"), `0x00CF` ("with *specific words* in the subject or body") and `0x00E6` ("with *specific words* in the sender's address");
  * on the message: `0x00D0` ("flagged for *action*"), `0x00D2` ("marked as *importance*"), `0x00D3` ("marked as *sensitivity*"), `0x00DE` ("which has an attachment"), `0x00E0` ("with a size *in a specific range*") and `0x00E4` ("uses the *form name* form");
* the exceptions `0x01F4`, `0x01F5`, `0x01F8`, `0x01FE`, `0x01FF`, `0x020C`, `0x020E`, `0x0210` and `0x0212`, which belong to `0x00C8`, `0x00C9`, `0x00CC` ("sent to *people or public group*"), `0x00D2`, `0x00D3`, `0x00E0`, `0x00E2`, `0x00E4` and `0x00E6`;
* the actions "move it to", "move a copy to" and "forward it to".

In Outlook 97 and 98, `0x00E4` comes back with its form's name, which the server form holds as a second test. Later versions look the message class up among the forms on the computer, and lose a form that isn't there ([Outlook bugs §69](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back)).

**What changes:**

| Uploaded | Comes back as |
|---|---|
| "Delete it", as a move to Deleted Items | "Move it to the Deleted Items folder" |
| "Received *in a specific date span*" (`0x00E1`) | The same, with After at 23:59:59 on the chosen day, where Outlook 97's dialog wrote midnight ([TimeParameter](Parameters/TimeParameter.md)) |
| "Forward it to" | The same, with the properties that each recipient has on the server ([§5.5](#55-the-same-rules-in-each-version)). They include `PR_TRANSMITABLE_DISPLAY_NAME` (`0x3A20001E`) and `PR_SEND_RICH_INFO` (`0x3A40000B`, `TRUE`), which the rule may not have had |
| "From" and "sent to" whose server form tests the search key | The same, with the address that the form's comment carries (below) |
| "From" and "sent to" whose server form tests the display name | The same, with only the display name, also as `PR_ADDRTYPE`, and an empty entry ID |

The address from a comment has the entry ID, the display name, the search key and the display type, with `PR_RECIPIENT_TYPE` (`0x0C150003`) `MAPI_TO`. `PR_ADDRTYPE` (`0x3002001E`) gets the display name too, and there is no `PR_EMAIL_ADDRESS` (`0x3003001E`). Every version from Outlook 97 to Microsoft 365 does this ([`0x00CB`](Elements/0x00CB.md#on-the-exchange-server), [`0x00CC`](Elements/0x00CC.md#on-the-exchange-server)).

A test of `PR_MESSAGE_TO_ME` (`0x0057000B`) gives `0x00CA` when it looks for `0` and `0x00C8` otherwise, whatever the relation. So "not equal to `1`" becomes `0x00C8`. In an Inbox Assistant's rule Outlook ignores the value, so the test gives `0x00C8` even for `0` ([§7.3](#73-how-outlook-97-converts-conditions-and-actions)).

**What doesn't come back.** Outlook passes over a server rule that is turned off (`ST_ENABLED` clear), unless it holds a copy ([§5.5](#55-the-same-rules-in-each-version)).

**A test of the message class** needs the name of the form beside it, as in Outlook's own server form of `0x00E4`. Without it:

* Outlook 97 and 98 drop the whole rule, without a message. This happens to a rule with "which is an Out of Office message" (`0x00DC`), and to a rule from another program that tests the class, even if it has other tests too.
* Outlook 2000 and later read the test as "uses the *form name* form" (`0x00E4`) and keep the rule.

The Inbox Assistant's conversion reports such a rule as one it couldn't convert ([§7.2](#72-converting-in-outlook-97)).

**A damaged copy.** When the provider data has the copy of a rule and it is cut short, Outlook 97 shows a message and lists no rules ([Outlook bugs §72](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules)).

**A rule Outlook 97 can't copy** stops the read-back, with no message ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). Outlook keeps the rules it read before that one and drops the rest. Which rules stop it is listed in [§7.2](#72-converting-in-outlook-97).

* The next upload removes Outlook's old rules from the server by their position in the table ([§2](#2-uploading-rules)). So the rule that stopped the read-back can stay on the server beside the rules Outlook uploads again, while one of the rules after it is removed.
* In the run, the server held "Bob Jones" (Outlook's own), "Empty or" (a `RuleOrganizer` rule with an empty `RES_OR`) and "Beta" in that order. Server kept only "Bob Jones". OK's upload then removed "Bob Jones" and "Beta" and added "Bob Jones" again, so "Empty or" stayed beside it.

**On code page 932**, a rule's name and words come back unchanged in every version. Outlook 97, 98 and 2000 send and save them as 932 bytes, and Outlook 2002 and later as UTF-16.

In Outlook 97, the uploaded rule's Name held the name, a tab and its wizard template, "Build as I go" ([Rules §5.1](Rules.md#51-ruleheader)). The read-back rule's held the name and a tab, with no template.

### 5.2 Outlook 98 and 2000

**Outlook 98** maps `PR_RULE_STATE`'s (`0x66770003`) `ST_ENABLED` (`0x1`) and `ST_EXIT_LEVEL` (`0x10`) to Enabled and a "stop processing more rules" action, and restores the rule's Flags from offset `0x18` of the provider data ([Outlook bugs §68](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data)). In other rules' restrictions it recognises the same properties as Outlook 2003 ([§5.3](#53-outlook-2002-to-2007)), except `PR_NEWSGROUP_NAME` (`0x0E24001F`) and a test of the message class on its own. Running it showed:

* It took the server's rule when the user picked Server in the conflict dialog ([§6](#6-client-and-server-rules-conflict)). "Move a copy to Projects" came back with its name, and was uploaded again ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
* Started again with its own copy and the same rules on the server, it showed no dialog and uploaded nothing.
* It reads back rules whose provider is `RuleOrganizer` in any case: a rule another client wrote under `ruleorganizer` came back too ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)).
* "Delete it", uploaded as a move to Deleted Items with `ST_EXIT_LEVEL`, comes back as "move it to the Deleted Items folder" and "stop processing more rules" (`0x012C`, `0x0142`).
* A rule with a test of a property it has no element for (`PR_CONVERSATION_TOPIC`, `0x0070001E`) is left out with no message, and the rules after it are read. Outlook 97 does the same.
* Two of its own rules are left out in this way. One has "with *specific words* in the sender's address" (`0x00E6`) ([Outlook bugs §67](OutlookBugs.md#67-outlook-98-loses-its-own-rule-on-words-in-the-senders-address)), and the other has "which is an Out of Office message" (`0x00DC`). Their exceptions do the same.
* A server rule that is turned off (`ST_ENABLED` clear) is passed over, unless it holds a copy ([§5.5](#55-the-same-rules-in-each-version)).

These rules stop Outlook 98's read-back, with no message. It keeps the rules before that one and drops it and the rules after it ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)):

* one with an empty `RES_OR` or `RES_AND`, or an empty `RES_OR` inside a `RES_AND`;
* one with a `RES_COUNT`.

These rules end Outlook 98 with an access violation while the window is opening, after Server in the conflict dialog. They become elements that Outlook 98 doesn't define:

* A rule that tests `MSGFLAG_READ` in `PR_MESSAGE_FLAGS` (`0x0E070003`) becomes the condition `0x00DD`.
* A rule with the action `OP_MARK_AS_READ`, `OP_OOF_REPLY` or `OP_BOUNCE` becomes the action `0x013D`.

A rule whose deferred action is an alert with no `;` after its number ends it too.

**After such a crash**, the user's own rules and the server's are as they were, in Outlook 97 to Microsoft 365. Outlook ends before it saves anything.

**The next upload** can leave old rules on the server beside the new ones. In Outlook 97, 98 and 2000 it depends on whether the server's table drops a removed row at once ([§2](#2-uploading-rules)):

* Against a table that does, every other old rule stays. With A, B and C on the server, Outlook 97 left B. Outlook 98 and 2000 left A and C, because their own rule `#NET FOLDERS#` is the first in the table.
* Against a table that keeps its rows, each rule is there once.

Outlook 2002 and later leave each rule there once.

**What Outlook 2000 makes of a rule** that another client wrote:

* It takes a rule that is turned off, and keeps it off.
* It leaves out a test of a property it has no element for, and keeps the rule on with no message. The rule then runs on more messages than it did ([Outlook bugs §51](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).
* A test of the message class gives "uses the *form name* form" (`0x00E4`). So its own rule for Out of Office messages comes back with that condition.
* An `OP_REPLY` gives "reply using *a specific template*" (`0x012F`), so the rule then needs Outlook ([Outlook bugs §109](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook)). When it can't open the template, it leaves out the rule.
* The rules that end Outlook 98 with an access violation end Outlook 2000 too.

**Which rules hold a copy.** The number at the start of the provider data decides ([§2.1](#21-provider-data)):

| Number | Outlook 97 | Outlook 98 | Outlook 2000 |
|---|---|---|---|
| `1` | Rebuilt from the restriction and actions | Rebuilt from the restriction and actions | Rebuilt from the restriction and actions |
| `2` | Read from the copy | A rule with no elements | A rule with no elements |
| `970102` to `970811` | Rebuilt from the restriction and actions | A rule with no elements | A rule with no elements |
| `970812`, `980413` | Rebuilt from the restriction and actions | Read from the copy | Read from the copy |
| `1000000` and later | Rebuilt from the restriction and actions | Read from the copy | The rule is left out, with no message |

* Outlook 98 and 2000 leave out a rule whose copy is cut short, and read the rules after it.
* Outlook 2000 always writes `980413` and a copy in that format, even when it keeps its own rules in Outlook 98's format.
* In a rule that is rebuilt, `ST_ENABLED` turns the rule on, and `ST_EXIT_LEVEL` adds "stop processing more rules".
* Outlook 2000 also reads the server's rules in one other place, where it always rebuilds them (read from the code).

**Dates** in "received *in a specific date span*" (`0x00E1`) come back in UTC in a rule that is rebuilt ([Outlook bugs §71](OutlookBugs.md#71-outlook-98-and-2000-move-the-date-span-when-they-read-their-own-rule-back)).

### 5.3 Outlook 2002 to 2007

**Outlook 2002** reads a rule it created from the copy that the server rule holds, Flags included ([§2.1](#21-provider-data)). Any other rule is rebuilt from its restriction and actions, named from `PR_RULE_NAME`, and enabled if its `ST_ENABLED` bit is set. The Inbox Assistant's rules are converted separately ([§7.6](#76-converting-in-outlook-2000-to-2007)). `ST_EXIT_LEVEL` adds "stop processing more rules". The actions become:

| Server action | Outlook 2002's element |
|---|---|
| `OP_MOVE`, `OP_COPY` | move or copy to folder, also when the folder is Deleted Items |
| `OP_REPLY` | "have server reply using", with the template's subject |
| `OP_FORWARD` | forward, redirect or forward as attachment, depending on its flags |
| `OP_TAG` on `PR_IMPORTANCE` (`0x00170003`) or `PR_SENSITIVITY` (`0x00360003`) | "mark it as" |
| `OP_TAG` on any other property | nothing |
| `OP_DELETE` | "delete it" |
| `OP_DEFER_ACTION` of the Inbox Assistant, whose data starts with `n` | an alert or sound action |
| `OP_OOF_REPLY`, `OP_BOUNCE`, `OP_DELEGATE` | nothing: they have no element |

**Outlook 2003** rebuilds the conditions of a foreign rule by the property each restriction tests. Each element's page says which property gives it.

* A restriction inside `RES_NOT` becomes the matching exception ([Rules §7.5](Rules.md#75-exceptions)).
* A content test of `PR_SENDER_NAME` (`0x0C1A001F`) becomes `0x00CB` ("from *people or public group*"). An equality test is left out ([Outlook bugs §51](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).
* Inside a recipient subrestriction, a content test of `PR_DISPLAY_NAME` (`0x3001001F`) becomes `0x00CC` ("sent to *people or public group*"), and one of `PR_SEARCH_KEY` (`0x300B0102`) becomes `0x00E5` ("with *specific words* in the recipient's address"). Tests of `PR_RECIPIENT_TYPE`, and equality tests of `PR_DISPLAY_NAME`, are left out.
* A `RES_BITMASK` other than the attachment one asks for `0x00DD`, which isn't in the definition tables. Outlook then ends with an access violation ([Outlook bugs §49](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag)).
* Any other property fails with `MAPI_E_NO_SUPPORT` (`0x80040102`). The test is left out, and the rule can be turned off ([§5.5](#55-the-same-rules-in-each-version)).
* Outlook 2003 reads no `0x00F1` ("which is a meeting invitation or update") or `0x00F3` ("which is an *Alert E-mail*") back.

**Outlook 2007** makes `0x00E5` from the same test as Outlook 2003. Each element's page says what gives it.

**Several words.** Outlook 2002 to Microsoft 365 turn a `RES_OR` with as many tests of the subject as of the body, and no others, into `0x00CF` ("with *specific words* in the subject or body").
 They ask nothing when they read a rule back. Outlook 2002 and 2003 can ask when they convert an Inbox Assistant rule ([§7.7](#77-how-outlook-2000-to-2007-convert-conditions-and-actions)).

### 5.4 Outlook 2010 and later

**Outlook 2010–2024 and Microsoft 365** read back only rules whose `PR_RULE_PROVIDER` (`0x6681001E`) starts with `RuleOrganizer`, so they don't convert Inbox Assistant rules.

* They convert a rule from its restriction and actions when the provider data starts with `1` ([§2.1](#21-provider-data)).
* They turn off a rule they can't convert whole, go on with the other rules and show the same message as Outlook 2007. They can still put "(changed): " or "(failed): " before the name, but the one use of the read-back that was found doesn't ask for it.
* When they read the server's rules, they delete every server rule whose `PR_RULE_NAME` is `#NET FOLDERS#`, the server copies of the old Net Folders rule. Outlook 98 to 2007 leave them there ([§5.5](#55-the-same-rules-in-each-version)).

**The element for each action.** Outlook 2013, 2016–2024 and Microsoft 365 make the same element from each type of action:

| Server action | Element |
|---|---|
| `OP_MOVE`, `OP_COPY` | move or copy to a folder, given by the action's store and folder entry IDs |
| `OP_REPLY` | "have server reply using", with the template's subject |
| `OP_FORWARD` with both `FWD_PRESERVE_SENDER` and `FWD_DO_NOT_MUNGE_MSG` | "redirect it" |
| Any other `OP_FORWARD` with `FWD_AS_ATTACHMENT` | forward as attachment |
| Any other `OP_FORWARD` | forward |
| `OP_TAG` on `PR_IMPORTANCE` or `PR_SENSITIVITY` | "mark it as" |
| `OP_TAG` on the Keywords property with no values | "clear message's categories". Raises the rule to 1200000 |
| `OP_TAG` on `PR_POLICY_TAG` | "apply retention policy". Raises the rule to `0x140000` |
| `OP_TAG` on any other property | nothing |
| `OP_DELETE` | "delete it" |
| `OP_DEFER_ACTION` whose data starts with `n` | "play *a sound*" when the number that starts at its fourth character isn't `0`, and "display *a specific message* in the New Item Alert window" when its second character is `T` (it can become both) |
| `OP_OOF_REPLY`, `OP_BOUNCE`, `OP_DELEGATE`, `OP_MARK_AS_READ` | nothing: they still have no element |

**Outlook 2010 and 2013** still turn an `OP_TAG` on `PR_SENSITIVITY` into `0x0138` ("mark it as *sensitivity*"), and one on the Keywords property into `0x0152` ("clear message's categories"). Of the two, only the Keywords tag raises the rule, to 1200000.

* An `OP_TAG` on `PR_POLICY_TAG` (`0x30190102`) now becomes `0x0153` ("apply retention policy: *retention policy*"), with the rule raised to `0x140000`.
* In one case they also take Flags from offset `0x18` of the provider data ([Rules §5.2](Rules.md#52-rule-flags)).
* When asked to, they can also turn any `OP_TAG` straight into `0x0131` ("flag message for *action in a number of days*"). The one use that was found in each doesn't ask for it ([Decompilation §11.3](Decompilation.md#113-exchange-server-rules)).
* The pass that removes the `#NET FOLDERS#` rules also resets the ServerRuleId counter ([Rules §5.1](Rules.md#51-ruleheader)) and finds the newest provider-data timestamp ([§6](#6-client-and-server-rules-conflict)).

**Outlook 2016** never turns an `OP_TAG` straight into `0x0131`, and Outlook 2019–2024 can't ([Decompilation §12.4](Decompilation.md#124-exchange-server-rules)).

**Outlook 2019–2024** otherwise use the same element IDs and property tags as Outlook 2016. They also read the server's `PR_RULE_SEQUENCE` (`0x66760003`) for a rule without a ServerRuleId ([§2.3](#23-recording-the-upload)), and copy at most 4 bytes of provider data into Flags.

**Microsoft 365** converts a server rule as Outlook 2024 does, with one more test ([Decompilation §15.10](Decompilation.md#1510-evidence-for-each-element)). For a rule of version 1000000 or later, it first tests that the server rule's first action is an `OP_DEFER_ACTION`, whose data holds the rule. A registry value turns the test off: `12244236`, set to `1`, under `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Outlook\Ripcord`.

* If it isn't, or the server rule has no actions, Microsoft 365 passes over the rule without a message. An Office setting can turn the test off.
* Outlook 2007–2024 don't make this test. When there is no action data, they say that the format of the server rules wasn't recognized, and go on.
* Outlook 2002 and 2003 end with an access violation when there is no action data.

### 5.5 The same rules in each version

Outlook 2002 to Microsoft 365 were run on the same server rules ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

**A rule that holds a copy of itself** is read from the copy in every version from Outlook 97, whether the copy is in the provider data or in the deferred action ([§2.1](#21-provider-data)):

* It has the copy's name, whatever `PR_RULE_NAME` says.
* It is on when the copy says so, even when the server's rule is off (`ST_ENABLED` clear).
* Bytes after the copy are ignored.

**The length of the provider data.** For a rule without a copy, Outlook 97 to 2016 need only the version, the first 4 bytes. Outlook 2019 and later leave out a rule with less than the version, the ServerRuleId and the timestamp (`0x10` bytes), with no message.

**A rule that is whole in its deferred action** comes back with every element. The junk-mail condition `0x00EA` comes back as `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*"), the newer identifier for the same condition.

**A rule Outlook uploaded without a copy** is rebuilt from its restriction and actions, so some elements change. An exception changes in the same way as its condition:

| Rule | Comes back as |
|---|---|
| "delete it" (`0x012D`) | "move it to the Deleted Items folder" and "stop processing more rules" (`0x012C`, `0x0142`) |
| "which is an automatic reply" (`0x00DC`) | "uses the *form name* form" (`0x00E4`) |
| "which is a meeting invitation or update" (`0x00F1`) | "uses the *form name* form" (`0x00E4`) |
| "from any RSS Feed" (`0x00F7`), "from RSS Feeds with *specified text* in the title" (`0x00F5`) | `0x00E4` in Outlook 2007 to 2021 ([Outlook bugs §50](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition)), and `0x00F7` in Outlook 2024 and Microsoft 365 |
| Net Folders (`0x00E7`), Outlook 2002 to 2007 | "with *specific words* in the subject" (`0x00CD`) |
| "Cc the message to" (`0x013C`), `0x0140` | no action |
| A rule for both received and sent messages ([`0x0190`](Elements/0x0190.md)) | a rule for received messages only |

**The relation of a test is ignored** in every version from Outlook 97. "Not equal to" gives the same condition as "equal to" ([Outlook bugs §60](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is)). Only a size and a date use it, to tell the lower limit from the upper one.

**What stays the same.** Every element that isn't in the tables above comes back byte for byte, with these exceptions:

* A folder has its own name, which can differ from the name in the rule. Its SecondaryStore is `1` in Outlook 98 to 2007 and `0` from Outlook 2010.
* The people of a forward or a redirect come back as the server has them, with MatchAny `0`. The Exchange client changes them during the upload. It asks the address book about each person, and sends the properties that the address book gives:
  * An SMTP address gets `PR_OBJECT_TYPE` (`0x0FFE0003`), `PR_DISPLAY_TYPE` (`0x39000003`), `PR_TRANSMITABLE_DISPLAY_NAME` (`0x3A20001F`), `PR_SEND_RICH_INFO` (`0x3A40000B`) and `PR_SEND_INTERNET_ENCODING` (`0x3A710003`).
  * An Exchange user gets `PR_SMTP_ADDRESS` (`0x39FE001F`) in place of `PR_SEND_RICH_INFO`. From Outlook 2010, `PR_AB_PROVIDERS` (`0x3D010102`) is added too.
  * Outlook 2010 to 2019 lose the address of a person whose rule was made in Outlook 97, 98 or 2000 ([Outlook bugs §108](OutlookBugs.md#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address)).
* A person in "from" or "sent to" has the properties in [§5.1](#51-outlook-97).
* A retention policy (`0x0153`) that the mailbox doesn't have comes back as a GUID of zeros and an empty name.

**A test Outlook has no element for** is left out. For a property that no element tests, such as `PR_CONVERSATION_TOPIC`, the result depends on the version and on the test's place:

| Version | Alone, or last in a `RES_AND` | Before another test in a `RES_AND` |
|---|---|---|
| Outlook 97 and 98 | The whole rule is left out | The whole rule is left out |
| Outlook 2000 | The rule stays on without the test | The rule stays on without the test |
| Outlook 2002 and later | The rule is turned off | The rule stays on without the test |

Some other tests are left out too:

* The rule is turned off for a `RES_OR` with two tests of the subject and one of the body.
* The rule stays on for `RES_EXIST`, `RES_SIZE`, an empty `RES_OR`, a test of `PR_RECIPIENT_TYPE`, and a test that a sender's or recipient's name equals a text ([Outlook bugs §51](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).

**Conditions that hold nothing, or count,** stop Outlook 97, 98 and 2000 ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). Outlook 2002 and later do this:

| Condition | Outlook 2002 and later |
|---|---|
| An empty `RES_OR` or `RES_AND`, alone, in a `RES_NOT` or in a test of the recipients | On, no condition |
| An empty `RES_OR` with other tests in a `RES_AND` | On, with the other tests |
| An empty `RES_OR` after another test in a `RES_OR` | Off, no condition. Outlook says that some of the rules couldn't be retrieved intact |
| `RES_COUNT` | On, no condition |
| `RES_COMMENT` with no properties | On, with the restriction inside it |
| `RES_COMMENT` with no restriction | Outlook crashes |

**Tests joined with "or"** are kept only when they fit one element. Outlook has no element for "important, or sent to me", so it leaves the whole `RES_OR` out:

| `RES_OR` of | Outlook 97 and 98 | Outlook 2000 | Outlook 2002 and later |
|---|---|---|---|
| Different tests, such as importance and sensitivity | On, no condition | On, no condition | On, no condition |
| One test, of anything but a text | On, no condition | On, no condition | On, no condition |
| The subject first, then another kind of test | On, no condition | On, no condition | Off, no condition |
| A sender's name first, then a test with no text | Outlook crashes ([Outlook bugs §64](OutlookBugs.md#64-outlook-97-and-98-crash-reading-a-server-rule-that-joins-a-senders-name-with-another-test)) | On, no condition | Off, no condition |
| A sender's name and a text of the subject or body, in either order | "from", with both texts as senders | On, no condition | Off, no condition |
| Several words in the subject | Outlook 97: on, no condition. Outlook 98 leaves the rule out | "with *specific words* in the subject", with every word | "with *specific words* in the subject", with every word |
| Several words in the headers | On, no condition | On, no condition | Outlook 2002: off, no condition. Later versions keep every word |
| One text of the subject and another of the body | "in the subject or body", with only the first text | "in the subject or body", with only the first text | "in the subject or body", with only the first text |
| Several senders' names | "from", with every name | "from", with every name | "from", with every name |

A rule that stays on with no condition runs on every message ([Outlook bugs §51](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on)).

**Tests joined in other ways** change what the rule means:

* A `RES_AND` inside a `RES_OR` or a `RES_AND` is taken apart, and the rule then needs all the tests. "(Important and private) or sent to me" becomes "important, private and sent to me".
* `RES_NOT` of a `RES_AND` gives an exception for each test, so either one is enough to except a message.
* `RES_NOT` of a `RES_NOT` gives the condition in Outlook 2000 and later. Outlook 97 and 98 make an exception of it, which is the opposite.
* A `RES_AND` of three tests with `PR_DISPLAY_CC` last is always "sent only to me" ([`0x00C9`](Elements/0x00C9.md#on-the-exchange-server)).

The tests for these forms are in [Decompilation §22.23](Decompilation.md#2223-the-same-server-rules-in-every-version).

**A rule named `#NET FOLDERS#`** isn't read by any version but Outlook 97, whatever it tests. Outlook 98 to 2007 leave it on the server, and Outlook 2010 and later delete it. A name in another case, or with more text, is read as usual.

**Actions with no element** give this:

| Action | Outlook 97 and 98 | Outlook 2000 | Outlook 2002 | Outlook 2003 and later |
|---|---|---|---|---|
| `OP_DELEGATE` | On, no action | On, no action | On, no action | On, no action |
| `OP_OOF_REPLY`, `OP_BOUNCE`, `OP_MARK_AS_READ` | Outlook crashes | Outlook crashes | On, no action | On, no action |
| `OP_REPLY` with a template that can't be opened | On, "reply using *a specific template*" (`0x012F`) with an empty path | The rule is left out | On, no action | Off, no action |
| `OP_DEFER_ACTION` with no data | Outlook stops reading there | Outlook stops reading there | Outlook crashes | Outlook crashes |
| `OP_MOVE` or `OP_COPY` with an empty FolderEID | Outlook stops reading there | Outlook stops reading there | Off, with no folder | With no folder. On in Outlook 2010 to 2016, and off in the others |

* An `OP_DEFER_ACTION` with the byte `"0"` or `"1"` gives no action in any version, and the rule stays on.
* When an `OP_REPLY` has a template that can't be opened, Outlook 2002 and later also lose the actions after it. A template that has no `PR_SUBJECT` (`0x0037001F`) counts as one that can't be opened. An empty subject is read as usual.
* When the template can be opened, Outlook 97, 98 and 2000 save it as a file and make "reply using *a specific template*" ([Outlook bugs §109](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook)). Outlook 2002 and later make "have server reply using" (`0x0146`).

**A rule that lacks something:**

| What is missing | Outlook 97 to 2000 | Outlook 2002 | Outlook 2003 and later |
|---|---|---|---|
| The action's type is `0`, or there are no actions | Outlook stops reading there | On, no action | On, no action |
| `PR_RULE_PROVIDER_DATA` | Outlook stops reading there | Outlook crashes when another rule comes before it | The rule is left out |
| `PR_RULE_CONDITION` | Outlook crashes | Outlook crashes | Outlook 2003 crashes. Later versions read a rule with no condition |
| `PR_RULE_STATE` | On | On | On |

A missing `PR_RULE_STATE` counts as on because MAPI gives an error code in its place, and that number has the bit of `ST_ENABLED`. In Outlook 97 to 2000, a missing `PR_RULE_ACTIONS` or `PR_RULE_NAME` ends Outlook too.

**Outlook's own provider name** is compared differently:

* Outlook 97, 98 and 2000 take `RuleOrganizer` in any case, with nothing after it. So they leave the `RuleOrganizer2` rules of later versions alone.
* Outlook 2002 and later take any name that starts with `RuleOrganizer`, and the case must match.

**The rules around such a rule** come back as usual, except in two cases. When Outlook stops reading, it keeps only the rules before that one ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). When it crashes, nothing is read.

In Outlook 97, 98 and 2000, `OP_DELEGATE` gives no action and the rule stays on. `OP_OOF_REPLY`, `OP_BOUNCE` and `OP_MARK_AS_READ` end Outlook with an access violation.

**The rule's version** is WriterVersion in Outlook 2002 and 2003, and at least 1000000 in later versions. "Assigned to any category" and "clear message's categories" raise it to 1200000, the RSS conditions do the same in Outlook 2024 and Microsoft 365, and a retention policy raises it to `0x140000`. Below 1000000, letters outside the code page are lost ([Outlook bugs §61](OutlookBugs.md#61-outlook-2002-and-2003-lose-letters-from-a-server-rule-in-rules-that-were-never-upgraded)).

**`PR_RULE_STATE`** without `ST_ENABLED` gives a rule that is turned off in Outlook 2000 and later. Outlook 97 and 98 leave the rule out. The bit that runs a rule only while the user is out of office (`ST_ONLY_WHEN_OOF`, `0x4`) is ignored.

**A `RuleOrganizer2` rule whose first action isn't a deferred action** gives a rule with no elements in Outlook 2002 to 2024, and Microsoft 365 passes over it. With a rule that had no actions at all, Outlook 2002 to 2024 read the memory that followed, and the result varied.

## 6. Client and server rules conflict

Outlook keeps its own copy of the rules, and the Exchange server has the ones that were uploaded. Each copy has a time:

* Outlook's copy has the footer's Timestamp ([Rules §6](Rules.md#6-rulesfooter)).
* The server's copy has the newest timestamp in its rules' provider data ([§2.1](#21-provider-data)).

When the two times differ, every version asks the user which rules to keep. It doesn't matter which time is newer.

### 6.1 The question

The question is dialog 234, titled "Rules Wizard". Its buttons are Client, Server and Cancel in every version. The text changed twice:

| Version | Text |
|---|---|
| Outlook 97–98 | "Rules created in this profile conflict with rules on the Microsoft Exchange Server. Only one set of rules can be saved. Which rules do you want to save?" |
| Outlook 2000–2003 | "The rules on this machine do not match the rules on your Exchange server. Only one set of rules can be kept. You will usually want to keep the rules on the server. Which rules do you want to keep?" |
| Outlook 2007–2024 and Microsoft 365 | "The rules on this computer do not match the rules on Microsoft Exchange. Only one set of rules can be kept. You will usually want to keep the rules on the server. Which rules do you want to keep?" |

Outlook 97's text has two spaces before "Which".

### 6.2 When Outlook asks

Outlook makes the check when it loads the rules. In Outlook 97, 98 and 2000 that is as the Rules Wizard window opens with an Exchange mailbox. From Outlook 2002, it also makes the check when it saves them.

This is what each version does with the rules on the two sides:

| Outlook's rules | Server's rules | Outlook 97–2000 | Outlook 2002–2024 and Microsoft 365, loading | The same, saving |
|---|---|---|---|---|
| Any | The same, with the same time | Doesn't ask | Doesn't ask | Doesn't ask |
| Uploaded before | Another time | Asks | Asks | Asks |
| Uploaded before | None | Asks | Asks | Uploads them |
| Never uploaded, but can go to the server | None | Doesn't ask | Asks | Uploads them |
| Never uploaded, but can go to the server | Some | Asks | Asks | Asks |
| Only ones that can't go, such as rules for sent messages | None | Doesn't ask | Doesn't ask | Doesn't ask |
| Only ones that can't go, such as rules for sent messages | Some | Asks | Asks | Asks |
| None | None | Doesn't ask | Doesn't ask | Doesn't ask |
| None | Some | Asks | Takes the server's rules | Asks |

* Only the server's rules from the Rules Wizard count (provider `RuleOrganizer`).
* **Which times count.** Each server rule has the time of its upload in its provider data. Outlook asks if any of them is newer than its own rules, or if none has the time of its own rules. An older rule beside one with the right time doesn't bring the question up.
  * Outlook 97 also asks if any server rule has the time of rules that were never saved ([Rules §6](Rules.md#6-rulesfooter)).
  * Outlook 98 and 2000 don't look at the time of their hidden rule `#NET FOLDERS#`.
* **A lost rule.** When the server has lost one of two rules and the times are equal, Outlook 97–2010 don't notice. Outlook 2013 and later compare the number of rules that are on, and ask.

Outlook 2000 and each later version were run on all of these cases, and Outlook 97 and 98 on some of them ([Decompilation §22.4](Decompilation.md#224-the-conflict-question)).

**Cases to know about:**

* **A copied rules file.** After the file is copied to another profile, the server doesn't have its rules. Outlook 97 then asks whenever a rule in it has been uploaded.
* **Two computers.** Two computers have the rules window open on the same mailbox, and the other one saves first:
  * **Nothing changed here.** OK writes nothing, in every version.
  * **Outlook 97, 98 and 2000** ask neither user. Each OK removes the `RuleOrganizer` rules from the server and uploads its own ([§2](#2-uploading-rules)), so the last OK wins.
  * **Outlook 2002 and later** ask at OK and at Apply if the user changed something here. From Outlook 2003, Server can then end Outlook ([Outlook bugs §94](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules)).
  * MS-OXORULE defines no lock on a folder's rules (MS-OXORULE 3.2.5.2).
* **A profile that can't be written.** When the user can't write the Rules Wizard's profile section, Outlook 97 and 98 ask every time the window opens, even if the server's rules are Outlook's own ([Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section)).

### 6.3 What each answer does

**Client** keeps Outlook's rules:

| Version | What happens |
|---|---|
| Outlook 97 | The rules are uploaded at once in place of the server's, and keep their Timestamp. The rules file is written only if the user then changes something in the window. Otherwise the next opening can ask again ([Outlook bugs §15](OutlookBugs.md#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client)). |
| Outlook 98 | The rules are uploaded at once and again at OK, with the new session's time in their provider data. After OK, opening the window again asks nothing. |
| Outlook 2000 | OK uploads the rules. Their provider data and the footer of Outlook's copy then have the Timestamp for "never saved" ([Rules §6](Rules.md#6-rulesfooter)), or the session's time after a change. The next opening asks only if an old rule was left on the server ([Outlook bugs §15](OutlookBugs.md#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client)). |
| Outlook 2002–2024 and Microsoft 365 | Nothing is uploaded yet. The next save replaces the server's rules, with the time of that upload, and Outlook then doesn't ask again. |

When Outlook asks as it saves, Outlook 2003 and later go on to upload the rules after Client. Outlook 2002 only saves its own copy, and leaves the server's rules as they were.

**Server** takes the server's rules. Which of Outlook's own rules stay depends on the version:

| Outlook's own rules | Outlook 97–2002 | Outlook 2003–2024 and Microsoft 365 |
|---|---|---|
| Uploaded before | Removed | Removed |
| Never uploaded | Kept, except a copy of a rule that was uploaded ([Outlook bugs §106](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server)) | Removed |
| Rules the server can't hold, such as rules for sent messages | Kept | Removed |

So from Outlook 2003, choosing Server loses every rule that exists only in Outlook, unless Outlook 2019 or later has a copy of it in the `ClientRules` message ([§6.4](#64-when-the-check-is-skipped)).

After Server, OK uploads the rules again. In Outlook 2019 and later that only updates their order. The rules read back then have these values ([Decompilation §22.42](Decompilation.md#2242-what-the-rules-say-about-the-server)):

| Version | An export made before OK | Outlook's own copy after OK |
|---|---|---|
| Outlook 97 | ServerRule `0` and no Timestamp | ServerRule `1` and the server's Timestamp |
| Outlook 98 | ServerRule `0` and the Timestamp of the copy Outlook started with | ServerRule `1` and the server's Timestamp |
| Outlook 2000 | ServerRule `1` and the Timestamp of the copy Outlook started with | ServerRule `1` and the server's Timestamp |
| Outlook 2002–2019 | ServerRule `1` and the server's Timestamp | ServerRule `1` and the time of the new upload |
| Outlook 2021–2024 and Microsoft 365 | ServerRule `1` and the server's Timestamp | ServerRule `1` and the server's Timestamp |

* When the user also changes something in the window, the own copy of Outlook 97 and 98 has the time of the session instead.
* Outlook 97, 98 and 2000 can leave the rule on the server twice, when its table drops a removed row at once ([§2](#2-uploading-rules)).
* The next opening of the window asks nothing.

**Server when the server has no rules** leaves Outlook with no rules of its own, except those the table above keeps. OK writes this Timestamp ([Decompilation §22.110](Decompilation.md#22110-the-question-about-the-rules-and-outlooks-own-copy)):

| Version | Timestamp in Outlook's own copy |
|---|---|
| Outlook 97 | Status `1`, an invalid time ([Rules §2.4](Rules.md#24-oledatetime)) |
| Outlook 98 and 2000 | The time of the session |
| Outlook 2002–2019 | Status `2`, no time |
| Outlook 2021–2024 and Microsoft 365 | `-109205.0`, which means "never saved" |

**Cancel** keeps the rules window from opening. Everything stays as it was, and the question comes again at the next check.

**When the chosen side has no rules**, Outlook 97 and 98 first ask "There are no rules in your current selection. Do you wish to proceed?". No shows the first question again. For Client they count only the rules with ServerRule `1`, so they also ask when none of the user's rules was ever uploaded. Outlook 2000 and later don't ask.

The runs of Outlook 98 and 2000 are in [Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server) and [§5.3](Decompilation.md#53-running-rules-and-the-exchange-server).

### 6.4 When the check is skipped

* **Another thread.** Outlook 2003 and later ask only on their main thread. On another thread they give up, as if the user had clicked Cancel. Outlook 2002 asks on any thread.
* **Two flags.** The part of Outlook that loads the rules can pass flags. From Outlook 2002, one skips the check. From Outlook 2007, another makes it give up instead of asking.
* **A second attempt.** When a load that skips the check fails, Outlook 2007 and later load the rules once more with the check on.
* **Personal Folders.** No version asks in a profile without a mailbox, even when its rules say that they were uploaded. When Rules and Alerts opens (the Rules Wizard in Outlook 2002), Outlook 2002 and later ask the Inbox once for the server's rules, and a Personal Folders file has none.

When Outlook gives up, its rules aren't loaded. A mail that the server has just handed back then misses its rule ([Outlook bugs §111](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy)).

**The `ClientRules` message.** From Outlook 2019, the answer can involve this message ([Storage §1.1](Storage.md#11-the-clientrules-message)). It is on by default in Outlook 2021, and always on in Outlook 2024 and Microsoft 365. When Outlook takes the server's rules, it first loads from that message the rules that the server can't hold. When it keeps its own rules but has none, it loads that message.

The runs are in [Decompilation §22.110](Decompilation.md#22110-the-question-about-the-rules-and-outlooks-own-copy).

### 6.5 The time in Outlook's copy

* **Without a mailbox**, OK in the rules window writes the time of the session in Outlook 97, 98 and 2000. Outlook 2002 and later write back the time that was there.
* **When Outlook 97 saves its rules for another reason**, it writes the stored time again.
* **Outlook 98 and every later version** keep it in whole minutes ([Rules §6](Rules.md#6-rulesfooter)).
* **Outlook 2002** sets it at each upload to the timestamp in the provider data ([§2.3](#23-recording-the-upload)).

The files of Outlook 97 to 2002 also have the message "Your client rules have been modified more recently than your Exchange Server rules". None of these versions shows it. Outlook 2003 and later don't have it.

## 7. Inbox Assistant and Out of Office rules

Outlook 97 to 2007 can convert the rules of Exchange's Inbox Assistant into their own when their rules window opens. Outlook 97 and 98 ask first. Outlook 2010 and later don't convert them. Outlook never stores Out of Office rules in its rules file.

The assistants' rules, and the actions each of their check boxes makes, are described in [Exchange assistants](ExchangeAssistants.md).

### 7.1 The settings in the header

Two fields of the header hold the settings ([Rules §4.5](Rules.md#45-inbox-assistant-settings)).

**PromptToConvertInboxAssistantRules** is the option "Prompt to convert Inbox Assistant rules" of Outlook 97 and 98: `1` = ask whether to convert the Inbox Assistant rules found on the server.

* "Do not prompt me again" clears it. Outlook 98 clears the field at the next save.
* With it cleared, Outlook 97 never converts, whatever ConvertInboxAssistantRules says.
* Outlook 2000's Options dialog no longer has the option, and the prompt is no longer used. Each time the Rules Wizard window opens, Outlook 2000 converts the Inbox Assistant's rules without asking.

**ConvertInboxAssistantRules** is the last answer to that prompt: `1` = Yes (convert), `0` = No.

* Outlook 97 sets the prompt's choice from it, and keeps the choice when the user clicks OK. Closing the prompt changes neither field.
* In Outlook 97, the choice reaches the file with the next save. After No, the window's OK with nothing else changed doesn't save the file. Until Outlook closes, the Rules Wizard asks again with the last choice, or not at all after "Do not prompt me again".
* Outlook 98 still shows the prompt, with Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead". No clears the field at the next save.

**The converted rules on the server** are treated differently by each version:

| Version | What happens to the Inbox Assistant's rules on the server |
|---|---|
| Outlook 97 | Each rule it has read is turned off |
| Outlook 98 | Each rule is deleted as it is converted, and OK turns off the ones that are left |
| Outlook 2000 to 2007 | When there was one to convert, OK deletes every rule of the Inbox Assistant ([§7.6](#76-converting-in-outlook-2000-to-2007)) |

### 7.2 Converting in Outlook 97

Outlook 97 asks whether to convert, adds the converted rules after its own, turned on, and turns the originals off on the server. This was seen by running Outlook 97's Rules Wizard inside Outlook 97, on Windows Messaging's own MAPI and the CD's Exchange client ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it), [§16.7](Decompilation.md#167-outlook-97-converting-these-rules)).

**When it asks.** When the Rules Wizard window opens, Outlook 97 counts the server rules whose `PR_RULE_PROVIDER` (`0x6681001E`) starts with `MSFT:TDX Rules` and that are turned on (`ST_ENABLED`). The table's filter ignores case, but Outlook then checks the provider again with case, so a rule whose provider is `msft:tdx rules` isn't counted.

If there are any, and PromptToConvertInboxAssistantRules is set, it asks: "Rules Wizard has detected active Inbox Assistant rules located on the Microsoft Exchange Server. Would you like to convert these to Rules Wizard rules?" The prompt has Yes and No, "Do not prompt me again" and OK. With 10 rules or more, a window "Importing Inbox Rules" shows the progress.

**What it reads.** On Yes, Outlook reads each rule's `PR_RULE_PROVIDER_DATA` (`0x66840102`) first. Provider data starting with `2` is a rule Outlook 97 uploaded itself ([§2.1](#21-provider-data)), and the rule is read from it. Any other rule is converted from its condition and actions ([§7.3](#73-how-outlook-97-converts-conditions-and-actions)).

**What it does on the server.** Each Inbox Assistant rule it has read is turned off, even one it couldn't convert. Outlook clears `ST_ENABLED` in `PR_RULE_STATE` (`0x66770003`), as a `ROW_MODIFY` change, and the other bits stay. This happens before the next rule is read. A rule whose provider doesn't start with `MSFT` in capitals is converted but stays on. The rules aren't deleted.

**Rules without provider data or a name.** Outlook doesn't check that the rule has provider data, or a `PR_RULE_NAME` (`0x6682001E`). The Inbox Assistant writes neither ([Exchange assistants §3](ExchangeAssistants.md#3-rule-properties)), so what happens to the rules it makes depends on what the server gives for a property with no value ([Outlook bugs §13](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)):

| The server gives | What Outlook 97 does |
|---|---|
| An error for the provider data | Stops converting at that rule, with no message, and the rule stays on |
| An empty value for the provider data | Converts the rule as "Inbox Assistant rule #1" |
| Provider data, and an error for the name | Ends with an access violation |
| Provider data, and an empty name | Converts the rule as "Inbox Assistant rule #1" |

**[Inferred]** Exchange 5.0 gave an empty name ([Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule)).

The rest of this section, and [§7.3](#73-how-outlook-97-converts-conditions-and-actions), were seen with rules that have both, given to the server by hand. No program described in this specification writes an Inbox Assistant rule with provider data.

**Reading back other versions' rules.** Outlook 97 rebuilds rules in the same way when the user picks Server in the conflict dialog ([§5.1](#51-outlook-97)), for rules other versions uploaded as `RuleOrganizer`. Those are rules of Outlook 98 and 2000, and Outlook 2002 and 2003 rules below version 1000000. It never turns a rule off then.

Some of the cases below lose a test or end Outlook. Only one of them is in those versions' server forms ([§3](#3-server-forms-of-elements)): Outlook 2000 and later upload a condition with several words as `RES_OR` of a `RES_CONTENT` for each word ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

**Rules that stop the conversion.** Outlook 97 can't copy some rules, so reading them fails, as for a rule with no provider data. The rules before such a rule are converted and turned off. It and the rules after it aren't converted, and stay on. No message is shown ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). MS-OXCDATA and MS-OXORULE allow these rules, so another client or server could write them:

* a rule whose condition holds a `RES_COMMENT` with no properties (tried around a subject test);
* a `RES_COMMENT` with no restriction in it (RestrictionPresent `0`), which MS-OXCDATA 2.12.11 says matches every message;
* a `RES_OR` with no restrictions in it (RestrictCount `0`), at any depth: alone, inside a `RES_AND`, a `RES_OR` or a `RES_NOT`, or in a `RES_SUBRESTRICTION`;
* a `RES_AND` with no restrictions, alone or in a `RES_SUBRESTRICTION`;
* a `RES_PROPERTY` or `RES_CONTENT` whose value is of type `PtypServerId` (`0x00FB`), such as `PidTagSentMailSvrEid` (`0x674000FB`), or of type `0x0000`, `0x0008`, `0x0009`, `0x000D`, `0x0012`, `0x00FD` or `0x00FE`;
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` or `OP_COPY` whose FolderEID is empty, which MS-OXORULE 2.2.5.1.2.1 allows when FolderInThisStore is `0`;
* a `RES_COUNT` (MS-OXCDATA 2.12.12). The CD's Exchange client can't read a rule that holds one, so reading the rules table fails at that rule.

Each was run, most as the second of three rules.

**Rules that can't be converted** are reported with a reason, as in Outlook 98 ([§7.5](#75-how-outlook-98-converts-conditions-and-actions)), and the conversion goes on:

* A test of `PR_MESSAGE_CLASS` (`0x001A001E`) gives "Inbox Assistant rule #1 failed to import; it contains form conditions whose import is not yet supported".
* Two `RES_NOT` parts give "…its type is not supported".
* A test of a `PtypGuid` property, such as `PidLidContactLinkGlobalAddressListLinkId`, gives "Inbox Assistant rule #2 failed to import; its type is not supported." In the run it was the second of three rules. Outlook 97 converted the first and third, and turned all three off on the server.
* A rule named `__%FIRE%DAM__` gives "Inbox Assistant rule #2 failed to import due to a limitation of the import process." when it is the second of two. Outlook 97 converted the first.

**A rule with no condition** is converted with only its actions. The run had a rule whose `PR_RULE_CONDITION` (`0x667900FD`) held no restriction, which the Exchange client gives Outlook as a null restriction, and the action `OP_DELETE`. It became a rule with only "delete it" (`0x012D`). The rule after it was converted too, and all three were turned off on the server.

**Cancel in the rules window after Yes** discards the converted rules. The originals stay turned off on the server, and Outlook says nothing, so the rules no longer run anywhere ([Outlook bugs §110](OutlookBugs.md#110-outlook-97-loses-the-inbox-assistants-rules-when-the-user-cancels-after-converting-them)).

**When the next server update fails**, Outlook 97 shows "There is not enough space on the Microsoft Exchange Server to store your rules. To store more rules, unload the Rules Wizard and delete any inactive rules with the Inbox Assistant…" instead of the message in [§2.3](#23-recording-the-upload).

### 7.3 How Outlook 97 converts conditions and actions

Each row of this table was run, including every condition the Inbox Assistant writes ([Exchange assistants §4](ExchangeAssistants.md#4-conditions), [§5](ExchangeAssistants.md#5-advanced-conditions)):

| Restriction | Becomes |
|---|---|
| `RES_CONTENT` on `PR_SUBJECT` (`0x0037001E`) | `0x00CD` ("with *specific words* in the subject") |
| `RES_CONTENT` on `PR_BODY` (`0x1000001E`) | `0x00CE` ("with *specific words* in the body") |
| `RES_OR` of those two, with the same words | `0x00CF` ("with *specific words* in the subject or body") |
| `RES_OR` of several tests of the same property, as the Inbox Assistant writes `hello; world`, or a form property with several values ([Exchange assistants §5](ExchangeAssistants.md#form-properties)) | nothing: the test is dropped without a message, and the rule is converted without it |
| A person's `RES_COMMENT` ([Exchange assistants §4](ExchangeAssistants.md#the-comments)) around a test of `PR_SENDER_SEARCH_KEY` (`0x0C1D0102`), alone or with a `RELOP_MEMBER_OF_DL` test | `0x00CB` ("from *people or public group*") with the person's address (below). Several people give one `0x00CB` with all of them. |
| `RES_CONTENT` on `PR_SENDER_NAME` (`0x0C1A001E`) | `0x00CB`, with the display name only. Several, in a `RES_OR`, give one `0x00CB` with all of them. |
| `RES_PROPERTY` on `PR_SENDER_NAME` | nothing: the test is dropped without a message. A rule with only this test is converted with no condition, so with "delete it" it would delete every message. |
| `RES_OR` of people's `RES_COMMENT`s around tests of `PR_SENDER_NAME` | not converted, so the rule isn't either: "…failed to import due to a limitation of the import process." |
| `RES_CONTENT` on `PR_SENDER_SEARCH_KEY` | `0x00E6` ("with *specific words* in the sender's address"), with the words lower-cased. Words longer than 254 bytes are cut to 254. |
| `RES_PROPERTY` on `PR_SENDER_SEARCH_KEY` outside a person's `RES_COMMENT`, or on `PR_SEARCH_KEY` (`0x300B0102`) outside a `RES_SUBRESTRICTION` on the recipients | `0x00CB` or `0x00CC` with no people, which crashes the next upload (below) |
| `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS` (`0x0E12000D`) | `0x00CC` ("sent to *people or public group*"), with the address built in the same way. Several people, a `RES_OR` of such tests, give one `0x00CC` with only the first person, with no message. |
| `PR_RECIPIENT_TYPE` (`0x0C150003`) inside that `RES_SUBRESTRICTION` | nothing: the test is dropped. "Sent to Bob as Cc" gives "sent to Bob", and a test of `PR_RECIPIENT_TYPE` alone gives no condition. |
| `RES_OR` of a person's `RES_SUBRESTRICTION` and `PR_MESSAGE_TO_ME`, as for "sent to Bob" or "sent directly to me" | `0x00CC` and `0x00C8`. A rule needs all its conditions, so the rule now needs both. |
| `PR_MESSAGE_TO_ME` (`0x0057000B`) | `0x00C8` ("where my name is in the To box"), whatever the value, so a test for `0` ("not sent to me") becomes its opposite |
| `PR_MESSAGE_CC_ME` (`0x0058000B`) | `0x00E2` ("where my name is in the Cc box") |
| `PR_MESSAGE_RECIP_ME` (`0x0059000B`), or a `RES_OR` of `PR_MESSAGE_CC_ME` and `PR_MESSAGE_TO_ME` | `0x00E3` ("where my name is in the To or Cc box") |
| `PR_IMPORTANCE` (`0x00170003`), `PR_SENSITIVITY` (`0x00360003`) | `0x00D2` ("marked as *importance*"), `0x00D3` ("marked as *sensitivity*") |
| `PR_FLAG_STATUS` (`0x10900003`) `2`, the flag text (`PidLidFlagRequest`, `0x8530`), or both | one `0x00D0` ("flagged for *action*"), with the flag text, or `Any` when there is only `PR_FLAG_STATUS`. Two tests of `PR_FLAG_STATUS` in a `RES_AND` also give one `0x00D0`. The Inbox Assistant writes no such test. |
| `RES_BITMASK` on `PR_MESSAGE_FLAGS` (`0x0E070003`) with `MSGFLAG_HASATTACH` | `0x00DE` ("which has an attachment") for `BMR_NEZ`, and its exception `0x020A` for `BMR_EQZ` |
| `RES_BITMASK` with any other mask, such as `MSGFLAG_READ` | `0x00DD`, or `0x0209` inside `RES_NOT`. Outlook 97's table has neither, and Outlook 97 closes (below). |
| `PR_MESSAGE_SIZE` (`0x0E080003`) | `0x00E0` ("with a size *in a specific range*"), in KB rounded up: the minimum from a `≥` test, the maximum from a `≤` test, and `0` for a bound that isn't there |
| `PR_MESSAGE_DELIVERY_TIME` (`0x0E060040`) | `0x00E1` ("received *in a specific date span*") |
| `RES_NOT` | the exception of the condition inside, or a rule that isn't converted (below) |
| `RES_AND` | each part becomes an element of its own |
| The Advanced dialog's `RES_COMMENT` | the restriction inside it is converted |
| `RES_EXIST`, `RES_COMPAREPROPS`, `RES_SIZE` | nothing: the test is left out without a message ([Outlook bugs §54](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message)) |
| `PR_MESSAGE_CLASS` | not converted, so the rule isn't either: "…it contains form conditions whose import is not yet supported" |
| The Advanced dialog's selected forms: a `RES_OR` of `RES_CONTENT` tests of `PR_MESSAGE_CLASS` | not converted, so the rule isn't either: "…it is too complex" |
| A form property's test of one value ([Exchange assistants §5](ExchangeAssistants.md#form-properties)), with or without its `RES_COMMENT` | not converted, so the rule isn't either: "its type is not supported" |

**The person's address** has the display name, entry ID and display type from the comment, and the search key from the test. The display name is also written as the address's `PR_ADDRTYPE` (`0x3002001E`).

**A person condition with no people.** When OK uploads the rules, Outlook 97 ends with an access violation ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)). Deleting the converted rule in the window first avoids it.

**An element Outlook 97 doesn't define**, `0x00DD`, `0x0209` or `0x013D`. When Outlook 97 adds the element to the rule, it reads the missing definition through a null pointer. Nothing catches the error, and Outlook 97 closes before saving anything.

**The size.** The Inbox Assistant's "At least 5 KB" is `≥ 4097`, so it comes back as 5.

**`RES_NOT` in an Inbox Assistant rule** is converted only around these tests:

| Inside `RES_NOT` | Exception |
|---|---|
| A person in `PR_SENDER_SEARCH_KEY` | `0x01F7` |
| `PR_MESSAGE_TO_ME` | `0x01F4` |
| `PR_MESSAGE_CC_ME` | `0x020E` |
| A `RES_OR` of the last two | `0x020F` |

Around anything else, such as a person in `PR_MESSAGE_RECIPIENTS` or an Advanced condition, the rule isn't converted: "…its type is not supported".

**Actions** become:

| Action | Becomes |
|---|---|
| `OP_MOVE`, `OP_COPY` | `0x012C` ("move it to the *specified* folder"), `0x0139` ("move a copy to the *specified* folder"), with the action's folder. A move to Deleted Items stays a move, so the Inbox Assistant's Delete becomes a move to Deleted Items. |
| `OP_DELETE` | `0x012D` ("delete it") |
| `OP_FORWARD` | `0x012E` ("forward it to"), whatever its flags, so forwarding as an attachment and redirecting become a plain forward |
| `OP_REPLY` | `0x012F` ("reply using *a specific template*"). Outlook saves the template as a file and gives the action its path ([Outlook bugs §109](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook)). The path is empty when the template can't be opened |
| `OP_DEFER_ACTION` whose data starts with `n` (an alert) | `0x0130` (the New Item Alert action), `0x0136` ("play *a sound*") or both (below) |
| `OP_DEFER_ACTION` whose data starts with `p` (a custom action) | nothing |
| `OP_DEFER_ACTION` `"1"` | nothing |
| `OP_TAG` | `0x0131` ("flag message"), with no parameter, whatever property it tags |
| `OP_DELEGATE` | nothing |
| `OP_OOF_REPLY`, `OP_BOUNCE`, and any type above `OP_DELETE` such as `OP_MARK_AS_READ` | `0x013D`, which Outlook 97's definition table doesn't have, so Outlook 97 closes (above) |

**An alert** becomes one or both of these elements. When it becomes both, "play a sound" comes first:

* `0x0130` when the second character is `T`, with the text after the `;`. Data with no `;`, such as `nT0000`, gives `0x0130` with an empty message.
* `0x0136` when the length after the `=` isn't `0`, with the file that follows.

### 7.4 Converting in Outlook 98

When Outlook 98 finds active Inbox Assistant rules on the server, and the option in [Rules §4.5](Rules.md#45-inbox-assistant-settings) is on, it asks the same question as Outlook 97 ([§7.2](#72-converting-in-outlook-97)). The prompt has Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead".

What follows was seen by running it ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)), except where it says it was read from the code.

* **The prompt.** The last answer is chosen when it opens ([Rules §4.5](Rules.md#45-inbox-assistant-settings)). Both check boxes are greyed while Yes is chosen. With No, they can be ticked.
* **Which rules bring it up.** Any active rule of the Inbox Assistant's provider. Outlook asks nothing, and leaves the rules on the server, when the only one is turned off, when its provider is written in lower case, or when there are only the Out of Office Assistant's rules.
* **"I want to use the Inbox Assistant instead"** with No closes the Rules Wizard without showing its window. The Tools menu then has "Inbox Assistant..." in place of "Rules Wizard...", and it stays so when Outlook is started again. The user gets the Rules Wizard back in the Add-In Manager.
  * The choice isn't stored in the rules file. It is bit `0x4000` of the DWORD at offset 12 of the binary value `Settings` under `HKEY_LOCAL_MACHINE\Software\Microsoft\Office\8.0\Outlook`: set for the Rules Wizard, clear for the Inbox Assistant.
  * The rules made in the Rules Wizard stay in Outlook's file, and its client-only rules still ran while the Inbox Assistant was chosen. The Inbox Assistant doesn't list them.
* **The Add-In Manager** (Tools, Options, Other, Advanced Options, Add-In Manager) shows the same setting as the box "Rules Wizard", which is empty after that choice. Ticking it brings "Rules Wizard..." back to the Tools menu at once, and clearing it puts "Inbox Assistant..." there.
* **A server rule edited in the Inbox Assistant** keeps its name and provider data, and Outlook 98 converted it afterwards. The Inbox Assistant asked "This rule contains invalid actions. Do you wish to clear the actions?" when it opened a rule with `OP_DELETE`, which it doesn't offer.
* **What happens on the server.** Each converted rule is deleted from the server during the conversion, before the user clicks OK. OK then turns off the Inbox Assistant rules that are left by clearing `ST_ENABLED`.
  * It stops at a rule with a `RES_COUNT`, or with an `OP_MOVE` or `OP_COPY` whose FolderEID is empty, so that rule and the ones after it stay on.
* **Progress.** With 10 rules a window titled "Importing Inbox Rules" was shown.
* **Where they go.** The converted rules are added to the window's own rules, turned on.
* **Cancel** in the window after Yes asks "Your Inbox Assistant rules have been converted to Rules Wizard rules. The converted rules have been deleted off of the Exchange Server. Are you sure you want to cancel now and permanently delete your converted rules?"
  * After Yes the converted rules are gone from both the server and Outlook.
  * No keeps the window open, and OK then saves them.
* **Provider names.** Rules under `msft:tdx rules`, in lower case, are converted and deleted like the others, where Outlook 97 leaves them on.
* **Rule names.** A rule with an empty `PR_RULE_NAME` is converted as "Inbox Assistant rule #1", with its place in the list. A rule named `__%FIRE%DAM__`, which Outlook 97 doesn't convert, is converted like any other.
* **No provider data.** When the server gives an error for a missing `PR_RULE_PROVIDER_DATA`, nothing is converted, nothing is shown and the rule stays on ([Outlook bugs §13](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)).
* **When the server has no room** for the converted rules, all the rules that the server would run are saved turned off and Outlook shows the message below. The originals have been deleted from the server by then.

"There is not enough space on the Microsoft Exchange Server to store your rules. To store more rules, unload the Rules Wizard and delete any inactive rules with the Inbox Assistant. Re-enable the Rules Wizard and activate the rules you wish to keep. The new rules will be added provided there is enough space on the server. For more information about deleting inactive rules, see Outlook Help."

**Which rules are converted** depends on how the server's table handles a deleted row, because Outlook 98 deletes the row it has converted and goes on to the next position:

* Against a table that drops a deleted row at once, as MS-OXCTABL describes, it passed over the rule after each one it converted: 5 of 10 rules were converted, and 26 of 51. OK turned the others off, so they no longer run anywhere.
* Against a table that keeps its rows while it is open, all 10 were converted and deleted. Of three rules, the second of which was too complex, the first and third were converted, and the second was left on the server, turned off.

Which of the two Exchange 5.5's rules table did isn't known:

* [MS-OXCTABL 1.3.1](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxctabl/d21900c6-1fc5-4fbd-b9a7-9d1b1b915349) says that rows can be deleted while a client is using a table, but it describes Exchange 2003 and later.
* Microsoft's [Outlook 98 readme](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/183/129.HTM) (§7.2) and a [support article](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/181/005.HTM) (181005) describe every rule that can be converted being converted. Outlook 98 does that only against a table that keeps its rows.
* The support article says that the old rules are turned off and kept on the server. The readme says that converted rules are deleted, which is what Outlook 98 did.

**A rule that stops the conversion.** The conversion ends, with no message, at a rule with any of these ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)):

* an empty `RES_OR` alone, or inside a `RES_AND`, a `RES_OR`, a `RES_NOT` or a `RES_SUBRESTRICTION`;
* an empty `RES_AND`, alone or in a `RES_SUBRESTRICTION`;
* a `RES_COMMENT` with no restriction or with no properties;
* a `RES_COUNT`;
* a `RES_PROPERTY` or `RES_CONTENT` with a value of the types listed for Outlook 97 ([§7.2](#72-converting-in-outlook-97));
* an `OP_DEFER_ACTION` with no data;
* an `OP_MOVE` or `OP_COPY` with an empty FolderEID.

The rules before it have been converted and deleted from the server. It and the rules after it aren't converted, and OK turns them off as above.

**Rules that end Outlook 98:**

* A rule that becomes an element Outlook 98 doesn't define ends Outlook 98 with an access violation during the conversion. Rules converted before that one have been deleted from the server and were never saved.
  * A test of `MSGFLAG_READ` in `PR_MESSAGE_FLAGS` does this. The Inbox Assistant's "Only unread items" stands for that test, but the box is greyed out in the version on the Outlook 97 CD ([Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions)).
  * The actions `OP_MARK_AS_READ`, `OP_OOF_REPLY` and `OP_BOUNCE` become `0x013D`, an action no definition table has ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)). `OP_BOUNCE` was run with each code MS-OXORULE gives it (`0x0D`, `0x1F` and `0x26`).
* A test of `PR_SENDER_SEARCH_KEY` or `PR_SEARCH_KEY` with no person's `RES_COMMENT` or recipient subrestriction around it is converted to "from" or "sent to" with no people. OK then ends Outlook 98 ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)).

### 7.5 How Outlook 98 converts conditions and actions

The conditions and actions the Inbox Assistant's dialogs write became the same elements as in Outlook 97's tables ([§7.3](#73-how-outlook-97-converts-conditions-and-actions)), with one difference. A rule with `hello; world` in its Subject box isn't converted, and is reported as too complex.

* A rule with a null condition became a rule with only its actions.
* Of several "Sent To" people only the first was kept, and a `PR_RECIPIENT_TYPE` test was dropped, as in Outlook 97.

Rules that can't be converted are reported one by one, with a reason: "Inbox Assistant rule #2 failed to import; it is too complex.", "…; its type is not supported.", "…; it contains form conditions whose import is not yet supported." or "… failed to import due to a limitation of the import process."

| Reason | Cause |
|---|---|
| Too complex | A `RES_OR` of `RES_CONTENT` tests that tests the subject twice, or the body twice, as the Inbox Assistant writes several words (`hello; world`). |
| Type not supported | A restriction with more than one negated (`RES_NOT`) part. A `RES_NOT` around a "Sent To" test or an Advanced condition. A test of a property the converter doesn't know, such as a form property's test of one value ([Exchange assistants §5](ExchangeAssistants.md#form-properties)) or a `PtypGuid` property. A recipient subrestriction on a property other than the recipient's name or search key, such as `PR_EMAIL_ADDRESS` (`0x3003001E`), `PR_ADDRTYPE` (`0x3002001E`) or `PR_SMTP_ADDRESS` (`0x39FE001E`). |
| Form conditions | A test of `PR_MESSAGE_CLASS`, which is how forms are expressed. The Advanced dialog's selected forms, several such tests in a `RES_COMMENT`, are too complex instead. |
| A limitation of the import | A `RES_OR` of people's `RES_COMMENT`s around tests of `PR_SENDER_NAME`. |

Outlook 97 and 98 have a fifth message, for a reply template "that is not yet supported". It was never seen. A server reply whose template can't be opened becomes "reply using *a specific template*" with an empty path.

The conversion leaves out some tests with no message, and converts the rest of the rule:

* `RES_COMPAREPROPS`, `RES_SIZE` and `RES_EXIST` restrictions, also inside a `RES_NOT` ([Outlook bugs §54](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message)).
* A `RES_OR` of tests of a form property's several values, as in Outlook 97.
* A `RES_OR` of tests of different properties. When one of them is the sender's name, only the sender is kept.
* A `RES_PROPERTY` test of the sender's or a recipient's whole name.

Actions are converted by MAPI action type:

* `OP_MOVE` and `OP_COPY` to move or copy;
* `OP_REPLY` to a reply;
* `OP_DEFER_ACTION` to an alert or sound;
* `OP_FORWARD` to forward, whatever its flags, so redirecting and forwarding as an attachment become a plain forward;
* `OP_TAG` to `0x0131` ("flag message for *action in a number of days*"), whatever property it tags, as in Outlook 97;
* `OP_DELETE` to "delete it" (`0x012D`);
* `OP_DELEGATE` to nothing;
* `OP_OOF_REPLY`, `OP_BOUNCE` and any unknown type to `0x013D`, which ends Outlook 98 ([§7.4](#74-converting-in-outlook-98)).

### 7.6 Converting in Outlook 2000 to 2007

These versions convert the Inbox Assistant's rules each time their rules window opens. They don't show the prompt of Outlook 97 and 98. What the conversion does was also seen by calling each version's own functions ([Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007)).

Outlook 2002 to 2007 also have code that converts as Outlook starts, deletes the rules from the server and saves Outlook's own. What makes it run isn't known.

**Which rules are converted** depends on the provider:

| `PR_RULE_PROVIDER` | Outlook 2000 | Outlook 2002 to 2007 |
|---|---|---|
| Starts with `MSFT:TDX Rules` | Converted | Converted |
| Starts with it in another case, such as `msft:tdx rules` | Converted | Not converted, but OK deletes the rule |
| Any other, such as `MSFT:TDX OOF Rules` or `RuleOrganizer` | Not converted, and stays on the server | Not converted, and stays on the server |

* A rule without `ST_ENABLED` is converted turned off, and `ST_EXIT_LEVEL` adds "stop processing more rules" (`0x0142`). The other bits of `PR_RULE_STATE` change nothing.
* The provider data can hold anything, but it has to be there (below).
* A rule with a null condition becomes a rule with only its actions.
* A rule named `__%FIRE%DAM__` is converted like any other.

**A rule with an empty name** becomes "Inbox Assistant rule #1", with a number. In Outlook 2000 the number is the rule's place among all the converted rules. Outlook 2002 to 2007 count only the rules without a name.

**A rule that can't be converted whole** gets a mark before its name:

| Mark | When | Outlook 2000 | Outlook 2002 to 2007 |
|---|---|---|---|
| "(changed): " | The condition was made simpler | The rule is on | The rule is off |
| "(failed): " | Part of the condition or an action couldn't be converted | The rule is off | The rule is off |

Outlook 2007 then says "Some of your rules cannot be retrieved intact. They have been marked appropriately. …".

**OK deletes every rule of the Inbox Assistant from the server.** That includes the rules that are off and the ones that couldn't be converted. Outlook 2002 to 2007 also delete a rule whose provider is `msft:tdx rules`, in lower case, even when it is the only one.

**Cancel** closes the window without a question. The converted rules are gone, and the server still has the Inbox Assistant's as they were. The next opening converts them again.

**When the server refuses the converted rules**, Outlook shows its usual message ([§2.3](#23-recording-the-upload)) and saves the rules turned off. The Inbox Assistant's rules stay on the server, still on.

**Some rules stop the conversion or end Outlook.** Where the table says "Stops", the rules before that one are converted, it and the rules after it aren't, and no message is shown. If OK then deletes them from the server, they are lost ([Outlook bugs §30](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy)). "Crashes" means that Outlook ends with an access violation.

| Rule | Outlook 2000 | Outlook 2002 to 2007 |
|---|---|---|
| An empty `RES_OR` or `RES_AND` | Stops | Leaves it out, and the rule is on. Inside a `RES_OR` the rule fails |
| A `RES_COUNT` | Stops | Leaves it out, and the rule is on |
| A value of a type that stops Outlook 97 ([§7.2](#72-converting-in-outlook-97)), such as `PtypServerId` | Stops | Leaves the test out, and the rule fails |
| A `RES_COMMENT` with no properties | Stops | Converts the restriction inside it |
| A `RES_COMMENT` with no restriction | Stops | Crashes |
| A `RES_BITMASK` for the read flag | Crashes | Crashes |
| No actions, or an action of type `0` | Stops | Converts the rule without that action |
| `OP_MARK_AS_READ`, `OP_OOF_REPLY`, `OP_BOUNCE` | Crashes | Converts the rule without that action |
| `OP_MOVE` or `OP_COPY` with an empty FolderEID | Stops | The rule fails and keeps the action |
| `OP_DEFER_ACTION` with no data | Stops | Crashes |
| An alert with no `;` in its data, such as `nT0000` | Crashes | Converts it to `0x0130` |
| An error for `PR_RULE_PROVIDER_DATA` | Stops | Outlook 2002 crashes. Outlook 2003 and 2007 convert the rule |
| An error for `PR_RULE_CONDITION` | Crashes | Outlook 2002 and 2003 crash. Outlook 2007 converts the rule with no condition |
| An error for `PR_RULE_NAME` | Crashes | Outlook 2002 and 2003 crash. Outlook 2007 treats the name as empty |

### 7.7 How Outlook 2000 to 2007 convert conditions and actions

Conditions and actions become the elements in Outlook 97's tables ([§7.3](#73-how-outlook-97-converts-conditions-and-actions)), except for the ones below. Joined tests become what [§5.5](#55-the-same-rules-in-each-version) says for Outlook 2002 and later. Where the rule is turned off there, its name also gets "(failed): ".

**In all four versions:**

| On the server | Becomes |
|---|---|
| A test of `PR_MESSAGE_CLASS`, or the Advanced dialog's selected forms | `0x00E4` ("uses the *form name* form") |
| Two `RES_NOT` parts | Both exceptions, and the mark "(changed): " |
| `RES_NOT` of a person in `PR_MESSAGE_RECIPIENTS` | `0x01F8`, and the mark "(changed): " |
| `RES_NOT` of an Advanced condition, such as `PR_IMPORTANCE` | The condition's exception |
| A form property's test of one text, or of several | "(failed): " |
| A test of a `PtypGuid` property, or of a recipient's address | "(failed): " |
| A `RES_OR` of people's `RES_COMMENT`s around tests of `PR_SENDER_NAME` | "(failed): " |
| `OP_FORWARD` as a redirection | `0x0144` ("redirect it to *people or public group*") |
| `OP_FORWARD` as an attachment | `0x0147` ("forward it to *people or public group* as an attachment") |

**In some versions only:**

| On the server | Outlook 2000 | Outlook 2002 | Outlook 2003 and 2007 |
|---|---|---|---|
| Several words in the subject or in the body | Keeps every word | Keeps every word | Keeps every word |
| Several words in the headers | "(failed): " | "(failed): " | Keeps every word |
| "Sent to" several people | Keeps the first person, and the rule is on | Keeps the condition, with "(failed): " | Keeps the condition, with "(failed): " |
| `OP_MOVE` or `OP_COPY` to a folder that can't be opened | Keeps the action, and the rule is on | Keeps the action, with "(failed): " | Keeps the action, with "(failed): " |
| `OP_REPLY` with a template that can't be opened | Leaves the whole rule out | Leaves the action out, and the rule is on | Leaves the action out, with "(failed): " |

**Several words need rules of version 980413 or later**, which was the first version with them. What happens while the user's own rules are older depends on the version:

* **Outlook 2000** leaves the words out, with "(failed): ". It asks nothing.
* **Outlook 2002 and 2003** ask first: "Outlook is trying to import an Inbox assistant rule that searches for multiple words or phrases. If you import this rule, you cannot use your rules with previous versions of Outlook. …". In Outlook 2002 the text starts with "The Rules Wizard". Yes keeps every word. No leaves them out, with "(changed): ".
* **Outlook 2007** keeps every word without asking, because it always saves its rules in its own version.

### 7.8 Out of Office rules

Out of Office rules are server rules whose `PR_RULE_PROVIDER` is `MSFT:TDX OOF Rules`. Exchange's Out of Office Assistant makes them, not Outlook's rules, and Outlook never stores them in its rules file.

**Outlook 97** leaves them alone:

* They never bring up the prompt, aren't converted and stay on. Its count and conversion of the Inbox Assistant's rules filter on `MSFT:TDX Rules`, which `MSFT:TDX OOF Rules` doesn't start with.
* A server update replaces only rules whose provider is `RuleOrganizer`, ignoring case ([§2](#2-uploading-rules)), and reading the server's rules back ([§5](#5-reading-server-rules-back)) skips them.
* Running it with the CD's Exchange client showed this. With the Rules Wizard installed, Tools still has Out of Office Assistant. Its AutoReply rule and the Rules Wizard's uploaded rules were both kept, whichever was saved first.

**Outlook 98** leaves them alone too. "Out of Office Assistant..." is on its Tools menu whether the Rules Wizard or the Inbox Assistant is chosen. With only the Out of Office Assistant's rules on the server, the Rules Wizard asked nothing, and its OK left them there ([Decompilation §4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)).

**From Outlook 2003**, the assistant that edits these rules isn't part of Outlook itself. It is Exchange's extension in Outlook 2003 and part of MAPI in later versions ([Exchange assistants §1](ExchangeAssistants.md#1-the-assistants-and-their-dialogs)). Outlook's own dialogs for being away are these:

| Version | Outlook's own dialog | Rules |
|---|---|---|
| Outlook 2003 | None | |
| Outlook 2007 | "Out of Office Assistant", for Exchange 2007. It has on and off, a time range and the reply text | Its "Rules..." button opens the list of Out of Office rules |
| Outlook 2010–2024 and Microsoft 365 | "Automatic Replies" | Its "Rules..." button opens the list of Out of Office rules |

**The list behind "Rules..."** is MAPI's Out of Office Assistant without the reply. It keeps its rules on the server under the provider `MSFT:TDX OOF Rules`, not in Outlook's rules. MAPI in Outlook 2007 has this window too, titled "Out of Office Rules" ([Decompilation §7.9](Decompilation.md#79-out-of-office-rules)).

Apart from converting the Inbox Assistant's rules, up to Outlook 2007, Outlook uses the provider names only to recognise deferred action messages ([§4](#4-client-only-parts-and-deferred-actions)). In Outlook 2003 the Exchange store provider also uses them for cached mode ([Running §1.1](Running.md#11-cached-exchange-mode)).

**Mask bit `0x1`.** Nothing in Outlook 2003 or 2007 shows that bit `0x1` of the rule-set mask marks Out of Office or other server-only rules:

* Outlook 2003 and 2007 never create an element with ID `0x014D` ("have server reply using *a specific message*") or `0x014E` ("notify me using a .NET notification"), or a rule with rule-set mask `1`.
* Outlook 2010 and later no longer define those elements or the mask ([Rules Wizard §1.4](RulesWizard.md#14-the-rule-set-mask)).

If those elements were meant for Out of Office rules, nothing that would use them shipped in these versions.

## 8. Rules Outlook can't show

Exchange 2010 and later can have rules in the Inbox that are specific to Exchange. They have the provider name `ExchangeMailboxRules14` ([MS-OXORULE](https://learn.microsoft.com/en-us/openspecs/exchange_server_protocols/ms-oxorule), appendix A, note 2).

When the server has such a rule, the rules window of Outlook 2010 to Microsoft 365 says "There are rules created with a different version of Outlook or Outlook Web Access that are not shown". The rule isn't in the list, and OK leaves it on the server.

| On the server | Note |
|---|---|
| One or more rules with this provider name, turned on or off | Shown |
| Only rules with other provider names, for example `ExchangeMailboxRules15` | Not shown |
| Any rules, on a server before version 14 (Exchange 2010) | Not shown, because Outlook doesn't look for them |

This was run in every version from Outlook 2010 ([Decompilation §22.117](Decompilation.md#22117-the-note-about-rules-that-outlook-cant-show)). Outlook 2007 and earlier don't have the note.
