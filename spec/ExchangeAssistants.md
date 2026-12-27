# Exchange Assistants

Before Outlook had rules of its own, Exchange users made server rules with the Exchange client's *Inbox Assistant* and *Out of Office Assistant*. This document describes what the assistants write to the server, and what they do on the client when a rule needs it. It also describes the rule that Outlook 97's Delegates page keeps in the same table ([§11](#11-the-delegate-rule)).

Outlook meets these rules on the server, and Outlook 97 to 2007 convert the Inbox Assistant's rules to their own ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). Outlook 97, 98, 2000 and 2002 can't do so when the server gives an error for a property the assistant doesn't write ([Outlook bugs §13](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules)).

The assistants started as an Exchange client extension, a DLL that Outlook loads at logon. Outlook 2007 moved them into its own MAPI library. Every version studied still has their code:

| Versions | File | File's version |
|---|---|---|
| Outlook 97 | `EMSUIX32.DLL` | 5.0.1457.3, with one build for Windows 95 and one for Windows NT |
| Outlook 98 | `EMSUIX32.DLL` | 8.1.2174.0 |
| Outlook 2000 | `OUTEX.DLL` | 8.20.2803.0 |
| Outlook 2002 | `OUTEX.DLL` | 10.0.2625.0 |
| Outlook 2003 | `OUTEX.DLL`, with its dialogs in `MAPIR.DLL` | 11.0.5525.0 |
| Outlook 2007–Microsoft 365 | `OLMAPI32.DLL`, with its dialogs in `MAPIR.DLL` | The same as Outlook's |

Outlook 97's setup installs the Windows NT build on Windows NT.

**What was run.** The assistants' windows were opened in Outlook 97 to Microsoft 365, and most of what this document says was run in every version ([Decompilation §22.99](Decompilation.md#2299-the-exchange-assistants-in-every-version)). Everything holds for all of them, except where the text names versions. Outlook 97 was used with the CD's Exchange client. Conclusions that weren't seen are marked **[Inferred]**. The addresses for Outlook 97 are in [Decompilation §16](Decompilation.md#16-exchanges-assistants-emsuix32dll).

**Messages.** This document quotes the messages as Outlook 97 to 2003 write them. Where those say "could not be", Outlook 2007 and later say "cannot be".

## Contents

* [1. The assistants and their dialogs](#1-the-assistants-and-their-dialogs)
* [2. Which rules belong to which assistant](#2-which-rules-belong-to-which-assistant)
* [3. Rule properties](#3-rule-properties)
* [4. Conditions](#4-conditions)
* [5. Advanced conditions](#5-advanced-conditions)
* [6. Actions](#6-actions)
* [7. The AutoReply rule](#7-the-autoreply-rule)
* [8. Running actions on the client](#8-running-actions-on-the-client)
* [9. Rules in Error](#9-rules-in-error)
* [10. Rule descriptions](#10-rule-descriptions)
* [11. The delegate rule](#11-the-delegate-rule)
* [12. On the server](#12-on-the-server)

## 1. The assistants and their dialogs

In Outlook 97 to 2003 the extension adds the commands "Inbox Assistant..." and "Out of Office Assistant..." to the Tools menu. Each opens a window with a list of rules. Adding or editing a rule opens an Edit Rule dialog, described below.

* **Outlook 97.** The commands come after Synchronize. Outlook's setup registers the extension in every install ("Exchange Extensions", under Core Files). Installing the Rules Wizard removes "Inbox Assistant...", and "Rules Wizard..." takes its place ([Rules Wizard](RulesWizard.md)). Running Outlook 97 showed both menus.
* **Outlook 98.** The menu always has "Out of Office Assistant...", and either "Rules Wizard..." or "Inbox Assistant...". The user chooses between those two in the Add-In Manager, or when asked to convert the Inbox Assistant's rules ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).
* **Outlook 2000.** The menu has "Rules Wizard..." and "Out of Office Assistant...". "Inbox Assistant..." is there too, but hidden, and the user can't choose it: the Add-In Manager no longer lists the Rules Wizard, and the setting that Outlook 98 uses for the choice changes nothing.
* **Outlook 2010 and later** call the Out of Office Assistant's window "Automatic Replies". The "Rules..." button in Outlook 2010's own Automatic Replies dialog opens the same window without the reply, titled "Automatic Reply Rules".

The dialogs:

| Dialog | ID in Outlook 97–2002 | ID from Outlook 2003 |
|---|---|---|
| Edit Rule, from the Inbox and Out of Office Assistants | 201 | 15105 |
| Edit Rule, from the Folder Assistant | 202 | 15106 |
| Advanced (from Edit Rule) | 203 | 15107 |
| Alert Actions (from Edit Rule) | 204 | 15108 |
| Inbox Assistant and Folder Assistant | 205 | 15109 |
| Out of Office Assistant | 206 | 15110 |
| New Items of Interest | 209 | 15113, only in Outlook 2003 |
| Rules in Error | 210 | 15114, only in Outlook 2003 |

The two Edit Rule dialogs share their code. The Out of Office Assistant uses the Inbox Assistant's, which has no Return to Sender.

Outlook 97 to 2003 start the extension when they log on. The extension then makes the New Items of Interest and Rules in Error windows, hidden, and registers each with Outlook as a modeless window. Each is shown when something is added to it ([§8](#new-items-of-interest), [§9](#9-rules-in-error)).

**The Folder Assistant.** The extension also has a *Folder Assistant* for public folders, whose rules "will be applied to messages as they arrive in the folder". Its button, Folder Assistant..., is on the Administration tab of a folder's Properties. It is enabled only for a folder in Exchange's public store, and only for an owner of the folder.

* Its window is like the Inbox Assistant's.
* Its Edit Rule dialog says "Sent directly to" and "Copied (Cc) to" without "me".
* Its actions are Return to Sender, Delete, Reply with and Forward. It has no Alert with, Move to, Copy to or Custom, and its Delete works differently ([§6](#6-actions)).
* It saves its rules to the folder's own rules table, in the same way as the Inbox Assistant. The provider is `MSFT:TDX Rules`, with no profile GUID ([§2](#2-which-rules-belong-to-which-assistant)).
* On a public folder that the user owns, the first rule got the sequence `100`, and later rules were numbered as in the other assistants ([§3](#3-rule-properties)).
* What the server does with its rules is in [§12](#12-on-the-server).

**A folder's tabs.** The tabs that the extension adds to a folder's Properties depend on the folder, the user and the version:

| Folder and user | Outlook 97 and 98 | Outlook 2000–2007 | Outlook 2010–Microsoft 365 |
|---|---|---|---|
| Public folder, for an owner or a contact | Administration, Form, Permissions, Internet News | Administration, Forms, Permissions | Permissions |
| Public folder, for anyone else | Summary, Internet News | Summary | Summary |
| The user's own mailbox folder | Administration, Form, Permissions, Synchronization | Administration, Forms, Permissions; also Synchronization in Outlook 2000 and 2002 | Permissions |
| Another user's mailbox folder, for an owner | Administration, Form, Permissions | Administration, Forms, Permissions | Permissions |
| Another user's mailbox folder, for a Reviewer or an Editor | Summary | Summary | Summary |

* **Summary** reads the folder's permissions and names the user's role, such as Reviewer.
* **Administration** can be used in full only by an owner of a public folder. A contact can use only the folder path. In a mailbox folder or a personal folder only "Initial view on folder" can be changed, and only by an owner, so Folder Assistant... is off.
* **Another user's folder** is opened with File, Open, Exchange Server Folder in Outlook 97.
* **From Outlook 2010** there is no Administration tab, so there is no Folder Assistant... or Moderated Folder... button.

**The Administration tab** reads the folder's details the first time it is drawn: `PR_ADDRESS_BOOK_ENTRYID` (`0x663B0102`, the folder's directory entry), `PR_DEFAULT_VIEW_ENTRYID` (`0x36160102`), and two true/false properties that Microsoft's documents don't name:

* The drag/drop posting flag (`0x3FE5000B`) sets "Drag/Drop posting is a". False picks the first choice, Move/Copy, and true the second.
* The owners-only flag (`0x3FE4000B`) applies to a public folder. True picks "Owners only", and false "All users with access permission".

A folder can have no directory entry. Outlook 97, 98 and 2000 then show "Information on the Administration tab could not be displayed." and leave every control off, including Folder Assistant.... In Outlook 2002, 2003 and 2007 the tab works as usual.

The tabs were opened in every version with a server written for these tests ([Decompilation §22.98](Decompilation.md#2298-the-folder-pages-and-moderated-folders)).

### Moderated folders

Outlook 97 to 2007 can set a public folder up as a moderated folder. The Administration tab's Moderated Folder... button, on for an owner, opens a dialog with these controls:

* "Set folder up as a moderated folder";
* "Forward new items to": an address, picked with To... or typed and checked with Check Names;
* "Reply to new items with": Standard Response or Custom Response, whose Template... writes the reply;
* Moderators: a list, with Add..., Remove and Properties.

OK checks what was entered. When something is missing, the message starts with "Unable to save the Moderated Folder changes." ("Cannot save…" in Outlook 2007), and then says what is wrong:

| Problem | The rest of the message |
|---|---|
| No moderator | "You must specify moderators for this folder." |
| Nothing in "Forward new items to" | "You must specify a location for new items." |
| Custom Response without a template | "You must specify a custom template." |
| No address that the server can use | "The selected location is not a valid recipient for this feature." |
| Some addresses that the server can't use | "Some of the selected locations are not valid recipients for this feature and have been removed." The rules are saved with the other addresses. |

The server must be able to send to each address by SMTP:

* An Exchange address (`EX`) needs an entry starting `SMTP:` in its `PR_EMS_AB_PROXY_ADDRESSES` (`0x800F101E`). If its only SMTP entry starts with `smtp:` in small letters, Outlook ends ([Outlook bugs §97](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook)).
* An `SMTP` address needs `PR_EMAIL_ADDRESS` (`0x3003001E`).
* Other addresses are dropped.

Then it writes two rules to the folder, both with provider `MSFT:MR` and state `ST_ENABLED`. It also writes an associated message in the folder, the reply template, of class `IPM.Note.Rules.ReplyTemplate.Microsoft`:

| Sequence | Condition | Actions |
|---|---|---|
| 1 | `RES_NOT` of "sent by a moderator" (below) | `OP_FORWARD`, `OP_REPLY`, `OP_DELETE` |
| 2 | "sent by a moderator" | `OP_TAG` |

* **`OP_FORWARD`** goes to the forward address, with flavor `3` (`FWD_PRESERVE_SENDER` and `FWD_DO_NOT_MUNGE_MSG`).
* **`OP_REPLY`** names the template. With Standard Response its flavor is `2` (`STOCK_REPLY_TEMPLATE`, the server's own text). Without "Reply to new items with" ticked, the first rule has no `OP_REPLY`, and no template is written.
* **`OP_TAG`** sets `PR_INTERNET_APPROVED` (`0x1030001E`) to the forward address's SMTP address. That property is the MIME Approved header, which a moderated newsgroup uses to mark an approved post.

"Sent by a moderator" is a `RES_OR` with one `RES_PROPERTY` for each moderator:

* It tests `PR_ACTIVE_USER_ENTRYID` (`0x66520102`) against the moderator's `PR_ENTRYID` (`0x0FFF0102`), with `RELOP_EQ`.
* When the moderator is a distribution list (`PR_OBJECT_TYPE` (`0x0FFE0003`) `8`, `MAPI_DISTLIST`), it uses `RELOP_MEMBER_OF_DL` (`0x64`) instead, which tests whether the sender is in the list. MS-OXCDATA says the property tested with `RELOP_MEMBER_OF_DL` must be the entry ID of a mail-enabled object in the address book.

Exchange's own headers name `PR_ACTIVE_USER_ENTRYID`, but MS-OXPROPS doesn't list it, and no Microsoft document describes it or says what a server puts in it. Outlook 97 doesn't set it when it posts to the folder (below). Microsoft's articles do say which posts the rules match ([§12](#12-on-the-server)).

**Check Names.** A name typed in "Forward new items to" and checked with Check Names is looked up in the address book, and the entry found is put in the box. OK then saves the folder as if the entry had been picked with To....

**Custom Response.** With Custom Response, Template... makes the reply template in the folder and opens it in Outlook's message window, "Untitled - Message", as for the Inbox Assistant's templates ([§6](#reply-templates)).

* Closing the window asks "Do you want to save changes?", and Yes saves the subject and text.
* Outlook 97 and 98 mark the template read (`MSGFLAG_READ` in `PR_MESSAGE_FLAGS` (`0x0E070003`)). Outlook 2000 to 2007 don't.
* The first rule's `OP_REPLY` then has flavor `0`, not `2`. It names the template by its folder and message, with a GUID of all zeros.

**In the Folder Assistant.** It lists both rules as "Moderated Folder Rule", with the actions "Moderate Message" and "Forward to moderator". It doesn't change or remove them:

* Editing one says "To edit this rule, select 'Moderated Folder...' on the Administration tab."
* Delete Rule on one says "To remove this rule, select 'Moderated Folder...' on the Administration tab and uncheck the 'Set folder up as a moderated folder' option."

**Turning it off.** Unticking "Set folder up as a moderated folder" and OK removes both rules and the template. In Outlook 2002, 2003 and 2007 the rules stay if the folder was set up in the same visit to Properties ([Outlook bugs §96](OutlookBugs.md#96-turning-a-moderated-folder-off-can-leave-its-rules)).

A rule added in the Folder Assistant while the moderator rules are listed goes to the top of the list. In the run it got the sequence `2`, and the Folder Assistant numbered the two moderator rules again, as `7` and `12` ([§3](#3-rule-properties)). So the new rule runs before the moderator rules.

**Posting in the folder.** Outlook 97, 98 and 2000 make the same kind of post. In Outlook 97 the user posts with Compose, New Post in This Folder (Ctrl+Shift+S), and Post (Alt+S). The Exchange client creates the post in the public folder, sets its properties in one call and saves it. It doesn't submit the post and gives it no recipients. The post had these properties:

* `PR_MESSAGE_CLASS` (`0x001A001E`) `IPM.Post`, `PR_SUBJECT_PREFIX` (`0x003D001E`) empty, and `PR_NORMALIZED_SUBJECT` (`0x0E1D001E`);
* the conversation topic and index, the flags and times, and some named properties;
* the actual sender: `PR_SENDER_NAME` (`0x0C1A001E`), `PR_SENDER_ADDRTYPE` (`0x0C1E001E`), `PR_SENDER_ENTRYID` (`0x0C190102`) and `PR_SENDER_SEARCH_KEY` (`0x0C1D0102`);
* the represented sender: `PR_SENT_REPRESENTING_NAME` (`0x0042001E`), `PR_SENT_REPRESENTING_ADDRTYPE` (`0x0064001E`), `PR_SENT_REPRESENTING_ENTRYID` (`0x00410102`) and `PR_SENT_REPRESENTING_SEARCH_KEY` (`0x003B0102`).

Both senders were the user who posted. The post had no email address property and no `PR_ACTIVE_USER_ENTRYID`.

The dialog was used in Outlook 97, 98, 2000, 2002, 2003 and 2007 as the folder's owner. Addresses were picked from the address book, or typed and checked with Check Names. The message window of a custom response and the post were tested in Outlook 97, 98 and 2000 only ([Decompilation §22.98](Decompilation.md#2298-the-folder-pages-and-moderated-folders)).

## 2. Which rules belong to which assistant

**Provider names.** Every rule has a `PR_RULE_PROVIDER` (`0x6681001E`):

| Rule | `PR_RULE_PROVIDER` |
|---|---|
| Inbox Assistant | `MSFT:TDX Rules` |
| Out of Office Assistant | `MSFT:TDX OOF Rules` |
| Folder Assistant | `MSFT:TDX Rules`. Its list also takes the moderated folder rules, whose provider is `MSFT:MR` |
| Outlook 97's Delegates page (not an assistant, [§11](#11-the-delegate-rule)) | `Schedule+ EMS Interface` |

An Inbox or Out of Office rule that needs this computer has the profile's GUID after the name, as 32 uppercase hex digits, as in `MSFT:TDX Rules4A0F…`. A Folder Assistant rule never has one.

**Rules that need this computer.** A rule needs the client when one of its actions does:

* every `OP_DEFER_ACTION`, which is how alerts and custom actions are written ([§6](#6-actions));
* an `OP_MOVE` or `OP_COPY` to a folder outside the user's Exchange mailbox.

A move or copy counts as staying in the mailbox only when the store's entry ID is longer than 20 bytes, the store opens, and its `PR_MDB_PROVIDER` (`0x34140102`) is the Exchange private store. A personal folders (PST) file, a public folder, and a store that can't be found all need the client. Other actions, such as `OP_REPLY` and `OP_DELETE`, never do.

**The profile's GUID.** The GUID is made the first time it is needed (`CoCreateGuid`) and kept in a profile section, with two properties:

* the profile GUID (`0x60020048`);
* "show rules for all profiles" (`0x6001000B`), the option "Show rules for all profiles" in the assistant's window. It is set to true as the GUID is made.

Once the GUID exists, the extension doesn't set either property this way again, so the option stays off after the user turns it off.

Outlook 97 keeps a GUID of its own with the same two properties, in another profile section ([Server rules §2](ServerRules.md#2-uploading-rules)).

**Reading the list.** The window reads the folder's rules table and keeps a rule when its provider starts with its own provider name. The comparison is case-sensitive, so a rule whose provider is `msft:tdx rules` isn't shown.

A rule belongs to this profile when its provider is the name alone, or the name followed by exactly this profile's GUID. Any other rule in the list is another profile's.

**Other profiles' rules.** The option "Show rules for all profiles" decides whether the window lists them. This was seen by running both assistants in Outlook 97 with the CD's Exchange client.

* With the option on, they are listed after this profile's rules. In a new profile it is on the first time an assistant opens, because making the profile's GUID turns it on.
* With the option off, they aren't listed, and OK leaves them on the server unchanged. The window opens again with the option as it was left.
* A right-click on another profile's rule opens a menu whose only command is "Move Rule to this profile". A right-click on one of this profile's rules opens no menu.
* "Move Rule to this profile" gives the rule this profile's GUID in place of the old one, and moves it to this profile's part of the list. The rule is saved with this profile's GUID when the window's OK saves.

**The two assistants' rules.** Each assistant lists only its own rules and leaves the other's alone. A rule added in the Inbox Assistant beside an Out of Office rule was numbered as the first rule of an empty list, and the Out of Office rule was left as it was. The same held the other way round.

## 3. Rule properties

**Properties.** A rule has these six properties:

* `PR_RULE_SEQUENCE` (`0x66760003`)
* `PR_RULE_STATE` (`0x66770003`)
* `PR_RULE_USER_FLAGS` (`0x66780003`)
* `PR_RULE_CONDITION` (`0x667900FD`)
* `PR_RULE_ACTIONS` (`0x668000FE`)
* `PR_RULE_PROVIDER` (`0x6681001E`)

It has no `PR_RULE_NAME` (`0x6682001E`), `PR_RULE_LEVEL` (`0x66830003`) or `PR_RULE_PROVIDER_DATA` (`0x66840102`). The extension's code doesn't refer to those three properties at all.

**State.** A new rule's state is `ST_ENABLED`, and an Out of Office rule also has `ST_ONLY_WHEN_OOF`.

* Ticking "Do not process subsequent rules" adds `ST_EXIT_LEVEL`. Unticking it clears `ST_EXIT_LEVEL` and leaves the other bits alone.
* Ticking Delete also ticks "Do not process subsequent rules", so a Delete rule always has `ST_EXIT_LEVEL`. It greys that box out, together with Alert with, Move to, Copy to and Custom. Unticking Delete unticks it and makes them all available again.
* The Folder Assistant has none of those four actions. There, ticking Delete greys out Return to Sender.

These states were seen:

| Rule | `PR_RULE_STATE` |
|---|---|
| Inbox Assistant, with Delete | `0x11` (`ST_ENABLED`, `ST_EXIT_LEVEL`) |
| Out of Office Assistant, with Delete | `0x15` (`ST_ENABLED`, `ST_ONLY_WHEN_OOF`, `ST_EXIT_LEVEL`) |
| Out of Office Assistant, with other actions | `0x5` (`ST_ENABLED`, `ST_ONLY_WHEN_OOF`), or `0x15` with "Do not process subsequent rules" ticked |
| Out of Office Assistant's AutoReply rule | `0xD` ([§7](#7-the-autoreply-rule)) |
| Folder Assistant, with Delete | `0x11` (`ST_ENABLED`, `ST_EXIT_LEVEL`) |
| Folder Assistant, with Return to Sender, Forward or Reply with | `0x1` (`ST_ENABLED`) |

**Turning a rule on and off.** Each rule in the window's list has a check box at its left. A click on the box, or Space or the Select key on a selected rule, clears or sets `ST_ENABLED` and leaves the other bits alone.

* A rule in error (`ST_ERROR`) can't be turned on or off in this way.
* Another client's rule that was off (`0x14`) was turned on with Space.

**Sequence.** The window keeps the rules in the order of `PR_RULE_SEQUENCE`, lowest first, and gives a rule its sequence when it is added:

* The first rule in an empty list gets `100`.
* Add Rule... puts the new rule above the selected rule, or at the top of the list when no rule is selected. A rule placed below the last rule gets the last rule's sequence plus `5`.
* Between two rules whose sequences differ by more than `1`, the new rule gets the larger of the two sequences less half the difference, with the half rounded down: between `100` and `105` it gets `103`.
* Otherwise the new rule takes the sequence of the rule at its place, and that rule and the ones below it are numbered again from there, each `5` more than the one above:
  * With rules `3` and `4` and the second selected, the new rule got `4`, and the old `4` became `9`.
  * With one rule at `7` and none selected, the new rule got `7` at the top and the old rule became `12`.
* Delete Rule and the Delete key ask "Are you sure you wish to delete the rule?". Yes removes the rule and No leaves it. Deleting doesn't number the other rules again.
* Move Up and Move Down swap the sequences of the two rules.

**Cancel.** Cancel after a change asks "Some rules have been modified, but have not yet been saved, do you really wish to discard your changes?". Yes closes the window and saves nothing.

**Saving.** The window saves with one `IExchangeModifyTable::ModifyTable` call, with flags `0`:

* A new rule is a `ROW_ADD` with exactly the six properties above.
* Changing a saved rule's state, as the assistants do when an action fails ([§8](#8-running-actions-on-the-client)), is a `ROW_MODIFY` with only `PR_RULE_ID` (`0x66740014`) and `PR_RULE_STATE`.
* A saved rule that was edited is a `ROW_MODIFY` with `PR_RULE_ID`, the state, the condition, the actions and the provider. The Folder Assistant leaves the provider out. The rule keeps its sequence.
  * The row is changed in place. So a rule that another client wrote with `PR_RULE_NAME` and `PR_RULE_PROVIDER_DATA` keeps both when it is edited, in every assistant.
* A saved rule that was only numbered again is a `ROW_MODIFY` with `PR_RULE_ID` and the new sequence.
* A rule that wasn't changed isn't written. Another client's rule was left as it was when the window was opened and closed with OK and nothing changed.

**Editing in two places at once.** Nothing stops two programs from editing the same rules. The assistants have a message for a folder whose rules are already open in an assistant: "Rules for this folder are currently being edited elsewhere and cannot be edited here at the same time."

Whether a user meets that message depends on the version:

| Versions | A second assistant for the same folder, in one program |
|---|---|
| Outlook 97 and 98 | The user can't ask for one. While an assistant or the Rules Wizard window is open, every Outlook window is disabled. When a test asked for one all the same, the message was shown and the window didn't open. |
| Outlook 2000–2007 | The message is shown, after "The Inbox Assistant could not be displayed.", and the window doesn't open. |
| Outlook 2010–Microsoft 365 | The second window opens. Rules added in both are kept, and both get the sequence `100`. |

The message covers only one program, because the record of an open assistant isn't shared between programs, and nothing is sent to the server. MS-OXORULE 3.2.5.2 defines no lock on a folder's rules either. So two programs, on one computer or two, can have the same rules open at once, with no message:

* Each OK writes only its own changes, so both new rules are kept.
* Each assistant numbers its rule from its own list, so both rules get the sequence `100`.

In the Exchange client, the open Inbox Assistant disables every viewer window. Starting the client again passes its command line to the running copy, and the new copy ends. The running copy says "A new window could not be opened.  A dialog box is open. Close it and then try again."

## 4. Conditions

The Edit Rule dialog's condition boxes make these restrictions:

| Box | Restriction |
|---|---|
| From | For each person, `PR_SENDER_SEARCH_KEY` (`0x0C1D0102`) `RELOP_EQ` their search key, inside a `RES_COMMENT` (see People, below). |
| Sent To | For each person, `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS` (`0x0E12000D`) around `PR_SEARCH_KEY` (`0x300B0102`) `RELOP_EQ` their search key, again inside a `RES_COMMENT`. |
| Sent directly to me | `PR_MESSAGE_TO_ME` (`0x0057000B`) `RELOP_NE` `0` |
| Copied (Cc) to me | `PR_MESSAGE_CC_ME` (`0x0058000B`) `RELOP_NE` `0` |
| Subject | `RES_CONTENT` on `PR_SUBJECT` (`0x0037001E`) |
| Message body | `RES_CONTENT` on `PR_BODY` (`0x1000001E`) |
| Advanced... | The Advanced dialog's restriction ([§5](#5-advanced-conditions)). |

**Values.** The value in a `RES_CONTENT` or `RES_PROPERTY` has a property tag of its own. The assistants give it the tested property's type and the property ID `0x0001`, so a date value's tag is `0x00010040`. The values in number tests of form properties have the property's own tag instead ([§5](#form-properties)).

**Words.** Subject and Message body use `FL_SUBSTRING`, `FL_IGNORECASE` and `FL_LOOSE` (`0x50001`). Several words separated by `;` give a `RES_OR` with one test for each. Each word is kept as typed, including spaces: `hello; world` tests for `hello` and ` world`.

**People.** Each person picked from the address book is looked up again (`IAddrBook::OpenEntry`), and the test uses their `PR_SEARCH_KEY`. A `RES_COMMENT` around the test holds four properties, so that the dialog can show the person again later:

| Property | Value |
|---|---|
| The comment's kind (`0x60000003`) | `1` (a person; see [the comments](#the-comments)) |
| The person's entry ID (`0x00010102`) | the person's `PR_ENTRYID` (`0x0FFF0102`) |
| The person's display name (`0x0001001E`) | the person's `PR_DISPLAY_NAME` (`0x3001001E`) |
| `PR_DISPLAY_TYPE` (`0x39000003`) | the person's `PR_DISPLAY_TYPE` |

* **Several people** give a `RES_OR`.
* **A distribution list in From.** For an entry from the Exchange directory whose `PR_DISPLAY_TYPE` is `DT_DISTLIST`, the test is a `RES_OR` of `PR_SENDER_ENTRYID` (`0x0C190102`) `RELOP_MEMBER_OF_DL` the list's entry ID and the search-key test.
  * So mail from any member matches. Sent To has no such membership test.
* **No search key.** If a person's search key can't be read, the test is the name instead, with no `RES_COMMENT`. It is `RES_CONTENT` (`0x50001`) on `PR_SENDER_NAME` (`0x0C1A001E`) for From, and on the recipient's `PR_DISPLAY_NAME` for Sent To.
* **A name the address book doesn't have.** When it is typed in From or Sent To and OK is clicked without Check Names, it is kept as text in the same way, with no `RES_COMMENT`. For Sent To, the `RES_CONTENT` is inside a `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS`.

**Picking people.** From... opens the address book as "Choose Sender", and Sent To... and Forward's To... open it as "Choose Recipient".

* A person picked there gives the same bytes as the name typed and resolved with Check Names. A name already resolved in the box stays, and the pick is added after it.
* A contact picked from Outlook's Contacts folder is written with the Contacts address book's entry ID, which holds the contact's own entry ID. In an Exchange mailbox that is the store's short-term entry ID (flags `0xEF`).
  * In a run of Outlook 97, the word at byte 22 of that inner entry ID was `0` in the rule and `3` when the Contacts table was read again later.

**Personal distribution lists.** A personal distribution list in From, Sent To or Forward's To is refused when Edit Rule's OK is clicked, not at Check Names.

A dialog titled "Add Personal Distribution List", with OK and Cancel, offers the list's members instead. It says "Friends is a personal distribution list, which may not be used with this feature.  Would you like to use the individual members of Friends instead?" (two spaces after the full stop). Outlook 2010 and later call it "a contact group".

* OK puts the list's members in its place, in the order of their names. Outlook 2002 has them in descending order.
  * From gets a `RES_OR` of one person comment for each member, around the `PR_SENDER_SEARCH_KEY` test, such as `SMTP:CAROL@EXAMPLE.COM`.
    * The comment holds the display name, `DT_MAILUSER` and the member's entry ID as the list's contents table gives it. That entry ID has flags `0xBF` and the Personal Address Book's provider UID `b53bc2c02c77101aa1bc08002b2a56c2`.
  * Sent To puts the same comments inside the `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS`, testing `PR_SEARCH_KEY`.
  * Forward gets one recipient for each member, with `PR_RECIPIENT_TYPE` (`0x0C150003`) `MAPI_TO`. In the Out of Office Assistant run, the rule's state was `0x5`.
* Cancel returns to Edit Rule with the list still in the box, and the next OK asks again.

**Combining.** Everything is joined with `RES_AND`, except Sent To, "Sent directly to me" and "Copied (Cc) to me". Those three are one `RES_OR`, so a message passes if it meets any of them. The order was:

* With only "Sent directly to me" and "Copied (Cc) to me", the `RES_OR` is `PR_MESSAGE_CC_ME` and then `PR_MESSAGE_TO_ME`. The Folder Assistant, whose boxes are "Sent directly to" and "Copied (Cc) to", writes the same.
* With Sent To and "Sent directly to me", it is the `PR_MESSAGE_TO_ME` test and then the recipient test.
* Subject, From and "Sent directly to me" give a `RES_AND` in that order.

A box left empty adds nothing, and a single test isn't wrapped in `RES_AND` or `RES_OR`.

**Only items that do not match.** This option, in the Advanced dialog, wraps the whole condition in `RES_NOT`, including the Advanced part.

### Reading a rule back

When a rule is opened in Edit Rule, the dialog fills its boxes from the rule's restriction. It reads these tests:

* `RES_CONTENT` on `PR_SUBJECT` (Subject), `PR_BODY` (Message body), `PR_SENDER_NAME` (`0x0C1A001E`, From as text) and `PR_DISPLAY_NAME` (`0x3001001E`, Sent To as text, inside a `RES_SUBRESTRICTION` on `PR_MESSAGE_RECIPIENTS`);
* `RES_PROPERTY` only on `PR_MESSAGE_TO_ME` and `PR_MESSAGE_CC_ME` with `RELOP_NE` `0`, as the dialog writes them;
* the people's comments and the Advanced comment ([below](#the-comments)).

A rule with every box of the Edit Rule dialog filled in was saved, opened again and saved with OK. It was written with the same bytes.

Another client can write other restrictions. The assistants refuse some, and show the others without a message.

**Refused restrictions.** The window says "The Out Of Office Assistant could not be displayed. The rule is too complex to be implemented.", with the name of the assistant. These tests are refused:

* any other `RES_PROPERTY`, such as one on `PR_READ_RECEIPT_REQUESTED` (`0x0029000B`) or `PR_IMPORTANCE` (`0x00170003`), and `PR_MESSAGE_TO_ME` or `PR_MESSAGE_CC_ME` with `RELOP_EQ` or with the value true;
* a `RES_CONTENT` on another property, such as `PR_DISPLAY_TO` (`0x0E04001E`) or `PR_MESSAGE_CLASS`;
* a `RES_OR` with a `RES_AND`, a `RES_NOT`, a `RES_BITMASK` or a `RES_COMPAREPROPS` in it, or with `RES_EXIST` or `RES_SIZE` first. With `RES_EXIST` or `RES_SIZE` second, Outlook ends.

What becomes of the rule depends on the version:

* **Outlook 97** then says that there is not enough memory, and doesn't open the window. The rule stays on the server, and none of the user's rules can be edited until it is gone.
* **Outlook 98 and later** open the window with the other rules and say "Some of your rules were corrupted and have been deleted. Check your rules and recreate any that are missing." The refused rule is still on the server. OK deletes it, and Cancel leaves it ([Outlook bugs §98](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show)).

**Restrictions shown without a message.** OK in the window leaves the rule on the server as it is. Edit Rule and OK write only what the dialog's boxes show. A `RES_OR` of `PR_MESSAGE_CC_ME` then `PR_MESSAGE_TO_ME`, and a selected-forms comment (kind `3`) alone at the top, are shown too. Parts of these conditions are changed or lost:

| Restriction | After Edit Rule and OK |
|---|---|
| `RES_CONTENT` with another match, such as the whole subject | `FL_SUBSTRING`, `FL_IGNORECASE` and `FL_LOOSE` (`0x50001`) |
| `PR_DISPLAY_NAME` outside a `RES_SUBRESTRICTION`, or inside one on `PR_MESSAGE_ATTACHMENTS` | A test of the recipients' names (Sent To) |
| `RES_AND` of two tests of the subject | Only the second |
| `RES_AND` with another `RES_AND` or a `RES_EXIST` in it | Only the tests outside those |
| `RES_EXIST`, `RES_SIZE`, `RES_COMPAREPROPS` or `RES_BITMASK` alone, or two `RES_NOT`s | No condition |

A rule whose condition is lost whole would match every message, so OK asks "This rule will fire for all incoming messages.  Is this what you want?" (two spaces after the full stop). Yes saves the rule with no restriction, which the Exchange client sends as the byte `0xFF` ([§7](#7-the-autoreply-rule)).

**People's names.** The list shows the name stored in the rule in Outlook 97 to 2002. Later versions show the name in the address book entry that the person's entry ID opens, and Edit Rule and OK write that name.

* If the entry can't be opened, the stored name is shown, and Edit Rule and OK turn the person into a `RES_CONTENT` test of that name.
* Outlook 2013 and 2016 show no name for such a person, or for a name kept as text. Edit Rule and OK then lose the test ([Outlook bugs §99](OutlookBugs.md#99-the-exchange-assistants-of-outlook-2013-and-2016-lose-peoples-names)).

### The comments

The assistants mark their own parts of a restriction with `RES_COMMENT`. The comment's kind (`0x60000003`) says what it holds:

| Kind (`0x60000003`) | Around | Other properties |
|---|---|---|
| `1` | a test of one person ([§4](#4-conditions)) | the person's entry ID (`0x00010102`), the person's display name (`0x0001001E`), `PR_DISPLAY_TYPE` (`0x39000003`) |
| `2` | the Advanced dialog's restriction ([§5](#5-advanced-conditions)) | the "Show properties of" choice (`0x68010003`) |
| `3` | the selected forms ([§5](#5-advanced-conditions)) | the forms' name (`0x0001001E`) |
| `4` | form properties ([§5](#5-advanced-conditions)) | "more than one" (`0x6001000B`), true when there is more than one property |

## 5. Advanced conditions

The Advanced dialog makes these restrictions:

| Box | Restriction |
|---|---|
| Size: At least *n* KB | `PR_MESSAGE_SIZE` (`0x0E080003`) `RELOP_GE` *n* × 1024 − 1023, so "At least 5 KB" means "more than 4 KB" |
| Size: At most *n* KB | `PR_MESSAGE_SIZE` `RELOP_LE` *n* × 1024 |
| Received: From *date* | `PR_MESSAGE_DELIVERY_TIME` (`0x0E060040`) `RELOP_GE` the start of that day, local time |
| Received: To *date* | `PR_MESSAGE_DELIVERY_TIME` `RELOP_LT` 23:59:30 on that day, local time |
| Only unread items | `RES_BITMASK` `BMR_EQZ` on `PR_MESSAGE_FLAGS` (`0x0E070003`) with `MSGFLAG_READ` |
| Only items with attachments | `RES_BITMASK` `BMR_NEZ` on `PR_MESSAGE_FLAGS` with `MSGFLAG_HASATTACH` |
| Importance | `PR_IMPORTANCE` (`0x00170003`) `RELOP_EQ`: High `2`, Normal `1`, Low `0` |
| Sensitivity | `PR_SENSITIVITY` (`0x00360003`) `RELOP_EQ`: Normal `0`, Personal `1`, Private `2`, Confidential `3` |
| Selected forms | A `RES_COMMENT` ([§4](#the-comments)) around a `RES_OR` with, for each form, `RES_CONTENT` on `PR_MESSAGE_CLASS` (`0x001A001E`) with `FL_PREFIX` and `FL_LOOSE` (`0x40002`) |
| Form properties | A `RES_COMMENT` ([§4](#the-comments)) around the properties' tests ([below](#form-properties)) |

Several boxes give a `RES_AND`. The whole Advanced restriction is then wrapped in a `RES_COMMENT` of kind `2`, which holds the dialog's "Show properties of" choice (`0x68010003`).

**Only unread items** is greyed out in the Inbox Assistant and in the Folder Assistant, so their rules never have this test.

**Received dates.** The dates are local days, and each time is a local time saved in UTC. With the clock at UTC−5, the start of 31 December is saved as 05:00 UTC. With it at UTC+10, the start of 1 January is 14:00 UTC on 31 December. This was seen by running Outlook 97 with the CD's Exchange client.

* A message delivered in the last 30 seconds of the To day doesn't match.
* Both date boxes start on today's local date, and their first field is the day.
* A rule opened again in Edit Rule shows its dates in the boxes.

**Checks.** OK in the Advanced dialog checks the sizes and dates. Each message starts with the text the dialog uses for form properties, although the error is in another box, and the dialog stays open:

* At least more than At most, or At most `0`: "You must enter criteria for the Custom Properties field(s) you selected. The specified message sizes are not valid."
* A From date later than the To date: "You must enter criteria for the Custom Properties field(s) you selected. The date in the From box cannot be later than the date in the To box."

**"Show properties of"** has three choices, saved in the comment as `0x68010003`: `1` Selected forms, `2` Folder, `3` Document. The dialog opens on Selected forms, and Forms... can be used only with that choice.

* In the Inbox Assistant, Folder is greyed out, even with a form in the Inbox's forms library. So its Advanced comment has `1` unless Document is chosen.
* In the Folder Assistant, Folder and Document can both be chosen.
* With Folder, the selected forms are left out.
* With Document, the forms are the Exchange client's own Document and Post forms, in place of the selected forms. The forms' name is `Document;Post`, and the tests are on `IPM.Document` and `IPM.POST`. The dialog's box still shows the selected forms.

**Names cut short.** From Outlook 2010, the dialog can read a form's property name without its end, such as "Do" for "Done". The rule then never matches ([Outlook bugs §116](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants)).

The choice is saved only when a box in the dialog is set. Choosing Folder or Document alone adds no Advanced restriction to the rule.

### Forms libraries

Forms... opens Select Forms, which picks forms from a forms library. Its list of libraries had the folder's own library (here the Inbox), the organization's library for the user's locale (in the public folders), Personal Forms and Application Forms. Outlook 2010 and later also list Form Regions.

Each form is an associated message in the library's folder. The list shows those whose:

* `PR_MESSAGE_CLASS` (`0x001A001E`) is `IPM.Microsoft.FolderDesign.FormsDescription`;
* flags (`0x68060003`) don't have `0x4`;
* list of form hosts (`0x68051003`, multivalued) holds `0x00010005`.

A row can be picked only if it is a plain row of the table (`PR_ROW_TYPE` (`0x0FF50003`) `TBL_LEAF_ROW`). Picking it shows its comment, version and contact. Add adds the form. The forms' name in the Advanced dialog lists them separated by `; `, the last one added first, as in `Leave Request; Expense Report`.

This section was run in Outlook 97 to Microsoft 365 ([Decompilation §22.100](Decompilation.md#22100-forms-libraries-in-every-version)).

The description message keeps the form's properties (`IMAPIFormInfo`) in properties of its own:

| Form property | Kept in the description as |
|---|---|
| `PR_MESSAGE_CLASS` (`0x001A001E`) | the form's message class (`0x6800001E`) |
| `PR_DISPLAY_NAME` (`0x3001001E`) | `PR_DISPLAY_NAME` |
| `PR_ICON` (`0x0FFC0102`) | the form's icon (`0x68240102`) |
| `PR_MINI_ICON` (`0x0FFD0102`) | the form's small icon (`0x68230102`) |
| `PR_COMMENT` (`0x3004001E`) | the form's comment (`0x6820001E`) |
| `PR_FORM_VERSION` (`0x3301001E`) | the form's version (`0x6822001E`) |
| `PR_FORM_CLSID` (`0x33020048`) | the form's class ID (`0x68040048`) |
| `PR_FORM_CONTACT_NAME` (`0x3303001E`) | the form's contact (`0x6821001E`) |
| `PR_FORM_CATEGORY` (`0x3304001E`) | the form's category (`0x6801001E`) |
| `PR_FORM_CATEGORY_SUB` (`0x3305001E`) | the form's subcategory (`0x6802001E`) |
| `PR_FORM_HOST_MAP` (`0x33061003`) | the list of form hosts (`0x68051003`) |
| `PR_FORM_HIDDEN` (`0x3307000B`) | whether the form is hidden (`0x6803000B`) |
| `PR_FORM_DESIGNER_NAME` (`0x3308001E`) | the form designer's name (`0x682D001E`) |
| `PR_FORM_DESIGNER_GUID` (`0x33090048`) | the form designer's GUID (`0x682E0048`) |
| `PR_FORM_MESSAGE_BEHAVIOR` (`0x330A0003`) | the form's message behaviour (`0x68070003`) |
| a named property (ID `0x8000` or more) | the ID less `0x1500` |

Installing a form from its configuration file (`.cfg`) writes, besides these, keys of the file's `[Description]` section:

| `[Description]` key | Kept in the description as |
|---|---|
| `Number` | the form's number (`0x682B001E`) |
| `ComposeCommand` | the form's compose command (`0x682F001E`) |
| `ComposeInFolder` | the form's message behaviour (`0x68070003`): `1` if set, else `0` |
| `DesignerTool` | the form designer's name (`0x682D001E`) |
| `DesignerToolGuid` | the form designer's GUID (`0x682E0048`) |
| `DesignerRuntimeGuid` | the form designer's runtime GUID (`0x68090048`) |

A form installed with all six keys, `ComposeInFolder=1` among them, kept each one this way.

**The conflict flag.** Installing also writes whether the form handles message conflicts (`0x6808000B`). It is true if the file's `[Extensions]` section gives the named property {77F69534-6B7D-101B-9F0D-00AA003BA905}, ID `0`, a value other than `0`. A form with no such entry had it false.

In MAPI's format for form configuration files, `[Extensions]` lists entries `Extension.`*x* `=` *name*. Each `[Extension.`*name*`]` section has:

* `Type` (`3` for `PT_LONG`, `30` for `PT_STRING8`);
* `NmidPropset`, and `NmidInteger` or `NmidString`;
* `Value`.

A form installed with this property as `Type=3`, `Value=1` had the flag true, and with `Value=0` false.

The form manager reads the flag back:

* `IsInConflict` looks at the form only when the message status it is given has `0x800` (msInConflict, MS-OXCMSG). It then says that the message is in conflict, unless the form handles conflicts.
* `LoadForm` reads the message's `PR_MSG_STATUS` (`0x0E170003`). For a message in conflict whose form doesn't handle conflicts, it loads the form for `IPM.Conflict.Resolution.Message` instead. Outlook 97, 98 and 2000 install one. Without one, `LoadForm` returns `MAPI_E_NOT_FOUND`.

Installing writes the form's flags (`0x68060003`) as `0`.

**The Forms Manager.** It opens from Manage Forms... in Tools, Options, on the Exchange Server page in Outlook 97 and 98 and on Custom Forms from Outlook 2000. In Outlook 97 to 2007 it also opens from Manage... on a folder's Forms page, which later versions don't have. It shows two libraries side by side:

* **From Tools, Options,** they are the organization's library for the user's locale on the left and Personal Forms on the right. Personal Forms is kept in the mailbox's Common Views folder.
* **From a folder,** the folder's own library is on the right.

Its buttons:

* **Copy** copies the selected form's description to the other library, with `0x2` added to the flags. The other list shows the copy at once.
  * It did this from the organization's library to Personal Forms, from Personal Forms to the organization's library, and to a folder's library.
  * The copy also gets a record of where it came from (`0x68280102`): the original's store entry ID, then the original's own entry ID, each after its size in 4 bytes.
* **Update** is enabled only when every selected form's flags have `0x2` and the library they are in can be changed. It opens the original by the copy's record. If the original was changed after the copy was made, Update copies it over the copy again, so the copy gets the original's properties and flags with `0x2` added.

  If the copy's flags have `0x1`, Update works differently:
  * of the original's attachments, it copies only the file for the platform that Outlook itself runs on (`0x00010005`). Each attachment has its platform's number in `0x69000003`;
  * it keeps the copy's record;
  * it leaves only that platform in the form's host map (`0x68051003`);
  * the flags become the original's with `0x1` added, and `0x2` isn't added.

  If the original wasn't made for this platform, Outlook says "The form or forms could not be updated." and leaves the copy as it was.

  So a form with `0x1` is kept as a copy for this computer's platform only. Update keeps `0x1` on a form that has it, and nothing on the Outlook 97 CD adds it to a form that doesn't.
* **Delete** asks "Do you want to delete the selected form(s)?", and with Yes deletes the selected forms' descriptions.
* **Install...** installs a form from its `.cfg` into the library on the right, with the flags `0`. Its Form Properties dialog has a Hidden box, which sets whether the form is hidden (`0x6803000B`) and leaves the flags alone.

**The local forms cache.** Opening an item whose class is a form in a server library puts a copy of the form's description in the local forms cache. The description in the library keeps its own flags. In the copy:

* the host map has only the host Outlook runs on;
* the flags have `0x4` added. Select Forms leaves out such forms, so it never lists these cached copies;
* the library's hidden (`0x6803000B`) and conflict (`0x6808000B`) flags are kept.

| Versions | The cache's file |
|---|---|
| Outlook 97 and 98 | `FORMS\FRMCACHE.DAT` in the Windows folder |
| Outlook 2000–2003, 2010 and 2013 | `FORMS\FRMCACHE.DAT` in the user's `Local Settings\Application Data\Microsoft` |
| Outlook 2016 and 2019, 64-bit | `FORMS\FRMDATA64.DAT` in the same folder |
| Outlook 2021–Microsoft 365, 64-bit | `FRMDATA64.DAT` in a folder with a random name under `FORMS2` |

A form in this computer's own registry comes before the same form in a folder's library.

**The form's properties.** The properties a form defines (its `SMAPIFormPropArray`) are kept in four binary or text properties:

* the property records (`0x68340102`): one 48-byte `SMAPIFormProp` for each property, with its pointers stored as offsets;
* the names (`0x6835001E`): text, the display names of the properties and of the values in their lists, with a line feed between them;
* the named properties' names (`0x68360102`): UTF-16 text, with a line feed between them;
* the rest (`0x68370102`): GUIDs and lists of values.

In each record:

* the display name is an offset into the names;
* the GUID of a named property is `-2` for `PS_MAPI`, `-3` for `PS_PUBLIC_STRINGS`, or else an offset into the rest;
* a named property with a string name (`MNID_STRING`) has its name as an offset, in characters, into the named properties' names;
* a property with a list of values (`FPST_ENUM_PROP`) has its list as an offset into the rest. Each value is 8 bytes: its name's offset into the names, and its number. The index property that holds the number has a GUID in the same form as the property's. Outlook 97 to 2007 misread it when it is an offset, and end ([Outlook bugs §103](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007)).

Each line feed is turned into a NUL when the record is read.

### Form properties

The Advanced dialog lists properties of the selected forms, the document or the folder ("Show properties of"), and the user sets some of them. Each property that is set gives a `RES_AND` of `RES_EXIST` on the property and the property's test:

| Property type | Choices | Test |
|---|---|---|
| Text (`PT_STRING8`) | the text | `RES_CONTENT` with `FL_SUBSTRING`, `FL_IGNORECASE` and `FL_LOOSE` (`0x50001`) |
| Text or number with a list of values (`FPST_ENUM_PROP`) | the values' names, typed in a combo box's box | `RELOP_EQ` the value whose name matches, ignoring case, on the property's index property (`nmidIdx`), as `PT_LONG` |
| Whole number (`PT_I2`, `PT_LONG`), currency (`PT_CURRENCY`) | Less Than, Equal To, Greater Than | `RELOP_LT`, `RELOP_EQ`, `RELOP_GT` |
| Decimal (`PT_FLOAT`, `PT_DOUBLE`) | Less Than, Equal To, Greater Than | As for a whole number, but Equal To is a range (below) |
| Yes/no (`PT_BOOLEAN`) | Yes, No | Yes: `RELOP_NE` `0`. No: `RELOP_EQ` `0`. |
| Date (`PT_SYSTIME`) | Before, After | `RELOP_LT` or `RELOP_GE` the start of the day, local time |

* **Lists of values.** The test is on the index property the record names (`nmidIdx`), not the property. A text property with a list is tested like a number: `Red` in a list `Red` `0`, `Blue` `1` gives `RELOP_EQ` `0`. In the run the index property was a `PS_PUBLIC_STRINGS` name.
* **Several values.** Text, and the names of a list's values, can be several, separated by `;`. Each gives a test, and the tests are joined with `RES_OR`. Text is used as typed, with its spaces. Spaces before a value's name are skipped.
* **Values that aren't accepted.** The Advanced dialog shows a message at OK and stays open:
  * for a name that matches none of the values, "Invalid property value(s): not allowed for the property";
  * for a ticked text or list left empty, "Invalid property value(s): field must be filled in".

  A ticked number starts at `0`.
* **Numbers** are converted from the text typed with OLE Automation's `VariantChangeType`.
* **Decimals.** The test is wrapped in a `RES_COMMENT` with two properties: the property itself, holding the value typed, and the comparison choice (`0x68030003`: `0` Less Than, `1` Equal To, `2` Greater Than).
  * Equal To is a `RES_AND` of `RELOP_GT` a lower limit and `RELOP_LT` an upper one.
  * For `PT_DOUBLE` the limits are the value less and plus 0.00005% of its size.
  * For `PT_FLOAT` they are the value times 0.9999995 and times 1.0000005, rounded to single precision. For a negative value these are the wrong way round, so Equal To a negative `PT_FLOAT` value matches nothing.
  * Equal To 0 matches nothing for either type.
* **Several properties.** With one property set, the comment holds that property's `RES_AND`, and its "more than one" (`0x6001000B`) is false. With more, it holds a `RES_AND` of them, in the dialog's order, and "more than one" is true. A property that isn't set adds nothing.
* **Where.** The form properties come after the selected forms and before the other boxes. They are kept whatever "Show properties of" says.
* **From a library.** A text property defined by a form picked from a library was listed as a check box and a text box.
  * Ticking it and typing `Apollo` gave the comment (kind `4`, "more than one" false) around `RES_EXIST` and `RES_CONTENT` (`0x50001`) on the property.
  * A named property's tag is the ID the server gives its name in the mailbox.

**Outlook 2003** can test only a form's yes/no properties, dates and lists of values. A text or number property has a tick box but no box for its value, and OK refuses it when it is ticked ([Outlook bugs §100](OutlookBugs.md#100-outlook-2003s-advanced-dialog-has-no-boxes-for-a-forms-texts-and-numbers)).

## 6. Actions

The actions each check box of the Edit Rule dialog makes:

| Check box | Action |
|---|---|
| Alert with | `OP_DEFER_ACTION` with an alert ([below](#alerts-and-custom-actions)). |
| Delete | `OP_MOVE` to the mailbox's Deleted Items (`PR_IPM_WASTEBASKET_ENTRYID`, `0x35E30102`), with the action's flags set to `1`. In the Folder Assistant, `OP_DELETE`. |
| Move to, Copy to | `OP_MOVE`, `OP_COPY` |
| Forward | `OP_FORWARD`. Its flavor is the Method: `0` Standard, `3` Leave message intact, `4` Insert message as an attachment. The last two are offered only with Exchange 5.0 or later. |
| Reply with | `OP_REPLY`, naming the template ([below](#reply-templates)). |
| Custom | `OP_DEFER_ACTION` with a custom action ([below](#alerts-and-custom-actions)). |
| Return to Sender (Folder Assistant only) | `OP_BOUNCE` with code `38` (`0x26`), which MS-OXORULE gives as "The message delivery was denied for other reasons" |

The Edit Rule dialog of the Inbox and Out of Office Assistants never writes `OP_OOF_REPLY`, `OP_BOUNCE`, `OP_DELETE` or any type above it. The Out of Office Assistant writes `OP_OOF_REPLY` only for its AutoReply rule ([§7](#7-the-autoreply-rule)). The Folder Assistant writes `OP_BOUNCE` and `OP_DELETE`.

**Actions the dialog doesn't have.** Editing an Inbox Assistant rule that has `OP_DELETE` asks "This rule contains invalid actions. Do you wish to clear the actions?" The Out of Office Assistant asks the same for a rule with `OP_DELETE` or `OP_TAG`.

* The Out of Office Assistant asks only when the rule is opened in Edit Rule. Opening the window lists the rule and leaves it as it was.
* Yes clears the rule's actions, and Edit Rule opens with no action ticked. OK with none ticked says "The rule could not be edited. You must select one or more actions to be taken." With Delete then ticked, OK saved the rule with Delete's `OP_MOVE`.
* No doesn't open Edit Rule, and the rule is left as it was.

**Order.** With several boxes ticked, Copy to, Forward and Alert with gave `OP_COPY`, `OP_FORWARD` and `OP_DEFER_ACTION`, in that order. The order of the rule's text in the window is in [§10](#10-rule-descriptions).

**Alert Actions.** Alert with needs "Notify with the text" or a sound. Sound... opens an Open dialog for Wave Files (`*.WAV`), and Test plays the chosen file, asynchronously. OK in the Alert Actions dialog checks what was chosen:

* With neither, it says "You must take an alert action or press cancel".
* With Play ticked and no file, it says "The alert action could not be set. You have requested a sound alert. You must specify a .WAV file for a sound alert.", and the dialog stays open.

### Reply templates

Template... makes the template: an associated message in the Inbox, of class `IPM.Note.Rules.ReplyTemplate.Microsoft`. It is opened in Outlook's own message window, titled "Untitled - Message", where the user writes the subject and text. OK in Edit Rule refuses Reply with when there is no template: "The rule could not be added. You must create a reply template. In the Edit Rule dialog box, select Reply With and then choose Template."

* Closing the window asks "Do you want to save changes?", and Yes saves them.
* Outlook adds its `PidLidCurrentVersion` and `PidLidCurrentVersionName`: `3817` and `8.0` in Outlook 97, `5104` and `8.5` in Outlook 98.
* The rule's `OP_REPLY` names the template by its folder and message.

**The template's GUID isn't set.** The assistants never set the `OP_REPLY`'s ReplyTemplateGUID, which MS-OXORULE 2.2.5.1.2.2 says equals the template's `PR_REPLY_TEMPLATE_ID` (`0x65C20102`). What it holds depends on the version:

| Versions | The 16 bytes |
|---|---|
| Outlook 97–2000 | Whatever was in memory. It differs from window to window, and is sometimes all zeros. |
| Outlook 2002–Microsoft 365 | All zeros |

Opening the rule again and clicking OK writes the same bytes again ([Outlook bugs §31](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid)).

### Alerts and custom actions

Both are `OP_DEFER_ACTION`. The server can't do them, so it hands each matching message back to the client ([§8](#8-running-actions-on-the-client)). The action's data is text, ending in a NUL:

* **Alert:** `n`, then `T` or `F` for "Notify with the text", `=`, the length of the sound's file name printed in 6 characters, the file name, `;`, and the text. For example `nT=     8ding.wav;Hello`.
* **Custom:** `p=`, the length of the action's name printed in 8 characters, the name, `;`, and the action's command. For example `p=       8Print it;/copies=2`.

## 7. The AutoReply rule

The Out of Office Assistant keeps its "AutoReply only once to each sender" text as a rule of its own. The rule is saved like any other ([§3](#3-rule-properties)), with these parts:

* **No condition.** `PR_RULE_CONDITION` (`0x667900FD`) holds no restriction, which the Exchange client sends as the one byte `0xFF`, a restriction type MS-OXCDATA doesn't list.
* **One `OP_OOF_REPLY` action,** whose template is a message of class `IPM.Note.Rules.OofTemplate.Microsoft`.
* **State** `0xD` (`ST_ENABLED`, `ST_ONLY_WHEN_OOF` and `ST_KEEP_OOF_HIST`), sequence `50` and user flags `2`.

Running the assistant showed:

* **The state.** "I am currently Out of the Office" and OK set `PR_OOF_STATE` (`0x661D000B`) on the mailbox. "I am currently In the Office" and OK clear it. The window opens showing the state and the text.
* **The template** is an associated message in the Inbox, and the text is its `PR_BODY` (`0x1000001E`). `OP_OOF_REPLY` names the template by its folder, the Inbox, and its message, with a GUID of all zeros.
* **When the rule is saved.**
  * "I am currently Out of the Office" with no text still saves the AutoReply rule in Outlook 97 to 2002, with a template whose `PR_BODY` is empty. Outlook 2003 and later save no AutoReply rule, and remove one that is there.
  * Text typed while "I am currently In the Office" is selected is saved in the same way, and `PR_OOF_STATE` stays clear.
  * Changing the text writes the new text to the same template. The rule isn't added again.
  * Going back to "In the Office" leaves the AutoReply rule and the template.
* **Other rules.** A rule added in the window, such as "Hello" in Subject with Delete, has sequence `100` and state `0x15` (`ST_ENABLED`, `ST_ONLY_WHEN_OOF` and `ST_EXIT_LEVEL`). With both the AutoReply text and a rule, the AutoReply rule is `50` and the rule `100`.

**At logon.** When Outlook 97 to 2003 log on and the mailbox's `PR_OOF_STATE` is set, the extension asks "Out of Office is currently on.  Would you like to turn it off?" (two spaces after the full stop). Yes clears `PR_OOF_STATE`, and No leaves it set.

## 8. Running actions on the client

When a rule's action needs the client, Exchange puts a *deferred action message* in the mailbox's Deferred Action Folder. In Outlook 97 to 2003 the assistants' extension runs it. From Outlook 2007 Outlook itself does, in the same way as its own rules' messages, with some differences ([below](#from-outlook-2007)).

The extension reads that folder with ten columns:

* `PR_MESSAGE_CLASS` (`0x001A001E`)
* `PR_DAM_ORIGINAL_ENTRYID` (`0x66460102`)
* `PR_ENTRYID` (`0x0FFF0102`)
* `PR_RULE_FOLDER_ENTRYID` (`0x66510102`)
* `PR_RULE_ID` (`0x66740014`)
* `PR_RULE_ERROR` (`0x66480003`)
* `PR_RULE_PROVIDER` (`0x6681001E`)
* `PR_DAM_BACK_PATCHED` (`0x6647000B`)
* `PR_CREATION_TIME` (`0x30070040`)
* `PR_RULE_IDS` (`0x66750102`)

**Starting.** When Outlook starts the extension, the extension looks through the profile's stores for the Exchange mailbox: the store whose `PR_MDB_PROVIDER` (`0x34140102`) is Exchange's private store. It opens the mailbox and its Deferred Action Folder (`PR_IPM_DAF_ENTRYID`, `0x661F0102`). It also watches the profile's stores table.

* **Outlook 2003 in Cached Exchange Mode** (`0x580` in `PR_PROFILE_CONFIG_FLAGS`, `0x66010003`) doesn't open the folder here. Outlook itself then looks for a function `ScProcessDAMsInCachedMode` in `OUTEX.DLL`, which the file doesn't have. So the messages stay in the folder, and their actions aren't run.

**Another user's mailbox.** Opening another user's Inbox (File, Open, Exchange Server Folder in Outlook 97; File, Open, Other User's Folder in Outlook 98 and 2000) logs on to that mailbox, but the extension doesn't watch its Deferred Action Folder. This was run in Outlook 97, 98 and 2000, with Lee's Inbox shared with Kim for reading:

* Kim's alert rule, moved to Lee's Inbox, left a deferred action message in Lee's Deferred Action Folder when mail reached Lee, though its provider named Kim's profile. The message stayed, and New Items of Interest didn't appear.
* In Lee's window, Outlook 97 and 98 have the Inbox Assistant in the Tools menu. It showed Kim's own Inbox rules, not Lee's.

**Store changes.** The extension keeps a list of the profile's stores. It updates the list when the stores table reports a row added, removed or changed (`TABLE_ROW_ADDED`, `TABLE_ROW_DELETED`, `TABLE_ROW_MODIFIED`), and ignores other events, such as `TABLE_CHANGED`. After a change to the mailbox or to the default store, the extension works out again whether only back-patched messages are handled (below).

* When the mailbox is removed, its Deferred Action Folder is no longer handled.
* When it is added again, its folder is read again as at start-up: one message every 0.75 seconds, and alerts make no sound.
* When the mailbox stops being the default store, only its entry in the list changes.
* Personal folders added as the default store are listed, but not handled as a mailbox.

**When messages are handled.**

* At start-up the whole folder is read slowly: one message every 0.75 seconds, reading 50 rows at a time. Alerts found this way make no sound.
* When the folder's table reports `TABLE_ROW_ADDED`, the new message is handled at once.
* When it reports `TABLE_CHANGED` or `TABLE_RELOAD`, the whole folder is read again, at once.
* `TABLE_ROW_MODIFIED` is ignored, except when only back-patched messages are handled (below).
* A notification whose row doesn't have exactly the ten columns is ignored.
* A message that lacks one of the ten properties still has all ten columns, with an error in that property's column. Its row is handled and the message deleted. Its alert sounds without `PR_CREATION_TIME`, but not without `PR_RULE_IDS` or `PR_MESSAGE_CLASS`.

**Only back-patched messages.** In some profiles, only messages whose `PR_DAM_BACK_PATCHED` is true are handled. These are the profiles that download mail (`TRANSPORT_DOWNLOAD` in `PR_PROFILE_TRANSPORT_FLAGS` (`0x66050003`) of the global profile section) and whose default store isn't the mailbox.

* The other messages are left in the folder. `TABLE_ROW_MODIFIED` is then handled too, so a message is handled once it has been back-patched. The Exchange transport has the message back-patched when it copies the message it is about to the default store ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).
* `OP_MOVE` isn't done: its message is just deleted. `OP_COPY` and the other actions are done as usual.

In any other profile, `PR_DAM_BACK_PATCHED` makes no difference.

**Whose messages.** A message belongs to this profile only when its `PR_RULE_PROVIDER` is an assistant's provider name ([§2](#2-which-rules-belong-to-which-assistant)), followed by nothing or by this profile's GUID. Its class decides what happens:

| Class | What happens |
|---|---|
| `IPC.Microsoft Exchange 4.0.Deferred Action` | The actions in `PR_CLIENT_ACTIONS` (`0x66450102`) are run, one by one. Then the message is deleted, even if the original message couldn't be opened. |
| `IPC.Microsoft Exchange 4.0.Deferred Error` | The rule (`PR_RULE_ID`) is listed in Rules in Error with the error in `PR_RULE_ERROR` ([§9](#9-rules-in-error)). Then the message is deleted. The rule itself isn't changed. |
| anything else | Left alone. |

Other messages, such as Outlook's own (`RuleOrganizer`), are left alone, apart from another profile's old ones (below).

**What each action does:**

* **`OP_MOVE`, `OP_COPY`.** The target store is opened. A new message is made in the folder, and the original message (`PR_DAM_ORIGINAL_ENTRYID`) is copied into it.
  * The copy's `PR_MESSAGE_FLAGS` (`0x0E070003`) are the original's without `MSGFLAG_NRN_PENDING` (`0x200`). `MSGFLAG_RN_PENDING` (`0x100`) is kept. In a run, a downloaded message with flags `0x303` gave a copy in Personal Folders with `0x101`: Personal Folders clear `MSGFLAG_UNMODIFIED` in every message they save.
  * For a move, the original's read receipt is cleared (`SetReadFlag` with `CLEAR_NRN_PENDING`), and the original is deleted from its folder (`PR_PARENT_ENTRYID`, `0x0E090102`).
* **Alert** (`n`). The original message's sender (`PR_SENDER_NAME`, `0x0C1A001E`), subject and received time (`PR_MESSAGE_DELIVERY_TIME`, `0x0E060040`) are read.
  * If the data names a sound file, it is played with `sndPlaySound`, asynchronously, unless the message was found by the start-up read or `winmm.dll` reports no version (`mmsystemGetVersion` gives `0`).
  * With `T`, the message is added to New Items of Interest ([below](#new-items-of-interest)). Each alert adds an item, even for a message that is listed already.
  * If the original can't be opened, the alert is skipped, and that isn't an error.
* **Custom action** (`p`). The name is looked up in the registry key `HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Exchange\Client\Custom Actions`, which is also where Outlook 97 finds its custom actions. A name that isn't registered is an error. The DLL is loaded and called through the same interface Outlook 97 uses ([0x013F](Elements/0x013F.md#the-custom-action-interface)):
  1. Install with context `2`;
  2. then Command with the text after the `;` and the original message's entry ID;
  3. then QueryRelease.
* **Any other action type** is an error.

**Errors.** When an action fails, the rule it came from (`PR_RULE_ID`) is found in the rules table and given `ST_ERROR`, which is saved at once as a `ROW_MODIFY`. The rule is then listed in Rules in Error with "Failed to perform client side action" ([§9](#9-rules-in-error)).

**Another profile's old messages.** A deferred action message for another profile (an assistant's provider with a different GUID) is normally left for that profile. But during a whole-folder read, if its `PR_CREATION_TIME` is no later than 60 days ago, the assistant gives up on that profile:

* It opens the rules of the folder in `PR_RULE_FOLDER_ENTRYID`.
* It turns off (clears `ST_ENABLED` in) each rule whose ID is listed in `PR_RULE_IDS`, whatever that rule's provider, and saves.
* It deletes the deferred action message.

"60 days ago" is 1,440 hours before the local time when the extension started watching the folder. Outlook 97 works out the same limit for its own deferred action messages, with the same code ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

Newer messages are left alone, and so are other providers'. A message that arrives later (`TABLE_ROW_ADDED`) isn't part of a whole-folder read, so it is left too.

### From Outlook 2007

Outlook 2007 and later run the assistants' deferred action messages themselves, so the extension's two windows are gone. They differ from the extension in these ways:

| | Outlook 97–2003 | Outlook 2007–Microsoft 365 |
|---|---|---|
| An alert's window | New Items of Interest | Outlook's own alert window ([0x0130](Elements/0x0130.md)) |
| An alert's sound | Played for each alert | Not played again within ten seconds |
| An alert whose sound file can't be played | The message is listed, and the rule isn't marked | The message isn't listed, and the rule gets `ST_ERROR` |
| After an action fails | The message's other actions aren't run | They are still run |
| What the user sees of a failed action | "Failed to perform client side action" in Rules in Error | Nothing. The rule gets `ST_ERROR` |
| A deferred error message | Listed in the extension's Rules in Error | Listed in Outlook's own Rules in Error window |
| Another profile's message that is 60 days old | The rules it names are turned off, and the message is deleted | The message is deleted, and the rules are left on |
| A provider with fewer than 32 characters after the assistant's name | Another profile's | This profile's |

Two actions also differ between these later versions:

* **Custom actions.** Outlook 2007 and 2010 run them as the extension does. Outlook 2013 and later leave them out, without an error.
* **A copy to a folder that is gone.** Outlook 2007, 2010 and 2013 add a line to Outlook's own Rules in Error window: "Cannot find destination folder. The folder may be deleted or in a PST Outlook cannot open." Only Outlook 2007 also marks the rule. Outlook 2016 and later weren't run.

### New Items of Interest

In Outlook 97 to 2003, an alert with `T` adds the message to New Items of Interest and shows the window in front of the others:

* Each item holds the sender, subject and received date. The sender and subject are cut to fit their columns, ending with `...`.
* The newest item is selected. The box above the list shows the selected item's alert text.
* Read opens the selected message in its form. In Outlook 2000 to 2003 it asks Outlook's object model for the item (`NameSpace.GetItemFromID`). In Outlook 97 and 98 it hands the message to the Exchange client's shared code (`wmsui32.dll`), which loads the form for its `PR_MESSAGE_CLASS` (`IMAPIFormMgr::LoadForm`) and opens it (`IMAPIForm::DoVerb` with verb `0`).
  * If there is no form for the class, the form for `IPM` is tried. If that fails too, "The action could not be completed." is shown.
  * The item stays in the list in every case.
* Close hides the window and empties the list.
* The extension watches each listed message. When the message is deleted or moved, its item leaves the list.

## 9. Rules in Error

Rules in Error is a window of the extension in Outlook 97 to 2003. It lists the rules that failed: those with a deferred error message from the server, and those whose action on the client failed ([§8](#8-running-actions-on-the-client)). It is shown when a rule is added.

Both kinds were seen by running Outlook 97 with the CD's Exchange client:

* One rule had a custom action that isn't registered.
* The other moved mail to a folder of the mailbox that doesn't exist, so the server wrote a deferred error message (`PR_RULE_ERROR` (`0x66480003`) `6`).

Both rules were listed, with the newer selected. An alert was run in the same way, and its message was listed in New Items of Interest.

How the list works:

* Each rule is listed once, by its description ([§10](#10-rule-descriptions)). If it is listed already, the new error is dropped and the first one kept.
* The newest rule is selected, and the Error box shows the text of its error.
* A rule that isn't in its folder's rules table isn't listed.

The texts match the server's error codes (`PR_RULE_ERROR`), plus one of the assistants' own:

| Code | Text |
|---|---|
| `1` `RULE_ERR_UNKNOWN` | Unknown Cause |
| `2` `RULE_ERR_LOAD` | Unable to load folder rules |
| `3` `RULE_ERR_DELIVERY` | Unable to deliver message to inbox |
| `4` `RULE_ERR_PARSING` | Corrupted Rule |
| `5` `RULE_ERR_CREATE_DAE` | Problems arose while attempting to create an error |
| `6` `RULE_ERR_NO_FOLDER` | Folder to move/copy to does not exist |
| `7` `RULE_ERR_NO_RIGHTS` | Access denied when trying to copy message into folder |
| `8` `RULE_ERR_CREATE_DAM` | Error while creating a deferred action |
| `9` `RULE_ERR_NO_SENDAS` | Not able to 'Send As' from a reply template |
| `10` `RULE_ERR_NO_TEMPLATE` | Unable to locate reply template |
| `11` `RULE_ERR_EXECUTION` | Unable to execute server side rule |
| `12` `RULE_ERR_QUOTA_EXCEEDED` | Maximum submission quota exceeded |
| `13` `RULE_ERR_TOO_MANY_RECIPS` | Number of recipients exceeds maximum specified by administrator |
| `14` | Failed to perform client side action ([§8](#8-running-actions-on-the-client)) |

A code of `15` shows "Changed", the next string, though the assistants never record it. Any other code shows an empty Error box. Windows looks at the low 16 bits of a code only, so `0x80000001` shows the text of `1`.

The buttons:

| Button | What it does |
|---|---|
| Edit Rule | Opens the Edit Rule dialog ([§1](#1-the-assistants-and-their-dialogs)) for the selected rule. |
| Delete Rule | Asks "Are you sure you wish to delete the rule?". Yes deletes the rule from the server (`ROW_REMOVE`) and from the list. |
| Close | Hides the window and empties the list. |
| Help | Opens Help. |

## 10. Rule descriptions

The rule list shows each rule's condition as a short text. Each part of the condition adds a piece, and the pieces are joined with `; `:

| Condition | Text |
|---|---|
| Subject, Message body | `SUBJECT:hello`, `BODY:text` |
| From, Sent To | `FROM:` or `TO:` and the names, joined with `;`, for example `FROM:Someone;Boss` |
| Sent directly to me, Copied (Cc) to me | `Sent Directly to Me`, `Copied to Me` in the Inbox and Out of Office Assistants. `Sent Directly to Folder`, `(CC) to Folder` in the Folder Assistant. |
| Only items that do not match | `NOT:` before the rest |
| At least, At most | `SIZE: >=5K`, `SIZE: <5K`. "At most" shows `<` although the test is `RELOP_LE`. |
| Only unread items | `UNREAD` |
| Only items with attachments | `W/ATTS` |
| Importance, Sensitivity | `IMPORTANCE:High`, `SENSITIVITY:Confidential` |
| Selected forms | `FORM:` and the forms' name, such as `FORM:Expense`. A longer name is cut (below). |
| Form properties | The property's name, then `=` and the text or Yes or No (`Author=Smith`, `Done=Yes`), or a space, the choice and the value (`Pages Less Than 12`, `Due After 3/15/97`) |

The parts of a text with a list of values are joined with `; `, so `Red; Green` shows as `Red;  Green`.

A forms' name of 10 characters or more is cut to its first 10, after `FORMS:` instead: `FORMS:Vacation R`. `...` follows the cut name only once another text has been shortened to fit its place in this session, such as a Move or Copy folder in the Edit Rule dialog. From Outlook 2003 that happens only if the first text to be shortened was in a dialog and not in the rule list.

For example, a rule with a subject, a sender and "Sent directly to me" shows `SUBJECT:hello; FROM:Someone; Sent Directly to Me`.

The actions are shown in the same way:

| Action | Text |
|---|---|
| Alert | `ALERT:` and, when there is a sound, `Sound`, then the alert's text after `, `: `ALERT:Sound, Hello`, `ALERT:Sound`, `ALERT:Hello`. With neither, `ALERT:`. |
| Delete | `DELETE`, whether it is a move to Deleted Items or `OP_DELETE` |
| Move to, Copy to | `MOVE TO:` or `COPY TO:` and the folder's name (`PR_DISPLAY_NAME`, `0x3001001E`), or the store's name when the folder is the top of the store's folders (`PR_IPM_SUBTREE_ENTRYID`, `0x35E00102`) |
| Forward | `FORWARD TO:` and the names, joined with `;`, whatever the method |
| Reply with | `REPLY` |
| Custom | `CUSTOM:` and the action's name |
| Return to Sender | `RETURN TO SENDER` |
| Do not process subsequent rules | nothing |

They are joined with `; ` in this order: `REPLY; CUSTOM:Act; COPY TO:Archive; MOVE TO:Archive; FORWARD TO:Someone; ALERT:Sound, T; RETURN TO SENDER; DELETE`.

## 11. The delegate rule

Outlook's Delegate Access extension (`DLGSETP.DLL`) lets the user name delegates. It isn't one of the assistants, but it keeps a rule in the same rules table. Its settings are on the Delegates page of Tools, Options in Outlook 97 to 2007, and in a Delegates dialog from Outlook 2010 (File, Account Settings, Delegate Access). Both are called the page here.

It was run in Outlook 97 to Microsoft 365 ([what differs](#differences-between-versions-of-the-delegates-page)).

**The page.** Add... picks names from the address book ("Add Delegates"). Each new delegate then gets the Delegate Permissions dialog:

* a role for each of Calendar, Tasks, Inbox, Contacts, Notes and Journal: None, Reviewer (can read items), Author (can read and create items), Editor (can read, create, and modify items) or Custom;
* "Delegate receives copies of meeting-related messages sent to me";
* "Automatically send a message to delegate summarizing these permissions".

A new delegate starts with Editor on Calendar and Tasks, None on the rest, and the first box ticked. That box needs the Editor or Custom role for the Calendar. Another role clears and disables it, and going back to Editor enables it without ticking it.

The page itself has Remove, Permissions..., Properties... and "Send meeting requests and responses only to my delegates, not to me".

* **Permissions...** opens Delegate Permissions ("Delegate Permissions: " and the name) for the selected delegate, with the roles as saved. A change is saved with the page.
* **Properties...** shows the delegate's details from the address book. With Exchange, the address book builds them from the server's display template for a mail user (MS-OXOABKT), one tab for each of its tabbed pages. The fields are read-only.
* **A hidden box** reads "This account represents a conference room or other resource (hidden because direct scheduling with Outlook isn't supported)". It is never shown.
  * The box is ticked when `PidTagScheduleInfoResourceType` (`0x68410003`) is `1`.
  * With the property set to `1` before Outlook started, the page opened with the box ticked, still hidden, and OK kept `1`. With the box cleared by a click sent to it, OK wrote `0`.

**Saving.** OK writes four things, and may send a message.

* **Permissions.** The permissions table (`PR_ACL_TABLE`, `0x3FE0000D`) of each of the six folders is written again with the delegates' rights. A removed delegate is left out. The Freebusy Data folder gets the Calendar's rights, with some of them raised to Editor ([below](#differences-between-versions-of-the-delegates-page)).

  | Role | `PidTagMemberRights` (`0x66730003`) |
  |---|---|
  | None | `0` |
  | Reviewer | `0x1` (ReadAny) |
  | Author | `0x1B` (ReadAny, Create, EditOwned, DeleteOwned) |
  | Editor | `0x7B` (Author's, with EditAny and DeleteAny) |

  None of them has FolderVisible (`0x400`). Custom keeps the rights that a saved delegate had. For a new delegate it writes `0xFFFFFFFF`, which is every right ([Outlook bugs §101](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right)).
* **The delegates.** The user's `PR_EMS_AB_PUBLIC_DELEGATES` (`0x8015000D`) in the address book lists the delegates: the people who may send on the user's behalf. Added delegates are copied into it (`IABContainer::CopyEntries`), and removed ones deleted from it (`DeleteEntries`). The page lists the delegates from it when it opens.
* **The rule.** The Inbox's rules are written with one `IExchangeModifyTable::ModifyTable` with `ROWLIST_REPLACE`.
  * It holds every rule the page read when it opened, other providers' rules included, as `ROW_ADD`s, with the delegate rule added, changed or left out. So the other rules are kept, but the server gives each a new `PR_RULE_ID`.
* **The free/busy settings** go in the Freebusy Data folder's message (`IPM.Microsoft.ScheduleData.FreeBusy`):
  * `PidTagScheduleInfoDelegateNames` (`0x6844101E`) and `PidTagScheduleInfoDelegateEntryIds` (`0x68451102`) get the delegates' names and entry IDs.
  * `PidTagScheduleInfoDelegatorWantsCopy` (`0x6842000B`) is false when "Send meeting requests and responses only to my delegates, not to me" is ticked, and true otherwise.
  * In the runs, `PidTagScheduleInfoDontMailDelegates` (`0x6843000B`) was true and `PidTagScheduleInfoResourceType` was `0`.
* **The summary message.** With "Automatically send a message to delegate summarizing these permissions" ticked, OK sends the delegate a message. Its subject is "You have been designated as a delegate for" and the user's name. The body:
  * says the message was sent automatically, and that the delegate can now send on the user's behalf;
  * has one line for each of the six folders, giving its role (for example "Calendar:" and "Editor (can read, create, and modify items)");
  * says how to open the folders;
  * in the run, where "Delegate receives copies" was ticked, it ends by saying that the delegate will get copies of meeting requests.

  The message is written in the Outbox, addressed to the delegate (`PR_RECIPIENT_TYPE` (`0x0C150003`) `MAPI_TO`, with the properties `PrepareRecips` gives), and submitted. It has no `PidTagDeleteAfterSubmit` (`0x0E01000B`). MS-OXOMSG says a server then copies it to Sent Items and leaves it in the Outbox, and that is what happened in the run.

**The rule's properties:**

| Property | Value |
|---|---|
| `PR_RULE_PROVIDER` (`0x6681001E`) | `Schedule+ EMS Interface` |
| `PR_RULE_SEQUENCE` (`0x66760003`) | `0` |
| `PR_RULE_STATE` (`0x66770003`) | `ST_ENABLED` |
| `PR_RULE_LEVEL` (`0x66830003`) | `0` |
| `PR_RULE_CONDITION` (`0x667900FD`) | A `RES_AND` of three tests, below. |
| `PR_RULE_ACTIONS` (`0x668000FE`) | One `OP_DELEGATE` naming every delegate whose "receives copies" box is ticked. "Send meeting requests and responses only to my delegates, not to me" adds `OP_DELETE` after it. |

The condition's three tests are:

* `PR_MESSAGE_CLASS` (`0x001A001E`) starts with `IPM.Schedule.Meeting` (`RES_CONTENT`, `FL_PREFIX`);
* `PidTagDelegatedByRule` (`0x3FE3000B`) isn't there (`RES_NOT` of `RES_EXIST`);
* either `PR_SENSITIVITY` (`0x00360003`) isn't there or it isn't `2`, Private (`RES_OR` of `RES_NOT` `RES_EXIST` and `RELOP_NE`).

The rule has no `PR_RULE_PROVIDER_DATA` (`0x66840102`), and in Outlook 97 no `PR_RULE_NAME` (`0x6682001E`). When no delegate has "receives copies" ticked, there is no delegate rule.

Each delegate in the `OP_DELEGATE` is a recipient block. Two delegates make one `OP_DELEGATE` with two blocks. Each block has 11 properties, which are what the address book's `PrepareRecips` gives for the seven properties the page asks for:

| Property | Value |
|---|---|
| `PR_ENTRYID` (`0x0FFF0102`) | the delegate's entry ID in the address book |
| `PR_DISPLAY_NAME` (`0x3001001E`) | the delegate's display name |
| `PR_OBJECT_TYPE` (`0x0FFE0003`) | `6`, a mail user |
| `PR_DISPLAY_TYPE` (`0x39000003`) | `0` |
| `PR_TRANSMITABLE_DISPLAY_NAME` (`0x3A20001E`) | the delegate's display name |
| `PR_EMAIL_ADDRESS` (`0x3003001E`) | the delegate's Exchange DN |
| `PR_ADDRTYPE` (`0x3002001E`) | `EX` |
| `PR_SMTP_ADDRESS` (`0x39FE001E`) | the delegate's SMTP address |
| `PR_SEND_INTERNET_ENCODING` (`0x3A710003`) | `0` |
| `PR_SEARCH_KEY` (`0x300B0102`) | `EX:` and the DN in capitals |
| `PR_RECIPIENT_TYPE` (`0x0C150003`) | `MAPI_TO` |

**Finding its rule.** The page finds its rule again by `PR_RULE_PROVIDER` and an empty `PR_RULE_NAME`, although Outlook 97 saves no name. Removing a delegate then rewrites the rule without them. MS-OXORULE leaves a missing property's value to the server ("a default value or an error"). **[Inferred]** Exchange 5.0 returned an empty name for a rule saved without one, since the page needs one to find its rule.

The runs covered:

* one delegate, two delegates, and removing one;
* the two meeting options;
* the page opened again;
* the summary message;
* Permissions... and Properties....

### Differences between versions of the Delegates page

**The dialogs.**

| What differs | Versions |
|---|---|
| Delegate Permissions has "Delegate can see my private items". It starts cleared, and OK writes `PidTagDelegateFlags` (`0x686B1003`) with a number for each delegate, `1` when ticked. | Outlook 2000 and later |
| The Journal has no role, and its permissions aren't written. | Outlook 2013 and later |
| The hidden resource box is disabled too, so it can't be cleared. | Outlook 98 and later |
| `PidTagScheduleInfoResourceType` is neither read nor written. | Outlook 2013 and later |
| A box "Delegate can create and modify meeting workspaces for me" is there, but hidden. In Microsoft 365 a "Learn more" link opens a web page. | Outlook 2003 and later |

**The rights.** From Outlook 2013, Reviewer, Author and Editor of the Calendar also get `0x1800` (free/busy times and details), and None is `0x800` (free/busy times). The Freebusy Data folder gets:

| Versions | Rights on the Freebusy Data folder |
|---|---|
| Outlook 97–2003 | The Calendar's, but Editor (`0x7B`) for an Author |
| Outlook 2007 and 2010 | The Calendar's, but Editor for an Author or a Reviewer |
| Outlook 2013–Microsoft 365 | Editor for a Reviewer, Author or Editor, and none for None |

**The free/busy settings.**

| Property | Outlook 97–2003 | Outlook 2007–Microsoft 365 |
|---|---|---|
| The delegates' names | `PidTagScheduleInfoDelegateNames` (`0x6844101E`) | `PidTagScheduleInfoDelegateNamesW` (`0x684A101E`) |
| `PidTagScheduleInfoDontMailDelegates` (`0x6843000B`) | true | false |
| `PidTagScheduleInfoDelegatorWantsInfo` (`0x684B000B`) | Not written | true |

**The rule.** Outlook 98 and later write `PR_RULE_NAME` as an empty text, and find the rule again by it. When no delegate gets copies, Outlook 98 can show an error although nothing is wrong ([Outlook bugs §102](OutlookBugs.md#102-outlook-98-says-it-cant-forward-meeting-messages-when-nothing-is-wrong)).

**The summary message** calls the program Microsoft Office Outlook in Outlook 2003 and 2007. From Outlook 2007 it ends with a sentence on Meeting Workspaces.

### Copies that the sender sends

**Sending to someone with delegates.** When Outlook 97 sends a meeting request, it can send the recipient's delegates their own copies, but only for a sender whose address type isn't `EX`:

* Outlook checks the address type it holds for the sender. With `EX` it does nothing more, and leaves the delegates to the recipient's delegate rule.
* With any other address type, it reads each recipient's free/busy message in the public folders, and takes from it the four delegate properties that the Delegates page writes: the names, the entry IDs, `PidTagScheduleInfoDelegatorWantsCopy` and `PidTagScheduleInfoDontMailDelegates`.
  * MS-OXOPFFB says where that message is: in SCHEDULE+ FREE BUSY, the folder `EX:` and the recipient's address up to `/cn`, with the subject `USER-` and the address from `/cn`, in capitals.
* When the message lists delegates and `PidTagScheduleInfoDontMailDelegates` is false, Outlook sends them a copy of the request. The copy is a new message to the delegates (`PR_RECIPIENT_TYPE` `MAPI_TO`). It has `PR_DELETE_AFTER_SUBMIT` (`0x0E01000B`) true, and the recipient as received representing:

  | Property | Value |
  |---|---|
  | `PR_RCVD_REPRESENTING_ENTRYID` (`0x00430102`) | the recipient's entry ID |
  | `PR_RCVD_REPRESENTING_NAME` (`0x0044001E`) | the recipient's display name |
  | `PR_RCVD_REPRESENTING_SEARCH_KEY` (`0x00520102`) | `EX:` and the recipient's address in capitals |
  | `PR_RCVD_REPRESENTING_ADDRTYPE` (`0x0077001E`), `PR_RCVD_REPRESENTING_EMAIL_ADDRESS` (`0x0078001E`) | `EX` and the recipient's address, which Outlook sets but the CD's Exchange client doesn't send to the server |

  The CD's Exchange client also gives the copy `PidTagSentMailSvrEID` (`0x674000FB`), so a copy of it lands in the sender's Sent Items before it leaves the Outbox (MS-OXOMSG).
* With `PidTagScheduleInfoDontMailDelegates` true, Outlook sends nothing more. MS-OXODLGT has every client set it true, and the Delegates page does.
* Outlook 97's own free/busy message in the public folders has no delegate information. When Kim's Outlook 97 published it, it had only `PidTagScheduleInfoResourceType` `0` and `PidTagGatewayNeedsToRefresh` (`0x6846000B`) true. The delegates stay in the Freebusy Data folder's message. So between Outlook 97 users this copy is never sent.

This was run with the CD's Exchange client. Sam sent Kim a request, and Kim's free/busy message in the public folders listed Lee. Sam's address type is `EX`, so the run made the address-type check fail, as it would for another address type. Both values of `PidTagScheduleInfoDontMailDelegates` were run.

## 12. On the server

The server, not the assistants, runs these rules, and MS-OXORULE says what a server does with each action. This section says what happened when the rules were run on a server written from MS-OXORULE, with mail sent to the mailbox or public folder once Outlook 97 had saved them.

Unless the text names other versions, these runs were made with Outlook 97. Outlook opens the mailbox only of a server that is new enough:

| Versions | Oldest Exchange server |
|---|---|
| Outlook 97–2003 | Exchange 5.0 |
| Outlook 2007 | Exchange 2000 (6.0.4417) |
| Outlook 2010 | Exchange 2003 (6.5.6944.3) |
| Outlook 2013 | Exchange 2007 (8.0) |
| Outlook 2016–Microsoft 365 | Exchange 2010 (14.0) |

### Replies and reports

**Replies.** MS-OXORULE makes a reply from the template's properties, sent to the message's sender and the template's recipients.

* **The sender.** MS-OXOMSG sets the sender of a message the server sends. It is the mailbox owner, or, from a public folder, the folder as represented sender and no actual sender.
* **A stock reply** (flavor `2`). The text a server uses is its own: MS-OXORULE calls it "an implementation detail".
* **Suppressing replies.** MS-OXORULE says a server sends no AutoReply when the message's `PidTagAutoResponseSuppress` (`0x3FDF0003`) has `0x10`, and no other reply when it has `0x20`.

**Reply with.** `OP_REPLY` names its template in the form MS-OXORULE gives for a standard rule, so the server found it. The reply had the template's subject and text.

**AutoReply.** `OP_OOF_REPLY` names its template in the same form, and the server found it too. The template's class, `IPM.Note.Rules.OofTemplate.Microsoft`, is the class MS-OXORULE suggests for the reply itself.

* `ST_KEEP_OOF_HIST` is what makes it "only once to each sender". MS-OXORULE keeps a list of senders for such a rule: a sender is added whenever the rule's condition holds, even if no reply is sent. MS-OXCSTOR clears the lists whenever `PidTagOutOfOfficeState` (`0x661D000B`) is set.
* Each sender got one reply. A sender whose first message suppressed the reply got none for the second. Both got another after "In the Office", OK, "Out of the Office", OK.

**Opening the replies.** Both replies opened in the message form of Outlook 97, 98 and 2000, from the mailbox's owner, with the template's text. The AutoReply template has no subject, so its reply showed as "Untitled".

**Reports.** MS-OXORULE asks only for "a reply message to the sender detailing why". The server's report for Return to Sender was written in the form of MAPI's own non-delivery reports, as Outlook 97's MAPI writes them:

* They have the class `REPORT.IPM.Note.NDR` and the subject "Undeliverable: " and the original subject, and come from "System Administrator".
* They have one recipient row for each recipient not reached, with the reason in `PR_REPORT_TEXT` (`0x1001001E`), and hold the message as an embedded attachment.
* MAPI also copies the message's `PR_REPORT_TAG` (`0x00310102`) when it has one. Outlook 97, 98 and 2000 were run with a message to a fax number and only Internet Mail to send it.

**Return to Sender.** The item didn't stay in the public folder. The sender got a report whose one recipient row is the folder, with "The message delivery was denied for other reasons".

* Outlook 97, 98 and 2000 opened such a report in their report form: "Your message did not reach some or all of the intended recipients", with the original subject and the recipient not reached.
* A message that Outlook 97, 98 or 2000 sends has `PR_SUBJECT_PREFIX` (`0x003D001E`) and `PR_NORMALIZED_SUBJECT` (`0x0E1D001E`) but no `PR_SUBJECT` (`0x0037001E`). MS-OXCMSG makes `PidTagSubject` the two joined, and that is the report's original subject.

### The Folder Assistant's rules

MS-OXORULE 3.2.5.1 says the server runs a public folder's rules on a message posted to the folder. The Folder Assistant's rules were run on mail sent to a public folder's address:

* **Delete** removed the message, as MS-OXORULE 3.2.5.1 says the server must. The message's `PR_SENDER_SEARCH_KEY` (`0x0C1D0102`) was the sending mailbox owner's, which MS-OXOMSG 3.3.5.1.3.2 says the server sets on submission.
* **Return to Sender** took the message out of the folder and sent its sender the report "Undeliverable: hello" (MS-OXORULE 3.2.5.1; MS-OXOMSG 1.1, 2.2.1.60 and 2.2.2.1; MS-OXCMSG 2.2.1.46). It reached the sender's Inbox because a new mailbox's Receive folder table sends `Report.IPM` there (MS-OXCSTOR 3.2.3).
* **Forward**, with flavor `0`, kept the message in the folder, and one message reached the recipient (MS-OXORULE 3.2.5.1).
* **Reply with** kept the message and sent the sender one reply (MS-OXORULE 3.2.5.1 and 2.2.5.1.1).

### Posts in a moderated folder

The moderator rules run on posts in the folder, including Outlook 97's own (MS-OXORULE 3.2.5.1). Which posts they match comes from two Microsoft Knowledge Base articles: [Q182904](https://www.infania.net/misc/kbarchive/kb/182/Q182904/index.html), "XADM: How to Set Up a Moderated Public Folder", for Exchange 5.5, and [Q242269](https://www.infania.net/misc/kbarchive/kb/242/Q242269/index.html), for Outlook 97, 98 and 2000.

* **Someone else's post** matches the first rule. It is forwarded to the address in "Forward new items to", answered and deleted. Q182904 says a moderated folder "causes all items posted to the folder to be forwarded" for review.
* **A moderator's own post** doesn't match it. Q182904 says "When the owner or moderator posts to a moderated folder, a response is not generated!" The response is an action of the first rule. The article gives this for the folder's owner too, although the rule names only the moderators.
* **An item marked Private** isn't forwarded, so the moderators don't get it, but its sender still gets the response (Q242269). The server's event log has event 1066, which says that the action was canceled.

"Sent by a moderator" tests `PR_ACTIVE_USER_ENTRYID` (`0x66520102`), which Outlook 97 doesn't set when it posts ([§1](#moderated-folders)). The articles don't name the property or say what the server puts in it. MS-OXCDATA 2.12.9.1 says a restriction on a property that doesn't exist has an undefined result.

### Delegated meeting requests

**The delegate rule.** MS-OXORULE says `OP_DELEGATE` sends the message again with the user's `PidTagReceivedRepresenting*` properties and `PidTagDelegatedByRule` (`0x3FE3000B`). In the runs, Kim was the user and Lee the delegate.

* A meeting request for Kim reached Lee from Pat, with Kim as received representing.
* The rule's test of `PidTagDelegatedByRule` stops a delegated copy from being delegated again.
* A Private meeting request and an ordinary message weren't delegated.
* With "Send meeting requests and responses only to my delegates, not to me", `OP_DELETE` removed Kim's copy.

**Meeting requests from Outlook 97.** Sam's Outlook 97 sent Kim a meeting request through the server. Kim got it, and the delegate rule sent Lee a copy. Kim and Lee each opened theirs in Outlook's meeting form, "Planning - Meeting", with Sam Hill as organizer. The server's part in this:

* **`PidTagSearchKey`.** Outlook builds the meeting's `PidLidGlobalObjectId` from the appointment's `PidTagSearchKey` (`0x300B0102`). MS-OXCMSG lists that property on every message, and the client can't set it, so the server sets it. MS-OXCPRPT says only that it is unique and is copied with the object.
* **Properties without types.** Outlook asks for some of the message's properties without their types (`PtypUnspecified`). MS-OXCDATA then has the server answer in a flagged row, each value with its type before its flag.
* **Named properties.** The copies carry the request's named properties. The server keeps one map of named properties to IDs for its private database, which all three mailboxes are in.
  * Outlook asks for IDs on its own mailbox's logon and uses them on another mailbox's logon in the same database without asking again. MS-OXCPRPT doesn't say what the map belongs to.

Outlook 97 reads Windows' time zones from the registry to send a meeting request. Without them it says "Cannot send this meeting request. Out of memory or system resources."

**A delegate answering from their own Inbox.** Outlook 97 doesn't read a copy's received representing properties, and treats the copy as the delegate's own request:

* Lee answered the delegate rule's copy of the same request. The acceptance went to Sam from Lee alone, and the appointment went in Lee's Calendar.
* Left idle, Lee's Outlook also put this copy in Lee's own Calendar as tentative and not responded, as it does with any request it gets.

**A delegate answering in the user's Inbox.** Lee also answered the request in Kim's Inbox, opened with File, Open, Exchange Server Folder.

* Accepting asked "This meeting has been accepted and will be moved to your Calendar" with three choices: edit the response, send it now, or send none.
* Once sent, the acceptance went to Sam from Lee on behalf of Kim: `PR_SENDER_NAME` (`0x0C1A001E`) was "Lee Park" and `PR_SENT_REPRESENTING_NAME` (`0x0042001E`) "Kim Ellis". It went through Lee's own Outbox, with a copy in Lee's Sent Items.
* The appointment went in Kim's Calendar as busy and accepted, and the request left Kim's Inbox.

Kim had given Lee Editor on Inbox on the Delegates page, so Lee's rights there were `0x7B`, without FolderVisible. MS-OXCPERM says a client MUST set FolderVisible with ReadAny, and says what a server does when FolderVisible is set but not when it isn't. **[Inferred]** Exchange 5.0 let a delegate open a folder with ReadAny alone, since the page never sets FolderVisible.

**Responses and cancellations.** The delegate rule's condition takes any class starting with `IPM.Schedule.Meeting`, so it delegates these too.

* **A response.** Kim sent Sam a meeting request, "Review", and Sam accepted it. The acceptance (`IPM.Schedule.Meeting.Resp.Pos`) reached Kim, and the rule sent Lee a copy, with Kim as received representing and `PidTagDelegatedByRule` true.
  * Kim and Lee each opened theirs as "Accepted: Review - Meeting Response". Kim's form said "No attendees have declined.", and Lee's said "Unknown".
* **A cancellation.** Outlook 97 has no command to cancel a meeting. Sam deleted "Planning" from his Calendar, and Outlook asked whether to send a cancellation: "Send cancellation and delete meeting" or "Delete without sending a cancellation". Sam sent it.
  * Kim got the cancellation (`IPM.Schedule.Meeting.Canceled`), and the rule sent Lee a copy. Lee opened it as "Canceled: Planning - Meeting", with the time shown as Free. Sam's appointment went to his Deleted Items.
