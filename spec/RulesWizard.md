# The Rules Wizard

This document describes the editor Outlook uses for rules: the Rules Wizard, renamed Rules and Alerts in Outlook 2003. It covers which elements the wizard offers, how it fills in some parameters, and how its dialogs changed between versions. It is a companion to the [file format specification](Rules.md).

Unless a section says otherwise, a statement about an Outlook version was read from that version's code. The addresses are in [Decompilation notes](Decompilation.md). §4 to §13 mostly describe what Outlook 97, 98 and 2000 did when they were run, and each of those sections says how that was seen.

## Contents

* [1. Element definitions](#1-element-definitions)
  * [1.1 What a definition holds](#11-what-a-definition-holds)
  * [1.2 The masks](#12-the-masks)
  * [1.3 Hidden and refused elements](#13-hidden-and-refused-elements)
  * [1.4 The rule-set mask](#14-the-rule-set-mask)
  * [1.5 What the lists show](#15-what-the-lists-show)
* [2. Filling in parameters](#2-filling-in-parameters)
* [3. Dialogs by version](#3-dialogs-by-version)
  * [3.1 Missing values and Run Rules Now](#31-missing-values-and-run-rules-now)
* [4. Import, export and folders in Outlook 97](#4-import-export-and-folders-in-outlook-97)
* [5. Making a rule in Outlook 97](#5-making-a-rule-in-outlook-97)
* [6. Renaming a rule in Outlook 97](#6-renaming-a-rule-in-outlook-97)
* [7. Modifying a rule in Outlook 97](#7-modifying-a-rule-in-outlook-97)
* [8. The rest of the window in Outlook 97](#8-the-rest-of-the-window-in-outlook-97)
* [9. Create Rule in Outlook 97](#9-create-rule-in-outlook-97)
* [10. How Outlook 97 loads the Rules Wizard](#10-how-outlook-97-loads-the-rules-wizard)
* [11. How Outlook 97 describes a rule](#11-how-outlook-97-describes-a-rule)
* [12. The Rules Wizard in Outlook 98](#12-the-rules-wizard-in-outlook-98)
  * [12.1 Making a rule](#121-making-a-rule)
  * [12.2 Finishing a rule](#122-finishing-a-rule)
  * [12.3 Export, Import and Options](#123-export-import-and-options)
  * [12.4 How Outlook 98 describes a rule](#124-how-outlook-98-describes-a-rule)
  * [12.5 The types of rule on the first page](#125-the-types-of-rule-on-the-first-page)
  * [12.6 Values that aren't set, and rules with no action](#126-values-that-arent-set-and-rules-with-no-action)
  * [12.7 Names, Back, Cancel and "Turn on this rule"](#127-names-back-cancel-and-turn-on-this-rule)
  * [12.8 The question about "stop processing more rules"](#128-the-question-about-stop-processing-more-rules)
  * [12.9 Renaming and modifying a rule](#129-renaming-and-modifying-a-rule)
  * [12.10 Create Rule](#1210-create-rule)
  * [12.11 The rest of the window](#1211-the-rest-of-the-window)
  * [12.12 What Export Rules and Import Rules say](#1212-what-export-rules-and-import-rules-say)
  * [12.13 The junk filter's rules](#1213-the-junk-filters-rules)
  * [12.14 The limits Microsoft lists](#1214-the-limits-microsoft-lists)
  * [12.15 Rules made on the Organize pane](#1215-rules-made-on-the-organize-pane)
* [13. The Rules Wizard in Outlook 2000](#13-the-rules-wizard-in-outlook-2000)
  * [13.1 Making a rule](#131-making-a-rule)
  * [13.2 Questions and warnings](#132-questions-and-warnings)
  * [13.3 How Outlook 2000 describes a rule](#133-how-outlook-2000-describes-a-rule)
  * [13.4 Export and import](#134-export-and-import)
  * [13.5 The parts read from the code](#135-the-parts-read-from-the-code)

## 1. Element definitions

### 1.1 What a definition holds

Outlook keeps a *definition* for each element. Definitions aren't written to the file, but they decide which elements the Rules Wizard offers, which rules can run on the server, and which elements a version keeps when it loads a file. A definition holds:

* the element's group: condition, action, exception, item type (`0x0064`, "for each *message*") or event (`0x0190`, "apply this rule *after the message arrives*");
* the layout of its parameters ([Rules §8](Rules.md#8-parameters)), which isn't written to the file;
* an **item-type mask** and an **event mask** (below);
* a **client-only** flag, which matches the client-only entry on each element's page ([Elements](Elements/README.md)) for every Outlook 97 element ([Server rules §1](ServerRules.md#1-which-rules-run-on-the-server));
* the string ID of its UI text, for example "with %s in the subject". Two more strings have IDs that follow from this one:
  * The string whose ID is 1000 higher is the placeholder, which is shown underlined until a value is chosen ("specific words"). For `0x0064` it is "message".
  * The string whose ID is 2000 higher is the prompt in the edit dialog ("Specify a word or phrase to search for in the subject:"). For `0x0064` it is "Select a message type:".

### 1.2 The masks

The wizard offers an element, and a rule is consistent, only if both of the element's masks overlap the rule's. The rule's masks are built from:

* its `0x0064` ("for each *message*") item types ([ItemTypeParameter](Parameters/ItemTypeParameter.md)), and
* its `0x0190` ("apply this rule *after the message arrives*") events ([EventParameter](Parameters/EventParameter.md)): `0x1` = arrives, `0x4` = sent.

For example, "notify me when it is read" (`0x013A`) and "Cc the message to" (`0x013C`) have events `4`, so they're only offered for rules on sent messages.

When it was run, Outlook 97's wizard offered exactly the elements these masks allow ([§5](#5-making-a-rule-in-outlook-97)). So did Outlook 98's, with one exception. It doesn't offer "from senders on my *Exception List*" (`0x00E9`) for received messages, although its event mask has `0x1` ([§12.1](#121-making-a-rule)).

Outlook 97 never sets bit `0x2` of either rule mask. In the item-type mask, it would be an item type Outlook 97 never defines. In the event mask, the rule's events are copied as `0x1` → `0x1` and `0x4` → `0x4`, and the third event, "after the server receives the message" (`0x8`), is never mapped. **[Inferred]** Bit `0x2` was meant for that third event. Outlook 2010 clears event bit `0x2` in every definition, and Outlook 98–2002 reserve item-type bits `0x2` and `0x4` that no item type uses ([ItemTypeParameter](Parameters/ItemTypeParameter.md)).

### 1.3 Hidden and refused elements

Some elements fit the rule's event and still aren't in the wizard's lists. Each version's own lists were run to find them ([Decompilation §22.15](Decompilation.md#2215-the-wizards-lists)).

**Listed only when the rule already has them.** The user can keep these elements in a rule but can't add them.

| Element | Versions | Why |
|---|---|---|
| "which is an *Alert E-mail*" (`0x00F3`) | Outlook 2003–2024 and Microsoft 365 | Only alerts create it. A flag in each definition says whether the wizard may offer the element, and it is clear only for this one. |
| "from senders on my *Exception List*" (`0x00E9`) | Outlook 2003–2024 and Microsoft 365 | It fits no kind of message. |
| "of the *specific* form type" (`0x00F4`) and its exception (`0x0218`) | Outlook 2007–2013, when InfoPath isn't available | They are for InfoPath forms. |

Outlook 2016–2024 and Microsoft 365 no longer check for InfoPath, so they always list `0x00F4` and `0x0218`. Clicking the element's value does nothing in these versions. The value can't be set, so the wizard doesn't finish a rule with one ([Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element), [§12.10](Decompilation.md#1210-evidence-for-each-element), [§13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).

**Never listed, even when the rule has them.**

| Element | Versions |
|---|---|
| "from senders on my *Exception List*" (`0x00E9`) | Outlook 98–2002 |
| "with a relevance *in a specific range*" (`0x00ED`) and "add *number* to relevance" (`0x0145`) | Outlook 2000–2007 without a registry key ([§13.1](#131-making-a-rule)), and Outlook 2010 |
| "perform *a custom action*" (`0x013F`) | Outlook 2013–2024 and Microsoft 365. In the later updates of Outlook 2010 too, unless unsafe actions are allowed. |
| "start *application*" (`0x0149`) and "run *a script*" (`0x014B`) | Outlook 2019–2024 and Microsoft 365, unless unsafe actions are allowed. The later updates of Outlook 2010, 2013 and 2016 do the same. |

[Running §6](Running.md#6-unsafe-actions) describes unsafe actions. The first releases of Outlook 2010, 2013 and 2016 list "start *application*" and "run *a script*". The relevance elements fit no kind of message from Outlook 2013 on ([`0x00ED`](Elements/0x00ED.md)).

**Redirect and server reply.** Only the Exchange server can carry out "redirect it to *people or public group*" (`0x0144`) and "have server reply using *a specific message*" (`0x0146`). Every version that has them, from Outlook 2000 to Microsoft 365, leaves them out when the store has no Exchange server rules, such as a PST. It does so even when the rule already has them.

Outlook 2000 has a test in its code for those two actions. Outlook 2002 added a field to its definitions that is set only for them. **[Inferred]** The field marks the actions that only the server can carry out.

A store without server rules affects these two actions in other places too:

| Version | Effect |
|---|---|
| Outlook 2002 | A rule run by Outlook fails with "This action is not available in the current mode." |
| Outlook 2003 | Run Rules Now doesn't list a rule with one of them. A redirect run by Outlook fails with "The redirect action is not currently supported with Run Rules Now." A server reply runs like "reply using *a specific template*" (`0x012F`). |
| Outlook 2007–2010 | As in Outlook 2003. Changing the value of one of them is refused with "This action is not available in the current mode.", and turning on a rule that has one is refused with "This rule is not available in the current mode." |

From Outlook 2003 on, the wizard's first page would also leave out a template with one of these actions, but no template has one.

**Elements that depend on the account or the store.**

* Outlook 2000 offers "through the *specified* account" (`0x00EE`, `0x0214`) only when mail support isn't Corporate or Workgroup ([§13.1](#131-making-a-rule)).
* Outlook 2010–2024 and Microsoft 365 offer the retention policy action (`0x0153`) only when the mailbox has retention policies.
* Outlook 2013–2024 and Microsoft 365 don't offer "mark it as *importance*" (`0x0137`) for an Exchange ActiveSync store. They ask whether the store supports the undocumented interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}`, and of the stores that Office's own providers make, only those do ([ImportanceParameter](Parameters/ImportanceParameter.md)). **[Inferred]** An Outlook.com account added in Outlook 2013 is one of them.

The evidence is in [Decompilation §10.2](Decompilation.md#102-definitions-and-parameters), [§11.2](Decompilation.md#112-definitions-and-parameters), [§12.3](Decompilation.md#123-definitions-and-parameters), [§13.3](Decompilation.md#133-definitions-and-parameters), [§14.3](Decompilation.md#143-definitions-and-parameters), [§15.3](Decompilation.md#153-definitions-and-parameters) and [§15.10](Decompilation.md#1510-evidence-for-each-element).

### 1.4 The rule-set mask

The rule-set mask exists in Outlook 2003 and 2007. Each of Outlook 2003's element definitions has a mask of the kinds of rule set the element belongs to, and Outlook's own rules always use kind `2`. The mask isn't written to the file, but it decides which elements survive loading:

* After reading an element whose mask lacks bit `0x2`, Outlook discards it and doesn't add it to the rule. Only the hidden actions `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification") have such a mask (`1`). Nothing in Outlook 2003 creates either of them: they appear only in the definition table, so Outlook 2003 can neither make nor keep them. Outlook 2007 still drops these elements.
* The Rules Wizard offers only elements whose mask overlaps the rule's.
* In a rule set without bit `0x1`, Outlook treats some elements as tied to this computer, and links them to the condition "on this computer only" (`0x00EF`). They are:
  * "play *a sound*" (`0x0136`), "start *application*" (`0x0149`) and "run *a script*" (`0x014B`);
  * the account condition and exception (`0x00EE`, `0x0214`);
  * the address book condition and exception (`0x00F0`, `0x0215`);
  * moving or copying to some folders.

**[Inferred]** Bit `0x1` marks rules that run on the server. Outlook treats no element as tied to the computer in a rule set with this bit. `0x014D` ("have server reply using *a specific message*") is also the only element whose event mask is `0x2`, the event bit that was **[Inferred]** meant for "after the server receives the message" ([§1.2](#12-the-masks)). Nothing in Outlook 2003 or 2007 supports this guess, though, and the Out of Office rules don't explain it ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Rules Appendix A](Rules.md#appendix-a-open-questions)).

Outlook 2010 removes the rule-set mask, and with it any use of bit `0x1`. Its definitions still have the field, but it is `0` in every one and is no longer used, so no element is dropped when loading. The two elements with mask `1`, `0x014D` and `0x014E`, are gone. Outlook 2013–2024 and Microsoft 365 are the same. Outlook 2010 still links the elements tied to this computer to "on this computer only" (`0x00EF`), without testing a mask ([§3](#3-dialogs-by-version)).

### 1.5 What the lists show

Each page lists the elements the rule already has first, ticked, and then the elements it could have. The rule's own elements don't appear in the order they have in the rule:

| Version | Order of the rule's own elements |
|---|---|
| Outlook 97–2000 | The list's usual order |
| Outlook 2002–2024 and Microsoft 365 | The reverse of the list's usual order |

An element the rule already has is listed even when it doesn't fit the rule's event, apart from the ones that are never listed ([§1.3](#13-hidden-and-refused-elements)). For example, a rule for sent messages that has "sent directly to me" (`0x00C8`), which is only for received ones, shows it ticked.

[§5](#5-making-a-rule-in-outlook-97), [§12.1](#121-making-a-rule) and [§13.1](#131-making-a-rule) give the lists of Outlook 97, 98 and 2000. These are Outlook 2002's, with the number of elements and their usual order, for a store with Exchange server rules:

| Page | For received messages | For sent messages |
|---|---|---|
| Conditions | 28: `0x00CB`, `0x00CD`, `0x00EE`, `0x00C9`, `0x00C8`, `0x00D2`, `0x00D3`, `0x00D0`, `0x00E2`, `0x00E3`, `0x00CA`, `0x00CC`, `0x00CE`, `0x00CF`, `0x00E8`, `0x00E5`, `0x00E6`, `0x00D7`, `0x00DC`, `0x00DE`, `0x00E0`, `0x00E1`, `0x00E4`, `0x00DF`, `0x00EB`, `0x00EC`, `0x00F0`, `0x00EF` | 13: `0x00CD`, `0x00EE`, `0x00D2`, `0x00D3`, `0x00CC`, `0x00CE`, `0x00CF`, `0x00E5`, `0x00D7`, `0x00DE`, `0x00E0`, `0x00E4`, `0x00DF` |
| Actions | 21: `0x012C`, `0x0133`, `0x0130`, `0x012D`, `0x014A`, `0x0139`, `0x012E`, `0x0147`, `0x0144`, `0x0146`, `0x012F`, `0x0131`, `0x0132`, `0x0137`, `0x0148`, `0x0136`, `0x0149`, `0x014C`, `0x014B`, `0x0142`, `0x013F` | 11: `0x0133`, `0x0139`, `0x0131`, `0x0137`, `0x0142`, `0x013F`, `0x0138`, `0x013A`, `0x013B`, `0x013C`, `0x013E` |
| Exceptions | 25: `0x01F7`, `0x01F9`, `0x0214`, `0x01F5`, `0x01F4`, `0x01FE`, `0x01FF`, `0x01FC`, `0x020E`, `0x020F`, `0x01F6`, `0x01F8`, `0x01FA`, `0x01FB`, `0x0213`, `0x0211`, `0x0212`, `0x0203`, `0x0208`, `0x020A`, `0x020C`, `0x020D`, `0x0210`, `0x020B`, `0x0215` | 13: `0x01F9`, `0x0214`, `0x01FE`, `0x01FF`, `0x01F8`, `0x01FA`, `0x01FB`, `0x0211`, `0x0203`, `0x020A`, `0x020C`, `0x0210`, `0x020B` |

Later versions change these lists. An element is in both kinds of list unless the table says otherwise.

| Version | Added | Removed |
|---|---|---|
| Outlook 2003 | `0x00F1`, `0x0216`. For received messages, `0x0150` and `0x014F`. For sent messages, `0x00EF`. | `0x00EB`, `0x00EC` |
| Outlook 2007 | `0x00F5`, `0x00F6`, `0x00F7`, `0x0152`, `0x0219`, `0x021A`, `0x021B`. For received messages, `0x0151`. | For received messages, `0x0131` and `0x0150` |
| Outlook 2010 | None | None |
| Outlook 2013 | None | `0x013F` |
| Outlook 2016 | `0x00F4`, `0x0218` | None |
| Outlook 2019–2024 and Microsoft 365 | None | `0x0149`, `0x014B` |

Outlook 2003 also moves "display *a specific message* in the New Item Alert window" (`0x0130`) near the end of the actions, after `0x013F`.

## 2. Filling in parameters

**Document properties** ([FormParameter: MatchIfMissing](Parameters/FormParameter.md#matchifmissing)). How the Document or Form Properties dialog sets MatchIfMissing depends on the version:

* **Outlook 97** writes two records for an Office document property picked from the menu, the first with MatchIfMissing `1` and then a copy with `0`. A form's own field gets one record, with `0`.
* **Outlook 98–2024 and Microsoft 365** write one record, with MatchIfMissing `0`. When the user opens a pair that Outlook 97 made and clicks OK, they write the pair again, and the copy can get another property's tag ([Outlook bugs §19](OutlookBugs.md#19-outlook-97-to-microsoft-365-give-a-document-propertys-copy-another-propertys-tag)).

**Scripts** ([ScriptParameter](Parameters/ScriptParameter.md)). In Outlook 2002 and later, the "Select Script" dialog lists the procedures that Outlook reads from its VBA project. Choosing one fills in Name and Function, and with no procedures the dialog clears both. In Outlook 2002 and 2003, each entry in the list has two strings of up to 255 characters. Choosing an entry copies its second string into Name and its first into Function, and the dialog finds the current choice by comparing Name.

## 3. Dialogs by version

This section says how the user interface changed from version to version. Dialog numbers are resource IDs, which stay the same across versions.

**Outlook 97.** The Rules Wizard is an add-in ([§10](#10-how-outlook-97-loads-the-rules-wizard)).

* Its Options dialog (2322) has "Update server" (Manually, Automatically, Update Now), "Import and Export" with Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules" ([Rules §4](Rules.md#4-rulesheader)).
* It exports and imports G0 files ([§4](#4-import-export-and-folders-in-outlook-97)), and its resources include a "Rules Wizard rule set (\*.rst)" file type.
* Its wizard for a new rule has pages 2301 and 2303–2306, the same numbers as in Outlook 2002, and a dialog for each kind of value ([§5](#5-making-a-rule-in-outlook-97)).
* Rename is dialog 2324 ([§6](#6-renaming-a-rule-in-outlook-97)), and "Rules in Error" is 2326. Its resources also hold a "Run Rules Now" dialog (2327), but no code in it opens that dialog.

**Outlook 98.** The Options dialog (2322) has the same settings as Outlook 97's, with "Update server" renamed "Update Exchange server", Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules". The resources also hold a dialog 2329 with the same title and the same controls, and this is the one the Options button opened when Outlook 98 was run ([§12.3](#123-export-import-and-options)). The Inbox Assistant conversion is dialog 2323 ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)), and the client/server conflict dialog is 234 ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

**Outlook 2000.** The UI strings and dialogs move into a separate resource DLL, `OUTLLIBR.DLL`, with the same IDs. The Options dialog (2322) no longer has the Inbox Assistant option. The prompt (2323) is still in the resources, unchanged, but Outlook 2000 doesn't show it: it converts the Inbox Assistant's rules without asking ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)). The Download Options dialog (1129) builds the rule with Flags `0x40` ([Rules §5.2](Rules.md#52-rule-flags)). [§13](#13-the-rules-wizard-in-outlook-2000) describes the wizard.

**Outlook 2002.**

* Main dialog 2300: "Apply changes to this folder", the ordered rule list with Move Up and Move Down, the rule description with underlined values to edit, and New, Copy, Modify, Rename, Delete, Run Now and Options. Copy (dialog 2999, "Copy rule to...") copies a rule to another folder's rules.
* Wizard pages 2301 (template or blank rule), 2303 (conditions), 2304 (actions), 2305 (exceptions) and 2306 (name, "Run this rule on messages already in the current folder", "Turn on this rule", "Create this rule on all accounts").
* One dialog per parameter, each matching the parameter's fields in [Rules §8](Rules.md#8-parameters):
  * "Search Text" 2331 (a list of words, one parameter per entry);
  * "Flagged Message" 2307;
  * "Flag Message" 2316 (flag and "by" days);
  * "Importance" 2312;
  * "Sensitivity" 2314;
  * "Message Size" 2315 (at least / at most, KB);
  * "Date Received" 2318 (after / before);
  * "Document or Form Properties" 2311 (field, condition, value);
  * "Notification Message" 2313;
  * "Deferred Delivery" 2310 (minutes);
  * "Select Custom Action" 2309 (action and "Action value");
  * "Relevance" 2332;
  * "Account" 2333;
  * "Edit Exception List" 23001 for the junk-mail lists.
* "Rules in Error" 2326 lists the client rules that failed while running ([Running §5](Running.md#5-errors)). "Run Rules Now" 2330 runs chosen rules on a folder, optionally with subfolders.
* Options dialog 2322: "Import and export" with Export Rules and Import Rules buttons, and "Rules upgrade" with Upgrade Now ([Rules §9.3](Rules.md#93-upgrading-rules)).
* Download Options dialog 1129 builds the Flags `0x40` rule. Dialog 2215, "Offline rules turned on", offers "Turn off big item rule" and "Move big items back to Inbox".
* Remote mail's "Filter Messages" dialog (1910), "Download only header for items larger than…", doesn't create a rule; only "Download Options" does.
* The conflict dialog is resource 234 ("Rules Wizard", buttons Client / Server).
* Each element's text comes from its definition: text, placeholder and prompt, as in Outlook 97 ([§1](#1-element-definitions)). Outlook 2002's English wording matches [Rules §7](Rules.md#7-elements), with "people or distribution list" for *people or public group*.
* The resources still contain Outlook 97's "Rules Wizard rule set (\*.rst)" file type and its "Your client rules have been modified more recently than your Exchange Server rules" message, but nothing uses them.

**Outlook 2003.** Compared with Outlook 2002:

* The Rules Wizard becomes **Rules and Alerts** on the Tools menu. Dialog 2300 is now "E-mail Rules", and a new page 2302, "Manage Alerts", lists Office alerts (2334 "New Alert", with an alert source or web site address; 2335 "Alert Properties", with Alert Source, Alert Description, Modify Alert and View Item). These alerts are what create condition `0x00F3` ("which is an *Alert E-mail*").
* New dialog 2336, "Select Flag Color" ("Flag message using this color"), for `0x0150` ([FlagColorParameter](Parameters/FlagColorParameter.md)).
* Renamed: 2313 "Notification Message" → "Alert Message", for `0x0130` ("display *a specific message* in the New Item Alert window"); 2321 "New Messages of Interest" → "New Item Alerts".
* Removed: 1910 "Filter Messages" and 2323, the question about Inbox Assistant rules.
* **Templates.** The wizard's templates come in two groups, "Stay Organized" and "Stay Up to Date", plus the blank rules "Check messages when they arrive" and "Check messages after sending". There are eight templates, all for received messages:
  * "Stay Organized" has five: move messages from someone, move messages with specific words in the subject, move messages sent to a distribution list, delete a conversation, and "Flag messages from someone with a colored flag".
  * "Stay Up to Date" has three: show mail from someone in the New Item Alert window, play a sound, and "Send an alert to my mobile device when I get messages from someone". The last one makes a rule with "forward it to" (`0x012E`).
  * The colored flag and mobile device templates are new.
  * The texts of a template for assigning categories are still there, but nothing uses them.
* The old junk-mail lists remain as `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt` strings, next to the new Junk E-mail Filter's options.
* The Options dialog keeps Outlook 2002's "Rules upgrade" section and "Upgrade Now" button.
* **Marks in the list of rules.** Besides "(client-only)", a rule's name can be followed by:
  * "(For other machine)", when the rule has "on this machine only" (`0x00EF`) with another computer's ID;
  * "(Error)", when an element's value is missing;
  * "(OOF)" or "(External)", for two states in memory that also keep Outlook from running the rule. What sets them wasn't found.
* **Rules with missing values.** Saving turns them off, and asks "Some of your rules do not have all their options set. If you save your rules, these rules with missing options will be deactivated. Do you want to save your rules?"
* **Stop processing more rules.** The question about a rule with it and a client-only condition ([§12.8](#128-the-question-about-stop-processing-more-rules)) now reads "The rule has a condition that the server cannot process. The action 'stop processing more rules' will prevent all remaining server rules from being carried out. Are you sure this is what you want to do?"
* **Newer rules.** The description of a rule newer than 1100000 is "This rule was created by an unknown version of Outlook. No description can be displayed."

**Outlook 2007.** Compared with Outlook 2003:

* The main window (2300) adds a "Rule List" and an "Enable rules on all RSS Feeds" checkbox. The conditions `0x00F5` ("from RSS Feeds with *specified text* in the title") and `0x00F7` ("from any RSS Feed") check this setting. It is the DWORD value `EnableRulesOnAllRss` under `HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Outlook\Options\RSS`. Later versions keep it under their own number: `14.0`, `15.0`, and `16.0` from Outlook 2016 on.
* A new "Flag Message" dialog (2337, "Flag to:" and "For:") edits the follow-up action `0x0151` ("flag message for *follow up at this time*").
* The junk-mail list editors are gone ("Edit Junk Senders" 23000, "Edit Exception List" 23001, and the sender dialog 23002), matching the removal of the old junk-mail conditions.
* Its wizard has ten templates, all for received messages, and two blank rules:

  | Group | Template | Elements |
  |---|---|---|
  | Stay Organized | Move messages from someone to a folder | `0x00CB`, `0x012C` |
  | | Move messages with specific words in the subject to a folder | `0x00CD`, `0x012C` |
  | | Move messages sent to a distribution list to a folder | `0x00CC`, `0x012C` |
  | | Delete a conversation | `0x00CD`, `0x012D` |
  | | Flag messages from someone for follow-up | `0x00CB`, `0x0151` |
  | | Move Microsoft Office InfoPath forms of a specific type to a folder | `0x00F4`, `0x012C` |
  | | Move RSS items from a specific RSS Feed to a folder | `0x00F5`, `0x012C` |
  | Stay Up to Date | Display mail from someone in the New Item Alert Window | `0x00CB`, `0x0130` |
  | | Play a sound when I get messages from someone | `0x00CB`, `0x0136` |
  | | Send an alert to my mobile device when I get messages from someone | `0x00CB`, `0x012E` |
  | Start from a blank rule | Check messages when they arrive | event `0x1` |
  | | Check messages after sending | event `0x4` |

  * The follow-up template replaces "Flag messages from someone with a colored flag", and the InfoPath and RSS templates are new. The InfoPath one is there only when InfoPath is available.
  * The resources still have templates for messages the user sends, for notifications and for assigning categories, but nothing uses them.
* Using an RSS condition asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?", unless "Enable rules on all RSS Feeds" is already on.
  * It comes when the user ticks "from any RSS Feed" (`0x00F7` or `0x021B`), sets the words of `0x00F5` or `0x0219`, or uses Create Rule on an RSS item.
  * Yes turns the setting on. Any other answer leaves the condition unticked, or doesn't open its dialog.
* It refuses two kinds of folder that Outlook 2003 has no message for: "Cannot copy or move messages to a read-only folder." and ""*name*" is a special folder. You cannot move or copy items into this folder."
* The question about older versions of Outlook also comes for the elements that need 1200000: `0x00F4`–`0x00F7`, `0x0151`, `0x0152` and `0x0218`–`0x021B`.
* The question about "stop processing more rules" now covers every condition that the definitions mark as client-only. So it also covers `0x00E5` ("with *specific words* in the recipient's address"), `0x00EF` ("on this machine only"), `0x00F4` (the InfoPath form type) and their exceptions. Outlook 2003 has a fixed list without `0x00E5`.
* Some messages are new or have new words:
  * A rule that can't be uploaded gives "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. This could be because some of the parameters are not supported, or there is insufficient space to store all of your rules."
  * A rule with no name gives "This rule must have a name. Specify a name for this rule." in the wizard, and "The rule must have a name. Type one in the New name of rule box, or click Cancel." in Rename.
  * A file from a later version gives "Cannot import rules. The rules were created with a later version."
  * Rules of its own that it can't use give "Outlook detected existing rules created by an unsupported version. If you want to use rules in this version of Outlook, the existing rules must be deleted. Delete rules now?"
  * "Please" is gone from several messages, such as "Enter a whole number between *n* and *m*." and "Enter a valid date."
* The object model saves rules through the same code, with messages of its own: "One or more rules is in conflict. You must resolve the conflict before rules can be saved.", "One or more rules cannot be saved because of invalid actions or conditions." and, when the save runs out of memory or space, "You cannot add another rule because you have exceeded the maximum number of rules for this store." The code that saves has no fixed limit on the number of rules.
* The evidence is in [Decompilation §8.10](Decompilation.md#810-evidence-for-each-element).

**Outlook 2010.** Compared with Outlook 2007:

* **Main window (2300):** the RSS checkbox becomes "Enable rules on all messages downloaded from RSS Feeds", and the window gains the note about rules Outlook can't show ([Server rules §8](ServerRules.md#8-rules-outlook-cant-show)).
* **Options (2322):** "We recommend that you upgrade your rules for better performance, unless you also use Outlook 2002 or earlier".
* **Run Rules Now (2330):** adds Select All and Unselect All.
* **New Item Alerts (2321)** becomes "New Mail Alerts".
* **Retention policies:** new dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361), used outside the Rules Wizard; the rule's parameter text is "retention policy".
* **Wording:** "people or distribution list" becomes "people or public group", the Out of Office condition becomes "which is an automatic reply", and "on this machine only" becomes "on this computer only". The blank-rule templates become "Apply rule on messages I receive" and "Apply rule on messages I send".
* **Removed:** the junk-mail texts ("from senders on my %s", "suspected to be junk e-mail or from %s", "containing adult content or from %s", "Do not search message for commercial or adult content" and the three list names), and the string table entry "Rules Wizard". The dialogs are still titled "Rules Wizard", and "Select Custom Action" (2309) is still there.
* **Templates.** The first page offers nine templates, all for received messages, and the two blank rules. "Delete a conversation" is gone, each template has an example text, and the five that move messages also have "stop processing more rules" (`0x0142`).

  | Group | Template | Elements |
  |---|---|---|
  | Stay Organized | Move messages from someone to a folder | `0x00CB`, `0x012C`, `0x0142` |
  | | Move messages with specific words in the subject to a folder | `0x00CD`, `0x012C`, `0x0142` |
  | | Move messages sent to a public group to a folder | `0x00CC`, `0x012C`, `0x0142` |
  | | Flag messages from someone for follow-up | `0x00CB`, `0x0151` |
  | | Move Microsoft InfoPath forms of a specific type to a folder | `0x00F4`, `0x012C`, `0x0142` |
  | | Move RSS items from a specific RSS Feed to a folder | `0x00F5`, `0x012C`, `0x0142` |
  | Stay Up to Date | Display mail from someone in the New Item Alert Window | `0x00CB`, `0x0130` |
  | | Play a sound when I get messages from someone | `0x00CB`, `0x0136` |
  | | Send an alert to my mobile device when I get messages from someone | `0x00CB`, `0x012E` |

  The InfoPath template is there only when InfoPath is available.
* **A public group as the sender.** When a name chosen for "from *people or public group*" is a public group of the Exchange address book, Outlook asks "To filter messages you receive as a member of a public group, we recommend using a 'sent to' condition. A 'from' condition will apply the rule to all messages received from any member of the public group. Do you want to remove public groups from this condition?" Yes leaves the groups out.
* **A contact group.** The question is now "'*name*' is a contact group that may not be used with this feature. Would you like to use the individual members of '*name*' instead?", in a plain Yes and No message. The dialog "Add Personal Distribution List" (2320) is gone.
* **The client-only warning** comes when the store the rules are kept in has Exchange server rules. Outlook 2007 goes by whether the profile has the Exchange service.
* **The question about "stop processing more rules"** comes for any kind of store, but not while Outlook works offline.
* **The question about a folder that doesn't support Unicode** comes for a rule of any version. Outlook 2007 asks it only at version 1000000 or later.
* **"On this computer only"** (`0x00EF`) is added to a rule with "play a sound", "start application", "run a script", an account element or an address book element. It is also added with a move or copy to a folder in another store than the rules' own ([FolderParameter](Parameters/FolderParameter.md)), and with a recipient whose address type is `MOBILE`.
* **HTTP e-mail accounts.** The two messages that rules can't filter them are gone, and the account dialog lists every mail account.
* **An error reading the server's rules** gives "There was an error reading the rules from the server. The format of the server rules was not recognized. …".
* **Create Rule** refuses a message sent only to a public group with "To create a rule from this message, you must add a subject or at least one individual recipient. The rule can’t be based on a message sent only to a public group."
* **Export file types** are still in `OUTLLIBR.DLL` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).
* The evidence is in [Decompilation §9.9](Decompilation.md#99-evidence-for-each-element).

**Outlook 2013.** Compared with Outlook 2010:

* **Removed:** "Select Custom Action" (2309) and the string "a custom action", with the custom action itself ([Rules §7.4](Rules.md#74-actions)). The UI text "perform %s" is still in the string table, and the definition still points to it.
* **Main window (2300), finish page (2306) and Run Rules Now (2330)** each lose one `NativeFontCtl` control, and so do the tab dialogs 2998 and 3001. Their texts are unchanged.
* **Unchanged:** the client/server prompt (234), 2301–2305, 2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361). The relevance texts ("with a relevance %s", "add %s to relevance") and "apply retention policy: %s" are still there.
* **Templates:** the same nine templates and two blank rules as in Outlook 2010, with the same elements and example texts.
* **Reworded messages:**
  * A missing value: "We can't save your rule yet because a value is missing. To set it, click the underlined text in the rule description area."
  * The client-only warning: "This rule will only run when you check your email in Outlook. If Outlook isn't running, this rule won't work for email you check online or from another device." It appears in the same cases as in Outlook 2010.
* **The command "Create Rule..."** is now written with four dots, "Create Rule....".
* The questions about a contact group, a public group as the sender, and RSS feeds are the same as in Outlook 2010. No new question or warning was found.
* The Outlook Express import dialogs are gone ([Importing from Outlook Express](Import.md)).
* The evidence is in [Decompilation §10.9](Decompilation.md#109-evidence-for-each-element).

**Outlook 2016.** Compared with Outlook 2013, the rules dialogs are unchanged: the client/server prompt (234), the main window (2300), 2301–2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Run Rules Now (2330), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361). The welcome dialog (13000) now names Outlook 2016 ([Decompilation §11.6](Decompilation.md#116-rules-and-alerts-dialogs)).

* **Templates:** eight, as in Outlook 2013 but without "Move Microsoft InfoPath forms of a specific type to a folder". The other eight and the two blank rules have the same elements and texts.
* The questions and warnings are the same as in Outlook 2013 and come in the same cases. No new one was found.
* The evidence is in [Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element).

**Outlook 2019.** Compared with Outlook 2016 ([Decompilation §12.7](Decompilation.md#127-rules-and-alerts-dialogs)):

* **Text only:** the main window (2300) is titled "Email Rules" instead of "E-mail Rules", and Create Rule (3002) says "When I get email …".
* **Automatic Replies** (3662) adds "Block my calendar for this period", "Automatically decline new invitations for events that occur during this period", a "Title:" field and a link to get the Outlook app for mobile devices.
* **Unchanged:** 234, 2301–2307, 2310, 2321, 2322, 2326, 2330, 3663, 1361 and 13000, which still names Outlook 2016. The element texts are all still there.
* **Refused elements:** the wizard no longer offers "start application" or "run a script" unless unsafe actions are allowed ([Running §6](Running.md#6-unsafe-actions)).
* **Templates:** the same eight and the same two blank rules as in Outlook 2016.
* **Folders with work content:** when Windows Information Protection is on, the dialog that chooses a folder can refuse a folder in a store that belongs to another work identity. No folder is then chosen. The Rules and Alerts window also checks each client-only rule that moves or copies messages. A rule that the policy refuses is marked like one with a missing value, and the window says "One or more rules contain errors. Delete or modify these rules."
* **Screen readers:** each rule in the list has a text with its name, its actions, and "Active Rule" or "Disabled Rule".
* The questions and warnings are the same as in Outlook 2016 and come in the same cases.
* The evidence is in [Decompilation §12.10](Decompilation.md#1210-evidence-for-each-element).

**Outlook 2021–2024 and Microsoft 365** (November 2026). The rules dialogs, templates, questions and warnings are the same as in Outlook 2019:

* **Dialogs:** every rules dialog (234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000) and the four Exchange assistant dialogs in `MAPIR.DLL` are byte-identical to Outlook 2019's, and the element texts are all there ([Decompilation §13.7](Decompilation.md#137-rules-and-alerts-dialogs), [§14.7](Decompilation.md#147-rules-and-alerts-dialogs), [§15.7](Decompilation.md#157-rules-and-alerts-dialogs)). Outlook 2021's `OUTLLIBR.DLL` is much smaller than Outlook 2019's because its bitmaps and icons moved out.
* **The wizard** has the same eight templates and two blank rules, and asks the same questions and gives the same warnings in the same cases. The checks for Windows Information Protection are the same too ([Decompilation §13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).

**Microsoft 365** also has two new features. Both are off by default, and Office's online service can turn them on. Whether Microsoft has done so can't be seen in the code.

* **Refusing to forward.** Outlook can refuse "forward it to" (`0x012E`), "redirect it to" (`0x0144`) and "forward it as an attachment" (`0x0147`) when the rules belong to a personal Microsoft account that is signed in to Office. It then shows a message that begins "For additional security, you need to go to Outlook on the web for forwarding and redirect rules.", with a button that opens the account's rules page on the web.
  * It stops Next and Finish in the wizard, changing the action's people in the description box, and turning such a rule on in the Rules and Alerts window.
  * Import Rules still imports such a rule, but turns it off.
  * Rules that are already on still run.
* **A notice.** Outlook can show "Email forwarding is on" in its main window when a rule that is on has one of the three actions. It does this only for a personal Microsoft account, and only for 28 days after it first sees the rule. It doesn't change the rule.

### 3.1 Missing values and Run Rules Now

The window can hold a rule that lacks a value. OK treats two cases differently:

* **A value is gone.** The rule names a folder that was deleted, or an account that Outlook can't find.
* **A value was never filled in.** An imported rule has no people or no category, for example.

| Version | A value is gone | A value was never filled in |
|---|---|---|
| Outlook 97–2002 | OK shows "A value in the Rule Description box has not been set." and the window stays open. | OK saves the rule turned on, with no message. Once the user has edited a value in the window's description, OK refuses as in the first case. |
| Outlook 2003 | OK asks "Some of your rules do not have all their options set. …" and turns the rule off. | The same. |
| Outlook 2007–2024 and Microsoft 365 | Not checked | OK asks the same question and turns the rule off. |

* From Outlook 98, "Rule description" is in single quotes in the first message.
* In Outlook 97–2002, a rule with no people that OK lets through crashes Outlook when it is uploaded ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-person-condition-with-no-people)).
* Outlook 2010–2016 also have a message for when the window opens, "One or more rules contain errors. Delete or modify these rules." (read from the code).

"Run Rules Now", which came with Outlook 2000, doesn't list every rule. All versions leave out a rule with a missing or invalid value, and a rule with an element that the store doesn't support. In a store without Exchange server rules they also leave out rules with redirect (`0x0144`) or server reply (`0x0146`). The rest depends on the version:

| Version | Newest rule listed | A rule for another computer |
|---|---|---|
| Outlook 2000 | Its rules have no version of their own | Not in this version |
| Outlook 2002 | 1000000 | Listed |
| Outlook 2003 | 1100000 | Left out |
| Outlook 2007 | 1200000 | Left out |
| Outlook 2010–2024 and Microsoft 365 | `0x140000` | Left out |

Both tables come from running each version ([Decompilation §22.7](Decompilation.md#227-rules-with-a-missing-value), [§22.2](Decompilation.md#222-run-rules-now)). Outlook 97 has the "Run Rules Now" dialog in its resources and never opens it. Outlook 98 doesn't have it.

## 4. Import, export and folders in Outlook 97

What follows was seen by running Outlook 97's Rules Wizard dialog and its Import Rules and Export Rules ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**Export Rules** writes a G0 file: the rule count and the rules in the dialog's list, with no header or footer ([Rules §3.1](Rules.md#31-generations)). With no rules in the list it writes nothing and shows "There are no rules defined for export." It looks for values that aren't set only when the user has changed a value in the window's rule description. If it then finds one, such as a category tidied to nothing, it shows Finish's message ([§5](#5-making-a-rule-in-outlook-97)) and writes nothing. A rule name without a tab gets one, as when Outlook 97 saves its own copy ([Rules §5.1](Rules.md#51-ruleheader)).

**Import Rules** reads only G0 files. A stream with a version stamp, including Outlook 97's own copy and Outlook 98's files, is refused like any file it can't read, with "The file you are trying to import has an improper format. No rules were added." It reads the whole file before adding anything, so a refused file adds no rules.

* An element ID Outlook 97 doesn't define, such as `0x0213`, `0x00E8` or `0x00D4`, is refused with the same message, and the window's rules are kept.
* A file of only the rule count `00 00` is accepted with no message: nothing is added, and the selected rule stays selected.
* Import Rules opens the file for reading and lets other programs read and write it while it reads. A file part of which another program has locked can't be read, and is refused with the same message, so Outlook 97 reports the locked file as one with an improper format ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)). The window's rules are kept.
* A file that another program has open in a way that stops Import Rules opening it, as when that program shares nothing, is refused by the Open dialog itself, before Import Rules opens it.
* Rule names in MFC's other string forms load ([Rules §2.2](Rules.md#22-string)). Every Outlook 97 sample, imported and exported again, comes back byte for byte when its folders resolve (below).

**Folders.** When the dialog shows the rules, on opening and after Import Rules, Outlook 97 checks the folder of every "move it to" and "move a copy to" action against the message stores in the profile ([FolderParameter](Parameters/FolderParameter.md)). It opens the store and then the folder, by their entry IDs:

| The folder | What Outlook 97 does |
|---|---|
| Found, and the user can change it | Keeps it, with the folder's current display name as FolderName |
| Found, and it is the top of the store's folders | Keeps it, with the store's display name as FolderName |
| Found, but the user can't change it: its `PR_ACCESS` (`0x0FF40003`) lacks `MAPI_ACCESS_MODIFY` | Empties the folder (both entry IDs and FolderName), disables the rule and sets RunError |
| Not found, because its store isn't in the profile or the store doesn't have it | The same as for a folder the user can't change |

Loading Outlook 97's own copy checks nothing. A rule whose folder has gone keeps it until the dialog shows the rule.

A rule whose folder was emptied is listed turned off, with the placeholder "specified" for its folder, and no message says so. The folder is then a value that isn't set, so the window's OK shows Finish's message: "A value in the Rule Description box has not been set." ([§5](#5-making-a-rule-in-outlook-97)). OK doesn't rewrite Outlook 97's own copy then, but Export Rules writes the rule with its empty folder, unless the user has changed a value in the rule description (above). So an export can hold the emptied folder while the own copy still holds the old one.

This was seen in Outlook 97 with these folders:

* with Windows Messaging's own MAPI, a renamed folder, the top of the store's folders, a folder entry ID the store doesn't have, and a folder in another Personal Folders file. The rules were in the rules file or were brought in by Import Rules;
* a folder deleted through MAPI while Outlook 97 was running;
* with the CD's Exchange client, a public folder whose owner the user had stopped being. Which rights leave `MAPI_ACCESS_MODIFY` out was **[Inferred]** in the model of the server that Outlook was run against.

A mailbox folder is treated the same way while the Exchange server can't be reached. With the server down when the window opened, a "move it to" rule whose folder was in the mailbox was listed turned off, with its folder emptied and RunError set. OK then showed Finish's message and the window stayed open. Outlook 97's own copy still had the rule on, with its folder ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)).

**Export Rules' file dialog.** Export Rules uses the Save As dialog, titled for Rules Wizard rules (\*.rwz), starting with "Untitled.rwz".

* Cancel, or Esc, writes nothing.
* An existing file asks "*NAME*.RWZ already exists. Do you want to replace it?". No returns to the dialog.
* A file that can't be written, such as a read-only one, is refused after that question: "Unable to write to *path*; it is read-only or opened by someone else." The file is left as it was.
* Export Rules opens the file for writing and lets other programs read it, but not write it, while it writes. So a file another program has open without letting others write it, as when that program has it open for reading and shares only reading, passes the Save As dialog and is then refused with the same message. The file is left as it was.
* Export Rules writes the file directly, with no temporary file. It empties the file first and writes the export in blocks of 4096 bytes as each fills. If a write fails, as on a full disk, Outlook 97 shows "Export:file open failed due to: " followed by a description of the error, for a full disk "Disk full while accessing C:\FULL.RWZ.". The message says "file open" although the write failed ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)).
* The file is then left with only the whole blocks written before the failure. A 108-byte export with no room on the disk left 0 bytes, and a 4450-byte export with room for one block left its first 4096 bytes, which end inside a rule's name. An export cut in this way can't be read as a rules file.
* On Windows 95 a write to a full disk writes what fits and reports success. Export Rules finds that fewer bytes were written than it asked for, and shows the same message. The file is left with the part that fit: 0 bytes with no room, and 4096 bytes with room for one block.
* A path longer than 255 characters is refused, and the dialog stays open: "The filename you entered is too long. Please enter a shorter one."
* A network path such as `\\SERVER\SHARE\Rules.rwz` is written like any other.

Importing a file of every condition, action and exception, after deleting every rule, and exporting again gave a file byte for byte the same as the first export.

**The Exchange server.**

* When the window opens, Outlook 97 compares its rules with the server's and asks which to keep when they differ; if the user cancels, the window doesn't open ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
* When the window opens and the server has Inbox Assistant rules that are turned on, Outlook 97 offers to convert them, unless "Prompt to convert Inbox Assistant rules" is off ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).
* When the window saves and updates are automatic, and when the user clicks Update Now, it uploads its rules to the server ([Server rules §2](ServerRules.md#2-uploading-rules)).

## 5. Making a rule in Outlook 97

What follows was seen by running Outlook 97's wizard for a new rule, which the New button of the Rules Wizard window opens ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**The pages.** The wizard has five pages:

1. The type of rule: a list of templates, and whether the rule is for messages the user receives ("When I receive a message in my Inbox") or sends ("When I send a message").
2. The conditions, 3. the actions and 4. the exceptions: each a list of elements to tick.
5. The rule's name, and "Turn on this rule", which starts ticked.

Every page shows the rule description, with each value to fill in underlined ([§11](#11-how-outlook-97-describes-a-rule)). The first page starts with the first template, "Move new messages from someone", chosen. The wizard's Finish button is enabled on every page, except while the name box is empty.

**Tooltips.** Only the wizard's Office Assistant button (control `0x4001`) has a tooltip, "Office Assistant". It shows each time the mouse rests on the button, and not when the mouse leaves first. Next, the element lists and the rest of the wizard show none.

**What the lists offer.** Each list offers the elements whose masks overlap the rule's ([§1.2](#12-the-masks)), and any element the rule already has. For example, "notify me when it is read" (`0x013A`) is offered only for sent messages, and "sent directly to me" (`0x00C8`) only for received ones. These are the lists, in order:

| Page | For received messages | For sent messages |
|---|---|---|
| Conditions | 22: `0x00C8`, `0x00C9`, `0x00E2`, `0x00E3`, `0x00CA`, `0x00CB`, `0x00CC`, `0x00E5`, `0x00E6`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00D0`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00DC`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E1`, `0x00E4` | 12: `0x00CC`, `0x00E5`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E4` |
| Actions | 12: `0x012C`, `0x0139`, `0x012D`, `0x012E`, `0x012F`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0137`, `0x013F` | 10: `0x0139`, `0x0131`, `0x0133`, `0x0137`, `0x0138`, `0x013A`, `0x013B`, `0x013C`, `0x013E`, `0x013F` |
| Exceptions | 22: `0x01F4`, `0x01F5`, `0x020E`, `0x020F`, `0x01F6`, `0x01F7`, `0x01F8`, `0x0211`, `0x0212`, `0x01F9`, `0x01FA`, `0x01FB`, `0x01FC`, `0x01FE`, `0x01FF`, `0x0203`, `0x0208`, `0x020A`, `0x020B`, `0x020C`, `0x020D`, `0x0210` | 12: `0x01F8`, `0x0211`, `0x01F9`, `0x01FA`, `0x01FB`, `0x01FE`, `0x01FF`, `0x0203`, `0x020A`, `0x020B`, `0x020C`, `0x0210` |

**Templates.** Each template starts the rule with some elements:

| Template | Messages | Starts with |
|---|---|---|
| Move new messages from someone | received | [`0x00CB`](Elements/0x00CB.md) from *people or public group*, [`0x012C`](Elements/0x012C.md) move it to the *specified* folder |
| Build as I go | received | nothing |
| Move messages sent to a distribution list | received | [`0x00CC`](Elements/0x00CC.md) sent to *people or public group*, `0x012C` |
| Notify me when important messages arrive | received | [`0x00C8`](Elements/0x00C8.md) sent directly to me, [`0x00D2`](Elements/0x00D2.md) marked as *importance*, [`0x0130`](Elements/0x0130.md) notify me using *a specific message* |
| Move messages based on content | received | [`0x00CF`](Elements/0x00CF.md) with *specific words* in the subject or body, `0x012C` |
| Delete a conversation | received | [`0x00CD`](Elements/0x00CD.md) with *specific words* in the subject, [`0x012D`](Elements/0x012D.md) delete it |
| Flag messages from someone | received | `0x00CB`, [`0x0131`](Elements/0x0131.md) flag message for *action in a number of days* |
| Assign categories to sent messages | sent | `0x00CC`, [`0x0133`](Elements/0x0133.md) assign it to the *category* category |
| Assign categories based on content | received | `0x00CF`, `0x0133` |
| Move messages I send to someone | sent | `0x00CC`, [`0x0139`](Elements/0x0139.md) move a copy to the *specified* folder |
| Notify me when private messages arrive | received | [`0x00D3`](Elements/0x00D3.md) marked as *sensitivity*, `0x0130` |

The template's name is saved after the rule's name, separated by a tab ([Rules §5.1](Rules.md#51-ruleheader)).

**Changing the event.** After the user picks a template from the list, choosing the other kind of message asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". If the answer is No, nothing changes: the rule keeps its elements and its event. Otherwise the rule becomes "Build as I go" for the new kind of message, with no other elements. Outlook 97 asks only once the rule has been changed: after the user picked another template, or ticked an element. Before that, it empties the rule without asking.

**Values.** Clicking an underlined value opens a dialog for it:

| Values | Dialog |
|---|---|
| Words: `0x00CD`, `0x00CF`, `0x00E5` | Search Text (2317): one word or phrase ([WordParameter](Parameters/WordParameter.md)) |
| `0x00D0` flagged for *action* | Flagged Message (2307): a flag from a list that starts with "Any" |
| Importance: `0x00D2`, `0x0137` | Importance (2312) |
| `0x00D3` marked as *sensitivity* | Sensitivity (2314) |
| `0x00DF` with *selected properties* of documents or forms | Document or Form Properties (2311) ([FormParameter](Parameters/FormParameter.md)) |
| Categories: `0x00D7`, `0x0133` | Categories (2308): names separated by `;` ([CategoryParameter](Parameters/CategoryParameter.md)) |
| `0x00E0` with a size *in a specific range* | Message Size (2315): at least and at most, in KB ([SizeParameter](Parameters/SizeParameter.md)) |
| `0x00E1` received *in a specific date span* | Date Received (2318): After and Before, each with a box to tick |
| `0x0130` notify me using *a specific message* | Notification Message (2313) |
| `0x0131` flag message for *action in a number of days* | Flag Message (2316): a flag, and "By" a number of days |
| `0x013E` defer delivery by *a number of* minutes | Deferred Delivery (2310): from 1 to 120 minutes ([DeferParameter](Parameters/DeferParameter.md)) |
| `0x013F` perform *a custom action* | Select Custom Action (2309): the actions installed on this computer ([CustomActionParameter](Parameters/CustomActionParameter.md)) |

Each exception opens its condition's dialog; only the prompts differ slightly.

The other values use dialogs that belong to Outlook, MAPI, Windows or the custom action. The address book and both form choosers are described as Windows Messaging's own MAPI shows them, the folder chooser as Outlook 97 itself shows it, and a custom action's dialog as Microsoft's sample shows it. The file dialogs themselves weren't shown, so what they look like wasn't seen, only what Outlook 97 asks them for and what it keeps:

* **People** (seen for `0x00CB`, `0x00CC`, `0x012E`, `0x013C` and `0x01F7`): the address book, titled "Rule Address", with one box of names. The box is "From" for "from" and "except if from" (`0x01F7`), and "To" for "sent to", "forward it to" and "Cc the message to". Outlook 97 keeps the recipients exactly as the address book gives them ([AddressParameter](Parameters/AddressParameter.md)), and shows them again when the value is clicked again.
  * With MAPI's own address book, for "from":
    * the dialog had "Show Names from the:" with the profile's address lists, "Type Name or Select from List:", the list of names, "From ->" beside "Specify the address of the sender:", and New..., Properties, Find..., OK, Cancel and Help;
    * with the Outlook Address Book in the profile, typing "Bob", From -> and OK gave Bob Example's Contacts entry, "Bob Example (E-mail)";
    * the rule was named after the person;
    * the label beside the box was "Specify the address of the sender:" for "from" and "except if from", "Specify the address sent to:" for "sent to", "Specify whom to forward messages to:" for "forward it to", and "Specify the addresses to be Cc'ed:" for "Cc the message to";
    * clicking the value again showed the chosen person in the box;
    * with the CD's Exchange client, typing "Lee", From -> and OK gave Lee Park's Global Address List entry ([AddressParameter](Parameters/AddressParameter.md)).
* **Forms**: for "uses the *form name* form" (`0x00E4`), the form chooser of MAPI's forms registry opens. It picks one form ([FormTypeParameter](Parameters/FormTypeParameter.md)).
  * With the forms that setup registers:
    * the chooser, titled "Rules Wizard", showed one library, "Application Forms", listing Appointment, Contact, Journal Entry, Message, Note, Post, Standard Default and Task;
    * under the list it described the selected form, for example "This form is used to create appointments.", with the contact "Microsoft";
    * Message was picked, and the rule was named "Message".
* **Forms' fields**: the Document or Form Properties dialog's "Forms..." item opens the forms registry's chooser for several forms, and the dialog then offers the chosen forms' fields ([FormParameter](Parameters/FormParameter.md#forms-fields)).
  * With a Vacation Request form installed, which has a number field Days:
    * the chooser was titled "Select Forms". It started on the Inbox's library, and its list of libraries held Inbox, Personal Forms and Application Forms;
    * Application Forms listed hidden forms too, such as Accept Meeting Response and Task Request;
    * under the list it described the selected form, with its contact. "Add ->" put the form in "Selected Forms:", and Close returned the forms chosen;
    * the Field menu then held "Document fields", a separator, "Vacation Request" with Days, and "Forms...";
    * "Days is at least 5" was saved as a named property of type `PT_LONG` in NumberValue2, with the form's name and class, and the rule was named "selected properties".
* **Custom actions** (`0x013F`): the "Select Custom Action" dialog's Change button opens the action's own dialog. With Microsoft's AdContac sample, it was "AddSender - Select a Contact Folder" ([0x013F](Elements/0x013F.md#microsofts-adcontac-sample)).
* **Folders** (`0x012C`, `0x0139`): Outlook's folder chooser, titled "Rules Wizard", with the label "Choose a folder:". It shows the profile's folders as a tree, with the Inbox selected. Its New... button makes a folder under the selected one, and the chooser then selects it. Outlook 97 refuses a folder the user can't change with "You don't have appropriate permissions for this folder." ([FolderParameter](Parameters/FolderParameter.md)). This was seen with a public folder the user could read but didn't own.
* **Files**: the Open dialog. For "reply using" (`0x012F`) it is "Select a Reply Template", for Outlook templates (\*.oft), and it starts in the rules' template directory ([TemplateParameter](Parameters/TemplateParameter.md)). For "play" (`0x0136`) it is "Select a Sound to Play", for wave files (\*.wav) or all files.

**From the keyboard.** The rule description handles these keys itself:

* Down and Right select the next line with a value, and Up and Left the previous one.
* Enter opens the selected value's dialog, as a click does.
* Escape is Cancel, and Tab and Shift+Tab move to the next or previous control.

After "move it to the specified folder" was ticked, its value was selected, so Tab and then Enter opened the folder chooser. With no line selected, Tab doesn't stop on the description, and the focus goes to the next control. A click on the underlined value opens its dialog in that case.

**With the mouse.** Moving the mouse over a value in the description selects its line. A value opens when the mouse button is released, and the value under the mouse is the one that opens. In one test, the button was pressed above the description and the mouse was moved onto the words. The Up key then selected the people's line, and the button was released without moving the mouse. The words' dialog opened, and the words' line was selected again.

**What the dialogs keep.** Search Text keeps the text as it was typed ([WordParameter](Parameters/WordParameter.md)). Categories tidies the names ([CategoryParameter](Parameters/CategoryParameter.md)). Message Size refuses a maximum smaller than the minimum ([SizeParameter](Parameters/SizeParameter.md)). Date Received keeps the date of a bound whose box isn't ticked ([TimeParameter](Parameters/TimeParameter.md)).

**What the dialogs refuse.** Each dialog checks its boxes at OK and stays open after its message:

| Dialog | Refused | Message |
|---|---|---|
| Search Text | Nothing: OK with an empty box keeps the words it had | |
| Categories | An empty box, or spaces only | "The message category must have a description. Please type one in the Message Categories box." |
| Flag Message | An empty flag | "The message flag must have a description. Please click a description or type your own text in the Flag box." |
| Flag Message | "By" not a whole number from 0 to 365, such as letters or 366 | "Please enter a whole number between 0 and 365." |
| Deferred Delivery | Not a number, such as letters or "30 min" | "Please enter a positive integer." |
| Deferred Delivery | A number outside 1–120, such as 0, 121, a negative or a huge one | "Please enter an integer between 1 and 120." |
| Message Size | A maximum smaller than the minimum, such as at least 500 and at most 1 | "Please enter an integer between 500 and 999999." |
| Message Size | At least set with at most left at 0 | "Please enter an integer between 10 and 999999." |
| Date Received | A box that isn't a date | "Please enter a valid date." |
| Date Received | Before not after After | "Please enter a date in the 'Before' box that is after 12/31/97 .", with After's date |
| Document or Form Properties | A number that is 0, not a number, or outside -2147483648 to 2147483647 | "Invalid property value(s); numeric value out of range" |
| Document or Form Properties | A date that isn't a date | "Please enter a valid date." |

What they accept:

* Categories accepts ";;", which it tidies to an empty value; Finish then counts it as not set. A leading space in a flag is kept (" Call back"). A blank "By" is saved as 1 day.
* Deferred Delivery takes "+5" as 5, and a number with spaces around it as the number. The Message Size boxes take at most six digits.
* Date Received takes a date with a weekday ("Sat 3/15/97") or with text after it ("3/15/97 xyz") as the date. "1/1/10000" is taken without a message, and the box keeps its previous date. Dates before 1900 can be After: after 12/1/1899 was saved as -29. With it, Before 12/15/1899 and Before 1/1/1900 were both refused, with After's date shown as "12/1/99", a two-digit year; Before 1/1/2000 was accepted. After 1/1/1850 with Before 1/1/1851 was refused in the same way, with "after 1/1/50 .".
* Document or Form Properties saves only the whole number at the start of a number box ([FormParameter](Parameters/FormParameter.md)): "1.5", "1e", "1e3", "1e+x", "1e-005", "1e05" and "1e-320" are saved as 1, and "-7", "+7", " 7" and "07" as -7, 7, 7 and 7. "0.99999999999999999999", ".5" and "0.05" are accepted and saved as 0, a value the dialog otherwise refuses ([Outlook bugs §20](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse)). **[Inferred]** The check reads the box as a floating-point number, which rounds this one to 1, while the save reads only the digits before the point. A form's 16-bit field takes the same range, so 40000 is accepted for it.
* A form's yes/no field has the Condition choices Yes and No, and keeps its text box. A field with a list of values offers the list, and is saved as text. Fields of type double and currency aren't offered. A Unicode text field's value was saved as an empty string, and a multi-valued number field, offered with an empty Condition list, saved "3" as 0 ([Outlook bugs §8](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields)).
* Closing Document or Form Properties with a criterion typed but not added asks "You have a partially-specified criterion which has not been added to the list. Would you like to finish specifying it now?". No keeps only the criteria added. Yes sets the boxes up again for the field, emptying the value, so what was typed is lost ([Outlook bugs §21](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish)).
* Choosing a personal distribution list in the address book asks, in a dialog of the Rules Wizard's own (2320, "Add Personal Distribution List"): "'*name*' is a personal distribution list that may not be used with this feature. Would you like to use the individual members of '*name*' instead?". Yes puts in the list's members; No puts in nothing.

**Moving on.** Next refuses to leave the conditions, actions or exceptions page while an element of that page or an earlier one has a value that isn't set, with the message below. So every value is set before the last page is shown. Elements of later pages aren't checked.

**A rule with no condition.** Next on the conditions page with no condition ticked asks "This rule will be applied to every message you receive. Is this correct?". For a rule for sent messages it asks "This rule will be applied to every message you send. Is this correct?" instead.

* No keeps the wizard on the conditions page, and Next there asks again. Yes moves on, and Finish on a later page didn't ask again.
* Finish on the first page or the conditions page asks it, even after Yes, for a rule with an action and no condition or exception. No there keeps the wizard open.
* For a rule without `0x0064` ("for each *message*"), made by hand and imported, the item's word is missing: "This rule will be applied to every  you receive. Is this correct?", with two spaces.
* A file `rulewiz.ini` in Outlook's current directory whose `[RulesWizard]` section has `DontResolve=1` turns Next's question off, and Finish on the last page then asks it instead. `DontResolve=0` leaves it on.

**Finishing.**

* Finish refuses while any value hasn't been set: "A value in the Rule Description box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard." An empty Search Text or Categories counts as not set, so Outlook 97 never makes an empty word or category list. So do a size of 0 to 0 KB and a date span with neither box ticked, brought in by Import Rules.
* A rule with no action asks first: "This rule does not specify an action to be taken. Continue anyway?". No returns to the wizard.
* Finish on a client-only rule ([Server rules §1](ServerRules.md#1-which-rules-run-on-the-server)) then says: "This rule, "*name*," is a client-only rule, and will process only when Outlook is running. There may be rules on the server that will run before it.", with or without an Exchange mailbox. A long name is shortened in it to its first 21 characters and "...", for example "Alexandra Montgomery-...".
* While the name box is empty, Finish is disabled. A name of spaces only is refused: "This rule must have a name. Please specify a name for this rule." A leading space is kept. The name box takes up to 256 characters.

**The name.** When the last page is first shown, Outlook 97 fills in the name from the rule's first element after `0x0190` and `0x0064`, in the order below. It uses that element's value, or its whole text when it has no value. So a rule with "delete it" and no condition is called "delete it". With no such element, the name is the event's text, for example "after the message arrives". The name isn't changed afterwards, even when that value changes.

**The order of the elements.** Outlook 97 keeps a rule's elements in a fixed order, whatever order the user ticks them in. It also sorts the elements of every rule it loads, so it always saves them in this order ([Rules §5.4](Rules.md#54-element-order)).

## 6. Renaming a rule in Outlook 97

What follows was seen by running Rename in Outlook 97's Rules Wizard window ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

The Rename dialog (2324) is titled "Rename *name* rule" and starts with the rule's name, without the template.

* The new name replaces the name, and the template is kept after the tab ([Rules §5.1](Rules.md#51-ruleheader)).
* The dialog refuses an empty name, or one of spaces only ("The rule must have a name. Please type one in the "New name of rule" box, or click Cancel."), and keeps a leading space.
* It also refuses a name longer than 256 characters ("Please enter no more than 256 characters.").
* It keeps a tab typed into the name, so a rule renamed "Tab", TAB, "inside" is saved as `Tab\tinside\tBuild as I go`.

## 7. Modifying a rule in Outlook 97

What follows was seen by running Modify in Outlook 97's Rules Wizard window ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

Modify opens the wizard of [§5](#5-making-a-rule-in-outlook-97) on the rule, at its first page. The rule's template and kind of message are chosen, its elements are first on their pages and ticked ([§1.5](#15-what-the-lists-show)), its values are set, and the last page shows its name, which isn't recomputed. A value changed there replaces the old one, and the name, the template and the other values are kept. Choosing the other kind of message asks first, as in §5, even before anything has been changed.

Next on the first page asks the same question, "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?", without the user choosing anything, when the rule's event doesn't fit it. That was seen for a rule with no `0x0190`, a `0x0190` with no parameter, and a rule for sent messages (flags `0x4`) holding elements offered only for received ones.

* No keeps the wizard on the first page, and every Next asks again.
* Yes changes nothing. A sent rule with `0x00C8`, `0x012D` and `0x01F4` was shown with those elements listed on their pages beside the ones offered, Finish gave the client-only message, and the rule was saved as it was, with flags `0x4` and all three elements.

Modify keeps only one kind of message.

* A rule whose `0x0190` ("apply this rule *after the message arrives*") flags have `0x1` is shown as received and saved with `1`; otherwise one with `0x4` is shown as sent and saved with `4`.
* With neither bit, such as flags `0` or `8`, Outlook 97 never sets the start page's choice, so which button is chosen depends on whatever was left in memory ([Outlook bugs §12](OutlookBugs.md#12-modify-in-outlook-97-to-2003-reads-an-event-choice-it-never-set)).
  * When "received" or "sent" is chosen, Finish saves `1` or `4`.
  * When neither is chosen, no condition is offered. Next or Finish asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?". After Yes, the description shows the placeholder "after arrival", and Finish refuses the rule because a value isn't set.
* Modify also saves `0x0064` ("for each *message*") with ItemTypes `1`, whatever it was.

## 8. The rest of the window in Outlook 97

What follows was seen by running Outlook 97's Rules Wizard window ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

* **New** puts the new rule at the top of the list.
* **Copy** adds a copy named "Copy of *name*" at the end of the list. The copy keeps the rule's elements and template, and starts turned off, with ServerRule `0` ([Rules §5.1](Rules.md#51-ruleheader)).
* **Delete** asks 'Delete rule "*name*"?', with a long name shortened to its first 22 characters and " ...", for example "Alexandra Montgomery-S ...", and deletes only on Yes.
* **Move Up** and **Move Down** move the selected rule, and so the order in which the rules run.
* **Options** (2322) shows the header's "Update server" and "Prompt to convert Inbox Assistant rules" settings, and OK writes them back and sets ServerRulesOutOfDate ([Rules §4.4](Rules.md#44-server-settings), [§4.5](Rules.md#45-inbox-assistant-settings)). The window's OK doesn't save the rules file for a change of options alone; the options are written with the next save.
* **Keys.** The window's keys are Alt+N for New, Del for Delete, Esc for Cancel and F1 for Help.
* **The check boxes.** A click on a rule's check box, or Space on the selected rule, turns it on or off.
* **The description.** Clicking an underlined value in the window's description opens its dialog, as in the wizard, and changes the rule in place.
* **`__%FIRE%DAM__`.** A rule with this name isn't listed in the window, and the window's next save drops it from the file.
* **Rules in Error** (2326) isn't part of this window. It is a window of its own, which lists rules that failed while running ([Running §5](Running.md#5-errors)).
* **Messages and the Office Assistant.** With Outlook's Office Assistant shown, the Rules Wizard shows its messages in the Assistant's balloon instead of a message box. This applies to the window, the wizard and Create Rule.
  * The balloon's heading is "Rules Wizard". A line break in the message is shown as a space.
  * A question, such as 'Delete rule "*name*"?', has Yes and No buttons. Every other message has an OK button. The Rules Wizard has no other kinds of message.
  * The button clicked counts as the same answer as in the message box. For example, No in "Any changes made to this rule are not yet saved; do you really wish to discard these changes?" kept the wizard open.
  * Two messages were still message boxes with the Assistant shown. One was "There was an error reading your rules", shown while Outlook started and loaded the rules file. The other was `0xE748`, "There is not enough space on the Microsoft Exchange Server to store your rules. …", after converting Inbox Assistant rules. That message box is titled "Rules Wizard" and keeps its line break. The same message after Create Rule went to the balloon.
  * With "Display alerts" turned off in the Assistant's Options, every message is a message box, which keeps its line breaks.
* **The Office Assistant's help.** When a new rule is started with the Assistant shown, the Assistant asks "Would you like help with this feature?", with "Yes, please provide help" and "No, don't provide help now".
  * After Yes, each page of the wizard has a tip in the Assistant's balloon: "Welcome to the Rules Wizard." on the first page, then "Conditions" and so on. Moving to another page closes the old tip and shows the new one.
  * The wizard's Office Assistant button turns the help off and hides the Assistant when the help is on. When it is off, the button shows the Assistant with "What kind of help would you like?", and "Help with this feature" turns the tips on.
  * Outlook 97 keeps whether the Assistant helps in the Rules Wizard in `AssistantLocalState` under `HKLM\Software\Microsoft\Office\8.0\Outlook\Rules Wizard` ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

## 9. Create Rule in Outlook 97

What follows was seen by running the Rules Wizard's code with substitutes for the parts of Outlook that it calls, and by running Outlook 97 itself where the text says so ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

In a window that shows a received message, Outlook 97 has "&Create Rule..." on the Tools menu. `RULESWIZ.ECF` gives the text and puts it after AutoSignature ([§10](#10-how-outlook-97-loads-the-rules-wizard)). It opens the wizard of [§5](#5-making-a-rule-in-outlook-97) at the conditions page, for received messages, with no template. Some conditions, and one action, come with their values taken from the message:

* "from" (`0x00CB`): the message's sender, and "sent to" (`0x00CC`): its recipients.
* "move it to the *specified* folder" (`0x012C`): the folder the message is in, unless that folder is named "Inbox". For a message in Projects, the action came filled in with Projects.
* "with *specific words* in the subject" (`0x00CD`) and "in the subject or body" (`0x00CF`): the whole subject.
* "marked as *importance*" (`0x00D2`) and "marked as *sensitivity*" (`0x00D3`): the message's.
* "flagged for *action*" (`0x00D0`): the message's flag.
* "assigned to *category*" (`0x00D7`): the message's categories, joined with "; " ([CategoryParameter](Parameters/CategoryParameter.md)).

Other values, such as the words in the body or the size, are left to fill in. The rule is saved with an empty template name ([Rules §5.1](Rules.md#51-ruleheader)), and the name comes from the first element as in [§5](#5-making-a-rule-in-outlook-97), for example the sender's name. Outlook 97 then updates the Exchange server, if updates are automatic, and saves the rules ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)).

In Outlook 97 itself, on a message opened from the Inbox:

* "from", "sent to" and the two subject conditions were listed first, with their values, and again in their usual places without;
* importance and sensitivity were listed first too when the message had them, and so were the flag and categories;
* ticking the flag and categories and "delete it" saved the message's flag text and its categories joined with "; ", in a rule named after the flag; Outlook 97 warned that the rule was client-only;
* ticking "from" and "delete it" saved a rule named after the sender, with an empty template name;
* ticking the categories condition alone, on a message with the categories Business and Personal, saved a rule named "Business and  Personal", with two spaces: the name is the value's text in the description ([§11](#11-how-outlook-97-describes-a-rule)), and the space after the `;` is kept;
* the new rule went at the top of the list, as New puts a rule, when rules already existed;
* the actions "flag message for" and "assign it to the category" were not filled in from the message, and Finish then said "A value in the Rule Description box has not been set.";
* with updates automatic and the server refusing the rule (its rules table full), Outlook 97 showed message `0xE748`, "There is not enough space on the Microsoft Exchange Server to store your rules. …". It saved the rule on, with ServerRule `0`, and set ServerRulesOutOfDate to `1` ([Rules §4](Rules.md#4-rulesheader)).

## 10. How Outlook 97 loads the Rules Wizard

What follows was seen by running the Rules Wizard's own code, with substitutes for the parts of Outlook that it calls ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)). Outlook's side was read in Outlook 97's own code, version 8.01 ([Decompilation §3.7](Decompilation.md#37-outlook-97s-side-of-the-extension)).

The Rules Wizard is an Exchange client extension in `RULESWIZ.DLL`. It exports `ExchEntryPoint` and `ExchEntryPoint2`, which are the same function. Outlook makes one extension object for each context, and the object installs itself only when the major build version Outlook reports is `0x000D`. Otherwise it declines. Outlook 97 reports a build version of `0x000D0000`, and `0x01010400` for the actual and virtual versions.

| Context | What it does |
|---|---|
| Session (`1`) | Finds the default store and asks it for new-mail notifications. |
| Main window (`2`) | Adds "&Rules Wizard..." to the end of the menu that holds Outlook's command `0x86`. That command is "&Customize Toolbar...", so the item goes at the end of the Tools menu. Starts watching for deferred action messages, if it hasn't started already ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). |
| Read note (`7`) | Adds "Create &Rule..." to the same menu ([§9](#9-create-rule-in-outlook-97)). |
| Send note (`6`), post notes (`8`, `9`), report (`10`), resend (`11`) | Installs, with no menu command. |
| Other contexts, such as the address book, search and property sheets | Declines. |

The first object to install creates the alert window ([`0x0130`](Elements/0x0130.md)) and the Rules in Error window ([Running §5](Running.md#5-errors)), both hidden.

The extension object works as follows:

* **Interfaces.** The object has the commands, session events and message events interfaces. It has no user events, property sheets or advanced criteria.
* **Commands.** It takes two command IDs and uses only the first.
  * Its status bar text is "Rules Wizard QueryHelpText" and its tooltip "Rules Wizard". Help for the command shows a message box: "Called through CRuleWizardCommands::Help()", then "Contained in RULESWIZ.DLL".
  * It adds no toolbar button. When Outlook asks about button 0 of any toolbar, it describes one for its command, named "Rules Wizard".
  * **[Inferred]** These texts and the button are left over from development.
* **New mail.** For each new-mail notification from the default store, it opens the message and runs the rules for received messages ([Running §1](Running.md#1-when-rules-run)). It doesn't look at the folder the message arrived in. It does nothing when no enabled rule is for received messages. The session event for delivery does nothing.
* **Folders.** When the wizard asks for a folder, Outlook shows its own folder dialog. Cancel changes nothing.
* **Sent mail.** When a message is submitted and an enabled rule is for sent messages, the object prepares to run the rules. It runs them when Outlook has finished writing the message. A second submit before then cancels the first run. This works in any context the object installed in. The other message events do nothing. In Outlook 97 itself, a rule for sent messages copied a message sent from Outlook's message form, and Outlook submitted the message afterwards.

Outlook 97 was also run with profiles of other shapes:

* **No message store.** Outlook 97 says "Unable to open your default mail folders.  Outlook could not start because a location to send and receive mail could not be found. To add a location, such as a personal folder file, double-click the Mail icon in Windows Control Panel." and then asks "Would you like to open your default File System folder instead?". Yes opens "My Computer - Microsoft Outlook". The extension installs only in the session context there, so the Tools menu has no Rules Wizard.
* **Exchange service removed.** With the Microsoft Exchange Server service removed from a profile whose rules had been uploaded, and Personal Folders left but not the default store, Outlook 97 opens "Personal Folders - Microsoft Outlook" with no message. The Rules Wizard finds no mailbox, and its OK saves the rules file with nothing to update. The file keeps ServerRulesOutOfDate `1`. In this profile the chooser of "with selected properties of documents or forms" ends Outlook 97 ([Outlook bugs §33](OutlookBugs.md#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store)).
* **No default store.** With the mailbox and Personal Folders both in the profile and neither the default store, Outlook 97 opens "Public Folders - Microsoft Outlook", the first store in the stores table. A rule with "delete it" can't be uploaded ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).
* **Two Personal Folders files.** With the second the default store, Outlook 97 opens its Inbox, and the Document or Form Properties dialog of "with selected properties of documents or forms" opens the second store.

**Configuration files.** Outlook finds the extension through two files that the Rules Wizard's setup program writes to Outlook's `Addins` folder. Each names the DLL, the entry point, and the contexts and interfaces to load it for. They were read from the setup program.

| File | Entry point | Contexts | Interfaces | Commands |
|---|---|---|---|---|
| `RULESWIZ.ECF`, "Rules Wizard" | `1` | `01000111111000`: the main window, send note, read note, post notes, report and resend | `1011000`: commands, session events and message events | "Organizer" on the Tools menu after the Inbox Assistant, with a separator; "NewRule" on the read note's Tools menu after AutoSignature; "RemoveDupInboxAsst", which runs Exchange's `emsuix32.dll` and removes its "Inbox Assistant..." from the Tools menu |
| `RULESWZ2.ECF`, "Rules Wizard Processing/Delivery" | `2` | `10000000000000`: the session | — | none |

The commands' texts are also in the file: "Rules Wi&zard..." for Organizer and "&Create Rule..." for NewRule. Its strings also hold "Run Rules &Now...", which no command uses.

In Outlook 97 itself:

* The Tools menus showed the file's texts, and not the ones the extension adds to the window's menu ("&Rules Wizard...", "Create &Rule...").
* "Inbox Assistant..." was gone from the Tools menu.
* In the read note, Outlook asked the extension for its commands only when Tools was first opened, and choosing the file's command ran the extension's own.

`RULESWIZ.ECF` also sets the misc flags `OutlookChooseFolder`, `MoreContexts` and `DelayIdleInstall`. `OutlookChooseFolder` makes Outlook show its own folder dialog for the Rules Wizard's folder links. Without it, Outlook shows Windows Messaging's folder dialog instead, from `wmsui32.dll`: it has Help and New Folder... buttons, and its folder tree starts at "Microsoft Exchange", with the stores under it. A folder chosen in either becomes the rule's folder. Both files give client version `4.0`. The maps match what the extension object accepts.

## 11. How Outlook 97 describes a rule

What follows was seen in Outlook 97's Rules Wizard window. The window's description of every rule in the Outlook 97 corpus was compared with the rule's file ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)). The wizard's pages describe a rule in the same words.

**The lines.** The window's Rule Description box shows one line for each element:

1. "Apply this rule " and the event: "after the message arrives" (`0x1`) or "after I send the message" (`0x4`). Outlook 97's text for `0x8` is "after the server receives the message". Several bits are joined with " or ": flags `0xD` gave "Apply this rule after the message arrives or after I send the message or after the server receives the message", and the window's OK kept `0xD`. With no event chosen, flags `0` or a `0x0190` with no parameter, it shows the placeholder "after arrival". A rule with no `0x0190` has no event line.
2. The conditions, in the rule's order. The second and later start with "and ".
3. The actions, in the same way.
4. The exceptions. The second and later start with "or ".

`0x0064` ("For each *message*") isn't shown. The box indents the lines: the first of each group by one space, "and" lines by three, and "or" lines by four.

**The wording.** Outlook 97 words some elements differently from later versions, and has its own wording for each exception, with "except" in it. A value that isn't set shows its placeholder, shown here in italics.

| Element | Outlook 97 | Exception | Outlook 97 |
|---|---|---|---|
| `0x00C8` | sent directly to me | `0x01F4` | except if sent directly to me |
| `0x00C9` | sent only to me | `0x01F5` | except if sent only to me |
| `0x00CA` | where my name is not in the To box | `0x01F6` | except where my name is not in the To box |
| `0x00CB` | from *people or distribution list* | `0x01F7` | except if from *people or distribution list* |
| `0x00CC` | sent to *people or distribution list* | `0x01F8` | except if sent to *people or distribution list* |
| `0x00CD` | with *specific words* in the subject | `0x01F9` | except if the subject contains *specific words* |
| `0x00CE` | with *specific words* in the body | `0x01FA` | except if the body contains *specific words* |
| `0x00CF` | with *specific words* in the subject or body | `0x01FB` | except if the subject or body contains *specific words* |
| `0x00D0` | flagged for *action* | `0x01FC` | except if it is flagged for *action* |
| `0x00D2` | marked as *(importance)* | `0x01FE` | except if it is marked as *(importance)* |
| `0x00D3` | marked as *(sensitivity)* | `0x01FF` | except if it is marked as *(sensitivity)* |
| `0x00D7` | assigned to *category* | `0x0203` | except if assigned to *category* |
| `0x00DC` | which is an Out of Office message | `0x0208` | except if it is an Out of Office message |
| `0x00DE` | which has an attachment | `0x020A` | except if it has an attachment |
| `0x00DF` | with *selected properties* of documents or forms | `0x020B` | except with *selected properties* of documents or forms |
| `0x00E0` | with a size *in a specific range* | `0x020C` | except with a size *in a specific range* |
| `0x00E1` | received *in a specific date span* | `0x020D` | except if received *in a specific date span* |
| `0x00E2` | where my name is in the Cc box | `0x020E` | except where my name is in the Cc box |
| `0x00E3` | where my name is in the To or Cc box | `0x020F` | except if my name is in the To or Cc box |
| `0x00E4` | uses the *(form name)* form | `0x0210` | except if it uses the *(form name)* form |
| `0x00E5` | with *specific words* in the recipient's address | `0x0211` | except with *specific words* in the recipient's address |
| `0x00E6` | with *specific words* in the sender's address | `0x0212` | except with *specific words* in the sender's address |

| Action | Outlook 97 |
|---|---|
| `0x012C` | move it to the *specified* folder |
| `0x012D` | delete it |
| `0x012E` | forward it to *people or distribution list* |
| `0x012F` | reply using *a specific template* |
| `0x0130` | notify me using *a specific message* |
| `0x0131` | flag message for *action in a number of days* |
| `0x0132` | clear the Message Flag |
| `0x0133` | assign it to the *(category)* category |
| `0x0136` | play *a sound* |
| `0x0137` | mark it as *(importance)* |
| `0x0138` | mark it as *(sensitivity)* |
| `0x0139` | move a copy to the *specified* folder |
| `0x013A` | notify me when it is read |
| `0x013B` | notify me when it is delivered |
| `0x013C` | Cc the message to *people or distribution list* |
| `0x013E` | defer delivery by *a number of* minutes |
| `0x013F` | perform *a custom action* |

**The values.** Outlook 97 shows a value as it is stored, without quotes:

* **People:** the recipients' display names, joined with " or " in conditions and exceptions and with " and " in actions, for example "from Alice Example (E-mail) or Bob Jones".
* **Words:** the text as typed, spaces included: "with   padded   in the subject".
* **Flags:** in "flagged for", the flag, or "Any" for any flag. In "flag message for", the flag and "within *n* days", whatever *n* is: "Follow up within 1 days", "Follow up within 0 days".
* **Importance:** "low importance", "normal importance" or "high importance".
* **Sensitivity:** "normal sensitivity", "personal", "private" or "confidential".
* **Categories:** the names as stored, with each `;` shown as " and ": "assigned to Business and Personal".
* **Size:** "at least *n*" and "at most *n*", joined with " and ", then " kilobytes". A bound of 0 is left out: "with a size at most 100 kilobytes".
* **Dates:** "after *date*" and "before *date*" for the bounds that are ticked, joined with " and ". The date is month/day/two-digit year, so 2/29/2000 is "2/29/00" and 12/1/1899 is "12/1/99".
* **Folders:** the folder's name, or the store's name for the top of a store: "move it to the Mailbox - Kim Ellis folder".
* **Templates:** the whole path. **Sounds:** only the file's name: a sound saved as `C:\WINDOWS\MEDIA\Ding.wav` is "play Ding.wav".
* **Notification messages:** the text as typed, a line break included.
* **Custom actions:** the action's name, such as "perform AddSenderToContacts". **Deferring:** the number of minutes. **Forms:** the form's name.
* **Document or form properties:** always the placeholder "selected properties", whatever the criteria.

## 12. The Rules Wizard in Outlook 98

What follows was seen by running Outlook 98's Rules Wizard, which is in `OUTLLIB.DLL`, with MAPI as Outlook 98's setup installs it and an Exchange mailbox ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)). The rules files it wrote are in the Outlook 98 corpus ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)).

### 12.1 Making a rule

**The first page** is a list of 11 types of rule. Its first two entries are "Check messages when they arrive" and "Check messages after sending", which start a rule with no elements, for messages the user receives or sends. The other nine start a rule that already has elements ([§12.5](#125-the-types-of-rule-on-the-first-page)). The page has no separate choice of event: the type of rule sets it.

**What the lists offer.** Each list offers the elements whose event mask overlaps the rule's ([§1.2](#12-the-masks)), in the order of Outlook 98's definitions, with two exceptions:

* "from senders on my *Exception List*" (`0x00E9`) isn't offered, although its event mask has `0x1`. The conditions and exceptions pages leave out every element whose parameter is of `0x00E9`'s kind, and `0x00E9` is the only such element.
* The junk-mail conditions `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") and `0x00EC` ("containing adult content or from *Adult Content Senders*") aren't offered when the junk filter is disabled in the registry ([Storage §2.3](Storage.md#23-outlook-98s-junk-filter), [Decompilation §4.5](Decompilation.md#45-checked-by-running-it), [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)).

The hidden elements `0x00E7` and `0x0141` (Net Folders), `0x0140` and `0x0143` ("Do not search message for commercial or adult content") have empty masks, so they aren't offered.

| Page | For received messages | For sent messages |
|---|---|---|
| Conditions | 25: `0x00C8`, `0x00C9`, `0x00E2`, `0x00E3`, `0x00CA`, `0x00CB`, `0x00CC`, `0x00E5`, `0x00E6`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00E8`, `0x00D0`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00DC`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E1`, `0x00E4`, `0x00EB`, `0x00EC` | 12: `0x00CC`, `0x00E5`, `0x00CD`, `0x00CE`, `0x00CF`, `0x00D2`, `0x00D3`, `0x00D7`, `0x00DE`, `0x00DF`, `0x00E0`, `0x00E4` |
| Actions | 13: `0x012C`, `0x0139`, `0x012D`, `0x012E`, `0x012F`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0137`, `0x013F`, `0x0142` | 11: `0x0139`, `0x0131`, `0x0133`, `0x0137`, `0x0138`, `0x013A`, `0x013B`, `0x013C`, `0x013E`, `0x013F`, `0x0142` |
| Exceptions | 23: `0x01F4`, `0x01F5`, `0x020E`, `0x020F`, `0x01F6`, `0x01F7`, `0x01F8`, `0x0211`, `0x0212`, `0x01F9`, `0x01FA`, `0x01FB`, `0x0213`, `0x01FC`, `0x01FE`, `0x01FF`, `0x0203`, `0x0208`, `0x020A`, `0x020B`, `0x020C`, `0x020D`, `0x0210` | 12: `0x01F8`, `0x0211`, `0x01F9`, `0x01FA`, `0x01FB`, `0x01FE`, `0x01FF`, `0x0203`, `0x020A`, `0x020B`, `0x020C`, `0x0210` |

Compared with Outlook 97 ([§5](#5-making-a-rule-in-outlook-97)), the lists for received messages add the message header (`0x00E8`, `0x0213`), the two junk-mail conditions (`0x00EB`, `0x00EC`) and "stop processing more rules" (`0x0142`), and the lists for sent messages add `0x0142`.

**Values.** Every element that the lists offer was put in a rule of its own. The value of an element is chosen in the dialog that its underlined value opens:

* People: the address book. For a name from the Outlook Address Book, the wizard kept the display name "Alice Example (E-mail)".
* Folders: Outlook 98's own folder chooser. A folder under the mailbox's top folder was chosen.
* Forms (`0x00E4`, `0x0210`): Outlook 98's own Choose Form dialog. For a form from the Standard Forms Library, the wizard kept its display name and message class ([FormTypeParameter](Parameters/FormTypeParameter.md)).
* Reply templates (`0x012F`) and sounds (`0x0136`): Office's own file dialog rather than Windows' Open dialog. As in Outlook 97, choosing a template stores its folder, with no final backslash, as the footer's TemplateDirectory ([Rules §6](Rules.md#6-rulesfooter)).
* Custom actions (`0x013F`): Microsoft's AdContac action was chosen.
* Words, flags, importance, sensitivity, categories, sizes, dates, minutes and notification messages: the value is typed or chosen in the element's dialog.
* The junk-mail conditions (`0x00EB`, `0x00EC`) keep their list names, "Junk Senders" and "Adult Content Senders", which the wizard stores without the user choosing anything ([SendersListParameter](Parameters/SendersListParameter.md)).
* "received *in a specific date span*" (`0x00E1`) and its exception, with After ticked at 15 March 1997, stored After at 23:59 of that day and Before, not ticked, at midnight ([TimeParameter](Parameters/TimeParameter.md)).

Each export held the rule with the elements and values chosen. This library's tests check every file against the corpus's list of what was chosen.

### 12.2 Finishing a rule

**No conditions.** Next on the conditions page, for a rule with no condition, asks "This rule will be applied to every message you receive. Is this correct?", or "This rule will be applied to every message you send. Is this correct?" for a rule for sent messages. Yes keeps the rule, which has no condition in the file, and No goes back to the conditions page. Finish on the first page or on the conditions page, with nothing ticked, asks only about the action ([§12.6](#126-values-that-arent-set-and-rules-with-no-action)). Outlook 97 has the same questions ([§5](#5-making-a-rule-in-outlook-97)).

**The client-only warning.** Finish on some rules shows:

```
This rule, "<name>,' is a client-only rule, and will process only when Outlook is running.
```

The closing quote after the name is a single one, where the opening quote is double ([Outlook bugs §36](OutlookBugs.md#36-outlook-98s-client-only-warning-has-mismatched-quotes)). Outlook 97's warning had a second sentence, "There may be rules on the server that will run before it.", which Outlook 98's doesn't have. A long name is shortened to its first 21 characters and "...": "Alexandra Montgomery-...", "after the message arr...".

* Every rule for sent messages gets the warning, whatever its elements.
* A rule for received messages gets it when it has one of the elements that Outlook 98's definitions mark client-only: conditions `0x00D7`, `0x00DF`, `0x00E5`, `0x00EB` and `0x00EC`; actions `0x012F`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0137` and `0x013F`; exceptions `0x0203`, `0x020B` and `0x0211`.
* A rule for received messages with only other elements, for example "sent directly to me" and "delete it", "forward it to" or "stop processing more rules", gets no warning.
* With Personal Folders as the profile's default store, a rule for received messages that moves or copies to a folder in Personal Folders also gets the warning, whatever its other elements. A rule whose only actions are "delete it", "forward it to" or "stop processing more rules" still gets none ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).
* A rule with no action gets it ([§12.6](#126-values-that-arent-set-and-rules-with-no-action)).

Which rules run on the server is in [Server rules §1](ServerRules.md#1-which-rules-run-on-the-server).

### 12.3 Export, Import and Options

**Options.** The Options button opened dialog 2329, both with an Exchange mailbox as the default store and with Personal Folders. It has the same controls as dialog 2322 ([§3](#3-dialogs-by-version)): "Update Exchange server" (Manually, Automatically, Update Now), "Import and Export" with Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules".

* Which dialog opens depends on an undocumented boolean (`0x6632000B`), which Outlook 98 reads from an object it opens by entry ID (read from the code). When the boolean is FALSE or missing, Outlook opens 2329, and when it is TRUE, 2322. It was never TRUE when Outlook 98 was run. Which object that is, what sets the property, and why there are two dialogs with the same controls weren't found ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it)).
* What "Update Exchange server" does is in [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date).

**Export Rules and Import Rules** use Office's own file dialog, titled "Save Exported Rules as" and "Import Rules from", for Rules Wizard rules (\*.rwz). What they say when a file can't be written or read is in [§12.12](#1212-what-export-rules-and-import-rules-say).

* Export Rules writes a G1 file at version 970812 with the rules of the window, in the window's order. It doesn't write Outlook's own `#NET FOLDERS#` rule ([Storage §4](Storage.md#4-outlook-98s-rules-file)).
* Two rules were exported and deleted, and the file was imported. A second export was byte for byte the same as the first.
* Outlook 97's export of every element, a G0 file, imported with no message. Every rule, element and value came back, including the document properties' MatchIfMissing pairs, and the export written afterwards was a 970812 file. The template names after the tab in Outlook 97's rule names were dropped ([Rules §5.1](Rules.md#51-ruleheader)). A G0 file has no footer, so the template directory stayed empty.
* Export Rules writes ServerRule and the footer's Timestamp as Outlook holds them:
  * An export made before the window's OK has ServerRule `0` in every rule and a footer Timestamp of `-109205.0`, the value for "never saved" ([Rules §6](Rules.md#6-rulesfooter)).
  * An export made after Outlook 98 has started with rules it had already uploaded has ServerRule `1` in its rules for received messages, and the Timestamp of Outlook's own copy.

**Rules read at start-up.** When Outlook 98 starts and its rules file is there, the window shows the file's rules. The copy it writes next still starts with a single `#NET FOLDERS#` rule ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

### 12.4 How Outlook 98 describes a rule

Outlook 98's Rules Wizard window describes a rule as Outlook 97's does ([§11](#11-how-outlook-97-describes-a-rule)): the same lines, indents and joining words. For every rule of the corpus, each line was in Outlook 97's wording, with one difference and the new elements below.

**The difference.** A sound is shown with its whole path, as it is stored: "play C:\WINDOWS\MEDIA\DING.WAV". Outlook 97 shows only the file's name.

**New elements.**

| Element | Outlook 98 |
|---|---|
| `0x00E8` | with *specific words* in the message header |
| `0x0213` | except if the message header contains *specific words* |
| `0x00EB` | suspected to be junk e-mail or from *Junk Senders* |
| `0x00EC` | containing adult content or from *Adult Content Senders* |
| `0x0142` | stop processing more rules |

"stop processing more rules" is an action line, so after another action it reads "and stop processing more rules".

The values seen were shown as in Outlook 97: "sent to Alice Example (E-mail)", "with report in the subject", "flagged for Any", "flag message for Follow up within 3 days", "marked as high importance", "marked as confidential", "assigned to Business", "with a size at least 10 and at most 100 kilobytes", "received after 3/15/97", "move it to the Projects folder", "reply using C:\TEMPLATES\REPLY.OFT", "notify me using New mail from the boss", "perform AddSenderToContacts", "defer delivery by 30 minutes", "uses the Vacation Request form", and the placeholder "selected properties" for document properties.

### 12.5 The types of rule on the first page

The first page asks "Which type of rule do you want to create?". Each type starts a rule with these elements, which the user can then change on the other pages:

| Type | Messages | Elements |
|---|---|---|
| Check messages when they arrive | received | none |
| Check messages after sending | sent | none |
| Move new messages from someone | received | "from" (`0x00CB`), "move it to" (`0x012C`) |
| Notify me when important messages arrive | received | "sent directly to me" (`0x00C8`), "marked as" (`0x00D2`) with high importance already set, "notify me using" (`0x0130`) |
| Move messages based on content | received | "with *specific words* in the subject or body" (`0x00CF`), "move it to" (`0x012C`) |
| Delete a conversation | received | "with *specific words* in the subject" (`0x00CD`), "delete it" (`0x012D`) |
| Flag messages from someone | received | "from" (`0x00CB`), "flag message" (`0x0131`) |
| Assign categories to sent messages | sent | "sent to" (`0x00CC`), "assign it to the *category* category" (`0x0133`) |
| Assign categories based on content | received | "with *specific words* in the subject or body" (`0x00CF`), "assign it to the *category* category" (`0x0133`) |
| Move messages I send to someone | sent | "sent to" (`0x00CC`), "move a copy to" (`0x0139`) |
| Stop processing all following rules | received | "stop processing more rules" (`0x0142`) |

Every value except the high importance starts unset, and the description shows its placeholder.

**Picking another type.** When the user goes back to the first page and picks another type, the new type's elements replace the rule's.

* Outlook asked "Changing the template will discard previously specified information. Are you sure you want to continue?" when the rule held a filled-in value, "with budget in the subject", and the new type, "Check messages after sending", has none. Yes replaced the elements and No kept the rule.
* It asked nothing when the rule's elements had no values, or when the new type has elements of its own.
* Clicking the type that was already picked kept the rule.

### 12.6 Values that aren't set, and rules with no action

**A value that isn't set** gives this message, and Outlook stays where it was:

```
A value in the 'Rule description' box has not been set.
To set a value, click underlined words at the bottom of the Rules Wizard.
```

It came from Next on the conditions and exceptions pages, from Finish on the first, conditions, actions and last pages, and from the window's OK. Finish on an earlier page also checks the values of the pages after it. The window's OK gave it after a rule's category had been changed to ";;" in the window's description, which leaves the category unset, and the rules file wasn't written.

**A rule with no action** makes Finish ask "This rule does not specify an action to be taken. Continue anyway?". No goes back to the wizard. Yes keeps the rule and shows the client-only warning ([§12.2](#122-finishing-a-rule)).

A rule with nothing ticked on any page can be made by answering Yes to both questions. Its file holds only the event (`0x0190`) and the rule's name.

### 12.7 Names, Back, Cancel and "Turn on this rule"

**The name Outlook gives a rule** is the value of its first element, or the element's text when it has no value:

| First element | Name |
|---|---|
| "sent directly to me" | sent directly to me |
| "with budget in the subject" | budget |
| "from Bob Jones" | Bob Jones |
| "from Bob Jones or Sales Team" | Bob Jones or Sales Team |
| "assigned to Business" | Business |
| "delete it", with no condition | delete it |
| "move it to the Projects folder", with no condition | Projects |
| "notify me when it is read", with no condition | notify me when it is read |
| "except if sent directly to me", with nothing else | except if sent directly to me |
| nothing, for received messages | after the message arrives |
| nothing, for sent messages | after I send the message |

A long list of words gives a name of 256 characters.

**A name the user types** is kept as follows:

* While the name is empty, Finish is disabled.
* Finish with a name of spaces only says "This rule must have a name. Please specify a name for this rule."
* Spaces before a name are kept, and so are characters outside ASCII ("Règle spéciale €").
* A name longer than 256 characters is cut to its first 256.
* Two rules can have the same name, and Outlook asks nothing.
* A rule named `#NET FOLDERS#` takes the place of Outlook's own rule of that name, and is turned off in Outlook's rules file ([Storage §4](Storage.md#4-outlook-98s-rules-file)).

**Back** keeps the elements chosen on each page and the name. "Turn on this rule", on the last page, is ticked again each time the page is shown for a new rule: a user who clears it, goes back and comes forward again has to clear it again.

**Cancel** on a new rule asks nothing on any page, and no rule is added.

### 12.8 The question about "stop processing more rules"

When a rule for received messages had a condition that the Exchange server can't test ("assigned to Business", `0x00D7`) and the action "stop processing more rules" (`0x0142`), the window's OK asked:

```
This client rule has a condition that applies to all messages.  The action 'stop processing more rules' will prevent all remaining server rules from firing.  Are you sure this is what you want to do?
```

Yes saves the rules. No goes back to the window. Outlook asks again at every OK while the rule is there. It didn't ask for a client-only rule with no condition, whose client-only part is an action.

The server form of such a rule has a condition that matches every message, because the server can't test the client-only condition ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)).

### 12.9 Renaming and modifying a rule

**Rename** opens a dialog titled "Rename *name* rule", with the box "New name of rule".

* An empty name, or one of spaces only, gives "The rule must have a name. Please type one in the "New name of rule" box, or click Cancel."
* Another rule's name is accepted without a question.
* Spaces before a name are kept.
* Cancel keeps the old name.

**Modify** opens the wizard on its first page with no type selected.

* The conditions, actions and exceptions pages list the rule's own elements first, ticked, and then the rest in their usual order ([§1.5](#15-what-the-lists-show)).
* Next on the first page asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?" when the rule has an element that doesn't fit its event, as in Outlook 97 ([§7](#7-modifying-a-rule-in-outlook-97)). An imported rule can have one. Yes removes nothing, and the pages list the element with the others.
* Finish on the first page keeps the rule as it is. A modified rule stays at its place in the window's list, and a rule that is turned off stays off.
* Picking a type on the first page empties the rule and its name without a question. Finish is then disabled on the last page until a name is typed.
* Cancel after a change asks "Any changes made to this rule are not yet saved; do you really wish to discard these changes?". Yes discards them, and No goes back to the wizard. Cancel with nothing changed asks nothing.

### 12.10 Create Rule

Create Rule is on the Actions menu of the window of a received message. It opens the wizard on the conditions page with nothing ticked.

* The page lists first the conditions that hold the message's own values: its sender, its recipients, its subject in the subject, and its subject in the subject or body. A message with a flag, an importance, a sensitivity or categories also gives the conditions that hold those. The other conditions follow.
* "sent to" holds the To and Cc recipients of the message, for example "Kim Ellis or Bob Jones or Zoë Ångström" for a message to Kim and Bob with Zoë on Cc.
* The actions page lists first "move it to the *folder* folder" (`0x012C`) and `0x0139` with the folder the message is in, unless that folder is named "Inbox" (read from the code).
* The subject is used as it is, with its "RE:": "with RE: Budget review in the subject".
* The rule's default name is the first value ticked, such as "RE: Budget review", "high importance", "private", "Call" for a message flagged Call, or "Business; Personal" for two categories.
* A message with no subject can be used.
* Back reaches the page of types. Picking a type there gives the rule that type's elements, without the message's values.
* The rule gets the same questions and warnings as any other ([§12.2](#122-finishing-a-rule)).
* Finish writes Outlook's rules file and uploads the rules at once. The new rule is the first in the file, but on the server it comes after the rules that were already there. The next upload puts the server's rules in the file's order.
* Cancel asks nothing and doesn't write the file.

### 12.11 The rest of the window

* **New** puts the new rule at the top of the list.
* **Copy** adds a copy at the end of the list, turned off, named "Copy of" and the rule's name. A copy of a copy is "Copy of Copy of First".
* **Delete**, or the Del key, asks "Delete rule "First"?" and deletes the rule after Yes. A long name is shortened to its first 22 characters and "...".
* **Move Up** and **Move Down** move a rule one place, and are disabled at the ends of the list. The file has the rules in the window's order.
* **The check box** beside a rule turns it on or off. A rule that is turned off isn't uploaded to the server ([Server rules §2](ServerRules.md#2-uploading-rules)).
* **The description** at the bottom of the window can be edited: clicking an underlined value changes it in the rule.
* **Client-only rules** have "(client-only)" after their names in the list.
* **OK** writes the file when something changed. With nothing changed it doesn't write it.
* **Cancel** discards every change made since the window opened, new, renamed and deleted rules included, without asking.
* The window doesn't normally show Outlook's own `#NET FOLDERS#` rule. After a failed save, the first row is described as that rule ([Outlook bugs §38](OutlookBugs.md#38-after-a-failed-save-outlook-98-and-2000-give-each-rule-the-onoff-state-of-the-rule-below-it)).

What the window says when it can't read or write Outlook's rules file is in [Storage §4](Storage.md#4-outlook-98s-rules-file).

### 12.12 What Export Rules and Import Rules say

**Export Rules**, for the file name typed in Office's file dialog:

| Case | What Outlook 98 did |
|---|---|
| The window has no rules | "There are no rules defined for export." The file dialog doesn't open. |
| A name with no extension, or with another one | Added `.RWZ` to it (`RULES.TXT` became `RULES.TXT.RWZ`). |
| The file exists | "The file 'C:\SAVED.RWZ' already exists. Do you want to replace the existing file?" No goes back to the dialog. |
| The file is read-only | "Cannot save the file 'C:\READONLY.RWZ'. The file exists and is marked Read-Only. Save the file with another file name or to another location." |
| Another program has the file open | The question about replacing it, and after Yes "Unable to write to ; it is read-only or someone else has it open.", with no file name. |
| The folder doesn't exist | "The folder 'C:\NOWHERE\A.RWZ' isn't accessible. The folder may be located on an unavailable volume or protected with a password." |
| The disk is full | "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." The file is left empty or cut short. With room for one cluster of 4,096 bytes, an export of 4,426 bytes was left at 4,094 bytes, ending after the last field that fits. |

**Import Rules** adds the file's rules to the window's list:

| Case | What Outlook 98 did |
|---|---|
| The file doesn't exist | No message, and the dialog stays open. |
| The folder doesn't exist | The message Export Rules gives. |
| A read-only file | Imported it. |
| An export of Outlook 97, or Outlook 97's own rules file | Imported it. A rule from Outlook 97's own file kept its ServerRule `1`. |
| A copy of Outlook 98's own rules file | Imported the user's rules, and its `#NET FOLDERS#` rule wasn't added a second time. |
| A file another program has locked, or has open for writing or without sharing it | "The file you are trying to import has an improper format. No rules were added." |
| A file with an element Outlook 98 doesn't define ([Rules §7.6](Rules.md#76-identifiers-outside-the-tables)) | The same message. |
| A damaged file | The same message in most cases. The cases that import are in [Storage §4](Storage.md#4-outlook-98s-rules-file). |

### 12.13 The junk filter's rules

Turning on Outlook 98's junk filter adds up to three rules to the window's list: "Junk E-mail Rule", "Adult Content Rule" and "Exception List" ([Storage §2.3](Storage.md#23-outlook-98s-junk-filter)). This was seen by running Outlook 98 ([Decompilation §4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)):

* Modify is disabled for all three, and Copy for Exception List.
* A copy of Junk E-mail Rule is an ordinary rule with Flags `0`, turned off like every copy.
* A renamed rule keeps its Flags, and Outlook still turns it on and off with the junk e-mail feature.
* Turning off or deleting Exception List asks "Deleting or disabling this rule may cause junk e-mail coloring not to work properly.  Would you like to continue anyway?". No keeps the rule as it was. Turning off Junk E-mail Rule asks nothing.
* Turning off the rules in the window doesn't turn off the feature.
* The rules can be reordered: Exception List was moved above Junk E-mail Rule.

### 12.14 The limits Microsoft lists

Microsoft's [Outlook 98 readme](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/183/129.HTM) lists what doesn't work in Outlook 98's rules. These are its statements. The last column says what Outlook 98 did when a statement was tested by running it.

| Readme | Statement | Run |
|---|---|---|
| §1.2 | After a move to the Internet Mail Only setup, the rules have to be imported again. | Not run |
| §5.1 | Rules on incoming mail don't work with an IMAP account. Rules on outgoing mail do. | Not run |
| §7.1 | Outlook 97's Rules Wizard can't import Outlook 98's rules, and the two shouldn't be used on the same Exchange account. | The first part is the same: Outlook 97 refuses a file with Outlook 98's version stamp ([§4](#4-import-export-and-folders-in-outlook-97)). The second wasn't run. |
| §7.2 | An Inbox Assistant rule is deleted once it has been converted. One that can't be converted is turned off and kept. These aren't converted: several words separated by semicolons in Subject or Message body, specific forms, and document properties. | Partly the same ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)) |
| §7.4 | With an Exchange account, "from" and "sent to" a person with an Internet address work only when the person was picked from an address book, because the rule looks at the display name. | Not run |
| §7.5 | "With *specific words* in the sender's address" and "in the recipient's address" work only on Internet mail, not for people in the Global Address List. | The same, with the word "example": it matched lee@example.com, and not Exchange users ([`0x00E6`](Elements/0x00E6.md#running), [`0x00E5`](Elements/0x00E5.md#running)) |
| §7.6 | "Uses the *form name* form" doesn't work with the Report form. The Inbox Assistant is the way to make such a rule. | Not run |
| §7.7 | "From" an Exchange distribution list doesn't work in a client-only rule. | Not run |
| §7.8 | Words in the body aren't found in mail signed with S/MIME. | Not run |

### 12.15 Rules made on the Organize pane

The Organize pane's "Using Folders" page can make a rule without the Rules Wizard. This was read from the page and the code. The page is a web page that needs Internet Explorer 4, and it wasn't shown when Outlook 98 was run.

* The sentence is "**Create a rule** to move new messages *from* / *sent to* [name] into [folder]", with a Create button. "Rules Wizard..." on the same page opens the Rules Wizard.
* The rule has the condition [`0x00CB`](Elements/0x00CB.md) for "from" or [`0x00CC`](Elements/0x00CC.md) for "sent to", with the name, and the action [`0x012C`](Elements/0x012C.md) with the folder.
* Its name is "Move messages sent from *name* to *folder*" or "Move messages sent to *name* to *folder*".
* When such a rule already exists for the name, Outlook asks "There is already a rule to move messages sent from *name*. Would you like to have them moved to *folder* instead?", or the same with "sent to".

## 13. The Rules Wizard in Outlook 2000

This was seen by running Outlook 2000 with Corporate or Workgroup mail support, an Exchange mailbox and automatic updates ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)). Rules were made, exported, imported and saved with OK. What the rules did to mail is in [Running](Running.md), and the update settings in Options are in [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date). Rename, Modify, Copy, Create Rule and the errors were compared with Outlook 98 in the code ([§13.5](#135-the-parts-read-from-the-code)).

### 13.1 Making a rule

**The first page** has the same 11 types of rule as Outlook 98's, and each starts a rule with the same elements ([§12.5](#125-the-types-of-rule-on-the-first-page)).

**What the lists offer.** The lists are Outlook 98's ([§12.1](#121-making-a-rule)), with six more actions for received messages:

| Page | For received messages | For sent messages |
|---|---|---|
| Conditions | The same 25 | The same 12 |
| Actions | 19: `0x012C`, `0x0139`, `0x012D`, `0x014A`, `0x012E`, `0x0147`, `0x0148`, `0x0144`, `0x012F`, `0x0146`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0149`, `0x0137`, `0x013F`, `0x0142` | The same 11 |
| Exceptions | The same 23 | The same 12 |

These elements of Outlook 2000's weren't offered:

* "through the *specified* account" (`0x00EE`, `0x0214`). Read from the code: it is offered only when mail support isn't Corporate or Workgroup.
* The relevance elements (`0x00ED`, `0x0145`). Read from the code: they need the registry key `Relevance` under `HKEY_CURRENT_USER\Software\Microsoft\Office\8.0\Outlook`.
* "from senders on my *Exception List*" (`0x00E9`), and the elements with empty masks, `0x00E7`, `0x0140`, `0x0141` and `0x0143`, as in Outlook 98.

**Values.** Every element offered was put in a rule. Most values are chosen as in Outlook 98. These are different:

* **Words.** The dialog for words in the subject, the body, or either (`0x00CD`, `0x00CE`, `0x00CF`, `0x01F9`, `0x01FA`, `0x01FB`) has a list and takes several words. The dialogs for words in addresses (`0x00E5`, `0x00E6`) and in the message header (`0x00E8`) take one.
* **Forms** (`0x00E4`, `0x0210`). The value is chosen in MAPI's Choose Forms dialog, which can take several forms.
* **Reply templates** (`0x012F`). A dialog of Outlook's own, "Select a Reply Template", with "User Templates in File System" in its Look In list, leads to Office's file dialog.
* **Applications** (`0x0149`, "start *application*"), which Outlook 98 doesn't have. The program is chosen in Office's file dialog, which gives its path.
* **People** for "redirect it to" (`0x0144`) and "forward it to … as an attachment" (`0x0147`) come from the address book, as for "forward it to".
* **The message for "have server reply using *a specific message*"** (`0x0146`). Clicking the underlined words opens a message window. Closing it asks "Do you want to save changes?", and Yes keeps the message as the reply ([`0x0146`](Elements/0x0146.md), [Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).

### 13.2 Questions and warnings

* **Rules earlier versions can't use.** Ticking `0x0144`, `0x0146`, `0x0147`, `0x0148`, `0x0149` or `0x014A`, or giving a condition several words, asks first ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* **"permanently delete it"** (`0x014A`) also asks "All messages deleted by this rule will be gone from your mailbox with no way to retrieve them. Are you sure you want the permanent delete action?".
* **No conditions.** Outlook 2000 asks Outlook 98's questions, "This rule will be applied to every message you receive. Is this correct?" and "This rule will be applied to every message you send. Is this correct?" ([§12.2](#122-finishing-a-rule)).
* **The client-only warning** no longer names the rule: "This rule is a client-only rule, and will process only when Outlook is running." Every rule for sent messages got it. A rule for received messages got it for the same elements as in Outlook 98 ([§12.2](#122-finishing-a-rule)), and for "print it" (`0x0148`), "start *application*" (`0x0149`) and "permanently delete it" (`0x014A`). "redirect it to" (`0x0144`), "have server reply using *a specific message*" (`0x0146`) and "forward it to … as an attachment" (`0x0147`) got no warning.
* **A value that isn't set.** OK in the Rules Wizard window refused an imported rule whose account Outlook couldn't find ([§3.1](#31-missing-values-and-run-rules-now)): "A value in the 'Rule description' box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard."

### 13.3 How Outlook 2000 describes a rule

The window describes a rule as Outlook 98's does ([§12.4](#124-how-outlook-98-describes-a-rule)), with these differences:

| Element | Outlook 98 | Outlook 2000 |
|---|---|---|
| `0x00C8` | sent directly to me | where my name is in the To box. Its exception `0x01F4` is still "except if sent directly to me" |
| `0x00E1`, `0x020D` | received after 3/15/97 | received after Saturday, March 15, 1997 |
| Several words | — | with 'alpha' or 'beta' in the subject |
| `0x00EB`, `0x00EC` | The list's name once | The list's name many times ([Outlook bugs §39](OutlookBugs.md#39-outlook-2000-repeats-the-junk-lists-name-in-a-junk-mail-condition)) |
| `0x00EE`, `0x0214` with no value | — | when received through the specified account; except when received through the specified account |

The new actions read "redirect it to Alice Example (E-mail)", "forward it to Alice Example (E-mail) as an attachment", "print it", "start C:\WINDOWS\NOTEPAD.EXE" and "permanently delete it".

### 13.4 Export and import

* Export Rules offers two file types, one of them for Outlook 98 ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)). It leaves out the `#NET FOLDERS#` rule. With no rules in the window, it says "There are no rules defined for export."
* Two rules were exported and deleted, and the file was imported. A second export was byte for byte the same as the first.
* Outlook 97's export of every element and five of Outlook 98's exports imported with no message, and the exports written afterwards held the same rules at version 970812.
* A file with "through the *specified* account" (`0x00EE` or `0x0214`) imported after the question about Outlook 2000's rules, without its value ([AccountParameter](Parameters/AccountParameter.md#in-the-rules-wizard)).
* The question before importing a file with a newer stamp, and what OK then does, are in [Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp).

### 13.5 The parts read from the code

These parts weren't run in Outlook 2000, except the Delete question ([Decompilation §22.13](Decompilation.md#2213-points-in-one-version)). Its functions were compared with Outlook 98's, whose behavior was seen by running it ([§12.5](#125-the-types-of-rule-on-the-first-page) to [§12.12](#1212-what-export-rules-and-import-rules-say)). They make the same tests in the same places and show the same messages, apart from the differences listed here ([Decompilation §5.5](Decompilation.md#55-the-rules-file-errors-and-the-junk-filter)).

* **The wizard's pages** are the same: the question about changing the type, the message about a value that isn't set, the question about a rule with no action, the message about an empty name, and the question when Cancel follows a change. The message about a value that isn't set has a warning icon, where Outlook 98's has an error icon.
* **Rename** is the same.
* **Create Rule** is the same as in Outlook 98 ([§12.10](#1210-create-rule)). It is on the Actions menu of a received message's window, and opens the wizard on the conditions page, which lists the same conditions with the message's own values. There are two differences:
  * Finish first checks whether the server's rules conflict with Outlook's. When that check fails or the user cancels it, the new rule isn't added.
  * While Outlook works offline, the command shows "You are currently working offline. To use this command you must restart Outlook and choose to connect to the Exchange server." and does nothing else.
* **Back** is the same. The elements ticked and the name typed are kept. "Turn on this rule" is stored only by Finish, so for a new rule it is ticked again each time the last page is shown. Picking another type empties the name.
* **Copy** and **Delete** give the copy the same name and ask the same question. Outlook 98 shortens a long name in the Delete question to 22 characters, and Outlook 2000 shows all of it.
* **Move Up, Move Down and the check boxes** work in the same way.
* **OK** asks the same question about "stop processing more rules" (`0x0142`). When the server doesn't have room for all the rules, it says "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated.", where Outlook 98 has two messages.
* **Opening the window.** Outlook 2000 has its own messages for server rules it can't read, and a warning about HTTP accounts that Outlook 98 doesn't have.
* **Export Rules.** The message for a file that can't be written is Outlook 98's, "Unable to write to *name*; it is read-only or someone else has it open." When the chosen file can't be opened, the message has no file name, as in Outlook 98 ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)).
* **Import Rules.** For a file stamped 1000000 it says "Could not import rules.  The rules were created with a later version." For any other error it says "The file you are trying to import has an improper format. No rules were added." Which damaged files give an error is in [Storage §5](Storage.md#5-outlook-2000s-rules-file).
