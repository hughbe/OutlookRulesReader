# What has been checked

This document lists, version by version, what has been checked about Outlook's rules, and how. It is meant for finding gaps: anything marked "Not checked" hasn't been looked at yet. The words in the Checked column are explained in [Rules §1.5](Rules.md#15-conventions).

The details are in the documents each row links to. This document only says how far each one goes. In the sections on bugs, a number such as §31 is a section of [Outlook bugs](OutlookBugs.md).

## Contents

* [1. Outlook 97](#1-outlook-97)
  * [1.1 Reading and writing](#11-reading-and-writing)
  * [1.2 Where the rules are kept](#12-where-the-rules-are-kept)
  * [1.3 Running rules](#13-running-rules)
  * [1.4 The Exchange server](#14-the-exchange-server)
  * [1.5 The Inbox Assistant](#15-the-inbox-assistant)
  * [1.6 Making and editing rules](#16-making-and-editing-rules)
  * [1.7 The Rules Wizard window](#17-the-rules-wizard-window)
  * [1.8 How the Rules Wizard plugs into Outlook](#18-how-the-rules-wizard-plugs-into-outlook)
  * [1.9 Bugs](#19-bugs)
* [2. Outlook 98](#2-outlook-98)
  * [2.1 Reading and writing](#21-reading-and-writing)
  * [2.2 Where the rules are kept](#22-where-the-rules-are-kept)
  * [2.3 Making rules](#23-making-rules)
  * [2.4 The Rules Wizard window](#24-the-rules-wizard-window)
  * [2.5 Running rules](#25-running-rules)
  * [2.6 The Exchange server](#26-the-exchange-server)
  * [2.7 Bugs](#27-bugs)
* [3. Outlook 2000](#3-outlook-2000)
  * [3.1 Reading and writing](#31-reading-and-writing)
  * [3.2 Where the rules are kept](#32-where-the-rules-are-kept)
  * [3.3 Making rules](#33-making-rules)
  * [3.4 The Rules Wizard window](#34-the-rules-wizard-window)
  * [3.5 Running rules and the Exchange server](#35-running-rules-and-the-exchange-server)
  * [3.6 Bugs](#36-bugs)
* [4. Outlook 2002](#4-outlook-2002)
  * [4.1 Reading and writing](#41-reading-and-writing)
  * [4.2 Where the rules are kept](#42-where-the-rules-are-kept)
  * [4.3 Making and running rules](#43-making-and-running-rules)
  * [4.4 Bugs](#44-bugs)
* [5. Outlook 2003](#5-outlook-2003)
  * [5.1 Reading and writing](#51-reading-and-writing)
  * [5.2 Making and running rules](#52-making-and-running-rules)
  * [5.3 Bugs](#53-bugs)
* [6. Outlook 2007](#6-outlook-2007)
  * [6.1 Reading and writing](#61-reading-and-writing)
  * [6.2 Making and running rules](#62-making-and-running-rules)
  * [6.3 Bugs](#63-bugs)
* [7. Outlook 2010](#7-outlook-2010)
  * [7.1 Reading and writing](#71-reading-and-writing)
  * [7.2 Making and running rules](#72-making-and-running-rules)
  * [7.3 Bugs](#73-bugs)
* [8. Outlook 2013](#8-outlook-2013)
  * [8.1 Reading and writing](#81-reading-and-writing)
  * [8.2 Making and running rules](#82-making-and-running-rules)
  * [8.3 Bugs](#83-bugs)
* [9. Outlook 2016](#9-outlook-2016)
  * [9.1 Reading and writing](#91-reading-and-writing)
  * [9.2 Making and running rules](#92-making-and-running-rules)
  * [9.3 Bugs](#93-bugs)
* [10. Outlook 2019](#10-outlook-2019)
  * [10.1 Reading and writing](#101-reading-and-writing)
  * [10.2 Making and running rules](#102-making-and-running-rules)
  * [10.3 Bugs](#103-bugs)
* [11. Outlook 2021](#11-outlook-2021)
  * [11.1 Reading and writing](#111-reading-and-writing)
  * [11.2 Making and running rules](#112-making-and-running-rules)
  * [11.3 Bugs](#113-bugs)
* [12. Outlook 2024](#12-outlook-2024)
  * [12.1 Reading and writing](#121-reading-and-writing)
  * [12.2 Making and running rules](#122-making-and-running-rules)
  * [12.3 Bugs](#123-bugs)
* [13. Microsoft 365](#13-microsoft-365)
  * [13.1 Reading and writing](#131-reading-and-writing)
  * [13.2 Making and running rules](#132-making-and-running-rules)
  * [13.3 Bugs](#133-bugs)
* [14. Elements and parameters](#14-elements-and-parameters)

## 1. Outlook 97

Outlook 97's rules are in its Rules Wizard add-in, `RULESWIZ.DLL`. It was run in two ways ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)):

* with stand-ins for the parts of Outlook and Windows it calls;
* inside Outlook 97 itself, on Windows Messaging's own MAPI.

What the remaining stand-ins replace, such as Windows' Open dialog, wasn't seen.

### 1.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Its exports (G0) and its own copy (G1, version 970102) | Ran it | [Rules §3.1](Rules.md#31-generations) |
| The rules header | Ran it | [Rules §4](Rules.md#4-rulesheader) |
| Each rule's header, including the values Outlook 97 keeps as they are | Ran it | [Rules §5.1](Rules.md#51-ruleheader) |
| The element lists, NumberOfParameters and object tags | Ran it | [Rules §5.3](Rules.md#53-element) |
| The footer fields, and the stream versions that have each one | Ran it | [Rules §6](Rules.md#6-rulesfooter) |
| Every parameter layout: every Outlook 97 sample came back byte for byte | Ran it | [Rules §8](Rules.md#8-parameters) |
| The order Outlook 97 writes the elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Streams it can't read, and streams that end early | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Strings written on Japanese Windows (code page 932) and on code page 1252 | Ran it | [Rules §2.2](Rules.md#22-string) |

### 1.2 Where the rules are kept

| What | Checked | Where |
|---|---|---|
| The rules file in the Windows directory, and how its name is made from the profile's | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Reading the rules from the profile when there is no file | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Saving: deleting the file and writing it again | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| The rules' profile section, without which the file isn't read | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Saves that fail: a full disk, a read-only file, and a file another program has open | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Files Outlook 97 can't open or read when it starts: open in another program, partly locked, read-only, and empty | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| No save when Outlook 97 starts or exits | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| A profile name with double-byte characters, and the names MAPI refuses | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| A profile, or the rules' profile section, that the user can read but not write | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Saves and exports on a full disk on Windows 95 | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| Rules Outlook 97 makes itself | Not in this version | [Storage §2.1](Storage.md#21-by-version) |

### 1.3 Running rules

| What | Checked | Where |
|---|---|---|
| The three triggers: new mail, a message being sent, and deferred action messages | Ran it | [Running §1](Running.md#1-when-rules-run) |
| New mail collected and a message sent by Internet Mail, on Windows Messaging's own MAPI and spooler | Ran it | [Running §1](Running.md#1-when-rules-run) |
| The order of the rules, and when a run stops | Ran it | [Running §2](Running.md#2-processing-the-rules) |
| The test of each condition the wizard can make | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| The four conditions the wizard can't make (`0x00D4`, `0x00D5`, `0x00DA`, `0x00DB`), which Outlook 97 refuses to load, and "for each *message*" (`0x0064`) | Ran it | [Rules §7.6](Rules.md#76-identifiers-outside-the-tables) |
| Conditions that use the address book: the recipients, and how the user is recognised | Ran it | [Running §3](Running.md#3-condition-tests) |
| The conditions again inside Outlook 97, on Windows Messaging's own MAPI and mail collected by Internet Mail | Ran it | [Running §3](Running.md#3-condition-tests) |
| Each action, with Outlook's object model and message window stood in for | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| The actions again inside Outlook 97, with its own object model, on Windows Messaging's own MAPI and Internet Mail | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| The rules for sent mail inside Outlook 97, on a message sent by Internet Mail, and on one sent through the CD's Exchange client | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| Exceptions, the date span and several rules on one message, inside Outlook 97 on Windows Messaging's own MAPI | Ran it | [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) |
| A failing action inside Outlook 97 on Windows Messaging's own MAPI: Rules in Error, and what reaches the file | Ran it | [Running §5](Running.md#5-errors) |
| Deferred action messages with the CD's Exchange client: which it handles, every rule run with its conditions, back-patching, rescans | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| The conditions Internet Mail can't give, on mail delivered through the CD's Exchange client: flag, Out of Office class, categories, importance, sensitivity, sender and recipient search keys | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| Custom actions, loaded from their DLLs | Ran it | [`0x013F`](Elements/0x013F.md#the-custom-action-interface) |
| A failing action: RunError, Enabled and the Rules in Error window | Ran it | [Running §5](Running.md#5-errors) |
| Actions that fail on a full disk or with the Exchange server stopped, and the New Item Alert window's Open with the server stopped | Ran it | [Running §5](Running.md#5-errors) |
| "From" for an address without a search key, by the sender's name | Ran it | [`0x00CB`](Elements/0x00CB.md#running) |
| A category lost when the server can't be reached as the run saves the message | Ran it | [Running §5](Running.md#5-errors) |
| The New Item Alert window's Open for each kind of message, and for a message deleted from Personal Folders | Ran it | [`0x0130`](Elements/0x0130.md#running) |
| Rules files and server rules written on Windows 95 | Ran it | [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 1.4 The Exchange server

| What | Checked | Where |
|---|---|---|
| Which rules go to the server, and the warning for client-only rules | Ran it | [Server rules §1](ServerRules.md#1-which-rules-run-on-the-server) |
| Uploading: provider data, provider name, and recording the upload | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules) |
| Keeping the server up to date: ServerUpdateMode and ServerRulesOutOfDate | Ran it | [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements) |
| Client-only parts and deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| Reading the server's rules back, also with the CD's Exchange client | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back) |
| The client and server conflict check when the window opens, also with the CD's Exchange client | Ran it | [Server rules §6](ServerRules.md#6-client-and-server-rules-conflict) |
| Taking its rules off the server after a file it can't read | Ran it | [Storage §3](Storage.md#3-outlook-97s-rules-file) |
| The Exchange server unavailable: when Outlook starts (Retry and Work Offline), at OK, during the upload, and for deferred action messages | Ran it | [Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached) |
| Starting Outlook again after Work Offline, to reach the server | Ran it | [Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached) |
| Deferred action messages another client changed or deleted, and an original another client moved | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| Server rules another client wrote that Outlook 97 can't copy, converted and read back | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Two computers' Rules Wizard windows open at once | Ran it | [Server rules §6](ServerRules.md#6-client-and-server-rules-conflict) |
| Rule names and words in code page 932, uploaded and read back | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [§5](ServerRules.md#5-reading-server-rules-back) |
| Profiles with no message store, no default store, or the Exchange service removed | Ran it | [Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard) |

### 1.5 The Inbox Assistant

| What | Checked | Where |
|---|---|---|
| The prompt to convert, and the two header settings behind it | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Converting each kind of restriction and action | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Turning off the rules it read, and reporting the ones it couldn't convert | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| What Outlook does after the error when converting some rules, from Outlook 97's own start-up and message loop, on Windows Messaging's own MAPI and the CD's Exchange client | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| The Out of Office Assistant's rules | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| The Folder Assistant: a public folder's Administration tab and the rules it saves, with the CD's Exchange client | Ran it | [Exchange assistants §1](ExchangeAssistants.md#1-the-assistants-and-their-dialogs) |
| Moderated public folders: the dialog's checks, Check Names, the two `MSFT:MR` rules and the reply template, with the CD's Exchange client | Ran it | [Exchange assistants §1](ExchangeAssistants.md#moderated-folders) |
| A moderated folder's Custom Response template | Ran it | [Exchange assistants §1](ExchangeAssistants.md#moderated-folders) |
| Outlook 97 opening the server's non-delivery report | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| A distribution list as a moderated folder's moderator | Ran it | [Exchange assistants §1](ExchangeAssistants.md#moderated-folders) |
| "Show rules for all profiles" turned off, in Outlook 97 | Ran it | [Exchange assistants §2](ExchangeAssistants.md#2-which-rules-belong-to-which-assistant) |
| The Out of Office Assistant in Outlook 97: the state, the AutoReply text and its rules | Ran it | [Exchange assistants §7](ExchangeAssistants.md#7-the-autoreply-rule) |
| Alerts, failed client actions and the server's deferred errors, through the CD's Exchange client | Ran it | [Exchange assistants §9](ExchangeAssistants.md#9-rules-in-error) |
| The Advanced dialog's Received dates on a clock that isn't UTC | Ran it | [Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions) |
| Reply templates written in Outlook 97's message window | Ran it | [Exchange assistants §6](ExchangeAssistants.md#reply-templates) |
| Select Forms and the forms libraries, "Show properties of", and a form property from a library's form | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Another user's Inbox opened in Outlook 97: the assistants and the Rules Wizard with its deferred action messages | Ran it | [Exchange assistants §8](ExchangeAssistants.md#8-running-actions-on-the-client), [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| The Out of Office Assistant next to the Rules Wizard in Outlook 97 | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Outlook 97 deleting a deferred error message for its own rule | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| Outlook 97's Delegates page: the delegate rule, the folders' permissions and `PR_EMS_AB_PUBLIC_DELEGATES`, adding and removing delegates, with the CD's Exchange client | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| The Delegates page's summary message, Permissions... and Properties... (the server's mail user template), and the free/busy settings it saves | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| The Delegates page's hidden resource box and `PidTagScheduleInfoResourceType` | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| The assistants' rules run on a server written from MS-OXORULE: AutoReply, Reply with, Return to Sender, a moderated folder and the delegate rule | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| Outlook 97 opening a delegated meeting request | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| A delegate answering a meeting request in Outlook 97: the delegate rule's copy, and the request in the manager's Inbox with the Delegates page's Editor role | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| Meeting responses and cancellations through the delegate rule, opened in Outlook 97 | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| Outlook 97 sending a meeting request's copy to the recipient's delegates itself, from the recipient's free/busy message (run with its sender address-type check made to fail) | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Form descriptions' `[Description]` keys, and the conflict flag and flags a form is installed with | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| A form's conflict flag set by its `[Extensions]` entry, and the Forms Manager's Copy (the flags `0x2`) and Install... with Hidden | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| The form flags `0x4` (opening an item caches its form) and `0x1` (kept by Update), and the Forms Manager's Update and Delete | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Outlook 97 opening the server's AutoReply and Reply with replies | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| Every condition, Advanced box, form property type and action of the Inbox Assistant's Edit Rule dialog, its deferred actions (alerts, copies to Personal Folders, custom actions, another profile's old messages) and Rules in Error, with the CD's Exchange client | Ran it | [Exchange assistants §4–§9](ExchangeAssistants.md#4-conditions) |
| Another user's Inbox's Properties as its Reviewer, Editor and owner | Ran it | [Exchange assistants §1](ExchangeAssistants.md#1-the-assistants-and-their-dialogs) |
| The Inbox and Out of Office Assistants' windows in Outlook 97: sequence numbers, turning rules on and off, the states, Delete and Cancel | Ran it | [Exchange assistants §3](ExchangeAssistants.md#3-rule-properties) |
| Other profiles' rules: the list's order and "Move Rule to this profile" | Ran it | [Exchange assistants §2](ExchangeAssistants.md#2-which-rules-belong-to-which-assistant) |
| Rules another client wrote, opened in Edit Rule: conditions the dialog reads and those it can't show, actions it doesn't offer, and the row kept on save | Ran it | [Exchange assistants §4](ExchangeAssistants.md#reading-a-rule-back), [§6](ExchangeAssistants.md#6-actions) |
| Names not resolved, the order of combined tests and of several actions | Ran it | [Exchange assistants §4](ExchangeAssistants.md#4-conditions), [§6](ExchangeAssistants.md#6-actions) |
| The Out of Office text left empty, typed while in the office or changed, and the question at logon | Ran it | [Exchange assistants §7](ExchangeAssistants.md#7-the-autoreply-rule) |
| The reply template's GUID in a "Reply with" rule | Ran it | [Exchange assistants §6](ExchangeAssistants.md#reply-templates) |
| Two clients editing the same folder's rules at once: two windows of one program, two computers, and Outlook 97 next to the CD's Exchange client | Ran it | [Exchange assistants §3](ExchangeAssistants.md#3-rule-properties) |
| The address book pickers, and a contact from Outlook's Contacts | Ran it | [Exchange assistants §4](ExchangeAssistants.md#4-conditions) |
| The refusal of a personal distribution list, and using its members | Ran it | [Exchange assistants §4](ExchangeAssistants.md#4-conditions) |
| The Advanced dialog's checks of sizes and dates, and the Received dates read back | Ran it | [Exchange assistants §5](ExchangeAssistants.md#5-advanced-conditions) |
| The Alert Actions dialog's sound file, Test, and the check for a missing file | Ran it | [Exchange assistants §6](ExchangeAssistants.md#6-actions) |
| Other clients' rules the Out of Office Assistant and the Folder Assistant call too complex | Ran it | [Exchange assistants §4](ExchangeAssistants.md#reading-a-rule-back) |
| The Folder Assistant's actions, states and numbering, and the moderator rules in its list | Ran it | [Exchange assistants §1](ExchangeAssistants.md#moderated-folders), [§3](ExchangeAssistants.md#3-rule-properties) |
| The Folder Assistant's rules on mail sent to a public folder: Delete, Return to Sender, Forward and Reply with | Ran it | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| A post made in a public folder by Outlook 97, 98 and 2000 | Ran it | [Exchange assistants §1](ExchangeAssistants.md#moderated-folders) |
| Which posts a moderated folder's rules match (taken from Microsoft's articles) | Not checked | [Exchange assistants §12](ExchangeAssistants.md#12-on-the-server) |
| The assistants on Windows 95 | Ran it | [Decompilation §16.9](Decompilation.md#169-the-assistants-windows-in-outlook-97) |

### 1.6 Making and editing rules

| What | Checked | Where |
|---|---|---|
| The elements each page offers, and their order | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| The templates | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| Changing the event, and the warnings it gives | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| The dialog for each kind of value | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| The values that come from outside dialogs: the address book and both form choosers as Windows Messaging's MAPI shows them, the folder chooser as Outlook shows it, a custom action's dialog with Microsoft's sample, and files, with a stand-in for the file dialogs | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| Finishing: unset values, the default name and turning the rule on | Ran it | [Rules Wizard §5](RulesWizard.md#5-making-a-rule-in-outlook-97) |
| Renaming | Ran it | [Rules Wizard §6](RulesWizard.md#6-renaming-a-rule-in-outlook-97) |
| Modifying | Ran it | [Rules Wizard §7](RulesWizard.md#7-modifying-a-rule-in-outlook-97) |
| Create Rule, from a message | Ran it | [Rules Wizard §9](RulesWizard.md#9-create-rule-in-outlook-97) |

### 1.7 The Rules Wizard window

| What | Checked | Where |
|---|---|---|
| Copy, Delete, Move Up and Move Down, and the check boxes | Ran it | [Rules Wizard §8](RulesWizard.md#8-the-rest-of-the-window-in-outlook-97) |
| OK and Cancel, and when the rules are saved | Ran it | [Rules Wizard §8](RulesWizard.md#8-the-rest-of-the-window-in-outlook-97) |
| Options | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Import Rules and Export Rules | Ran it | [Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97) |
| Export Rules on a full disk and over a file another program has open, and Import Rules of a locked file or one another program has open | Ran it | [Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97) |
| Checking the folders of "move" and "copy" rules | Ran it | [Rules Wizard §4](RulesWizard.md#4-import-export-and-folders-in-outlook-97) |
| Rules in Error | Ran it | [Running §5](Running.md#5-errors) |
| The Office Assistant: messages in its balloon, its tips and the wizard's button | Ran it | [Rules Wizard §8.1](RulesWizard.md#81-with-the-office-assistant) |
| Run Rules Now (no code opens its dialog) | Not in this version | [Decompilation §3.6](Decompilation.md#36-checked-by-running-it) |

### 1.8 How the Rules Wizard plugs into Outlook

| What | Checked | Where |
|---|---|---|
| The custom action interface | Ran it | [`0x013F`](Elements/0x013F.md#the-custom-action-interface) |
| Microsoft's AdContac custom action in Outlook 97 | Ran it | [`0x013F`](Elements/0x013F.md#microsofts-adcontac-sample) |
| The Exchange client extension: which contexts it installs in, its menu commands and toolbar, and how Outlook's events start the triggers | Ran it | [Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard) |
| The folder dialog on Windows Messaging's own MAPI: Outlook's own with `OutlookChooseFolder`, Windows Messaging's without it | Ran it | [Rules Wizard §10](RulesWizard.md#10-how-outlook-97-loads-the-rules-wizard) |

### 1.9 Bugs

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§6 Outlook 97's size exception misses the bounds](OutlookBugs.md#6-outlook-97s-size-exception-misses-the-bounds) | Ran it |
| [§7 Outlook 97 forwards a message twice](OutlookBugs.md#7-outlook-97-forwards-a-message-twice) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§12 Modify in Outlook 97 to 2002 reads an event choice it never set](OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§20 Outlook 97, 98 and 2000 save a number they refuse](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§22 Outlook 97 to 2002 crash modifying a rule with no event](OutlookBugs.md#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event) | Ran it |
| [§23 Outlook 97 exports rules loaded at 970101 that a new profile refuses](OutlookBugs.md#23-outlook-97-exports-rules-loaded-at-970101-that-a-new-profile-refuses) | Ran it |
| [§25 Outlook 97 empties its rules file on a full disk](OutlookBugs.md#25-outlook-97-empties-its-rules-file-on-a-full-disk) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§29 Outlook 97 deletes a deferred action message after a server outage without running it](OutlookBugs.md#29-outlook-97-deletes-a-deferred-action-message-after-a-server-outage-without-running-it) | Ran it |
| [§30 Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§33 Outlook 97 crashes choosing document properties in a profile with no default store](OutlookBugs.md#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store) | Ran it |
| [§34 Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section) | Ran it |
| [§35 Outlook 97 and 98 can split a double-byte character in their rules file's name](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§47 Outlook 97, 98 and 2000 delete a rules file they can't read](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§56 Outlook 97, 2000 and 2002 forward only the first message with each subject](OutlookBugs.md#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject) | Ran it |
| [§58 Outlook 97, 98 and 2000 import an Outlook 2010 file without saying that it added nothing](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing) | Ran it |
| [§59 A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](OutlookBugs.md#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§64 Outlook 97 and 98 crash reading a server rule that joins a sender's name with another test](OutlookBugs.md#64-outlook-97-and-98-crash-reading-a-server-rule-that-joins-a-senders-name-with-another-test) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§76 Outlook 97 can't import its own rules file, and can end](OutlookBugs.md#76-outlook-97-cant-import-its-own-rules-file-and-can-end) | Ran it |
| [§83 Outlook 97 ends when a long export doesn't fit on the disk](OutlookBugs.md#83-outlook-97-ends-when-a-long-export-doesnt-fit-on-the-disk) | Ran it |
| [§84 Update Now in Outlook 97 uploads a rule's state from before the space bar](OutlookBugs.md#84-update-now-in-outlook-97-uploads-a-rules-state-from-before-the-space-bar) | Ran it |
| [§87 Outlook 97 can store another action's DLL for a custom action](OutlookBugs.md#87-outlook-97-can-store-another-actions-dll-for-a-custom-action) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§105 Outlook 97 can delete mail for good that the server's rule only moved](OutlookBugs.md#105-outlook-97-can-delete-mail-for-good-that-the-servers-rule-only-moved) | Ran it |
| [§106 Outlook 97 to 2002 lose a copied rule that was never on the server](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server) | Ran it |
| [§109 Outlook 97, 98 and 2000 turn a server reply into one that needs Outlook](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook) | Ran it |
| [§110 Outlook 97 loses the Inbox Assistant's rules when the user cancels after converting them](OutlookBugs.md#110-outlook-97-loses-the-inbox-assistants-rules-when-the-user-cancels-after-converting-them) | Ran it |
| [§112 Outlook 97 to 2000 don't delete mail when the mailbox isn't the default store](OutlookBugs.md#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store) | Ran it |
| [§117 Outlook 97 to 2002 end when a rule on the server has no provider data](OutlookBugs.md#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data) | Ran it |

## 2. Outlook 98

Outlook 98's rules are in `OUTLLIB.DLL` 8.5. Outlook 98 itself was run, on the MAPI its setup installs and with an Exchange mailbox:

* **Making rules.** Its Rules Wizard was run to make the Outlook 98 corpus ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it)).
* **Running them.** Those rules were run on mail, in Personal Folders and in the mailbox, and on the Exchange server ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
* **Other ways, and failures.** Other runs made and changed rules in the other ways the wizard offers, damaged the rules files, stopped the server, converted Inbox Assistant rules and made actions fail ([Decompilation §4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)).
* **The rest.** Others turned the junk filter on, used the Exchange assistants from Outlook 98's Tools menu, and ran mail at the bounds of a size range ([Decompilation §4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)).

What these runs didn't reach was read from Outlook 98's code ([Decompilation §4](Decompilation.md#4-outlook-98)).

### 2.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Its exports and its own copy (G1, version 970812), every file of the corpus read and written back byte for byte | Ran it | [Rules §3.1](Rules.md#31-generations) |
| The rules header it writes | Ran it | [Rules §4.7](Rules.md#47-values-written-by-each-version) |
| Each rule's header: the template name dropped, Flags and RunError, and ServerRule after an upload | Ran it | [Rules §5.1](Rules.md#51-ruleheader) |
| The footer: the template directory and the Timestamp before and after an upload | Ran it | [Rules §6](Rules.md#6-rulesfooter) |
| Importing Outlook 97's export (G0) | Ran it | [Rules §3.2](Rules.md#32-identifying-the-format) |
| Streams it can't read, streams that end early, wrong counts and extra bytes at the end, in Import Rules and as its own file | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| Elements it doesn't define, which it refuses to load | Ran it | [Rules §7.6](Rules.md#76-identifiers-outside-the-tables) |
| The order it writes a loaded rule's actions in | Ran it | [Rules §5.4](Rules.md#54-element-order) |

### 2.2 Where the rules are kept

| What | Checked | Where |
|---|---|---|
| The rules file in the application data folder, made when the Rules Wizard window opens and read at the next start | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| How the file's name is made from the profile's, and a second profile's file | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| A profile name with double-byte characters | Ran it | [Outlook bugs §35](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name) |
| Outlook 97's file taken over when Outlook 98 has none | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| The `#NET FOLDERS#` rule it puts first in its own copy, and the copies saved with "Update Exchange server" set to Manually that don't have it | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| The junk filter: the rules it makes, turning it on and off, what it marks, and when it runs | Ran it | [Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002) |
| The junk filter's lists of senders, their dialogs and the Actions menu's commands | Ran it | [Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002) |
| The Organize pane's Junk E-mail page (read), and the colours it gives messages | Ran it | [Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002) |
| Rules made on the Organize pane's Using Folders page | Ran it | [Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane) |
| Its file missing, unreadable, read-only or open in another program when Outlook starts | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| Saves that fail: a full disk, a read-only file, and a file another program has open | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| The rules after a failed save | Ran it | [Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it) |
| A rules profile section that the user can read but not write | Ran it | [Outlook bugs §34](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section) |
| A rule the user names `#NET FOLDERS#` | Ran it | [Storage §4](Storage.md#4-outlook-98s-rules-file) |

### 2.3 Making rules

| What | Checked | Where |
|---|---|---|
| The elements each page offers, for received and for sent messages | Ran it | [Rules Wizard §12.1](RulesWizard.md#121-making-a-rule) |
| The first page's two blank rules | Ran it | [Rules Wizard §12.1](RulesWizard.md#121-making-a-rule) |
| The other nine types of rule on the first page, and what each selects | Ran it | [Rules Wizard §12.5](RulesWizard.md#125-the-types-of-rule-on-the-first-page) |
| Changing the type, and the question it asks | Ran it | [Rules Wizard §12.5](RulesWizard.md#125-the-types-of-rule-on-the-first-page) |
| A value for every element offered, through its dialog, the address book, Outlook 98's folder chooser and Choose Form, and Office's file dialog | Ran it | [Rules Wizard §12.1](RulesWizard.md#121-making-a-rule) |
| A rule with no conditions, and the client-only warning | Ran it | [Rules Wizard §12.2](RulesWizard.md#122-finishing-a-rule) |
| Unset values, and a rule with no action | Ran it | [Rules Wizard §12.6](RulesWizard.md#126-values-that-arent-set-and-rules-with-no-action) |
| The default name, and names that are empty, long, repeated or only spaces | Ran it | [Rules Wizard §12.7](RulesWizard.md#127-names-back-cancel-and-turn-on-this-rule) |
| Back, Cancel on each page, and "Turn on this rule" | Ran it | [Rules Wizard §12.7](RulesWizard.md#127-names-back-cancel-and-turn-on-this-rule) |
| The question about "stop processing more rules" | Ran it | [Rules Wizard §12.8](RulesWizard.md#128-the-question-about-stop-processing-more-rules) |
| Renaming and modifying | Ran it | [Rules Wizard §12.9](RulesWizard.md#129-renaming-and-modifying-a-rule) |
| Create Rule, from a message | Ran it | [Rules Wizard §12.10](RulesWizard.md#1210-create-rule) |
| The Office Assistant: messages in its balloon, its tips and the wizard's button | Ran it | [Rules Wizard §8.1](RulesWizard.md#81-with-the-office-assistant) |
| Document properties: form fields of each type, numbers, and an unfinished criterion | Ran it | [Outlook bugs §8](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields), [§20](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse), [§21](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) |

### 2.4 The Rules Wizard window

| What | Checked | Where |
|---|---|---|
| How the window describes a rule | Ran it | [Rules Wizard §12.4](RulesWizard.md#124-how-outlook-98-describes-a-rule) |
| Options | Ran it | [Rules Wizard §12.3](RulesWizard.md#123-export-import-and-options) |
| Export Rules and Import Rules, and Delete | Ran it | [Rules Wizard §12.3](RulesWizard.md#123-export-import-and-options) |
| Copy, Move Up and Move Down, the check boxes, the values in the description, and Cancel | Ran it | [Rules Wizard §12.11](RulesWizard.md#1211-the-rest-of-the-window) |
| The junk filter's rules in the window: Modify, Copy, renaming, turning off and deleting | Ran it | [Rules Wizard §12.13](RulesWizard.md#1213-the-junk-filters-rules) |
| Export Rules: the name's extension, replacing a file, a read-only or open file, a missing folder and a full disk | Ran it | [Rules Wizard §12.12](RulesWizard.md#1212-what-export-rules-and-import-rules-say) |
| Import Rules: a missing, read-only, locked or open file, damaged files, and Outlook 97's files | Ran it | [Rules Wizard §12.12](RulesWizard.md#1212-what-export-rules-and-import-rules-say), [Storage §4](Storage.md#4-outlook-98s-rules-file) |
| The client and server conflict when the window opens | Ran it | [Server rules §6](ServerRules.md#6-client-and-server-rules-conflict) |
| The prompt to convert Inbox Assistant rules: Yes, No, "Do not prompt me again" and "I want to use the Inbox Assistant instead" | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Converting each kind of restriction and action, apart from the next row | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Converting `OP_OOF_REPLY` and `OP_BOUNCE`, and reading them back from the server | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [§5](ServerRules.md#5-reading-server-rules-back) |
| Converting `RES_COMPAREPROPS`, `RES_SIZE` and `RES_EXIST` | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| What is left on the server after the conversion, and Cancel after Yes | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| The Inbox Assistant and the Out of Office Assistant opened from Outlook 98's menu, and the Rules Wizard with their rules | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Exchange assistants §1](ExchangeAssistants.md#1-the-assistants-and-their-dialogs) |
| Choosing between the Rules Wizard and the Inbox Assistant in the Add-In Manager | Ran it | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Uploading, reading back and converting against a server whose rules table keeps its rows, and one whose table drops them at once | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [§7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules) |
| Whether Exchange 5.5's rules table drops a deleted row at once, and what it gives for missing provider data | Not checked | [Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Outlook bugs §13](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules) |

### 2.5 Running rules

| What | Checked | Where |
|---|---|---|
| New mail downloaded to Personal Folders as the default store, and a message sent through the mailbox | Ran it | [Running §1](Running.md#1-when-rules-run) |
| The order of the rules, and "stop processing more rules" | Ran it | [Running §2](Running.md#2-processing-the-rules) |
| The test of each condition the wizard offers for received messages, and its exception, in Personal Folders | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| Each action for received messages, in Personal Folders and from deferred action messages | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| The rules for sent mail: the actions and some conditions and exceptions | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| A move to a folder that was deleted, and a reply with a template that was deleted: Rules in Error, RunError and Enabled | Ran it | [Running §5](Running.md#5-errors) |
| Elements the wizard doesn't offer, loaded from a file: `0x00E7`, `0x00E9`, `0x0140`, `0x0141` and `0x0143` | Ran it | Each element's Running section ([Elements](Elements/README.md)) |
| The conditions Outlook 98 doesn't define, which it refuses to load | Ran it | [Rules §7.6](Rules.md#76-identifiers-outside-the-tables) |
| The edges of the date span, on the client and on the server | Ran it | [`0x00E1`](Elements/0x00E1.md#running) |
| The bounds of the size range on the client, in Personal Folders and in a rule handed back by the server | Ran it | [`0x00E0`](Elements/0x00E0.md#running) |
| A copy and a move to a deleted folder, and the actions after one that failed | Ran it | [Running §5](Running.md#5-errors) |
| A sound file or a custom action's DLL that is missing | Ran it | [Running §5](Running.md#5-errors) |
| A forward to a deleted contact, and to an address the server doesn't have | Ran it | [Running §5](Running.md#5-errors) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 2.6 The Exchange server

| What | Checked | Where |
|---|---|---|
| Which rules go to the server, and the warning for client-only rules in each kind of profile | Ran it | [Server rules §1](ServerRules.md#1-which-rules-run-on-the-server) |
| Uploading: provider data, provider name and the `#NET FOLDERS#` row | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules) |
| "Update Exchange server": Manually, Update Now and Automatically | Ran it | [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date) |
| The server form of each condition and action the wizard offers for received messages | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements) |
| Client-only parts and deferred action messages, also for mail that arrived while Outlook wasn't running | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| Reading the server's rules back when Outlook starts | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back) |
| A rule the server can't run: Rules in Error | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| The Exchange server unavailable: when Outlook starts, when the window opens, at OK, during the upload, and as a client-only rule runs | Ran it | [Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached) |
| Rules of another provider, left alone | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules) |
| Rules another client wrote under Outlook's provider name, read back | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |

### 2.7 Bugs

Each of Outlook 97's bugs in §1.9 was tried in Outlook 98 too, except [§31](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid), which is in the Exchange assistants. Each bug's section says what Outlook 98 did. These are the ones it has. It has §18 only when it imports a file whose count of rules is one too many.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§12 Modify in Outlook 97 to 2002 reads an event choice it never set](OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set) | Ran it |
| [§13 Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§18 Outlook 97 reads past the end of a rules file](OutlookBugs.md#18-outlook-97-reads-past-the-end-of-a-rules-file) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§20 Outlook 97, 98 and 2000 save a number they refuse](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§22 Outlook 97 to 2002 crash modifying a rule with no event](OutlookBugs.md#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§30 Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§34 Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section) | Ran it |
| [§35 Outlook 97 and 98 can split a double-byte character in their rules file's name](OutlookBugs.md#35-outlook-97-and-98-can-split-a-double-byte-character-in-their-rules-files-name) | Ran it |
| [§36 Outlook 98's client-only warning has mismatched quotes](OutlookBugs.md#36-outlook-98s-client-only-warning-has-mismatched-quotes) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§38 After a failed save, Outlook 98 and 2000 give each rule the on/off state of the rule below it](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it) | Ran it |
| [§47 Outlook 97, 98 and 2000 delete a rules file they can't read](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§58 Outlook 97, 98 and 2000 import an Outlook 2010 file without saying that it added nothing](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§64 Outlook 97 and 98 crash reading a server rule that joins a sender's name with another test](OutlookBugs.md#64-outlook-97-and-98-crash-reading-a-server-rule-that-joins-a-senders-name-with-another-test) | Ran it |
| [§65 Outlook 98 still reminds of a message whose flag a rule cleared](OutlookBugs.md#65-outlook-98-still-reminds-of-a-message-whose-flag-a-rule-cleared) | Ran it |
| [§66 Outlook 98 and 2000 lose parts of the Outlook Express rules that they import](OutlookBugs.md#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import) | Ran it |
| [§67 Outlook 98 loses its own rule on words in the sender's address](OutlookBugs.md#67-outlook-98-loses-its-own-rule-on-words-in-the-senders-address) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§71 Outlook 98 and 2000 move the date span when they read their own rule back](OutlookBugs.md#71-outlook-98-and-2000-move-the-date-span-when-they-read-their-own-rule-back) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§74 Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§88 Outlook 98 does nothing with an export or import path of 130 characters or more](OutlookBugs.md#88-outlook-98-does-nothing-with-an-export-or-import-path-of-130-characters-or-more) | Ran it |
| [§91 Outlook 98 doesn't forward a message that has no text](OutlookBugs.md#91-outlook-98-doesnt-forward-a-message-that-has-no-text) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§102 Outlook 98 says it can't forward meeting messages when nothing is wrong](OutlookBugs.md#102-outlook-98-says-it-cant-forward-meeting-messages-when-nothing-is-wrong) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§106 Outlook 97 to 2002 lose a copied rule that was never on the server](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server) | Ran it |
| [§107 Outlook 98 and 2000 don't upload a first rule that was made while the server was down](OutlookBugs.md#107-outlook-98-and-2000-dont-upload-a-first-rule-that-was-made-while-the-server-was-down) | Ran it |
| [§109 Outlook 97, 98 and 2000 turn a server reply into one that needs Outlook](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§112 Outlook 97 to 2000 don't delete mail when the mailbox isn't the default store](OutlookBugs.md#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store) | Ran it |
| [§117 Outlook 97 to 2002 end when a rule on the server has no provider data](OutlookBugs.md#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data) | Ran it |

## 3. Outlook 2000

Outlook 2000's rules are in `OUTLLIB.DLL` 9.0. The English build was run, with Corporate or Workgroup mail support and an Exchange mailbox:

* **Making rules.** Its Rules Wizard was run inside Outlook 2000 to make the Outlook 2000 corpus ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)).
* **Running them.** Its rules were run on mail that arrived, on mail it sent and on the Exchange server ([Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).
* **What the wizard doesn't offer.** Its functions that run rules and upload them were also called by themselves for this ([Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook)).

### 3.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Its exports and its own copy (G1, version 970812 or later), every file of the corpus read and written back byte for byte | Ran it | [Rules §3.1](Rules.md#31-generations) |
| The rules header it writes | Ran it | [Rules §4.7](Rules.md#47-values-written-by-each-version) |
| How it chooses the version stamp, and what raises it | Ran it | [Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp) |
| The export for Outlook 98 | Ran it | [Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp) |
| Importing Outlook 97's and Outlook 98's exports | Ran it | [Rules Wizard §13.4](RulesWizard.md#134-export-and-import) |
| The four conditions without a definition (`0x00D4`, `0x00D5`, `0x00DA`, `0x00DB`), which it refuses to load | Ran it | [Decompilation §5.4](Decompilation.md#54-the-remaining-elements) |
| Files stamped 980412 to 980414 and 1000000 | Ran it | [Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp) |
| Several words in one condition | Ran it | [WordParameter](Parameters/WordParameter.md#in-the-rules-wizard) |
| Damaged files | Ran it | [Storage §5](Storage.md#5-outlook-2000s-rules-file) |

### 3.2 Where the rules are kept

| What | Checked | Where |
|---|---|---|
| The rules file in the application data folder, written by OK and read at the next start | Ran it | [Storage §5](Storage.md#5-outlook-2000s-rules-file) |
| The `#NET FOLDERS#` rule it puts first in its own copy | Ran it | [Storage §5](Storage.md#5-outlook-2000s-rules-file) |
| Its own file stamped 980412 or 980414 when Outlook starts again | Ran it | [Storage §5](Storage.md#5-outlook-2000s-rules-file) |
| Its file missing or damaged, and saves that fail | Ran it | [Storage §5](Storage.md#5-outlook-2000s-rules-file) |
| The junk filter | Ran it | [Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002) |

### 3.3 Making rules

| What | Checked | Where |
|---|---|---|
| The elements each page offers, for received and for sent messages | Ran it | [Rules Wizard §13.1](RulesWizard.md#131-making-a-rule) |
| The 11 types of rule on the first page | Ran it | [Rules Wizard §13.1](RulesWizard.md#131-making-a-rule) |
| A value for every element offered | Ran it | [Rules Wizard §13.1](RulesWizard.md#131-making-a-rule) |
| Offering "through the *specified* account" (`0x00EE`, `0x0214`) with Internet Only mail support | Ran it | [Rules Wizard §3.4](RulesWizard.md#34-mail-accounts) |
| Importing a rule with it, when no such account is found | Ran it | [AccountParameter](Parameters/AccountParameter.md#in-the-rules-wizard) |
| Offering the relevance elements (`0x00ED`, `0x0145`) | Ran it | [Decompilation §5](Decompilation.md#5-outlook-2000) |
| The questions about earlier versions, no conditions and permanent deletion, and the client-only warning | Ran it | [Rules Wizard §13.2](RulesWizard.md#132-questions-and-warnings) |
| Unset values, a rule with no action, names, Cancel, renaming and modifying | Ran it | [Rules Wizard §13.5](RulesWizard.md#135-the-rest-of-the-window) |
| What Back keeps | Ran it | [Rules Wizard §13.5](RulesWizard.md#135-the-rest-of-the-window) |
| Create Rule, by calling the command | Ran it | [Rules Wizard §12.10](RulesWizard.md#1210-create-rule), [§13.5](RulesWizard.md#135-the-rest-of-the-window) |
| Rules made on the Organize pane's Using Folders page | Ran it | [Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane) |
| Which menu has Create Rule | Read the code | [Rules Wizard §13.5](RulesWizard.md#135-the-rest-of-the-window) |
| The Office Assistant: messages in its balloon, its tips and the wizard's button | Ran it | [Rules Wizard §8.1](RulesWizard.md#81-with-the-office-assistant) |

### 3.4 The Rules Wizard window

| What | Checked | Where |
|---|---|---|
| How the window describes a rule | Ran it | [Rules Wizard §13.3](RulesWizard.md#133-how-outlook-2000-describes-a-rule) |
| Export Rules, Import Rules and Delete | Ran it | [Rules Wizard §13.4](RulesWizard.md#134-export-and-import) |
| Export and import errors, other than a stamp that is too new | Ran it | [Rules Wizard §13.5](RulesWizard.md#135-the-rest-of-the-window) |
| Copy, Move Up and Move Down, and the check boxes | Ran it | [Rules Wizard §13.5](RulesWizard.md#135-the-rest-of-the-window) |

### 3.5 Running rules and the Exchange server

| What | Checked | Where |
|---|---|---|
| Each condition and exception offered, on a message that matches and one that doesn't | Ran it | [Running §3](Running.md#3-condition-tests) |
| Each action offered, for received and for sent messages | Ran it | [Running §4](Running.md#4-actions) |
| "stop processing more rules" | Ran it | [Running §2](Running.md#2-processing-the-rules) |
| The conditions and actions the wizard doesn't offer | Ran it | [Decompilation §5.6](Decompilation.md#56-running-its-functions-without-starting-outlook) |
| Actions that fail, and the Rules in Error window | Ran it | [Running §5](Running.md#5-errors) |
| A file saved after an action failed | Ran it | [Running §5](Running.md#5-errors) |
| Rules on mail sent from Outlook's own message form | Read the code | [Running §1](Running.md#1-when-rules-run) |
| Rules run on the messages already in a folder | Ran it | [Running §1](Running.md#1-when-rules-run) |
| "Update Exchange server": Manually, Update Now and Automatically | Ran it | [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date) |
| The server form of each condition and action the wizard offers for received messages | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements) |
| The size conditions, tested by the server | Ran it | [`0x00E0`](Elements/0x00E0.md) |
| Client-only parts and deferred action messages, also for mail that arrived while Outlook wasn't running | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions) |
| Starting with the same rules on the server, with none, and with others: the client and server conflict | Ran it | [Server rules §6](ServerRules.md#6-client-and-server-rules-conflict) |
| Building local rules from another client's server rules | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back) |
| Converting the Inbox Assistant's rules, and deleting them from the server at OK | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| When the conversion starts | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| The Exchange server going down during an upload | Ran it | [Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached) |
| The Exchange server unavailable at other times | Ran it | [Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 3.6 Bugs

Outlook 97's and 98's bugs were looked for in Outlook 2000, by running it or its own load and save functions, or in its code. Their sections say what it does. §31 is about the Exchange assistants, not Outlook 2000. These are the ones Outlook 2000 has.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§12 Modify in Outlook 97 to 2002 reads an event choice it never set](OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set) | Ran it |
| [§13 Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules) | Ran it |
| [§15 Outlook 97 and 2000 can ask about the conflict again after Client](OutlookBugs.md#15-outlook-97-and-2000-can-ask-about-the-conflict-again-after-client) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§18 Outlook 97 reads past the end of a rules file](OutlookBugs.md#18-outlook-97-reads-past-the-end-of-a-rules-file) (in part) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§20 Outlook 97, 98 and 2000 save a number they refuse](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§22 Outlook 97 to 2002 crash modifying a rule with no event](OutlookBugs.md#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) (in part) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§30 Outlook 97, 98 and 2000 stop converting and reading back server rules at one they can't copy](OutlookBugs.md#30-outlook-97-98-and-2000-stop-converting-and-reading-back-server-rules-at-one-they-cant-copy) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§34 Outlook 97, 98 and 2000 don't save their rules file when they can't write their profile section](OutlookBugs.md#34-outlook-97-98-and-2000-dont-save-their-rules-file-when-they-cant-write-their-profile-section) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§38 After a failed save, Outlook 98 and 2000 give each rule the on/off state of the rule below it](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it) | Ran it |
| [§39 Outlook 2000 repeats the junk list's name in a junk-mail condition](OutlookBugs.md#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition) | Ran it |
| [§40 Outlook 2000 and the server disagree on words in an Exchange sender's address](OutlookBugs.md#40-outlook-2000-and-the-server-disagree-on-words-in-an-exchange-senders-address) | Ran it |
| [§41 Outlook 2000 ends when it forwards to a contact that isn't there](OutlookBugs.md#41-outlook-2000-ends-when-it-forwards-to-a-contact-that-isnt-there) | Ran it |
| [§47 Outlook 97, 98 and 2000 delete a rules file they can't read](OutlookBugs.md#47-outlook-97-98-and-2000-delete-a-rules-file-they-cant-read) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§52 Outlook 2000 to 2007 change some Outlook Express rules as they import them](OutlookBugs.md#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§56 Outlook 97, 2000 and 2002 forward only the first message with each subject](OutlookBugs.md#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject) | Ran it |
| [§57 Outlook 2000 can't import some Outlook 97 files](OutlookBugs.md#57-outlook-2000-cant-import-some-outlook-97-files) | Ran it |
| [§58 Outlook 97, 98 and 2000 import an Outlook 2010 file without saying that it added nothing](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§66 Outlook 98 and 2000 lose parts of the Outlook Express rules that they import](OutlookBugs.md#66-outlook-98-and-2000-lose-parts-of-the-outlook-express-rules-that-they-import) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§71 Outlook 98 and 2000 move the date span when they read their own rule back](OutlookBugs.md#71-outlook-98-and-2000-move-the-date-span-when-they-read-their-own-rule-back) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§74 Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§81 Outlook 2000 and 2002 undo changes to the Large Message Rule](OutlookBugs.md#81-outlook-2000-and-2002-undo-changes-to-the-large-message-rule) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§106 Outlook 97 to 2002 lose a copied rule that was never on the server](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server) | Ran it |
| [§107 Outlook 98 and 2000 don't upload a first rule that was made while the server was down](OutlookBugs.md#107-outlook-98-and-2000-dont-upload-a-first-rule-that-was-made-while-the-server-was-down) | Ran it |
| [§109 Outlook 97, 98 and 2000 turn a server reply into one that needs Outlook](OutlookBugs.md#109-outlook-97-98-and-2000-turn-a-server-reply-into-one-that-needs-outlook) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§112 Outlook 97 to 2000 don't delete mail when the mailbox isn't the default store](OutlookBugs.md#112-outlook-97-to-2000-dont-delete-mail-when-the-mailbox-isnt-the-default-store) | Ran it |
| [§117 Outlook 97 to 2002 end when a rule on the server has no provider data](OutlookBugs.md#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data) | Ran it |

## 4. Outlook 2002

Outlook 2002's rules are in `OUTLLIB.DLL` 10.0. Outlook itself hasn't been run: it asks for a product key on its first start and ends without one ([Decompilation §6](Decompilation.md#6-outlook-2002)).

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 4.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97, 98, 2000 and 2002 | Ran it | [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98 and 2000 | Ran it | [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) |
| A file with an element that isn't in its tables | Ran it | [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) |
| The version of a new rule and of a new store's rules | Ran it | [Rules §9.1](Rules.md#91-version-words), [§9.2](Rules.md#92-a-rules-own-version), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| Upgrade Now, and the offer to upgrade | Ran it | [Rules §9.3](Rules.md#93-upgrading-rules), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |
| Damaged files | Ran it | [Decompilation §6.7](Decompilation.md#67-running-its-load-and-save-functions) |

### 4.2 Where the rules are kept

| What | Checked | Where |
|---|---|---|
| Finding, creating and saving the rules message | Ran it | [Storage §1](Storage.md#1-the-rules-message), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| Taking over an older version's rules file | Ran it | [Storage §1](Storage.md#1-the-rules-message), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| Saves that fail | Ran it | [Storage §1](Storage.md#1-the-rules-message), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| The junk filter | Ran it | [Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |

### 4.3 Making and running rules

| What | Checked | Where |
|---|---|---|
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule, by calling the command | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Rules made on the Organize pane's Using Folders page | Ran it | [Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply and print | Read the code | [Running §4](Running.md#4-actions) |
| Actions that fail, and the Rules in Error window | Ran it | [Running §5](Running.md#5-errors) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Converting the Inbox Assistant's rules, and deleting them from the server at OK | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| When the conversion starts | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 4.4 Bugs

The earlier versions' bugs were looked for in Outlook 2002, in its code or by running its load and save functions, and their sections say what was found. The code has §41's fault, but a Personal Folders file didn't produce it. These are the ones it has.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) (in part) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§12 Modify in Outlook 97 to 2002 reads an event choice it never set](OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set) | Ran it |
| [§13 Outlook 97, 98 and 2000 can't convert the Inbox Assistant's own rules](OutlookBugs.md#13-outlook-97-98-and-2000-cant-convert-the-inbox-assistants-own-rules) (it crashes instead) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§22 Outlook 97 to 2002 crash modifying a rule with no event](OutlookBugs.md#22-outlook-97-to-2002-crash-modifying-a-rule-with-no-event) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) (only for an older version's file) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) (in part) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§42 Outlook 2002 writes Outlook 97's rules so that nothing can read them](OutlookBugs.md#42-outlook-2002-writes-outlook-97s-rules-so-that-nothing-can-read-them) | Ran it |
| [§43 Outlook 2002 leaves rules out of its Outlook 2000 export](OutlookBugs.md#43-outlook-2002-leaves-rules-out-of-its-outlook-2000-export) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§52 Outlook 2000 to 2007 change some Outlook Express rules as they import them](OutlookBugs.md#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them) | Ran it |
| [§53 Outlook 2002, 2003 and 2007 keep part of a damaged older rule](OutlookBugs.md#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§55 Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook](OutlookBugs.md#55-outlook-2002-and-2003-lose-a-server-rule-when-their-rules-came-from-a-newer-outlook) | Ran it |
| [§56 Outlook 97, 2000 and 2002 forward only the first message with each subject](OutlookBugs.md#56-outlook-97-2000-and-2002-forward-only-the-first-message-with-each-subject) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§61 Outlook 2002 and 2003 lose letters from a server rule in rules that were never upgraded](OutlookBugs.md#61-outlook-2002-and-2003-lose-letters-from-a-server-rule-in-rules-that-were-never-upgraded) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§74 Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§81 Outlook 2000 and 2002 undo changes to the Large Message Rule](OutlookBugs.md#81-outlook-2000-and-2002-undo-changes-to-the-large-message-rule) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§86 Outlook 2002 garbles the names of custom actions and can end](OutlookBugs.md#86-outlook-2002-garbles-the-names-of-custom-actions-and-can-end) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§93 Outlook 2002 loses a rule that was turned on or off with the space bar](OutlookBugs.md#93-outlook-2002-loses-a-rule-that-was-turned-on-or-off-with-the-space-bar) | Ran it |
| [§96 Turning a moderated folder off can leave its rules](OutlookBugs.md#96-turning-a-moderated-folder-off-can-leave-its-rules) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§106 Outlook 97 to 2002 lose a copied rule that was never on the server](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§114 Outlook 2002 can't load the rules of a damaged older file after upgrading them](OutlookBugs.md#114-outlook-2002-cant-load-the-rules-of-a-damaged-older-file-after-upgrading-them) | Ran it |
| [§117 Outlook 97 to 2002 end when a rule on the server has no provider data](OutlookBugs.md#117-outlook-97-to-2002-end-when-a-rule-on-the-server-has-no-provider-data) | Ran it |

## 5. Outlook 2003

Outlook 2003's rules are in `OUTLLIB.DLL` 11.0. Outlook itself hasn't been run: its code asks for a product key on its first start and ends Outlook without one, as Outlook 2002's does ([Decompilation §7](Decompilation.md#7-outlook-2003)).

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §7.10](Decompilation.md#710-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 5.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2003 | Ran it | [Decompilation §7.10](Decompilation.md#710-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §7.10](Decompilation.md#710-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §7.10](Decompilation.md#710-running-its-load-and-save-functions) |
| How Outlook 2003 comes to write a file stamped 0 | Ran it | [Rules §3.5](Rules.md#35-version-0-streams-g0s), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| Damaged files, and a file with an element that isn't in its tables | Ran it | [Decompilation §7.10](Decompilation.md#710-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 5.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Rules made on the Organize pane's Using Folders page | Ran it | [Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print and Desktop Alert | Read the code | [Running §4](Running.md#4-actions) |
| Actions that fail, and the Rules in Error window | Ran it | [Running §5](Running.md#5-errors) |
| Cached Exchange Mode: the waiting messages and the computer's ID | Ran it | [Running §1.1](Running.md#11-cached-exchange-mode), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| Cached Exchange Mode: the store provider's calls | Ran it | [Running §1.1](Running.md#11-cached-exchange-mode), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| The server form of each element, apart from the next row | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| The server form of `0x014D` and `0x014E` | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Converting the Inbox Assistant's rules, and deleting them from the server at OK | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| When the conversion starts | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 5.3 Bugs

The earlier versions' bugs were looked for in Outlook 2003, in its code or by running its load and save functions, and their sections say what was found. The code has §41's fault, but a Personal Folders file didn't produce it. These are the ones it has.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) (in part) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) (its window turns the rule off first) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) (only for an older version's file) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) (in part) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§52 Outlook 2000 to 2007 change some Outlook Express rules as they import them](OutlookBugs.md#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them) | Ran it |
| [§53 Outlook 2002, 2003 and 2007 keep part of a damaged older rule](OutlookBugs.md#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§55 Outlook 2002 and 2003 lose a server rule when their rules came from a newer Outlook](OutlookBugs.md#55-outlook-2002-and-2003-lose-a-server-rule-when-their-rules-came-from-a-newer-outlook) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§61 Outlook 2002 and 2003 lose letters from a server rule in rules that were never upgraded](OutlookBugs.md#61-outlook-2002-and-2003-lose-letters-from-a-server-rule-in-rules-that-were-never-upgraded) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§74 Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§96 Turning a moderated folder off can leave its rules](OutlookBugs.md#96-turning-a-moderated-folder-off-can-leave-its-rules) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§100 Outlook 2003's Advanced dialog has no boxes for a form's texts and numbers](OutlookBugs.md#100-outlook-2003s-advanced-dialog-has-no-boxes-for-a-forms-texts-and-numbers) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |

## 6. Outlook 2007

Outlook 2007's rules are in `OUTLOOK.EXE` 12.0. Outlook itself hasn't been run.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 6.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2007 | Ran it | [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) |
| Damaged files, and a file with an element that isn't in its tables | Ran it | [Decompilation §8.9](Decompilation.md#89-running-its-load-and-save-functions) |
| The "Clear categories on mail" rule | Ran it | [Storage §2.2](Storage.md#22-the-clear-categories-on-mail-rule), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 6.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Rules made on the Organize pane's Using Folders page | Ran it | [Rules Wizard §12.15](RulesWizard.md#1215-rules-made-on-the-organize-pane) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element, apart from the next row | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| The server form of `0x014D` and `0x014E` | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Converting the Inbox Assistant's rules, and deleting them from the server at OK | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| When the conversion starts | Ran it | [Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007), [Decompilation §22.25](Decompilation.md#2225-converting-the-inbox-assistants-rules-in-outlook-2000-to-2007) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 6.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. It has §41's fault, seen by running its address book and Personal Folders provider on their own. These are the ones it has.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) (in part) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) (in part) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§26 Outlook 97 to 2007 start with no rules when another program has their rules file open](OutlookBugs.md#26-outlook-97-to-2007-start-with-no-rules-when-another-program-has-their-rules-file-open) (only for an older version's file) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) (in part) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§52 Outlook 2000 to 2007 change some Outlook Express rules as they import them](OutlookBugs.md#52-outlook-2000-to-2007-change-some-outlook-express-rules-as-they-import-them) | Ran it |
| [§53 Outlook 2002, 2003 and 2007 keep part of a damaged older rule](OutlookBugs.md#53-outlook-2002-2003-and-2007-keep-part-of-a-damaged-older-rule) | Ran it |
| [§54 Outlook 97 to 2007 convert some server rules to rules for every message](OutlookBugs.md#54-outlook-97-to-2007-convert-some-server-rules-to-rules-for-every-message) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§74 Outlook 98 to 2007 save a name of more than 65,535 characters so that it can't be read](OutlookBugs.md#74-outlook-98-to-2007-save-a-name-of-more-than-65535-characters-so-that-it-cant-be-read) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§96 Turning a moderated folder off can leave its rules](OutlookBugs.md#96-turning-a-moderated-folder-off-can-leave-its-rules) | Ran it |
| [§97 An address with smtp: in small letters ends Outlook](OutlookBugs.md#97-an-address-with-smtp-in-small-letters-ends-outlook) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§103 Choosing a form with its own kind of list field ends Outlook 97 to 2007](OutlookBugs.md#103-choosing-a-form-with-its-own-kind-of-list-field-ends-outlook-97-to-2007) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |

## 7. Outlook 2010

Outlook 2010's rules are in `OUTLOOK.EXE` 14.0. Outlook itself was started once and stopped before it opened any mail, because its licence service wasn't on the emulated machine ([Decompilation §9](Decompilation.md#9-outlook-2010)). No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 7.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) |
| Damaged files, a file with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §9.8](Decompilation.md#98-running-its-load-and-save-functions) |
| The "Clear categories on mail" rule | Ran it | [Storage §2.2](Storage.md#22-the-clear-categories-on-mail-rule), [Decompilation §21](Decompilation.md#21-the-rules-message-older-rules-and-the-junk-filter-in-outlook-2002-to-2010) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 7.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 7.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. Part of §32 wasn't settled. The table lists the ones it has. It has §8, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§9 Outlook 97 to 2010 lose a custom action's export number](OutlookBugs.md#9-outlook-97-to-2010-lose-a-custom-actions-export-number) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§37 A custom action that raises an exception ends Outlook 97 to 2010](OutlookBugs.md#37-a-custom-action-that-raises-an-exception-ends-outlook-97-to-2010) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§108 Outlook 2010 to 2019 upload an old forward rule without its address](OutlookBugs.md#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§113 Outlook 2010 offers to import Outlook Express rules, but imports none](OutlookBugs.md#113-outlook-2010-offers-to-import-outlook-express-rules-but-imports-none) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 8. Outlook 2013

Outlook 2013's rules are in `OUTLOOK.EXE` 15.0. Outlook itself was started once and stopped before it opened any mail, because Office's licence service wasn't on the emulated machine ([Decompilation §10](Decompilation.md#10-outlook-2013)). No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 8.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §10.8](Decompilation.md#108-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 8.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 8.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§99 The Exchange assistants of Outlook 2013 and 2016 lose people's names](OutlookBugs.md#99-the-exchange-assistants-of-outlook-2013-and-2016-lose-peoples-names) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§108 Outlook 2010 to 2019 upload an old forward rule without its address](OutlookBugs.md#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 9. Outlook 2016

Outlook 2016's rules are in `OUTLOOK.EXE` 16.0, of which the first release (16.0.4266.1001, 64-bit) was studied. No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §11.9](Decompilation.md#119-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code. A later update, 16.0.5149.1000, was read only where [Decompilation §11.7](Decompilation.md#117-the-2021-update) says so.

### 9.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §11.9](Decompilation.md#119-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §11.9](Decompilation.md#119-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §11.9](Decompilation.md#119-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §11.9](Decompilation.md#119-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 9.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 9.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§5 Outlook 98 to 2016 compare the date span in UTC](OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§62 Outlook 2002 to 2016 turn off a rule from a newer Outlook](OutlookBugs.md#62-outlook-2002-to-2016-turn-off-a-rule-from-a-newer-outlook) | Ran it |
| [§63 Outlook 2002 to 2016 lose a server rule when two rules have the same ServerRuleId](OutlookBugs.md#63-outlook-2002-to-2016-lose-a-server-rule-when-two-rules-have-the-same-serverruleid) | Ran it |
| [§68 Outlook 98 to 2016 crash on a server rule with long provider data](OutlookBugs.md#68-outlook-98-to-2016-crash-on-a-server-rule-with-long-provider-data) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§99 The Exchange assistants of Outlook 2013 and 2016 lose people's names](OutlookBugs.md#99-the-exchange-assistants-of-outlook-2013-and-2016-lose-peoples-names) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§108 Outlook 2010 to 2019 upload an old forward rule without its address](OutlookBugs.md#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 10. Outlook 2019

Outlook 2019's rules are in `OUTLOOK.EXE` 16.0, of which the build 16.0.12026.20320 (October 2019, 64-bit) was studied. No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 10.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §12.9](Decompilation.md#129-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 10.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 10.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §16, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§59 A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](OutlookBugs.md#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§70 Outlook 97 to 2019 crash uploading a person with a search key and no entry ID](OutlookBugs.md#70-outlook-97-to-2019-crash-uploading-a-person-with-a-search-key-and-no-entry-id) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§79 Outlook 2019 to Microsoft 365 don't say that the server refused a change](OutlookBugs.md#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§108 Outlook 2010 to 2019 upload an old forward rule without its address](OutlookBugs.md#108-outlook-2010-to-2019-upload-an-old-forward-rule-without-its-address) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 11. Outlook 2021

Outlook 2021's rules are in `OUTLOOK.EXE` 16.0, of which the build 16.0.14334.21048 (Office LTSC 2021, 64-bit) was studied. No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 11.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §13.9](Decompilation.md#139-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 11.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 11.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §16, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§50 Outlook 2007 to 2021 read their RSS conditions back as a form condition](OutlookBugs.md#50-outlook-2007-to-2021-read-their-rss-conditions-back-as-a-form-condition) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§59 A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](OutlookBugs.md#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§79 Outlook 2019 to Microsoft 365 don't say that the server refused a change](OutlookBugs.md#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§82 Outlook 2021 and later show no rules while the server can't be reached](OutlookBugs.md#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§115 Importing an older version's rules that the server still has ends Outlook](OutlookBugs.md#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 12. Outlook 2024

Outlook 2024's rules are in `OUTLOOK.EXE` 16.0, of which the build 16.0.17932.21222 (Office LTSC 2024, 64-bit) was studied. No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §14.9](Decompilation.md#149-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 12.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §14.9](Decompilation.md#149-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §14.9](Decompilation.md#149-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §14.9](Decompilation.md#149-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §14.9](Decompilation.md#149-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 12.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 12.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §16, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§59 A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](OutlookBugs.md#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§79 Outlook 2019 to Microsoft 365 don't say that the server refused a change](OutlookBugs.md#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§82 Outlook 2021 and later show no rules while the server can't be reached](OutlookBugs.md#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§115 Importing an older version's rules that the server still has ends Outlook](OutlookBugs.md#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 13. Microsoft 365

Microsoft 365's rules are in `OUTLOOK.EXE` 16.0, of which the build 16.0.20625.20142 (Current Channel, 64-bit) was studied. No rule was made or run in it.

These of its functions were run on their own:

* those that load and save rules, on this library's samples ([Decompilation §15.9](Decompilation.md#159-running-its-load-and-save-functions));
* those that run rules, on test messages ([Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365));
* those that write server rules and read them back, on a model of the server's rules table ([Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

"Ran it" below means those functions, and everything else was read from the code.

### 13.1 Reading and writing

| What | Checked | Where |
|---|---|---|
| Loading files from Outlook 97 to 2010 | Ran it | [Decompilation §15.9](Decompilation.md#159-running-its-load-and-save-functions) |
| Saving at its own version, and exporting for Outlook 98, 2000 and 2002 | Ran it | [Decompilation §15.9](Decompilation.md#159-running-its-load-and-save-functions) |
| Loading and saving files stamped 0 | Ran it | [Decompilation §15.9](Decompilation.md#159-running-its-load-and-save-functions) |
| Damaged files, files with an element that isn't in its tables, and one with an empty slot | Ran it | [Decompilation §15.9](Decompilation.md#159-running-its-load-and-save-functions) |
| The order it keeps or writes a loaded rule's elements in | Ran it | [Rules §5.4](Rules.md#54-element-order) |
| Export Rules and Import Rules as the user sees them | Ran it | [Rules §9.4](Rules.md#94-exporting-to-older-formats) |

### 13.2 Making and running rules

| What | Checked | Where |
|---|---|---|
| The Rules and Alerts window and the wizard's dialogs | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| Each condition, action and exception in the wizard | Ran it | [§14](#14-elements-and-parameters) |
| Create Rule: its dialog, and the wizard behind it | Ran it | [Rules Wizard §14](RulesWizard.md#14-create-rule-in-outlook-2002-and-later) |
| Always Move Messages in the Rules menu | Ran it | [Rules Wizard §14.6](RulesWizard.md#146-always-move-messages) |
| The note about rules that Outlook can't show | Ran it | [Server rules §8](ServerRules.md#8-rules-outlook-cant-show) |
| Running the conditions, exceptions and actions on test messages | Ran it | [Decompilation §18](Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365) |
| How the actions that need a running Outlook finish: forward, reply, print, Desktop Alert and permanently delete | Read the code | [Running §4](Running.md#4-actions) |
| Refusing to forward | Ran it | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| When the notice about forwarding is shown | Read the code | [Rules Wizard §3](RulesWizard.md#3-dialogs-by-version) |
| The server form of each element | Ran it | [Server rules §3](ServerRules.md#3-server-forms-of-elements), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Which rules are uploaded, and their provider and state | Ran it | [Server rules §2](ServerRules.md#2-uploading-rules), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Reading the server's rules back, also ones another client wrote under Outlook's provider name | Ran it | [Server rules §5](ServerRules.md#5-reading-server-rules-back), [Decompilation §19](Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365) |
| Client-only parts, and rules the server hands back in deferred action messages | Ran it | [Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions), [Decompilation §20](Decompilation.md#20-bugs-and-handed-back-rules-in-outlook-2002-to-microsoft-365) |
| The Exchange assistants' windows, dialogs and deferred action messages | Ran it | [Exchange assistants](ExchangeAssistants.md) |
| Delegates: the page, the rule, the folders' rights and the free/busy settings | Ran it | [Exchange assistants §11](ExchangeAssistants.md#11-the-delegate-rule) |
| Forms libraries: Select Forms, installing a form and the Forms Manager | Ran it | [Exchange assistants §5](ExchangeAssistants.md#forms-libraries) |
| Mail that forwards and replies leave out: reports, senders such as Postmaster, and repeats | Ran it | [Running §4.2](Running.md#42-mail-that-isnt-answered-or-forwarded) |

### 13.3 Bugs

Every earlier bug was looked for, and its section says what was found. Whether §7 happens depends on the Exchange server, which wasn't available. The table lists the ones it has. It has §8, §16, §17, §24, §27 and §28 only in part.

| Bug | Checked |
|---|---|
| [§4 Outlook 97 to Microsoft 365 end on an empty slot in an element list](OutlookBugs.md#4-outlook-97-to-microsoft-365-end-on-an-empty-slot-in-an-element-list) | Ran it |
| [§8 Outlook 97, 98 and 2000 can't test some form fields](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields) | Ran it |
| [§16 Outlook 97, 98 and 2000 read an address value from outside its block](OutlookBugs.md#16-outlook-97-98-and-2000-read-an-address-value-from-outside-its-block) | Ran it |
| [§17 Outlook 97, 98 and 2000 can't save an address list with a property type MAPI refuses](OutlookBugs.md#17-outlook-97-98-and-2000-cant-save-an-address-list-with-a-property-type-mapi-refuses) | Ran it |
| [§19 Outlook 97 to Microsoft 365 give a document property's copy another property's tag](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag) | Ran it |
| [§21 Outlook 97 to 2024 and Microsoft 365 lose an unfinished criterion they offer to finish](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish) | Ran it |
| [§24 Outlook 97 to 2024 and Microsoft 365 crash uploading a rule that lacks a value](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value) | Ran it |
| [§27 Export Rules and Import Rules misreport file errors](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors) | Ran it |
| [§28 Outlook 97 to 2016 turn rules off when the server goes down during an upload](OutlookBugs.md#28-outlook-97-to-2016-turn-rules-off-when-the-server-goes-down-during-an-upload) | Ran it |
| [§31 The Exchange assistants write an unset reply template GUID](OutlookBugs.md#31-the-exchange-assistants-write-an-unset-reply-template-guid) | Ran it |
| [§32 Outlook 97 to Microsoft 365 lose a category when a message can't be saved](OutlookBugs.md#32-outlook-97-to-microsoft-365-lose-a-category-when-a-message-cant-be-saved) | Ran it |
| [§44 Outlook 2002 to 2024 and Microsoft 365 can't load some Outlook 97 files](OutlookBugs.md#44-outlook-2002-to-2024-and-microsoft-365-cant-load-some-outlook-97-files) | Ran it |
| [§45 Outlook 2007 to 2024 and Microsoft 365 can't import a version 0 file with document properties](OutlookBugs.md#45-outlook-2007-to-2024-and-microsoft-365-cant-import-a-version-0-file-with-document-properties) | Ran it |
| [§46 Outlook 2013 to 2024 and Microsoft 365 can't load a relevance range, and lose the number of "add to relevance"](OutlookBugs.md#46-outlook-2013-to-2024-and-microsoft-365-cant-load-a-relevance-range-and-lose-the-number-of-add-to-relevance) | Ran it |
| [§49 Outlook 97 to Microsoft 365 crash reading back a server rule that tests the read flag](OutlookBugs.md#49-outlook-97-to-microsoft-365-crash-reading-back-a-server-rule-that-tests-the-read-flag) | Ran it |
| [§51 Outlook 97 to Microsoft 365 drop some server conditions and leave the rule on](OutlookBugs.md#51-outlook-97-to-microsoft-365-drop-some-server-conditions-and-leave-the-rule-on) | Ran it |
| [§59 A huge count in a rules file ends Outlook 97, and Outlook 2019 and later](OutlookBugs.md#59-a-huge-count-in-a-rules-file-ends-outlook-97-and-outlook-2019-and-later) | Ran it |
| [§60 Outlook 97 to Microsoft 365 read "is not" in a server rule as "is"](OutlookBugs.md#60-outlook-97-to-microsoft-365-read-is-not-in-a-server-rule-as-is) | Ran it |
| [§69 Outlook 2000 and later lose a form that isn't installed when they read their own rule back](OutlookBugs.md#69-outlook-2000-and-later-lose-a-form-that-isnt-installed-when-they-read-their-own-rule-back) | Ran it |
| [§72 A damaged copy in a server rule stops Outlook 97, and Outlook 2002 and later, reading the rules](OutlookBugs.md#72-a-damaged-copy-in-a-server-rule-stops-outlook-97-and-outlook-2002-and-later-reading-the-rules) | Ran it |
| [§73 Outlook 97 to Microsoft 365 crash running a rule that lacks a value](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value) | Ran it |
| [§75 Outlook 97 to Microsoft 365 misjudge a message's recipients when the address book fails](OutlookBugs.md#75-outlook-97-to-microsoft-365-misjudge-a-messages-recipients-when-the-address-book-fails) | Ran it |
| [§77 Outlook 2002 to Microsoft 365 lose letters in an export for Outlook 98 or 2000](OutlookBugs.md#77-outlook-2002-to-microsoft-365-lose-letters-in-an-export-for-outlook-98-or-2000) | Ran it |
| [§78 Outlook 2002 to Microsoft 365 don't upload a change made while the server couldn't be reached](OutlookBugs.md#78-outlook-2002-to-microsoft-365-dont-upload-a-change-made-while-the-server-couldnt-be-reached) | Ran it |
| [§79 Outlook 2019 to Microsoft 365 don't say that the server refused a change](OutlookBugs.md#79-outlook-2019-to-microsoft-365-dont-say-that-the-server-refused-a-change) | Ran it |
| [§80 Outlook 2000 to Microsoft 365 take a reply template that isn't there](OutlookBugs.md#80-outlook-2000-to-microsoft-365-take-a-reply-template-that-isnt-there) | Ran it |
| [§82 Outlook 2021 and later show no rules while the server can't be reached](OutlookBugs.md#82-outlook-2021-and-later-show-no-rules-while-the-server-cant-be-reached) | Ran it |
| [§85 Outlook 2000 to Microsoft 365 drop a rule's form that isn't installed](OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed) | Ran it |
| [§89 Outlook 2003 and later take "on this computer only" out of a rule](OutlookBugs.md#89-outlook-2003-and-later-take-on-this-computer-only-out-of-a-rule) | Ran it |
| [§90 Create Rule can make a rule that never runs](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs) | Ran it |
| [§92 Outlook 2002 and later crash on an address value far outside its block](OutlookBugs.md#92-outlook-2002-and-later-crash-on-an-address-value-far-outside-its-block) | Ran it |
| [§94 Outlook 2003 and later crash after Server when the server has fewer rules](OutlookBugs.md#94-outlook-2003-and-later-crash-after-server-when-the-server-has-fewer-rules) | Ran it |
| [§95 Outlook 2013 and later turn off a reply rule when they close during a run](OutlookBugs.md#95-outlook-2013-and-later-turn-off-a-reply-rule-when-they-close-during-a-run) | Ran it |
| [§98 The Exchange assistants delete rules they can't show](OutlookBugs.md#98-the-exchange-assistants-delete-rules-they-cant-show) | Ran it |
| [§101 "Custom" gives a new delegate every right](OutlookBugs.md#101-custom-gives-a-new-delegate-every-right) | Ran it |
| [§104 Outlook 2010 and later count a move on a full disk as made](OutlookBugs.md#104-outlook-2010-and-later-count-a-move-on-a-full-disk-as-made) | Ran it |
| [§111 Outlook 98 and later lose a mail's rule when they can't load their own copy](OutlookBugs.md#111-outlook-98-and-later-lose-a-mails-rule-when-they-cant-load-their-own-copy) | Ran it |
| [§115 Importing an older version's rules that the server still has ends Outlook](OutlookBugs.md#115-importing-an-older-versions-rules-that-the-server-still-has-ends-outlook) | Ran it |
| [§116 A form's property can lose the end of its name in the assistants](OutlookBugs.md#116-a-forms-property-can-lose-the-end-of-its-name-in-the-assistants) | Ran it |

## 14. Elements and parameters

Each element and parameter page has a table for each version in each of its main sections. These tables list, for each page, the versions marked "Not checked" in each section, so the gaps can be seen at a glance. A dash means every version in that section has been checked, or doesn't have the feature. An empty cell means the page has no such section.

| Page | Running | On the Exchange server | In the Rules Wizard | Importing from Outlook Express |
|---|---|---|---|---|
| [`0x0064`](Elements/0x0064.md) for each *message* | — | — | — |  |
| [`0x00C8`](Elements/0x00C8.md) where my name is in the To box ("sent directly to me" in Outlook 97 and 98) | — | — | — |  |
| [`0x00C9`](Elements/0x00C9.md) sent only to me | — | — | — |  |
| [`0x00CA`](Elements/0x00CA.md) where my name is not in the To box | — | — | — |  |
| [`0x00CB`](Elements/0x00CB.md) from *people or public group* | — | — | — | — |
| [`0x00CC`](Elements/0x00CC.md) sent to *people or public group* | — | — | — | — |
| [`0x00CD`](Elements/0x00CD.md) with *specific words* in the subject | — | — | — | — |
| [`0x00CE`](Elements/0x00CE.md) with *specific words* in the body | — | — | — | — |
| [`0x00CF`](Elements/0x00CF.md) with *specific words* in the subject or body | — | — | — |  |
| [`0x00D0`](Elements/0x00D0.md) flagged for *action* | — | — | — |  |
| [`0x00D2`](Elements/0x00D2.md) marked as *importance* | — | — | — | — |
| [`0x00D3`](Elements/0x00D3.md) marked as *sensitivity* | — | — | — |  |
| [`0x00D4`](Elements/0x00D4.md) where my name is in the To box and it is a meeting | — | — | — |  |
| [`0x00D5`](Elements/0x00D5.md) where my name is not in the To box and it is a meeting | — | — | — |  |
| [`0x00D7`](Elements/0x00D7.md) assigned to *category* category | — | — | — |  |
| [`0x00DA`](Elements/0x00DA.md) sent to *people or public group* as Cc | — | — | — |  |
| [`0x00DB`](Elements/0x00DB.md) sent to *people or public group* | — | — | — |  |
| [`0x00DC`](Elements/0x00DC.md) which is an automatic reply ("which is an Out of Office message" before Outlook 2010) | — | — | — |  |
| [`0x00DE`](Elements/0x00DE.md) which has an attachment | — | — | — | — |
| [`0x00DF`](Elements/0x00DF.md) with *selected properties* of documents or forms | — | — | — |  |
| [`0x00E0`](Elements/0x00E0.md) with a size *in a specific range* | — | — | — | — |
| [`0x00E1`](Elements/0x00E1.md) received *in a specific date span* | — | — | — |  |
| [`0x00E2`](Elements/0x00E2.md) where my name is in the Cc box | — | — | — |  |
| [`0x00E3`](Elements/0x00E3.md) where my name is in the To or Cc box | — | — | — |  |
| [`0x00E4`](Elements/0x00E4.md) uses the *form name* form | — | — | — |  |
| [`0x00E5`](Elements/0x00E5.md) with *specific words* in the recipient's address | — | — | — | — |
| [`0x00E6`](Elements/0x00E6.md) with *specific words* in the sender's address | — | — | — | — |
| [`0x00E7`](Elements/0x00E7.md) *none* (Net Folders) | — | — | — |  |
| [`0x00E8`](Elements/0x00E8.md) with *specific words* in the message header | — | — | — |  |
| [`0x00E9`](Elements/0x00E9.md) from senders on my *Exception List* | — | — | — |  |
| [`0x00EA`](Elements/0x00EA.md) *older form of `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*")* | — | — | — |  |
| [`0x00EB`](Elements/0x00EB.md) suspected to be junk e-mail or from *Junk Senders* | — | — | — |  |
| [`0x00EC`](Elements/0x00EC.md) containing adult content or from *Adult Content Senders* | — | — | — |  |
| [`0x00ED`](Elements/0x00ED.md) with a relevance *in a specific range* | — | — | — |  |
| [`0x00EE`](Elements/0x00EE.md) through the *specified* account | — | — | — |  |
| [`0x00EF`](Elements/0x00EF.md) on this computer only ("on this machine only" in Outlook 2002–2007) | — | — | — |  |
| [`0x00F0`](Elements/0x00F0.md) sender is in *specified* Address Book | — | — | — |  |
| [`0x00F1`](Elements/0x00F1.md) which is a meeting invitation or update | — | — | — |  |
| [`0x00F3`](Elements/0x00F3.md) which is an *Alert E-mail* | — | — | — |  |
| [`0x00F4`](Elements/0x00F4.md) of the *specific* form type (InfoPath) | — | — | — |  |
| [`0x00F5`](Elements/0x00F5.md) from RSS Feeds with *specified text* in the title | — | — | — |  |
| [`0x00F6`](Elements/0x00F6.md) assigned to any category | — | — | — |  |
| [`0x00F7`](Elements/0x00F7.md) from any RSS Feed | — | — | — |  |
| [`0x012C`](Elements/0x012C.md) move it to the *specified* folder | — | — | — | — |
| [`0x012D`](Elements/0x012D.md) delete it | — | — | — | — |
| [`0x012E`](Elements/0x012E.md) forward it to *people or public group* | — | — | — | — |
| [`0x012F`](Elements/0x012F.md) reply using *a specific template* | — | — | — | — |
| [`0x0130`](Elements/0x0130.md) display *a specific message* in the New Item Alert window ("notify me using …" in Outlook 97–2002) | — | — | — |  |
| [`0x0131`](Elements/0x0131.md) flag message for *action in a number of days* | — | — | — | — |
| [`0x0132`](Elements/0x0132.md) clear the Message Flag | — | — | — |  |
| [`0x0133`](Elements/0x0133.md) assign it to the *category* category | — | — | — |  |
| [`0x0136`](Elements/0x0136.md) play *a sound* | — | — | — |  |
| [`0x0137`](Elements/0x0137.md) mark it as *importance* | — | — | — |  |
| [`0x0138`](Elements/0x0138.md) mark it as *sensitivity* | — | — | — |  |
| [`0x0139`](Elements/0x0139.md) move a copy to the *specified* folder | — | — | — | — |
| [`0x013A`](Elements/0x013A.md) notify me when it is read | — | — | — |  |
| [`0x013B`](Elements/0x013B.md) notify me when it is delivered | — | — | — |  |
| [`0x013C`](Elements/0x013C.md) Cc the message to *people or public group* | — | — | — |  |
| [`0x013E`](Elements/0x013E.md) defer delivery by *a number of* minutes | — | — | — |  |
| [`0x013F`](Elements/0x013F.md) perform *a custom action* | — | — | — |  |
| [`0x0140`](Elements/0x0140.md) *none* | — | — | — |  |
| [`0x0141`](Elements/0x0141.md) *none* (Net Folders) | — | — | — |  |
| [`0x0142`](Elements/0x0142.md) stop processing more rules | — | — | — | — |
| [`0x0143`](Elements/0x0143.md) Do not search message for commercial or adult content | — | — | — |  |
| [`0x0144`](Elements/0x0144.md) redirect it to *people or public group* | — | — | — |  |
| [`0x0145`](Elements/0x0145.md) add *number* to relevance | — | — | — |  |
| [`0x0146`](Elements/0x0146.md) have server reply using *a specific message* | — | — | — |  |
| [`0x0147`](Elements/0x0147.md) forward it to *people or public group* as an attachment | — | — | — |  |
| [`0x0148`](Elements/0x0148.md) print it | — | — | — |  |
| [`0x0149`](Elements/0x0149.md) start *application* | — | — | — |  |
| [`0x014A`](Elements/0x014A.md) permanently delete it | — | — | — |  |
| [`0x014B`](Elements/0x014B.md) run *a script* | — | — | — |  |
| [`0x014C`](Elements/0x014C.md) mark it as read | — | — | — |  |
| [`0x014D`](Elements/0x014D.md) have server reply using *a specific message* | — | — | — |  |
| [`0x014E`](Elements/0x014E.md) notify me using a .NET notification | — | — | — |  |
| [`0x014F`](Elements/0x014F.md) display a Desktop Alert | — | — | — |  |
| [`0x0150`](Elements/0x0150.md) flag message with *a colored flag* | — | — | — |  |
| [`0x0151`](Elements/0x0151.md) flag message for *follow up at this time* | — | — | — |  |
| [`0x0152`](Elements/0x0152.md) clear message's categories | — | — | — |  |
| [`0x0153`](Elements/0x0153.md) apply retention policy: *retention policy* | — | — | — |  |
| [`0x0190`](Elements/0x0190.md) apply this rule *after the message arrives* | — | — | — |  |

| Page | Versions | In the Rules Wizard |
|---|---|---|
| [AccountParameter](Parameters/AccountParameter.md) | — | — |
| [AddressBookParameter](Parameters/AddressBookParameter.md) | — | — |
| [AddressParameter](Parameters/AddressParameter.md) | — | — |
| [AlertParameter](Parameters/AlertParameter.md) | — | — |
| [ApplicationParameter](Parameters/ApplicationParameter.md) | — | — |
| [CategoryParameter](Parameters/CategoryParameter.md) | — | — |
| [CustomActionParameter](Parameters/CustomActionParameter.md) | — | — |
| [DeferParameter](Parameters/DeferParameter.md) | — | — |
| [EventParameter](Parameters/EventParameter.md) | — | — |
| [FlagColorParameter](Parameters/FlagColorParameter.md) | — | — |
| [FlagForFollowUpParameter](Parameters/FlagForFollowUpParameter.md) | — | — |
| [FlagParameter](Parameters/FlagParameter.md) | — | — |
| [FolderParameter](Parameters/FolderParameter.md) | — | — |
| [FormParameter](Parameters/FormParameter.md) | — | — |
| [FormTypeParameter](Parameters/FormTypeParameter.md) | — | — |
| [ImportanceParameter](Parameters/ImportanceParameter.md) | — | — |
| [ItemTypeParameter](Parameters/ItemTypeParameter.md) | — | — |
| [MessageParameter](Parameters/MessageParameter.md) | — | — |
| [ProfileStampParameter](Parameters/ProfileStampParameter.md) | — | — |
| [RelevanceParameter](Parameters/RelevanceParameter.md) | — | — |
| [RelevanceRangeParameter](Parameters/RelevanceRangeParameter.md) | — | — |
| [RetentionPolicyParameter](Parameters/RetentionPolicyParameter.md) | — | — |
| [ScriptParameter](Parameters/ScriptParameter.md) | — | — |
| [SendersListParameter](Parameters/SendersListParameter.md) | — | — |
| [SensitivityParameter](Parameters/SensitivityParameter.md) | — | — |
| [ServerReplyParameter](Parameters/ServerReplyParameter.md) | — | — |
| [SizeParameter](Parameters/SizeParameter.md) | — | — |
| [SoundParameter](Parameters/SoundParameter.md) | — | — |
| [StringParameter](Parameters/StringParameter.md) | — | — |
| [TemplateParameter](Parameters/TemplateParameter.md) | — | — |
| [TimeParameter](Parameters/TimeParameter.md) | — | — |
| [WordParameter](Parameters/WordParameter.md) | — | — |
