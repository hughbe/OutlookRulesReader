# The Rules Wizard

This document describes the editor Outlook uses for rules: the Rules Wizard, renamed Rules and Alerts in Outlook 2003. It is a companion to the [file format specification](Rules.md).

| To find | Read |
|---|---|
| Which elements the wizard offers | [§1](#1-element-definitions) |
| How it fills in document properties and scripts | [§2](#2-filling-in-parameters) |
| How its dialogs, templates and messages changed between versions | [§3](#3-dialogs-by-version) |
| What each page, dialog and message does in Outlook 97 | [§4](#4-import-export-and-folders-in-outlook-97) to [§11](#11-how-outlook-97-describes-a-rule) |
| The same in Outlook 98 and 2000 | [§12](#12-the-rules-wizard-in-outlook-98) and [§13](#13-the-rules-wizard-in-outlook-2000) |
| What Create Rule does in Outlook 2002 and later | [§14](#14-create-rule-in-outlook-2002-and-later) |

Unless a section says otherwise, a statement about an Outlook version was read from that version's code. The addresses are in [Decompilation notes](Decompilation.md). §4 to §14 mostly describe what Outlook did when it was run, and each of those sections says how that was seen.

## Contents

* [1. Element definitions](#1-element-definitions)
  * [1.1 What a definition holds](#11-what-a-definition-holds)
  * [1.2 The masks](#12-the-masks)
  * [1.3 Hidden and refused elements](#13-hidden-and-refused-elements)
  * [1.4 The rule-set mask](#14-the-rule-set-mask)
  * [1.5 What the lists show](#15-what-the-lists-show)
* [2. Filling in parameters](#2-filling-in-parameters)
* [3. Dialogs by version](#3-dialogs-by-version)
  * [The dialogs and their numbers](#the-dialogs-and-their-numbers)
  * [Outlook 97](#outlook-97)
  * [Outlook 98](#outlook-98)
  * [Outlook 2000](#outlook-2000)
  * [Outlook 2002](#outlook-2002)
  * [Outlook 2003](#outlook-2003)
  * [Outlook 2007](#outlook-2007)
  * [Outlook 2010](#outlook-2010)
  * [Outlook 2013](#outlook-2013)
  * [Outlook 2016](#outlook-2016)
  * [Outlook 2019](#outlook-2019)
  * [Outlook 2021–2024 and Microsoft 365](#outlook-20212024-and-microsoft-365)
  * [3.1 Missing values and Run Rules Now](#31-missing-values-and-run-rules-now)
  * [3.2 How Outlook 2002 and later describe a rule](#32-how-outlook-2002-and-later-describe-a-rule)
  * [3.3 Export Rules and Import Rules by version](#33-export-rules-and-import-rules-by-version)
  * [3.4 Mail accounts](#34-mail-accounts)
  * [3.5 Screen readers](#35-screen-readers)
  * [3.6 Questions and warnings about an element](#36-questions-and-warnings-about-an-element)
  * [3.7 Choosing another folder](#37-choosing-another-folder)
* [4. Import, export and folders in Outlook 97](#4-import-export-and-folders-in-outlook-97)
* [5. Making a rule in Outlook 97](#5-making-a-rule-in-outlook-97)
  * [5.1 Pages, lists and templates](#51-pages-lists-and-templates)
  * [5.2 The dialogs for values](#52-the-dialogs-for-values)
  * [5.3 What the dialogs keep and refuse](#53-what-the-dialogs-keep-and-refuse)
  * [5.4 Next and Finish](#54-next-and-finish)
* [6. Renaming a rule in Outlook 97](#6-renaming-a-rule-in-outlook-97)
* [7. Modifying a rule in Outlook 97](#7-modifying-a-rule-in-outlook-97)
* [8. The rest of the window in Outlook 97](#8-the-rest-of-the-window-in-outlook-97)
  * [8.1 With the Office Assistant](#81-with-the-office-assistant)
* [9. Create Rule in Outlook 97](#9-create-rule-in-outlook-97)
* [10. How Outlook 97 loads the Rules Wizard](#10-how-outlook-97-loads-the-rules-wizard)
  * [10.1 The extension object](#101-the-extension-object)
  * [10.2 Profiles of other shapes](#102-profiles-of-other-shapes)
  * [10.3 Configuration files](#103-configuration-files)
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
  * [13.5 The rest of the window](#135-the-rest-of-the-window)
* [14. Create Rule in Outlook 2002 and later](#14-create-rule-in-outlook-2002-and-later)
  * [14.1 The wizard](#141-the-wizard)
  * [14.2 The dialog "Create Rule"](#142-the-dialog-create-rule)
  * [14.3 The rule that the dialog makes](#143-the-rule-that-the-dialog-makes)
  * [14.4 A message that isn't sent yet](#144-a-message-that-isnt-sent-yet)
  * [14.5 Before the dialog, and errors](#145-before-the-dialog-and-errors)
  * [14.6 Always Move Messages](#146-always-move-messages)

## 1. Element definitions

### 1.1 What a definition holds

Outlook keeps a *definition* for each element. Definitions aren't written to the file, but they decide which elements the Rules Wizard offers, which rules can run on the server, and which elements a version keeps when it loads a file. A definition holds:

* the element's group: condition, action, exception, item type (`0x0064`, "for each *message*") or event (`0x0190`, "apply this rule *after the message arrives*");
* the layout of its parameters ([Rules §8](Rules.md#8-parameters)), which isn't written to the file;
* an **item-type mask** and an **event mask** ([§1.2](#12-the-masks));
* a **client-only** flag, which matches the client-only entry on each element's page ([Elements](Elements/README.md)) for every Outlook 97 element ([Server rules §1](ServerRules.md#1-which-rules-run-on-the-server));
* the string ID of its UI text, for example "with %s in the subject".

**The strings of an element.** Two more strings have IDs that follow from that one, in every version from Outlook 97 to Microsoft 365:

* **The placeholder** has an ID that is 1000 higher. The description shows it underlined until a value is chosen, for example "specific words". For `0x0064` it is "message", up to Outlook 2002.
* **The prompt** has an ID that is 2000 higher, for example "Specify a word or phrase to search for in the subject:". Not every dialog shows its prompt:

| Dialog | Versions that show the prompt |
|---|---|
| Search Text | All of them. The dialog with a list of words, from Outlook 2000 on, shows the prompt of the condition for an exception too. |
| The address book | Outlook 97–2003 |
| Importance and Sensitivity | Outlook 97–2000 |

The dialogs for a flag, a folder and a number of minutes never show theirs. Outlook 2010 measures the prompt in Search Text and ends it with "..." when it is wider than its label.

### 1.2 The masks

The wizard offers an element, and a rule is consistent, only if both of the element's masks overlap the rule's. The rule's masks are built from:

* its `0x0064` ("for each *message*") item types ([ItemTypeParameter](Parameters/ItemTypeParameter.md)), and
* its `0x0190` ("apply this rule *after the message arrives*") events ([EventParameter](Parameters/EventParameter.md)): `0x1` = arrives, `0x4` = sent.

For example, "notify me when it is read" (`0x013A`) and "Cc the message to" (`0x013C`) have events `4`, so they're only offered for rules on sent messages.

In every version, each page of the wizard lists the elements whose masks fit, in the order of the version's definitions. The only ones missing are those in [§1.3](#13-hidden-and-refused-elements). In Outlook 97 none is missing.

**From the values to the rule's masks.** Not every bit of the two values is copied:

| Mask | Outlook 97–2002 | Outlook 2003–Microsoft 365 |
|---|---|---|
| Item types | `0x1`, `0x2` and `0x4` | `0x1` |
| Events | `0x1` and `0x4` | `0x1` and `0x4` |

* **Item types.** Only `0x1`, "message", has a name in any version. The definitions of Outlook 97–2002 have `0x2` and `0x4` too, so that an element could fit two more kinds of item ([ItemTypeParameter](Parameters/ItemTypeParameter.md)). The words in the body (`0x00CE`, `0x00CF`) are the only elements with `0x4` and not `0x2`.
* **Events.** The third event, "after the server receives the message" (`0x8`), sets no bit, so a rule with only that event fits no element. **[Inferred]** Bit `0x2` was meant for it. Some definitions of Outlook 97–2007 have that bit, and no rule does. Outlook 2010 clears it in every definition.

**Definitions that fit no rule.** One of their masks is empty:

| Versions | Elements |
|---|---|
| Outlook 97 | `0x0140` |
| Outlook 98–2002 | `0x00E7`, `0x0140`, `0x0141`, `0x0143` |
| Outlook 2003 | Those, and `0x00E9`, `0x00EB`, `0x00EC`, `0x014D`, `0x014E` |
| Outlook 2007 | Those of Outlook 2003, and `0x0150` |
| Outlook 2010 | Those of Outlook 2007 except `0x014D` and `0x014E`, which are gone |
| Outlook 2013–Microsoft 365 | Those of Outlook 2010, and the relevance elements `0x00ED` and `0x0145` |

**When the masks are worked out.** Outlook 97, 2019, 2021, 2024 and Microsoft 365 do it as they load a rule. In Outlook 98–2016 a loaded rule has the masks of one for received messages until the wizard, for example, works them out ([Decompilation §22.51](Decompilation.md#2251-the-element-definitions)).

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

A rule can still have one of these actions in such a store, for example after an import. In every version from Outlook 2000 on:

* The rule can't be turned on. Outlook says "This rule is not available in the current mode."
* Modify can't be used, but Copy, Rename and Delete can.
* Run Rules Now doesn't list the rule.

What happens when Outlook runs such a rule depends on the version:

| Versions | "Redirect it to" | "Have server reply using" |
|---|---|---|
| Outlook 2000–2002 | Fails with "This action is not available in the current mode." | Fails with the same message |
| Outlook 2003–Microsoft 365 | Fails with "The redirect action is not currently supported with Run Rules Now." | Runs like "reply using *a specific template*" (`0x012F`) |

From Outlook 2003 on, the wizard's first page would also leave out a template with one of these actions, but no template has one.

**Elements that depend on the account or the store.**

* Outlook 2000 offers "through the *specified* account" (`0x00EE`, `0x0214`) only with Internet Only mail support, and only for received messages ([§13.1](#131-making-a-rule)).
* Outlook 2010–2024 and Microsoft 365 offer the retention policy action (`0x0153`) only when the mailbox has retention policies (read from the code). Outlook 2016 first asks whether Office's licence includes them.
* Outlook 2013–2024 and Microsoft 365 don't offer "mark it as *importance*" (`0x0137`) for an Exchange ActiveSync store ([ImportanceParameter](Parameters/ImportanceParameter.md)). **[Inferred]** An Outlook.com account added in Outlook 2013 has such a store.

To find an ActiveSync store, Outlook asks whether the store supports the undocumented interface `{1291AD20-0F92-4833-BF72-A0F763DDB434}`. Of the stores that Office's own providers make, only those do.

The evidence is in [Decompilation §10.2](Decompilation.md#102-definitions-and-parameters), [§11.2](Decompilation.md#112-definitions-and-parameters), [§12.3](Decompilation.md#123-definitions-and-parameters), [§13.3](Decompilation.md#133-definitions-and-parameters), [§14.3](Decompilation.md#143-definitions-and-parameters), [§15.3](Decompilation.md#153-definitions-and-parameters) and [§15.10](Decompilation.md#1510-evidence-for-each-element).

### 1.4 The rule-set mask

The rule-set mask exists in Outlook 2003 and 2007. Each element definition has a mask of the kinds of rule set the element belongs to, and Outlook's own rules always use kind `2`. The mask isn't written to the file, but it decides three things:

* **Which elements survive loading.** After reading an element whose mask lacks bit `0x2`, Outlook discards it and doesn't add it to the rule.
* **What the wizard offers.** The Rules Wizard offers only elements whose mask overlaps the rule's.
* **Which elements are tied to this computer** (next list). Outlook does this only in a rule set without bit `0x1`.

**The discarded elements** are the hidden actions `0x014D` ("have server reply using *a specific message*") and `0x014E` ("notify me using a .NET notification"), the only ones with such a mask (`1`). They appear only in the definition table, and nothing in Outlook 2003 creates either of them. So Outlook 2003 can neither make nor keep them, and Outlook 2007 still drops them.

**The elements tied to this computer** are linked to the condition "on this computer only" (`0x00EF`):

* "play *a sound*" (`0x0136`), "start *application*" (`0x0149`) and "run *a script*" (`0x014B`);
* the account condition and exception (`0x00EE`, `0x0214`);
* the address book condition and exception (`0x00F0`, `0x0215`);
* moving or copying to some folders, and from Outlook 2007 forwarding to a recipient with the address type `MOBILE` ([ProfileStampParameter](Parameters/ProfileStampParameter.md#what-adds-the-condition-and-takes-it-out)).

**What bit `0x1` means.** **[Inferred]** It marks rules that run on the server.

* Outlook treats no element as tied to the computer in a rule set with this bit.
* `0x014D` ("have server reply using *a specific message*") is also the only element whose event mask is `0x2`. That event bit was **[Inferred]** meant for "after the server receives the message" ([§1.2](#12-the-masks)).
* Nothing in Outlook 2003 or 2007 supports this guess, though, and the Out of Office rules don't explain it ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules), [Rules Appendix A](Rules.md#appendix-a-open-questions)).

**Outlook 2010 removes the rule-set mask**, and with it any use of bit `0x1`. Outlook 2013–2024 and Microsoft 365 are the same.

* Its definitions still have the field, but it is `0` in every one and is no longer used, so no element is dropped when loading.
* The two elements with mask `1`, `0x014D` and `0x014E`, are gone.
* It still links the elements tied to this computer to "on this computer only" (`0x00EF`), without testing a mask ([§3](#outlook-2010)).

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

**Scripts** ([ScriptParameter](Parameters/ScriptParameter.md)). In Outlook 2002 and later, the "Select Script" dialog lists the procedures that Outlook reads from its VBA project. Choosing one fills in Name and Function, and with no procedures the dialog clears both.

In Outlook 2002 and 2003, each entry in the list has two strings of up to 255 characters. Choosing an entry copies its second string into Name and its first into Function, and the dialog finds the current choice by comparing Name.

## 3. Dialogs by version

This section says how the user interface changed from version to version. Dialog numbers are resource IDs, which stay the same across versions.

| Version | In short |
|---|---|
| [Outlook 97](#outlook-97) | The Rules Wizard is an add-in |
| [Outlook 98](#outlook-98) | "Update server" becomes "Update Exchange server" |
| [Outlook 2000](#outlook-2000) | The dialogs are in a separate DLL, and the question about Inbox Assistant rules is gone |
| [Outlook 2002](#outlook-2002) | The window shows one folder's rules, and Copy can copy a rule to another folder's |
| [Outlook 2003](#outlook-2003) | The window becomes Rules and Alerts, and rules with missing values are turned off |
| [Outlook 2007](#outlook-2007) | RSS rules and follow-up flags are added, and the junk-mail list editors are gone |
| [Outlook 2010](#outlook-2010) | Retention policies are added, and many texts have new words |
| [Outlook 2013](#outlook-2013) | The custom action is gone |
| [Outlook 2016](#outlook-2016) | The InfoPath template is gone |
| [Outlook 2019](#outlook-2019) | "start application" and "run a script" are offered only when unsafe actions are allowed |
| [Outlook 2021–2024 and Microsoft 365](#outlook-20212024-and-microsoft-365) | No change, except two features that Microsoft 365 can turn on |

### The dialogs and their numbers

A dialog keeps its number for as long as it exists.

**The main windows:**

| Number | Title | Versions |
|---|---|---|
| 2300 | "Rules Wizard" | Outlook 97–2002 |
| | "E-mail Rules" | Outlook 2003–2016 |
| | "Email Rules" | Outlook 2019 and later |
| 2301, 2303–2306 | "Rules Wizard", the wizard's five pages | All |
| 2302 | "Manage Alerts" | Outlook 2003 and later |
| 3002 | "Create Rule" ([§14.2](#142-the-dialog-create-rule)) | Outlook 2003 and later |
| 2330 | "Run Rules Now" | Outlook 2000 and later |
| 2322 | "Options". In Outlook 98 and 2000 it is the short dialog, for a profile without a mailbox ([§12.3](#123-export-import-and-options)) | All |
| 2329 | "Options", the full dialog, for a profile with a mailbox | Outlook 98 and 2000 |
| 2326 | "Rules in Error" | All |
| 2321 | "New Messages of Interest" | Outlook 97–2002 |
| | "New Item Alerts" | Outlook 2003 and 2007 |
| | "New Mail Alerts" | Outlook 2010 and later |

**The dialogs for an element's value.** Each matches the fields in [Rules §8](Rules.md#8-parameters):

| Number | Title | Takes | Versions |
|---|---|---|---|
| 2317 | "Parameter Text". Outlook 97 to 2000 show it with the title "Search Text" | One text | All |
| 2331 | "Search Text" | A list of words, one parameter for each | Outlook 2000 and later |
| 2307 | "Flagged Message" | A flag | All |
| 2316 | "Flag Message" | A flag and "by" days | All |
| 2336 | "Select Flag Color" | A colour | Outlook 2003 and later |
| 2337 | "Flag Message" | A flag and when to follow up | Outlook 2007 and later |
| 2312 | "Importance" | An importance | All |
| 2314 | "Sensitivity" | A sensitivity | All |
| 2315 | "Message Size" | At least and at most, in KB | All |
| 2318 | "Date Received" | After and before | All |
| 2311 | "Document or Form Properties" | Field, condition and value | All |
| 2308 | "Categories" | Categories. Later versions open Outlook's own list | Outlook 97–2000 |
| 2310 | "Deferred Delivery" | Minutes | All |
| 2313 | "Notification Message" | A message | Outlook 97–2002 |
| | "Alert Message" | A message | Outlook 2003 and later |
| 2309 | "Select Custom Action" | An action and an "Action value" | Outlook 97–2010 |
| 2332 | "Relevance" | A number | Outlook 2000 and later |
| 2333 | "Messages received through Account" | An account | Outlook 2000 |
| | "Account" | An account | Outlook 2002 and later |
| 23000, 23001 | "Edit Junk Senders", "Edit Exception List" | The junk-mail lists | Outlook 98–2003 |

**Other dialogs:**

| Number | Title | Versions |
|---|---|---|
| 2325 | "Importing Inbox Rules" | Outlook 97–2007 |
| 2320 | "Add Personal Distribution List" | Outlook 97–2007 |
| 2323 | "Rules Wizard", the question about Inbox Assistant rules | Outlook 97–2002 |
| 2215 | "Offline rules turned on" | Outlook 2000–2007 |
| 2334, 2335 | "New Alert", "Alert Properties" | Outlook 2003 and later |
| 2319 | "About Rules Wizard" | Outlook 97 |
| 2327, 2328 | "Run Rules Now", "Select Folder(s)", which nothing opens | Outlook 97 |

A dialog in the resources isn't always used. Outlook 2000 and 2002 still have 2323, and never open it.

**Cancel** in a value's dialog keeps the value as it was. It asks nothing, even after a change.

**Dialogs that aren't in this list.** People open MAPI's address book, titled "Rule Address" ([AddressParameter](Parameters/AddressParameter.md#in-the-rules-wizard)). A folder opens Outlook's folder chooser, titled "Rules Wizard" up to Outlook 2002 and "Rules and Alerts" from Outlook 2003.

**Message boxes** have the program's name as their title:

| Versions | Title of a message box |
|---|---|
| Outlook 97 and 98 | "Rules Wizard" |
| Outlook 2000 and 2002 | "Microsoft Outlook" |
| Outlook 2003 and 2007 | "Microsoft Office Outlook" |
| Outlook 2010 and later | "Microsoft Outlook" |

Outlook 97, 98 and 2000 show most of their messages in the Office Assistant's balloon instead, with the same title as its heading ([§8.1](#81-with-the-office-assistant)).

The rules dialogs of Outlook 2021, 2024 and Microsoft 365 are byte for byte those of Outlook 2019.

### Outlook 97

The Rules Wizard is an add-in ([§10](#10-how-outlook-97-loads-the-rules-wizard)).

* **Options (2322)** has "Update server" (Manually, Automatically, Update Now), "Import and Export" with Export Rules and Import Rules, and "Prompt to convert Inbox Assistant rules" ([Rules §4](Rules.md#4-rulesheader)).
* **Export and import** use G0 files ([§4](#4-import-export-and-folders-in-outlook-97)). The resources include a "Rules Wizard rule set (\*.rst)" file type.
* **The wizard** for a new rule has pages 2301 and 2303–2306, the same numbers as in Outlook 2002, and a dialog for each kind of value ([§5](#5-making-a-rule-in-outlook-97)).
* **Other dialogs.** Rename is 2324 ([§6](#6-renaming-a-rule-in-outlook-97)), and "Rules in Error" is 2326. The resources also hold a "Run Rules Now" dialog (2327), but no code in Outlook 97 opens that dialog.

### Outlook 98

* With an Exchange mailbox, the Options dialog (2329) has the same settings as Outlook 97's, with "Update server" renamed "Update Exchange server". Without one, a short dialog (2322) has only Export Rules and Import Rules ([§12.3](#123-export-import-and-options)).
* The Inbox Assistant conversion is dialog 2323 ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).
* The client/server conflict dialog is 234 ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).

### Outlook 2000

The UI strings and dialogs move into a separate resource DLL, `OUTLLIBR.DLL`, with the same IDs. [§13](#13-the-rules-wizard-in-outlook-2000) describes the wizard.

* The Options dialogs (2322 and 2329) no longer have the Inbox Assistant option.
* The prompt (2323) is still in the resources, unchanged, but Outlook 2000 doesn't show it. It converts the Inbox Assistant's rules without asking ([Server rules §7.6](ServerRules.md#76-converting-in-outlook-2000-to-2007)).
* The Download Options dialog (1129) makes the rule with Flags `0x40` ([Storage §2.4](Storage.md#24-the-download-options-rule)).

### Outlook 2002

**The main window (2300)** has "Apply changes to this folder", the ordered rule list with Move Up and Move Down, and the rule description with underlined values to edit. Its buttons are New, Copy, Modify, Rename, Delete, Run Now and Options. Copy (dialog 2999, "Copy rule to...") copies a rule to another folder's rules.

**The wizard's pages** are 2301 (template or blank rule), 2303 (conditions), 2304 (actions), 2305 (exceptions) and 2306 (finish). The last has the name, "Run this rule on messages already in the current folder", "Turn on this rule" and "Create this rule on all accounts".

**Dialogs.** [The table above](#the-dialogs-and-their-numbers) has the dialog for each kind of value. These are the others:

* "Rules in Error" (2326) lists the client rules that failed while running ([Running §5](Running.md#5-errors)).
* "Run Rules Now" (2330) runs chosen rules on a folder, optionally with subfolders.
* Options (2322) has "Import and export" with Export Rules and Import Rules buttons, and "Rules upgrade" with Upgrade Now ([Rules §9.3](Rules.md#93-upgrading-rules)).
* Download Options (1129) makes the rule with Flags `0x40`, as in Outlook 2000 ([Storage §2.4](Storage.md#24-the-download-options-rule)). "Offline rules turned on" (2215) offers "Turn off big item rule" and "Move big items back to Inbox".
* Remote mail's "Filter Messages" (1910), "Download only header for items larger than…", doesn't create a rule. Only "Download Options" does. Outlook 2002 is the only version with this dialog.
* The conflict dialog is resource 234 ("Rules Wizard", buttons Client / Server).

**Texts.** Each element's text comes from its definition: text, placeholder and prompt, as in Outlook 97 ([§1](#1-element-definitions)). Outlook 2002's English wording matches [Rules §7](Rules.md#7-elements), with "people or distribution list" for *people or public group*.

**Texts that nothing uses.** These are in the resources, but no code shows them:

| Text | Versions |
|---|---|
| The file type "Rules Wizard rule set (\*.rst)" | Outlook 97–2002 |
| "Your client rules have been modified more recently than your Exchange Server rules. Do you wish to replace your client rules anyway?" | Outlook 97–2002 |
| "Rules cannot be run on folders containing more than 5000 messages." | Outlook 2000 and 2002 |

### Outlook 2003

Compared with Outlook 2002:

* **Name.** The Rules Wizard becomes **Rules and Alerts** on the Tools menu. Dialog 2300 is now "E-mail Rules".
* **Alerts.** A new page 2302, "Manage Alerts", lists Office alerts. "New Alert" (2334) has an alert source or web site address. "Alert Properties" (2335) has Alert Source, Alert Description, Modify Alert and View Item. These alerts are what create condition `0x00F3` ("which is an *Alert E-mail*").
* **Coloured flags.** New dialog 2336, "Select Flag Color" ("Flag message using this color"), is for `0x0150` ([FlagColorParameter](Parameters/FlagColorParameter.md)).
* **Renamed.** "Notification Message" (2313) becomes "Alert Message", for `0x0130` ("display *a specific message* in the New Item Alert window"). "New Messages of Interest" (2321) becomes "New Item Alerts".
* **Removed.** "Filter Messages" (1910) and the question about Inbox Assistant rules (2323) are gone.
* **Junk mail.** The old junk-mail lists remain as `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt` strings, next to the new Junk E-mail Filter's options.
* **Options** keeps Outlook 2002's "Rules upgrade" section and "Upgrade Now" button.

**Templates.** The wizard has eight templates, all for received messages, and the blank rules "Check messages when they arrive" and "Check messages after sending":

| Group | Template |
|---|---|
| Stay Organized | Move messages from someone |
| | Move messages with specific words in the subject |
| | Move messages sent to a distribution list |
| | Delete a conversation |
| | "Flag messages from someone with a colored flag" (new) |
| Stay Up to Date | Show mail from someone in the New Item Alert window |
| | Play a sound |
| | "Send an alert to my mobile device when I get messages from someone" (new), which makes a rule with "forward it to" (`0x012E`) |

**Templates that aren't listed.** The names of four older templates are still in the resources of Outlook 2003 and every later version, but the wizard doesn't list them:

* Notify me when important messages arrive
* Move messages I send to someone
* Assign categories to sent messages
* Assign categories based on content

**Marks in the list of rules.** Besides "(client-only)", a rule's name can be followed by:

* "(For other machine)", when the rule has "on this machine only" (`0x00EF`) with another computer's ID.
* "(Error)", when an element's value is missing.

Outlook has the texts of two more marks, "(OOF)" and "(External)", but never shows them ([below](#the-marks-oof-and-external)).

**Messages:**

* **Rules with missing values.** Saving turns them off, and asks "Some of your rules do not have all their options set. If you save your rules, these rules with missing options will be deactivated. Do you want to save your rules?"
* **Newer rules.** The description of a rule newer than 1100000 is "This rule was created by an unknown version of Outlook. No description can be displayed."
* **Stop processing more rules.** The question about a rule with it and a client-only condition ([§12.8](#128-the-question-about-stop-processing-more-rules)) has new words:

> The rule has a condition that the server cannot process. The action 'stop processing more rules' will prevent all remaining server rules from being carried out. Are you sure this is what you want to do?

#### The marks "(OOF)" and "(External)"

Outlook 2003 and later have these two marks for two states that a rule can have in memory. No flag in a rules file sets either state, and nothing in Outlook that does was found. The tests set them in memory ([Decompilation §22.62](Decompilation.md#2262-marks-in-the-list-and-mail-accounts)):

* **The list** doesn't show the marks, because Outlook looks for their texts in the wrong place. Outlook 2003, 2010, 2013 and 2016 show nothing. The other versions show an unrelated text, such as "To" and "Cc" in Outlook 2007.
* **The rule** still runs, and Run Rules Now still lists it.
* **Saving** leaves the rule out of the file, without a message.

### Outlook 2007

Compared with Outlook 2003:

* **RSS rules.** The main window (2300) adds a "Rule List" and an "Enable rules on all RSS Feeds" checkbox (below).
* **Follow-up flags.** A new "Flag Message" dialog (2337, "Flag to:" and "For:") edits the follow-up action `0x0151` ("flag message for *follow up at this time*").
* **Junk mail.** The list editors are gone ("Edit Junk Senders" 23000, "Edit Exception List" 23001, and the sender dialog 23002), matching the removal of the old junk-mail conditions.
* **Folders.** It refuses two kinds of folder that Outlook 2003 has no message for: "Cannot copy or move messages to a read-only folder." and ""*name*" is a special folder. You cannot move or copy items into this folder."
* **Older versions of Outlook.** The question about them also comes for the elements that need 1200000: `0x00F4`–`0x00F7`, `0x0151`, `0x0152` and `0x0218`–`0x021B`.

The evidence is in [Decompilation §8.10](Decompilation.md#810-evidence-for-each-element).

**The RSS setting.** The conditions `0x00F5` ("from RSS Feeds with *specified text* in the title") and `0x00F7` ("from any RSS Feed") check "Enable rules on all RSS Feeds". It is the DWORD value `EnableRulesOnAllRss` under `HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Outlook\Options\RSS`. Later versions keep it under their own number: `14.0`, `15.0`, and `16.0` from Outlook 2016 on.

**The RSS question.** Unless the setting is already on, using an RSS condition asks "Do you want to apply all existing and future rules to messages downloaded from RSS Feeds?" Yes turns the setting on. Any other answer leaves the condition unticked, or doesn't open its dialog. The question comes when the user:

* ticks "from any RSS Feed" (`0x00F7` or `0x021B`);
* chooses the feeds of `0x00F5` or `0x0219`;
* uses Create Rule on an RSS item ([§14.5](#145-before-the-dialog-and-errors)). There the dialog opens after any answer.

**Templates.** The wizard has ten templates, all for received messages, and two blank rules:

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

* The follow-up template replaces "Flag messages from someone with a colored flag", and the InfoPath and RSS templates are new. The InfoPath one is there only when InfoPath is available ([`0x00F4`](Elements/0x00F4.md#in-the-rules-wizard)).
* The four older templates that Outlook 2003 has but doesn't list ([Outlook 2003](#outlook-2003)) are still there.

**The question about "stop processing more rules"** now covers every condition that the definitions mark as client-only. So it also covers `0x00E5` ("with *specific words* in the recipient's address"), `0x00EF` ("on this machine only"), `0x00F4` (the InfoPath form type) and their exceptions. Outlook 2003 has a fixed list without `0x00E5`.

**New or reworded messages:**

| When | Message |
|---|---|
| A rule can't be uploaded | "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. This could be because some of the parameters are not supported, or there is insufficient space to store all of your rules." |
| A rule has no name, in the wizard | "This rule must have a name. Specify a name for this rule." |
| A rule has no name, in Rename | "The rule must have a name. Type one in the New name of rule box, or click Cancel." |
| The server has rules from a later version | "Cannot import rules. The rules were created with a later version." |
| Outlook can't use its own rules | "Outlook detected existing rules created by an unsupported version. If you want to use rules in this version of Outlook, the existing rules must be deleted. Delete rules now?" |

"Please" is gone from several messages, such as "Enter a whole number between *n* and *m*." and "Enter a valid date."

**The object model** saves rules through the same code, with messages of its own. The code that saves has no fixed limit on the number of rules.

| When | Message |
|---|---|
| Rules are in conflict | "One or more rules is in conflict. You must resolve the conflict before rules can be saved." |
| An action or condition is invalid | "One or more rules cannot be saved because of invalid actions or conditions." |
| The save runs out of memory or space | "You cannot add another rule because you have exceeded the maximum number of rules for this store." |

### Outlook 2010

Compared with Outlook 2007:

* **Main window (2300).** The RSS checkbox becomes "Enable rules on all messages downloaded from RSS Feeds", and the window gains the note about rules Outlook can't show ([Server rules §8](ServerRules.md#8-rules-outlook-cant-show)).
* **Options (2322)** says "We recommend that you upgrade your rules for better performance, unless you also use Outlook 2002 or earlier".
* **Run Rules Now (2330)** adds Select All and Unselect All.
* **New Item Alerts (2321)** becomes "New Mail Alerts".
* **Retention policies.** "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361) are new dialogs, used outside the Rules Wizard. The rule's parameter text is "retention policy".
* **HTTP e-mail accounts.** The messages that rules can't filter them, which came with Outlook 2000, are gone. The account dialog lists every mail account ([§3.4](#34-mail-accounts)).
* **Export file types** are still in `OUTLLIBR.DLL` ([Rules §9.4](Rules.md#94-exporting-to-older-formats)).

The evidence is in [Decompilation §9.9](Decompilation.md#99-evidence-for-each-element).

**New words:**

| Outlook 2007 | Outlook 2010 |
|---|---|
| "people or distribution list" | "people or public group" |
| The Out of Office condition's text | "which is an automatic reply" |
| "on this machine only" | "on this computer only" |
| The two blank-rule templates' names | "Apply rule on messages I receive" and "Apply rule on messages I send" |

**Removed texts.** The junk-mail texts are gone: "from senders on my %s", "suspected to be junk e-mail or from %s", "containing adult content or from %s", "Do not search message for commercial or adult content" and the three list names. The string table entry "Rules Wizard" is gone too, but the dialogs are still titled "Rules Wizard". "Select Custom Action" (2309) is still there.

**Templates.** The first page offers nine templates, all for received messages, and the two blank rules. "Delete a conversation" is gone, each template has an example text, and the five that move messages also have "stop processing more rules" (`0x0142`).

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

The InfoPath template is there only when InfoPath is available ([`0x00F4`](Elements/0x00F4.md#in-the-rules-wizard)).

**"On this computer only"** (`0x00EF`) is added to a rule by the same elements as in Outlook 2007 ([ProfileStampParameter](Parameters/ProfileStampParameter.md#what-adds-the-condition-and-takes-it-out)). A folder adds it only when it is in another store than the Exchange mailbox that has the rules.

**When warnings come:**

* **The client-only warning** comes when the store the rules are kept in has Exchange server rules. Outlook 2007 goes by whether the profile has the Exchange service.
* **The question about "stop processing more rules"** comes for any kind of store, but not while Outlook works offline.
* **The question about a folder that doesn't support Unicode** comes for a rule of any version. Outlook 2007 asks it only at version 1000000 or later ([FolderParameter](Parameters/FolderParameter.md#a-store-without-unicode)).

**New or changed messages:**

* **A public group as the sender.** When a name chosen for "from *people or public group*" is a public group of the Exchange address book, Outlook asks the question below. Yes leaves the groups out.
* **A contact group.** The question is now "'*name*' is a contact group that may not be used with this feature. Would you like to use the individual members of '*name*' instead?", in a plain Yes and No message. The dialog "Add Personal Distribution List" (2320) is gone.
* **Create Rule** refuses a draft with no subject that is addressed only to groups. Its text now says "public group" in place of "distribution list" ([§14.4](#144-a-message-that-isnt-sent-yet)).

The question about a public group:

> To filter messages you receive as a member of a public group, we recommend using a 'sent to' condition. A 'from' condition will apply the rule to all messages received from any member of the public group. Do you want to remove public groups from this condition?

### Outlook 2013

Compared with Outlook 2010:

* **The custom action.** "Select Custom Action" (2309) and the string "a custom action" are gone, with the custom action itself ([Rules §7.4](Rules.md#74-actions)). The UI text "perform %s" is still in the string table, and the definition still points to it.
* **Outlook Express.** The import dialogs are gone ([Importing from Outlook Express](Import.md)).
* **One control fewer.** The main window (2300), the finish page (2306) and Run Rules Now (2330) each lose one `NativeFontCtl` control, and so do the tab dialogs 2998 and 3001. Their texts are unchanged.
* **Templates.** They are the same nine templates and two blank rules as in Outlook 2010, with the same elements and example texts.
* **Questions and warnings.** The questions about a contact group, a public group as the sender, and RSS feeds are the same as in Outlook 2010. No new question or warning was found.
* **The command "Create Rule..."** is now written with four dots, "Create Rule....".

These are unchanged:

* the client/server prompt (234), 2301–2305, 2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361);
* the relevance texts ("with a relevance %s", "add %s to relevance") and "apply retention policy: %s", which are still there.

Two messages have new words. They come in the same cases as in Outlook 2010:

| When | Message |
|---|---|
| A value is missing | "We can't save your rule yet because a value is missing. To set it, click the underlined text in the rule description area." |
| A rule is client-only | "This rule will only run when you check your email in Outlook. If Outlook isn't running, this rule won't work for email you check online or from another device." |

The evidence is in [Decompilation §10.9](Decompilation.md#109-evidence-for-each-element).

### Outlook 2016

Compared with Outlook 2013, the rules dialogs are unchanged ([Decompilation §11.6](Decompilation.md#116-rules-and-alerts-dialogs)). They are the client/server prompt (234), the main window (2300), 2301–2307, 2310, New Mail Alerts (2321), Options (2322), Rules in Error (2326), Run Rules Now (2330), Create Rule (3002), Automatic Replies (3662) and the retention dialogs (3663, 1361). The welcome dialog (13000) now names Outlook 2016.

* **Templates.** "Move Microsoft InfoPath forms of a specific type to a folder" is gone. The other eight and the two blank rules have the same elements and texts as in Outlook 2013.
* **Questions and warnings** are the same as in Outlook 2013 and come in the same cases. No new one was found.

The evidence is in [Decompilation §11.10](Decompilation.md#1110-evidence-for-each-element).

### Outlook 2019

Compared with Outlook 2016 ([Decompilation §12.7](Decompilation.md#127-rules-and-alerts-dialogs)):

* **New words.** The main window (2300) is titled "Email Rules" instead of "E-mail Rules", and Create Rule (3002) says "When I get email …".
* **Automatic Replies** (3662) adds "Block my calendar for this period", "Automatically decline new invitations for events that occur during this period", a "Title:" field and a link to get the Outlook app for mobile devices.
* **Refused elements.** The wizard no longer offers "start application" or "run a script" unless unsafe actions are allowed ([Running §6](Running.md#6-unsafe-actions)).
* **Screen readers.** The text of a rule in the list has commas where Outlook 2003–2016 have a colon and a comma, and each column can be read too ([§3.5](#35-screen-readers)).
* **Unchanged.** Dialogs 234, 2301–2307, 2310, 2321, 2322, 2326, 2330, 3663, 1361 and 13000 are the same. The last still names Outlook 2016. The element texts are all still there.
* **Templates, questions and warnings** are the same as in Outlook 2016: eight templates, two blank rules, and the same questions and warnings in the same cases.

**Folders with work content.** Windows Information Protection lets an organization keep its messages out of stores that don't belong to it. When it is on and the organization's policy refuses a folder:

* **Choosing the folder** does nothing. The rule keeps the folder that it had, and Outlook doesn't say why.
* **A rule that already has the folder** is marked "Error" as the window opens, and the window says "One or more rules contain errors. Delete or modify these rules." The rule stays on when OK saves the rules. Only a rule that needs Outlook to run is checked, for example one with "assigned to *category* category".
* **When a rule runs**, the move or copy fails ([Running §5.1](Running.md#51-what-counts-as-a-failure)).

This was run in each version. The tests turned the protection on and answered in place of Windows ([Decompilation §22.60](Decompilation.md#2260-lost-folders-work-data-and-refused-forwarding)).

### Outlook 2021–2024 and Microsoft 365

The rules dialogs, templates, questions and warnings are the same as in Outlook 2019. Microsoft 365 was the version of November 2026.

* **Dialogs.** Every rules dialog (234, 2300–2307, 2310, 2321, 2322, 2326, 2330, 3002, 3662, 3663, 1361 and 13000) and the four Exchange assistant dialogs in `MAPIR.DLL` are byte-identical to Outlook 2019's. The element texts are all there ([Decompilation §13.7](Decompilation.md#137-rules-and-alerts-dialogs), [§14.7](Decompilation.md#147-rules-and-alerts-dialogs), [§15.7](Decompilation.md#157-rules-and-alerts-dialogs)).
* **The wizard** has the same eight templates and two blank rules, and asks the same questions and gives the same warnings in the same cases. The checks for Windows Information Protection are the same too ([Decompilation §13.10](Decompilation.md#1310-evidence-for-each-element), [§14.10](Decompilation.md#1410-evidence-for-each-element), [§15.10](Decompilation.md#1510-evidence-for-each-element)).
* **File size.** Outlook 2021's `OUTLLIBR.DLL` is much smaller than Outlook 2019's because its bitmaps and icons moved out.

**Microsoft 365 also has two new features.** Both are off by default, and Office's online service can turn them on. Whether Microsoft has done so can't be seen in the code. Both are for a personal Microsoft account and for rules with "forward it to" (`0x012E`), "redirect it to" (`0x0144`) or "forward it as an attachment" (`0x0147`).

* **Refusing to forward.** Outlook can refuse the three actions when the rules belong to a personal Microsoft account that is signed in to Office. It then shows a message (below) with a button that opens the account's rules page on the web.
* **A notice.** Outlook can show "Email forwarding is on" in its main window when a rule that is on has one of the three actions. It does this only for 28 days after it first sees the rule. It doesn't change the rule.

The message begins "For additional security, you need to go to Outlook on the web for forwarding and redirect rules." Where Outlook refuses to forward:

* The message stops Next and Finish in the wizard. It also stops the user from changing the action's people in the description box, and from turning such a rule on in the Rules and Alerts window.
* Import Rules shows the message too. It imports the rule and turns it off.
* A rule that is already on stays on when OK saves the rules, and still runs.

The three actions, the wizard, the window and Import Rules were run with the feature turned on ([Decompilation §22.60](Decompilation.md#2260-lost-folders-work-data-and-refused-forwarding)). The notice was only read from the code.

### 3.1 Missing values and Run Rules Now

The window can hold a rule that lacks a value. OK treats two cases differently:

* **A value is gone.** The rule names a folder that was deleted, or an account that Outlook can't find.
* **A value was never filled in.** A rule from another program has no people or no category, for example.

| Version | A value is gone | A value was never filled in |
|---|---|---|
| Outlook 97–2002 | OK shows "A value in the Rule Description box has not been set." and the window stays open. | OK saves the rule turned on, with no message. Once the user has edited a value in the window's description, OK refuses as in the first case. |
| Outlook 2003 | OK asks "Some of your rules do not have all their options set. …" and turns the rule off. | The same. |
| Outlook 2007–2024 and Microsoft 365 | The same as Outlook 2003. | The same. |

* From Outlook 98, "Rule description" is in single quotes in the first message.
* Outlook 2003 and later don't ask about a value that was never filled in when the rule was imported since the window opened. OK then saves the rule turned on. In an Exchange mailbox it can end Outlook ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)).
* An imported rule with an account that the profile doesn't have, or a server reply that the store doesn't have, loses the value in Outlook 2000 and 2002. Later versions show its name, but count it as gone ([AccountParameter](Parameters/AccountParameter.md#an-imported-rule)).
* With many conditions and actions, a rule that OK lets through ends Outlook when the next message arrives ([Outlook bugs §73](OutlookBugs.md#73-outlook-97-to-microsoft-365-crash-running-a-rule-that-lacks-a-value)).
* In an Exchange mailbox, uploading such a rule ends Outlook, in some versions already as the window opens ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)).
* From Outlook 2003 on, the window also says "One or more rules contain errors. Delete or modify these rules." as it opens.

**"Run Rules Now"**, which came with Outlook 2000, doesn't list every rule. All versions leave out:

* a rule with a missing or invalid value;
* a rule with an element that the store doesn't support;
* in a store without Exchange server rules, a rule with redirect (`0x0144`) or server reply (`0x0146`).

The rest depends on the version:

| Version | Newest rule listed | A rule for another computer |
|---|---|---|
| Outlook 2000 | Its rules have no version of their own | Not in this version |
| Outlook 2002 | 1000000 | Listed |
| Outlook 2003 | 1100000 | Left out |
| Outlook 2007 | 1200000 | Left out |
| Outlook 2010–2024 and Microsoft 365 | `0x140000` | Left out |

A rule that is turned off and a rule that failed are both listed, and the hidden rule `#NET FOLDERS#` isn't.

Both tables come from running each version ([Decompilation §22.7](Decompilation.md#227-rules-with-a-missing-value), [§22.2](Decompilation.md#222-run-rules-now)). Outlook 97 has the "Run Rules Now" dialog in its resources and never opens it. Outlook 98 doesn't have it.

### 3.2 How Outlook 2002 and later describe a rule

The description has one line for each element, with the texts of [Rules §7](Rules.md#7-elements). A value that isn't set has the placeholder of its text, such as *specific words*.

From the second condition on, a line starts with two spaces and "and". The same goes for the actions. From the second exception on, it starts with three spaces and "or". "stop processing more rules" (`0x0142`) has a line of its own at the end:

```
Apply this rule after the message arrives
where my name is in the To box
  and which has an attachment
delete it
except if sent only to me
   or except if it has an attachment
stop processing more rules
```

Outlook 97 and 98 join the lines in the same way, except that Outlook 97 has no "stop processing more rules".

| Value | What the line shows |
|---|---|
| People | Their names joined with " or ", or with " and " when all of them have to match. It shows ten names at most. From Outlook 2003, "[...]" follows the tenth when there are more. |
| One word | The word as it was typed: with alpha in the subject |
| Several words | Each in quotes: with 'alpha' or 'beta' in the subject |
| Categories | " and " in place of each semicolon: assigned to Business and Personal category |
| Importance | low importance, normal importance or high importance. An unknown number shows as normal. |
| Sensitivity | normal sensitivity, personal, private or confidential |
| Sound and program | The file's name without its folder: play DING.WAV |
| Reply template | The whole path: reply using C:\TEMPLATES\REPLY.OFT |
| Office alert | The part of the name before its last U+0001. Nothing is shown for a name without one. |
| Flag colour | The colour's name. `0` shows the placeholder "a colored flag". `7`, which is no colour, shows "Unknown", or "None" in Outlook 2003. |
| Size | at least 10 and at most 250 kilobytes. A bound of `0` is left out, and "in a specific range" is shown when both are `0`. |
| Dates | after Friday, July 24, 1998 and before Friday, July 31, 1998 |
| Number of days for a flag | The flag's text and the days, such as Follow up within 3 days |
| Follow-up | The flag's text and the time, such as Follow up This Week. `7` is "No Date". `0`, `5` and `6` show the placeholder "follow up at this time". |
| Document properties | Always "selected properties" |

Some texts changed with the version:

| Element | Text |
|---|---|
| `0x00DC`, `0x0208` | "Out of Office message" before Outlook 2010, and "automatic reply" from it |
| `0x00EF` | "on this machine only" before Outlook 2010, and "on this computer only" from it |
| `0x0130` | "notify me using *a specific message*" in Outlook 2002, and "display *a specific message* in the New Item Alert window" from Outlook 2003 |
| `0x00E9` to `0x00EC` | From Outlook 2010, "(none)" and the name of the list that the rule has. The texts are gone. |
| `0x0143` | From Outlook 2010, "(none)" |

This was seen by running each version's own function for a line ([Decompilation §22.28](Decompilation.md#2228-the-lines-of-a-description)).

### 3.3 Export Rules and Import Rules by version

The user chooses the file in a file dialog. Outlook 97 has Windows' own, and Outlook 98 and later have Office's. The file types it offers are in [Rules §9.4](Rules.md#94-exporting-to-older-formats).

| | Outlook 97 | Outlook 98 | Outlook 2000 | Outlook 2002 and later |
|---|---|---|---|---|
| A file name with no extension | The dialog adds `.RWZ` | The dialog adds `.RWZ` | The dialog adds `.RWZ` | Outlook writes the file that the dialog names, and adds nothing |
| A file name with another extension, `RULES.TXT` | Kept | Becomes `RULES.TXT.RWZ` | Becomes `RULES.TXT.RWZ` | Kept, as above |
| Longest path for Export Rules | 255 characters | 129 characters ([Outlook bugs §88](OutlookBugs.md#88-outlook-98-does-nothing-with-an-export-or-import-path-of-130-characters-or-more)) | 255 characters | 259 characters |
| Longest path for Import Rules | 259 characters | 129 characters | 255 characters or more | 259 characters |
| Network path | Works | Works | Works | Works |
| While Export Rules writes, other programs can | Read the file | Read and delete it | Read and delete it | Read and delete it |
| While Import Rules reads, other programs can | Read and write the file | Read and delete it | Read and delete it | Read and delete it |

**A path that is too long:**

* Outlook 97 says "The filename you entered is too long. Please enter a shorter one."
* Outlook 2002 and later export nothing and show no message. Import Rules says that an object could not be found.

From Outlook 2002 the tests gave the path in place of Office's dialog, so what that dialog itself asks or refuses wasn't checked.

**Files of other versions.** Import Rules adds a file's rules to the window's list. Whether it takes a file depends on the file's version stamp ([Rules §3.2](Rules.md#32-identifying-the-format)):

| Version | Files of older versions | Files of newer versions |
|---|---|---|
| Outlook 97 | None are older | Refused: "The file you are trying to import has an improper format. No rules were added." |
| Outlook 98 | Imported | Refused in the same way |
| Outlook 2000 | Imported | Refused. For Outlook 2002's files it says "Could not import rules.  The rules were created with a later version." |
| Outlook 2002 and later | Imported | Imported, with no question |

* Outlook 97, 98 and 2000 take a file of Outlook 2010 or later for one with no rules, and add nothing without saying so ([Outlook bugs §58](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing)).
* An older file's rules keep the file's stamp when Outlook 2002 or later saves them ([Rules §9.2](Rules.md#92-a-rules-own-version)).
* From Outlook 2003, the window deletes imported rules about junk mail (`0x00E9` to `0x00EC`).
* Outlook 2000 asks before an import that makes its rules unreadable for Outlook 98 ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).

What the versions say when a file can't be written or read is in [Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors). The tests are in [Decompilation §22.49](Decompilation.md#2249-exports-update-now-and-the-computers-id) and [§22.56](Decompilation.md#2256-the-file-of-an-export-or-import).

### 3.4 Mail accounts

The mail accounts that the user has set up matter in three places. Outlook 2002 and later take them from the profile. Outlook 2000 has them only with Internet Only mail support, and takes them from Windows' Internet Account Manager, which Outlook Express uses too.

**The Account dialog** sets the account of "through the *specified* account" (`0x00EE`, `0x0214`):

| Version | Accounts listed | What the rule keeps |
|---|---|---|
| Outlook 2000 | Every account, in alphabetical order | The account's name and its ID, such as `00000002` |
| Outlook 2002–2007 | Every mail account except HTTP accounts | The account's name and its number |
| Outlook 2010–Microsoft 365 | Every mail account | The account's name and its number |

The dialog starts at the rule's account. If that account is gone, it starts at the first one.

**The message about HTTP accounts.** An HTTP account is one for a web mail service such as Hotmail. If there is one, Outlook 2000 to 2007 show a message before the rules window opens:

| Version | Message |
|---|---|
| Outlook 2000–2002 | "Mail sent and received using HTTP mail accounts cannot be filtered using the Rules Wizard. If server-based mail filtering is available, your mail service provider can tell you how to enable it. Rules will continue to function on all other accounts." |
| Outlook 2003–2007 | "Messages sent and received using HTTP e-mail accounts cannot be filtered using Outlook rules. If server-based message filtering is available, your e-mail service provider can tell you how to enable it. Outlook rules work on all other accounts." |

* Outlook 2003 and 2007 leave out the last sentence if the user has no other account.
* The message has the box "Please do not show me this dialog again". In Outlook 2002 to 2007, ticking it adds the number 20 to the value `PONT_STRING` in the registry key `HKEY_CURRENT_USER\Software\Microsoft\Office\12.0\Outlook\Options\General`. Outlook 2002 has `10.0` in the key's name, and Outlook 2003 `11.0`.
* Outlook 2000 looks for HTTP accounts only if the DWORD value `HTTP mail` in `HKEY_CURRENT_USER\Software\Microsoft\Office\9.0\Outlook` is `1`.

**A profile without a mail account**, or with only an HTTP account, has no rules to show:

| Version | The rules window |
|---|---|
| Outlook 2002 | Doesn't open, and no message says why |
| Outlook 2003–2007 | Has only the page Manage Alerts |
| Outlook 2010–Microsoft 365 | Opens on the page for rules, without any rules and with its commands turned off |

The tests are in [Decompilation §22.62](Decompilation.md#2262-marks-in-the-list-and-mail-accounts).

### 3.5 Screen readers

Outlook draws the list of rules itself. A screen reader can't read the drawing, so it asks the list for a text for each rule.

| Versions | Checked | What the list gives for a rule |
|---|---|---|
| Outlook 97–2000 | Ran it | Nothing. The rows of the list have no text. |
| Outlook 2002 | Ran it | A number that Outlook uses itself, for example "545790184". |
| Outlook 2003–2016 | Ran it | "Active Rule: One, Rule Actions: Delete Message". A rule that is off starts with "Disabled Rule". |
| Outlook 2019–Microsoft 365 | Ran it | "Active Rule, One, Rule Actions: Delete Message". The state, the name and the actions are also there as three columns. |

A mark such as "(Error)" follows the rule's name. The list itself is called "List Control" in Outlook 2003 and "Rule List" in later versions.

**The actions** have short names, which come in the order of this table:

| Name | Action |
|---|---|
| "Display in the New Item Alert Window" | [`0x0130`](Elements/0x0130.md) |
| "Play a Sound" | [`0x0136`](Elements/0x0136.md) |
| "Move to Folder" | [`0x012C`](Elements/0x012C.md) |
| "Copy to Folder" | [`0x0139`](Elements/0x0139.md) |
| "Mark as Importance High", "Normal" or "Low" | [`0x0137`](Elements/0x0137.md) |
| "Flag Message" | [`0x0150`](Elements/0x0150.md) |
| "Mark Message as a Task" | [`0x0151`](Elements/0x0151.md), from Outlook 2007 |
| "Delete Message" | [`0x012D`](Elements/0x012D.md) |
| "Other Actions" | All other actions, once for all of them |

The two actions that only Outlook 2003 and 2007 have, [`0x014D`](Elements/0x014D.md) and [`0x014E`](Elements/0x014E.md), have no name in the list ([Decompilation §22.65](Decompilation.md#2265-what-the-list-of-rules-tells-a-screen-reader)).

### 3.6 Questions and warnings about an element

Two messages of the wizard depend on the elements of a rule: a question when a newer element is ticked, and a warning at Finish about a rule that only Outlook can run. Both were seen by running every version ([Decompilation §22.66](Decompilation.md#2266-questions-and-warnings-in-the-wizard)).

#### The question about older versions

Every rule has a version ([Rules §9.2](Rules.md#92-a-rules-own-version)), and [Rules §9.4](Rules.md#94-exporting-to-older-formats) lists the version that each element needs. Outlook 2000 and later ask before they tick an element that needs a later version than the rule has. Yes ticks it and raises the rule's version. No leaves it unticked.

| The element needs | The rule is below | The question begins |
|---|---|---|
| 980413 | 980413 | "You are creating a rule that will be incompatible with versions of Outlook earlier than Outlook 2000. If you create this rule, you cannot use your rules with Outlook 98 and earlier versions." |
| 1000000, in Outlook 2002 | 1000000 | "The rule you are creating will not be seen in the list of rules when you use a previous version of Outlook." |
| 1000000 or later, in Outlook 2003 and later | 1000000 | "You are creating a rule that will be incompatible with some earlier versions of Outlook. If you create this rule you cannot use your rules with some earlier versions of Outlook." |
| 1100000 or 1200000 | that version, but not below 1000000 | "The rule you are creating can never be edited in previous versions of Outlook once you save this change." |

**The end of the question.** The first and third refer to a help topic, "Upgrading Rules" in Outlook 2000 and 2002 and "Upgrade my rules from a previous version" from Outlook 2003, and end with "Are you sure you want to create this rule?". The other two say what happens in previous versions, and end with "Would you like to continue?":

* "However, because it is a rule run on the server it will run correctly." This is said when the Exchange server can run every element of the rule and the new one.
* "Because this is a new type of client side rule, this rule will not run on previous versions of Outlook." This is said of other rules. A rule for sent messages is one of them, and so is a rule that has no action yet. In Outlook 2002 it reads "Because this is a client side rule, …".

**Which version counts** ([Rules §9.2](Rules.md#92-a-rules-own-version)):

* For a changed rule it is the rule's own version. The version that the rules are stored at doesn't matter.
* For a new rule it is the version that Outlook gives it:

| Version | A new rule's version | In a store without rules |
|---|---|---|
| Outlook 2000 | The version that the rules are saved at ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)) | 970812 |
| Outlook 2002 | The stored rules' version | 1000000 without an index, which counts as 970102, so it always asks |
| Outlook 2003 | The stored rules' version | 1100000, so it never asks |
| Outlook 2007–2024 and Microsoft 365 | The stored rules' version, and at least 1000000 | 1000000 |

Two elements are special:

* **The exception `0x0215`** ("except if sender is in *specified* Address Book") is never asked about.
* **"permanently delete it"** (`0x014A`) has a question of its own as well: "All messages deleted by this rule will be gone from your mailbox with no way to retrieve them. Are you sure you want the permanent delete action?".

#### The client-only warning

Finish warns about a rule that only Outlook can run:

| Version | When it warns | The warning |
|---|---|---|
| Outlook 97 | Always | "This rule, "*name*," is a client-only rule, and will process only when Outlook is running. There may be rules on the server that will run before it." |
| Outlook 98 | If the profile has the Exchange Server service | "This rule, "*name*,' is a client-only rule, and will process only when Outlook is running." |
| Outlook 2000–2007 | If the profile has the Exchange Server service | "This rule is a client-only rule, and will process only when Outlook is running." |
| Outlook 2010 | If the rules are in a store with Exchange server rules | "This rule is a client-only rule, and will process only when Outlook is running." |
| Outlook 2013–2024 and Microsoft 365 | If the rules are in a store with Exchange server rules | "This rule will only run when you check your email in Outlook. If Outlook isn't running, this rule won't work for email you check online or from another device." |

These rules get it:

* every rule for sent messages;
* a rule with no action;
* from Outlook 98, a rule that moves or copies to a folder in another store than the rules';
* a rule with one of these elements:

| | Client-only elements |
|---|---|
| Conditions | `0x00D7`, `0x00DF`, `0x00E5`, `0x00E9`–`0x00F0` and `0x00F4` |
| Actions | `0x012F`–`0x0133`, `0x0136`, `0x0137`, `0x013F`, `0x0141`, `0x0143`, `0x0145`, `0x0148`–`0x014C` and `0x014F`–`0x0151` |
| Exceptions | `0x0203`, `0x020B`, `0x0211`, `0x0214`, `0x0215` and `0x0218` |

### 3.7 Choosing another folder

The window shows the rules of one folder at a time. From Outlook 2002 on there is a list of folders above the rules, "Apply changes to this folder". Outlook 2003 and later hide it when it has only one folder.

**Which folders are listed.** The list has the Inbox of each store that an account delivers mail to, with the names of those accounts after it, such as "Inbox [mail.example.com]". An IMAP account has a store of its own, so it adds a folder. Several POP3 accounts that deliver to the same store share one entry, such as "Inbox [mail.example.com, Fourth]".

**Unsaved changes.** If the user has changed something and then chooses another folder, Outlook asks "The changes for the current folder have not been saved. Would you like to save now?":

* **Yes** saves the changes, and shows the other folder's rules. It doesn't look for values that aren't set ([Outlook bugs §24](OutlookBugs.md#24-outlook-97-to-2024-and-microsoft-365-crash-uploading-a-rule-that-lacks-a-value)).
* **No** drops the changes, and shows the other folder's rules.

Outlook 2002 doesn't notice every change ([Outlook bugs §93](OutlookBugs.md#93-outlook-2002-loses-a-rule-that-was-turned-on-or-off-with-the-space-bar)).

## 4. Import, export and folders in Outlook 97

What follows was seen by running Outlook 97's Rules Wizard dialog and its Import Rules and Export Rules ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**Export Rules** writes a G0 file: the rule count and the rules in the dialog's list, with no header or footer ([Rules §3.1](Rules.md#31-generations)). A rule name without a tab gets one, as when Outlook 97 saves its own copy ([Rules §5.1](Rules.md#51-ruleheader)). It writes nothing in two cases:

* **There are no rules in the list.** It shows "There are no rules defined for export."
* **A value isn't set**, such as a category tidied to nothing. It shows Finish's message ([§5](#5-making-a-rule-in-outlook-97)). Outlook looks for such values only when the user has changed a value in the window's rule description.

**Import Rules** reads only G0 files. It refuses any file it can't read with "The file you are trying to import has an improper format. No rules were added." It reads the whole file before adding anything, so a refused file adds no rules, and the window's rules are kept. It refuses:

* a stream with a version stamp, including Outlook 97's own copy and Outlook 98's files. The exception is a stamp whose first two bytes are `0`, such as Outlook 2010's `0x140000`, which it takes for a file with no rules ([Outlook bugs §58](OutlookBugs.md#58-outlook-97-98-and-2000-import-an-outlook-2010-file-without-saying-that-it-added-nothing));
* an element ID Outlook 97 doesn't define, such as `0x0213`, `0x00E8` or `0x00D4`;
* a file part of which another program has locked. So Outlook 97 reports the locked file as one with an improper format ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)).

Other files:

* A file of only the rule count `00 00` is accepted with no message: nothing is added, and the selected rule stays selected.
* Import Rules opens the file for reading and lets other programs read and write it while it reads. When another program has it open in a way that stops this, as when that program shares nothing, the Open dialog itself refuses the file first.
* Rule names in MFC's other string forms load ([Rules §2.2](Rules.md#22-string)).
* Every Outlook 97 sample, imported and exported again, comes back byte for byte when its folders resolve (next paragraph).

**Folders.** When the dialog shows the rules, on opening and after Import Rules, Outlook 97 checks the folder of every "move it to" and "move a copy to" action against the message stores in the profile ([FolderParameter](Parameters/FolderParameter.md)). It opens the store and then the folder, by their entry IDs:

| The folder | What Outlook 97 does |
|---|---|
| Found, and the user can change it | Keeps it, with the folder's current display name as FolderName |
| Found, and it is the top of the store's folders | Keeps it, with the store's display name as FolderName |
| Found, but the user can't change it: its `PR_ACCESS` (`0x0FF40003`) lacks `MAPI_ACCESS_MODIFY` | Empties the folder (both entry IDs and FolderName), disables the rule and sets RunError |
| Not found, because its store isn't in the profile or the store doesn't have it | The same as for a folder the user can't change |

Loading Outlook 97's own copy checks nothing. A rule whose folder has gone keeps it until the dialog shows the rule.

**A rule whose folder was emptied** is listed turned off, with the placeholder "specified" for its folder, and no message says so. The folder is then a value that isn't set:

* The window's OK shows Finish's message, "A value in the Rule Description box has not been set." ([§5](#5-making-a-rule-in-outlook-97)), and doesn't rewrite Outlook 97's own copy.
* Export Rules writes the rule with its empty folder, unless the user has changed a value in the rule description (above).

So an export can hold the emptied folder while the own copy still holds the old one.

This was seen in Outlook 97 with these folders:

* with Windows Messaging's own MAPI, a renamed folder, the top of the store's folders, a folder entry ID the store doesn't have, and a folder in another Personal Folders file. The rules were in the rules file or were brought in by Import Rules;
* a folder deleted through MAPI while Outlook 97 was running;
* with the CD's Exchange client, a public folder whose owner the user had stopped being. Which rights leave `MAPI_ACCESS_MODIFY` out was **[Inferred]** in the model of the server that Outlook was run against.

**While the Exchange server can't be reached**, a mailbox folder is treated the same way. With the server down when the window opened, a "move it to" rule whose folder was in the mailbox was listed turned off, with its folder emptied and RunError set. OK then showed Finish's message and the window stayed open. Outlook 97's own copy still had the rule on, with its folder ([Server rules §2.6](ServerRules.md#26-when-the-server-cant-be-reached)). Later versions empty the folder too ([FolderParameter](Parameters/FolderParameter.md#when-the-folder-is-renamed-or-lost)).

**Export Rules' file dialog.** Export Rules uses the Save As dialog, titled for Rules Wizard rules (\*.rwz), starting with "Untitled.rwz".

* Cancel, or Esc, writes nothing.
* A name without an extension gets `.RWZ`. One with another extension is kept as it is, unlike in Outlook 98 ([§12.12](#1212-what-export-rules-and-import-rules-say)).
* An existing file asks "*NAME*.RWZ already exists. Do you want to replace it?". No returns to the dialog.
* A path longer than 255 characters is refused, and the dialog stays open: "The filename you entered is too long. Please enter a shorter one."
* A network path such as `\\SERVER\SHARE\Rules.rwz` is written like any other.

**A file that can't be written** is refused after the question about replacing it: "Unable to write to *path*; it is read-only or opened by someone else." The file is left as it was. These are:

* a read-only file;
* a file another program has open without letting others write it, as when that program has it open for reading and shares only reading. Export Rules opens the file for writing, and lets other programs read it but not write it while it writes.

**A write that fails.** Export Rules writes the file directly, with no temporary file. It empties the file first and writes the export in blocks of 4096 bytes as each fills. If a write fails, Outlook 97 shows "Export:file open failed due to: " followed by a description of the error, for a full disk "Disk full while accessing C:\FULL.RWZ."

The message says "file open" although the write failed ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)). The file is then left cut short, and can't be read as a rules file:

* It has only the whole blocks written before the failure. A 108-byte export with no room on the disk left 0 bytes. A 4450-byte export with room for one block left its first 4096 bytes, which end inside a rule's name.
* On Windows 95 a write to a full disk writes what fits and reports success. Export Rules finds that too few bytes were written, and shows the same message. The file keeps the part that fit: 0 bytes with no room, and 4096 with room for one block.

Importing a file of every condition, action and exception, after deleting every rule, and exporting again gave a file byte for byte the same as the first export.

**The Exchange server.**

* When the window opens, Outlook 97 compares its rules with the server's and asks which to keep when they differ; if the user cancels, the window doesn't open ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)).
* When the window opens and the server has Inbox Assistant rules that are turned on, Outlook 97 offers to convert them, unless "Prompt to convert Inbox Assistant rules" is off ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).
* When the window saves and updates are automatic, and when the user clicks Update Now, it uploads its rules to the server ([Server rules §2](ServerRules.md#2-uploading-rules)).
* Update Now shows "A value in the Rule Description box has not been set." and uploads nothing if the user has emptied a value in the window. A rule whose value was already missing when the window opened is uploaded.
* After the space bar has turned a rule on or off, Update Now uploads the state from before ([Outlook bugs §84](OutlookBugs.md#84-update-now-in-outlook-97-uploads-a-rules-state-from-before-the-space-bar)).

## 5. Making a rule in Outlook 97

What follows was seen by running Outlook 97's wizard for a new rule, which the New button of the Rules Wizard window opens ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

### 5.1 Pages, lists and templates

The wizard has five pages:

1. The type of rule: a list of templates, and whether the rule is for messages the user receives ("When I receive a message in my Inbox") or sends ("When I send a message").
2. The conditions, as a list of elements to tick.
3. The actions, as a list of elements to tick.
4. The exceptions, as a list of elements to tick.
5. The rule's name, and "Turn on this rule", which starts ticked.

In the lists of elements, a click on the box ticks the element or clears its tick. A click on the words only selects the row. This is the same in every version.

Every page shows the rule description, with each value to fill in underlined ([§11](#11-how-outlook-97-describes-a-rule)). The first page starts with the first template, "Move new messages from someone", chosen. The wizard's Finish button is enabled on every page, except while the name box is empty.

**Tooltips.** Only the wizard's Office Assistant button (control `0x4001`) has a tooltip, "Office Assistant". It shows each time the mouse rests on the button, and not when the mouse leaves first. Next, the element lists and the rest of the wizard show none.

In Outlook 98, 2000 and 2002 the button has no tooltip either. Outlook 2003 and later don't have the button.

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

**Changing the event.** Choosing the other kind of message removes the rule's elements. Outlook 97 first asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?"

* No changes nothing: the rule keeps its elements and its event.
* Otherwise the rule becomes "Build as I go" for the new kind of message, with no other elements.
* Outlook 97 asks only once the rule has been changed: after the user picked another template, or ticked an element. Before that, it empties the rule without asking.

### 5.2 The dialogs for values

Clicking an underlined value opens a dialog for it:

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

The other values use dialogs that belong to Outlook, MAPI, Windows or the custom action:

| Values | Dialog |
|---|---|
| People: `0x00CB`, `0x00CC`, `0x012E`, `0x013C`, `0x01F7` | The address book |
| `0x00E4` uses the *form name* form | The form chooser of MAPI's forms registry |
| Forms' fields, for `0x00DF` | The forms registry's chooser for several forms |
| `0x013F` perform *a custom action* | The action's own dialog, from the Select Custom Action dialog's Change button |
| Folders: `0x012C`, `0x0139` | Outlook's folder chooser |
| Files: `0x012F`, `0x0136` | The Open dialog |

The address book and both form choosers are described below as Windows Messaging's own MAPI shows them, the folder chooser as Outlook 97 itself shows it, and a custom action's dialog as Microsoft's sample shows it. The file dialogs themselves weren't shown. So what they look like wasn't seen, only what Outlook 97 asks them for and what it keeps.

#### The address book

The address book is titled "Rule Address" and has one box of names. Outlook 97 keeps the recipients exactly as the address book gives them, and shows them again when the value is clicked again. [AddressParameter](Parameters/AddressParameter.md#in-the-rules-wizard) compares the versions.

| Value | Box | Text above the box |
|---|---|---|
| "from" and "except if from" (`0x01F7`) | From | "Specify the address of the sender:" |
| "sent to" | To | "Specify the address sent to:" |
| "except if sent to" (`0x01F8`) | To | "Specify the recipient's address:" |
| "forward it to" | To | "Specify whom to forward messages to:" |
| "Cc the message to" | To | "Specify the addresses to be Cc'ed:" |

Outlook 98, 2000 and 2002 have the same texts, and "Specify to whom to forward messages:" for Outlook 2002's "redirect it to". Outlook 2003 has them only for exceptions and actions, and later versions not at all. For "from", MAPI's own address book had:

* "Show Names from the:" with the profile's address lists;
* "Type Name or Select from List:" and the list of names;
* "From ->" beside the box;
* New..., Properties, Find..., OK, Cancel and Help.

Typing part of a name, From -> and OK picks a person, and the rule is named after the person. With the Outlook Address Book in the profile, "Bob" gave Bob Example's Contacts entry, "Bob Example (E-mail)". With the CD's Exchange client, "Lee" gave Lee Park's Global Address List entry.

#### The form choosers

**One form** (`0x00E4`). The chooser picks one form ([FormTypeParameter](Parameters/FormTypeParameter.md)). With the forms that setup registers:

* The chooser, titled "Rules Wizard", showed one library, "Application Forms", listing Appointment, Contact, Journal Entry, Message, Note, Post, Standard Default and Task.
* Under the list it described the selected form, for example "This form is used to create appointments.", with the contact "Microsoft".
* Message was picked, and the rule was named "Message".

**Several forms** (`0x00DF`). The Document or Form Properties dialog's "Forms..." item opens this chooser, and the dialog then offers the chosen forms' fields ([FormParameter](Parameters/FormParameter.md#forms-fields)). With a Vacation Request form installed, which has a number field Days:

* The chooser was titled "Select Forms". It started on the Inbox's library, and its list of libraries held Inbox, Personal Forms and Application Forms.
* Application Forms listed hidden forms too, such as Accept Meeting Response and Task Request.
* Under the list it described the selected form, with its contact. "Add ->" put the form in "Selected Forms:", and Close returned the forms chosen.
* The Field menu then held "Document fields", a separator, "Vacation Request" with Days, and "Forms...".
* "Days is at least 5" was saved as a named property of type `PT_LONG` in NumberValue2, with the form's name and class, and the rule was named "selected properties".

#### Custom actions, folders and files

* **Custom actions** (`0x013F`). With Microsoft's AdContac sample, the action's dialog was "AddSender - Select a Contact Folder" ([0x013F](Elements/0x013F.md#microsofts-adcontac-sample)).
* **Folders** (`0x012C`, `0x0139`). The folder chooser is titled "Rules Wizard", with the label "Choose a folder:". It shows the profile's folders as a tree, with the Inbox selected. Its New... button makes a folder under the selected one, and the chooser then selects it.
* **A folder the user can't change.** Outlook 97 refuses it with "You don't have appropriate permissions for this folder." ([FolderParameter](Parameters/FolderParameter.md)). This was seen with a public folder the user could read but didn't own.
* **A template** (`0x012F`, "reply using"). The Open dialog is "Select a Reply Template", for Outlook templates (\*.oft), and it starts in the rules' template directory ([TemplateParameter](Parameters/TemplateParameter.md)).
* **A sound** (`0x0136`, "play"). The Open dialog is "Select a Sound to Play", for wave files (\*.wav) or all files.

#### The keyboard and the mouse

The rule description handles these keys itself:

* Down and Right select the next line with a value, and Up and Left the previous one.
* Enter opens the selected value's dialog, as a click does.
* Escape is Cancel, and Tab and Shift+Tab move to the next or previous control.

After "move it to the specified folder" was ticked, its value was selected, so Tab and then Enter opened the folder chooser. With no line selected, Tab doesn't stop on the description, and the focus goes to the next control. A click on the underlined value opens its dialog in that case.

Moving the mouse over a value in the description selects its line. A value opens when the mouse button is released, and the value under the mouse is the one that opens. This was so even when the button was pressed outside the description, and when the Up key selected another line before the button was released.

### 5.3 What the dialogs keep and refuse

Search Text keeps the text as it was typed ([WordParameter](Parameters/WordParameter.md)). Categories tidies the names ([CategoryParameter](Parameters/CategoryParameter.md)). Message Size refuses a maximum smaller than the minimum ([SizeParameter](Parameters/SizeParameter.md)). Date Received keeps the date of a bound whose box isn't ticked ([TimeParameter](Parameters/TimeParameter.md)).

Each dialog checks its boxes at OK and stays open after its message:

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

* **Categories** accepts ";;", which it tidies to an empty value. Finish then counts it as not set.
* **Flag Message** keeps a leading space in a flag (" Call back"). An empty "By" is saved as 0 days ([FlagParameter](Parameters/FlagParameter.md#in-the-rules-wizard)).
* **Deferred Delivery** takes "+5" as 5, and a number with spaces around it as the number. [DeferParameter](Parameters/DeferParameter.md#in-the-rules-wizard) compares the versions.
* **Message Size** boxes take at most six digits.

**Date Received** takes a date with a weekday ("Sat 3/15/97") or with text after it ("3/15/97 xyz") as the date. "1/1/10000" is taken without a message, and the box keeps its previous date. Dates before 1900 can be After:

| After | Before | Result |
|---|---|---|
| 12/1/1899 | 1/1/2000 | Accepted, with After saved as -29 |
| 12/1/1899 | 12/15/1899 or 1/1/1900 | Refused, with After's date shown as "12/1/99", a two-digit year |
| 1/1/1850 | 1/1/1851 | Refused in the same way, with "after 1/1/50 ." |

**Numbers in Document or Form Properties.** The dialog saves only the whole number at the start of a number box ([FormParameter](Parameters/FormParameter.md)). A form's 16-bit field takes the same range as the others, so 40000 is accepted for it.

| Typed | Saved as |
|---|---|
| "1.5", "1e", "1e3", "1e+x", "1e-005", "1e05" and "1e-320" | 1 |
| "-7", "+7", " 7" and "07" | -7, 7, 7 and 7 |
| "0.99999999999999999999", ".5" and "0.05" | 0, a value the dialog otherwise refuses ([Outlook bugs §20](OutlookBugs.md#20-outlook-97-98-and-2000-save-a-number-they-refuse)) |

**[Inferred]** The check reads the box as a floating-point number, which rounds "0.99999999999999999999" to 1, while the save reads only the digits before the point.

**A form's fields in Document or Form Properties:**

* A yes/no field has the Condition choices Yes and No, and keeps its text box.
* A field with a list of values offers the list, and is saved as text.
* Fields of type double and currency aren't offered.
* A Unicode text field's value was saved as an empty string. A multi-valued number field, offered with an empty Condition list, saved "3" as 0 ([Outlook bugs §8](OutlookBugs.md#8-outlook-97-98-and-2000-cant-test-some-form-fields)).

**An unfinished criterion.** Closing Document or Form Properties with a criterion typed but not added asks "You have a partially-specified criterion which has not been added to the list. Would you like to finish specifying it now?" No keeps only the criteria added. Yes sets the boxes up again for the field, emptying the value, so what was typed is lost ([Outlook bugs §21](OutlookBugs.md#21-outlook-97-to-2024-and-microsoft-365-lose-an-unfinished-criterion-they-offer-to-finish)).

**A personal distribution list.** Choosing one in the address book opens a dialog of the Rules Wizard's own, "Add Personal Distribution List" (2320). It asks whether to use the list's members instead. OK puts them in, and Cancel puts in nothing ([AddressParameter](Parameters/AddressParameter.md#questions-about-groups)).

### 5.4 Next and Finish

**Next** refuses to leave the conditions, actions or exceptions page while an element of that page or an earlier one has a value that isn't set, with Finish's message (below). So every value is set before the last page is shown. Elements of later pages aren't checked.

**A rule with no condition.** Next on the conditions page with no condition ticked asks "This rule will be applied to every message you receive. Is this correct?" For a rule for sent messages it asks "This rule will be applied to every message you send. Is this correct?" instead.

* No keeps the wizard on the conditions page, and Next there asks again. Yes moves on, and Finish on a later page didn't ask again.
* Finish on the first page or the conditions page asks it, even after Yes, for a rule with an action and no condition or exception. No there keeps the wizard open.
* For a rule without `0x0064` ("for each *message*"), made by hand and imported, the item's word is missing: "This rule will be applied to every  you receive. Is this correct?", with two spaces.
* A file `rulewiz.ini` in Outlook's current directory whose `[RulesWizard]` section has `DontResolve=1` turns Next's question off, and Finish on the last page then asks it instead. `DontResolve=0` leaves it on.

**Finish refuses a value that isn't set**, with "A value in the Rule Description box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard." These count as not set:

* an empty Search Text or Categories, so Outlook 97 never makes an empty word or category list;
* a size of 0 to 0 KB and a date span with neither box ticked, brought in by Import Rules.

**Finish asks about a rule with no action**: "This rule does not specify an action to be taken. Continue anyway?" No returns to the wizard.

**Finish warns about a client-only rule** ([Server rules §1](ServerRules.md#1-which-rules-run-on-the-server)), with or without an Exchange mailbox: "This rule, "*name*," is a client-only rule, and will process only when Outlook is running. There may be rules on the server that will run before it." A long name is shortened in it to its first 21 characters and "...", for example "Alexandra Montgomery-...".

**The name.** When the last page is first shown, Outlook 97 fills in the name from the rule's first element after `0x0190` and `0x0064`, in the order below. The name isn't changed afterwards, even when that element's value changes.

* It uses that element's value, or its whole text when it has no value. So a rule with "delete it" and no condition is called "delete it".
* With no such element, the name is the event's text, for example "after the message arrives".
* The name box takes up to 256 characters. A leading space is kept.
* While the name box is empty, Finish is disabled. A name of spaces only is refused: "This rule must have a name. Please specify a name for this rule."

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

Modify opens the wizard of [§5](#5-making-a-rule-in-outlook-97) on the rule, at its first page:

* The rule's template and kind of message are chosen.
* Its elements are first on their pages and ticked ([§1.5](#15-what-the-lists-show)), and its values are set. A value changed there replaces the old one, and the name, the template and the other values are kept.
* The last page shows its name, which isn't recomputed.
* Choosing the other kind of message asks first, as in [§5.1](#51-pages-lists-and-templates), even before anything has been changed.

**A rule whose event doesn't fit it.** Next on the first page asks the same question, "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?", without the user choosing anything. That was seen for a rule with no `0x0190`, a `0x0190` with no parameter, and a rule for sent messages (flags `0x4`) holding elements offered only for received ones.

* No keeps the wizard on the first page, and every Next asks again.
* Yes changes nothing. For example, a sent rule with `0x00C8`, `0x012D` and `0x01F4` was shown with those elements listed on their pages beside the ones offered. Finish gave the client-only message, and the rule was saved as it was, with flags `0x4` and all three elements.

**Modify keeps only one kind of message.** It goes by the flags of the rule's `0x0190` ("apply this rule *after the message arrives*"):

| Flags | Shown as | Saved as |
|---|---|---|
| With `0x1` | Received | `1` |
| With `0x4` and not `0x1` | Sent | `4` |
| With neither, such as `0` or `8` | Depends on whatever was left in memory, because Outlook 97 never sets the first page's choice ([Outlook bugs §12](OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set)) | See below |

With neither bit:

* When "received" or "sent" is chosen, Finish saves `1` or `4`.
* When neither is chosen, no condition is offered. Next or Finish asks the question about changing the event type. After Yes, the description shows the placeholder "after arrival", and Finish refuses the rule because a value isn't set.

Modify also saves `0x0064` ("for each *message*") with ItemTypes `1`, whatever it was.

## 8. The rest of the window in Outlook 97

What follows was seen by running Outlook 97's Rules Wizard window ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

* **New** puts the new rule at the top of the list.
* **Copy** adds a copy named "Copy of *name*" at the end of the list. The copy keeps the rule's elements and template, and starts turned off. It also keeps the rule's ServerRule, so a copy of a rule that is on the server has `1` ([Rules §5.1](Rules.md#51-ruleheader), [Outlook bugs §106](OutlookBugs.md#106-outlook-97-to-2002-lose-a-copied-rule-that-was-never-on-the-server)).
* **Delete** asks 'Delete rule "*name*"?', with a long name shortened to its first 22 characters and " ...", for example "Alexandra Montgomery-S ...", and deletes only on Yes.
* **Move Up** and **Move Down** move the selected rule, and so the order in which the rules run.
* **Options** (2322) shows the header's "Update server" and "Prompt to convert Inbox Assistant rules" settings, and OK writes them back and sets ServerRulesOutOfDate ([Rules §4.4](Rules.md#44-server-settings), [§4.5](Rules.md#45-inbox-assistant-settings)). A change of options alone doesn't make the window's OK save the rules file. The options are written with the next save.
* **Keys.** The window's keys are Alt+N for New, Del for Delete, Esc for Cancel and F1 for Help.
* **The check boxes.** A click on a rule's check box, or Space on the selected rule, turns it on or off.
* **The description.** Clicking an underlined value in the window's description opens its dialog, as in the wizard, and changes the rule in place.
* **`__%FIRE%DAM__`.** A rule with this name isn't listed in the window, and the window's next save drops it from the file.
* **Rules in Error** (2326) isn't part of this window. It is a window of its own, which lists rules that failed while running ([Running §5](Running.md#5-errors)).

### 8.1 With the Office Assistant

Outlook 97, 98 and 2000 come with the Office Assistant, and show it unless the user hides it. This section is about all three ([Decompilation §22.61](Decompilation.md#2261-the-office-assistant-and-create-rule)).

**Messages.** While the Assistant is shown, its balloon shows the messages of the Rules Wizard instead of a message box. This applies to the window, the wizard and Create Rule.

* A question, such as 'Delete rule "*name*"?', has Yes and No buttons. Every other message has an OK button.
* The button clicked counts as the same answer as in the message box. For example, No in "Any changes made to this rule are not yet saved; do you really wish to discard these changes?" keeps the wizard open.
* With "Display alerts" turned off in the Assistant's Options, or with the Assistant hidden, every message is a message box, which keeps its line breaks.

| | Outlook 97 | Outlook 98 | Outlook 2000 |
|---|---|---|---|
| The balloon's heading | "Rules Wizard" | "Rules Wizard" | "Microsoft Outlook" |
| A line break in a message | A space | A space, and two spaces become one | A space |
| The message about a rules file that can't be read, as Outlook starts | A message box | In the balloon | In the balloon |

In Outlook 97, message `0xE748` ("There is not enough space on the Microsoft Exchange Server to store your rules. …") is also a message box after Inbox Assistant rules were converted. After Create Rule it is in the balloon.

**Help.** When the user makes or modifies a rule, the Assistant asks "Would you like help with this feature?". The answers are "Yes, please provide help" and "No, don't provide help now".

* **After Yes**, each page of the wizard has a tip in the balloon: "Welcome to the Rules Wizard.", "Conditions", "Actions", "Exceptions" and "Finish". Next and Back replace the tip with the other page's. The next time the wizard opens, the Assistant asks again.
* **After No**, there are no tips, and the Assistant doesn't ask the next time the wizard opens.

**The wizard's Office Assistant button** turns the help off when it is on. When it is off, the button shows the Assistant with "What kind of help would you like?", and "Help with this feature" brings the tips back. The choice also counts for the next wizard.

| | Outlook 97 and 98 | Outlook 2000 |
|---|---|---|
| Turning the help off | Hides the Assistant, so the messages after it are message boxes | Leaves the Assistant on the screen |
| Where the choice is kept | `AssistantLocalState` (`0` or `1`) under `HKLM\Software\Microsoft\Office\8.0\Outlook\Rules Wizard` | Not in the registry |

## 9. Create Rule in Outlook 97

What follows was seen by running the Rules Wizard's code with substitutes for the parts of Outlook that it calls, and by running Outlook 97 itself where the text says so ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

Outlook 98 and 2000 are in [§12.10](#1210-create-rule), and later versions in [§14](#14-create-rule-in-outlook-2002-and-later).

In a window that shows a received message, Outlook 97 has "&Create Rule..." on the Tools menu. `RULESWIZ.ECF` gives the text and puts it after AutoSignature ([§10.3](#103-configuration-files)). It opens the wizard of [§5](#5-making-a-rule-in-outlook-97) at the conditions page, for received messages, with no template.

**Values from the message.** Some conditions, and one action, come with their values filled in:

| Element | Value |
|---|---|
| "from" (`0x00CB`) | The message's sender |
| "sent to" (`0x00CC`) | Its recipients |
| "with *specific words* in the subject" (`0x00CD`) and "in the subject or body" (`0x00CF`) | The whole subject |
| "marked as *importance*" (`0x00D2`) and "marked as *sensitivity*" (`0x00D3`) | The message's importance and sensitivity |
| "flagged for *action*" (`0x00D0`) | The message's flag |
| "assigned to *category*" (`0x00D7`) | The message's categories, joined with "; " ([CategoryParameter](Parameters/CategoryParameter.md)) |
| "move it to the *specified* folder" (`0x012C`) and "move a copy to the *specified* folder" (`0x0139`) | The folder the message is in, unless that folder is named "Inbox" |

Other values, such as the words in the body or the size, are left to fill in. What happens when the message has no such value:

* **No subject.** The two subject conditions aren't listed with a value.
* **No recipients.** "sent to" isn't listed with a value.
* **No sender**, as in a message that a program saved into the folder. The list has "from" with nothing after it. Its value counts as not set, so Next refuses it until the user chooses someone.

**Offline.** The wizard also opens when Outlook 97 works offline, for a message in the user's Personal Folders.

**Back** opens the page with the types of rule, where "Move new messages from someone" is chosen. The elements of a type picked there don't have the message's values. The conditions page then lists the type's own condition as well as the message's.

**The rule.** It is saved with an empty template name ([Rules §5.1](Rules.md#51-ruleheader)), and the name comes from the first element as in [§5.4](#54-next-and-finish), for example the sender's name. Outlook 97 then updates the Exchange server, if updates are automatic, and saves the rules ([Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date)).

**In Outlook 97 itself**, on a message opened from the Inbox:

* "from", "sent to" and the two subject conditions were listed first, with their values, and again in their usual places without. Importance and sensitivity were listed first too when the message had them, and so were the flag and categories.
* The actions "flag message for" and "assign it to the category" were not filled in from the message, and Finish then said "A value in the Rule Description box has not been set."
* The new rule went at the top of the list, as New puts a rule, when rules already existed.

Three rules were made in this way:

| Ticked | Rule saved |
|---|---|
| "from" and "delete it" | Named after the sender, with an empty template name |
| The flag and categories, and "delete it" | Named after the flag. It has the message's flag text and its categories joined with "; ". Outlook 97 warned that the rule was client-only. |
| The categories alone, on a message with Business and Personal | Named "Business and  Personal", with two spaces. The name is the value's text in the description ([§11](#11-how-outlook-97-describes-a-rule)), and the space after the `;` is kept. |

**When the server refuses the rule.** With updates automatic and the server's rules table full, Outlook 97 showed message `0xE748`, "There is not enough space on the Microsoft Exchange Server to store your rules. …". It saved the rule on, with ServerRule `0`, and set ServerRulesOutOfDate to `1` ([Rules §4](Rules.md#4-rulesheader)). Outlook 98 and 2000 do the same.

## 10. How Outlook 97 loads the Rules Wizard

What follows was seen by running the Rules Wizard's own code, with substitutes for the parts of Outlook that it calls ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)). Outlook's side was read in Outlook 97's own code, version 8.01 ([Decompilation §3.7](Decompilation.md#37-outlook-97s-side-of-the-extension)).

The Rules Wizard is an Exchange client extension in `RULESWIZ.DLL`. It exports `ExchEntryPoint` and `ExchEntryPoint2`, which are the same function.

Outlook makes one extension object for each context. The object installs itself only when the major build version Outlook reports is `0x000D`. Otherwise it declines. Outlook 97 reports a build version of `0x000D0000`, and `0x01010400` for the actual and virtual versions.

| Context | What it does |
|---|---|
| Session (`1`) | Finds the default store and asks it for new-mail notifications. |
| Main window (`2`) | Adds "&Rules Wizard..." to the end of the menu that holds Outlook's command `0x86`. That command is "&Customize Toolbar...", so the item goes at the end of the Tools menu. Starts watching for deferred action messages, if it hasn't started already ([Server rules §4](ServerRules.md#4-client-only-parts-and-deferred-actions)). |
| Read note (`7`) | Adds "Create &Rule..." to the same menu ([§9](#9-create-rule-in-outlook-97)). |
| Send note (`6`), post notes (`8`, `9`), report (`10`), resend (`11`) | Installs, with no menu command. |
| Other contexts, such as the address book, search and property sheets | Declines. |

The first time that Outlook asks an object to install itself, the object makes the alert window ([`0x0130`](Elements/0x0130.md)) and the Rules in Error window ([Running §5](Running.md#5-errors)), both hidden. It makes them in any context, even in one where it then declines. It doesn't make them when Outlook reports another major build version.

### 10.1 The extension object

* **Interfaces.** The object has the commands, session events and message events interfaces. It has no user events, property sheets or advanced criteria.
* **Folders.** When the wizard asks for a folder, Outlook shows its own folder dialog. Cancel changes nothing.

**New mail.** For each new-mail notification from the default store, the object opens the message and runs the rules for received messages ([Running §1](Running.md#1-when-rules-run)). It doesn't look at the folder the message arrived in. It does nothing when no enabled rule is for received messages. The session event for delivery does nothing.

**Sent mail.** When a message is submitted and an enabled rule is for sent messages, the object prepares to run the rules. It runs them when Outlook has finished writing the message.

* A second submit before then cancels the first run.
* This works in any context the object installed in. The other message events do nothing.
* In Outlook 97 itself, a rule for sent messages copied a message sent from Outlook's message form, and Outlook submitted the message afterwards.

**Commands.** The object takes two command IDs and uses only the first.

* Its status bar text is "Rules Wizard QueryHelpText" and its tooltip "Rules Wizard". Help for the command shows a message box: "Called through CRuleWizardCommands::Help()", then "Contained in RULESWIZ.DLL".
* It adds no toolbar button. When Outlook asks about button 0 of any toolbar, it describes one for its command, named "Rules Wizard".
* **[Inferred]** These texts and the button are left over from development.

### 10.2 Profiles of other shapes

Outlook 97, 98 and 2000 were also run with these profiles:

| Profile | The window that opens |
|---|---|
| No message store | None at first. Outlook says it couldn't start (below). |
| The Exchange service removed after its rules had been uploaded, with Personal Folders left but not the default store | "Personal Folders - Microsoft Outlook", with no message |
| The mailbox and Personal Folders, neither the default store | "Public Folders - Microsoft Outlook", the first store in the stores table |
| Two Personal Folders files, the second the default store | The second file's Inbox |

**No message store.** Outlook 97 shows this message:

> Unable to open your default mail folders.  Outlook could not start because a location to send and receive mail could not be found. To add a location, such as a personal folder file, double-click the Mail icon in Windows Control Panel.

* **Outlook 97 and 2000** then ask "Would you like to open your default File System folder instead?" Yes opens "My Computer - Microsoft Outlook", where the Tools menu has no Rules Wizard. In Outlook 97 the extension installs only in the session context there. No ends Outlook.
* **Outlook 98** doesn't ask, and ends.
* Outlook 98 and 2000 write "e-mail folders" in the message.

**Exchange service removed.** The Rules Wizard finds no mailbox, and its OK saves the rules file with nothing to update. The file keeps ServerRulesOutOfDate `1`. In this profile, opening the dialog of "with selected properties of documents or forms" ends Outlook 97 ([Outlook bugs §33](OutlookBugs.md#33-outlook-97-crashes-choosing-document-properties-in-a-profile-with-no-default-store)).

**No default store.** A rule with "delete it" can't be uploaded, and is saved turned off ([Server rules §2.3](ServerRules.md#23-recording-the-upload)).

**Two Personal Folders files.** The Document or Form Properties dialog of "with selected properties of documents or forms" takes a property's ID from the default store. That was run in every version. It doesn't matter which file comes first in the profile, or whose rules the window shows.

### 10.3 Configuration files

Outlook finds the extension through two files that the Rules Wizard's setup program writes to Outlook's `Addins` folder. Each names the DLL, the entry point, and the contexts and interfaces to load it for. They were read from the setup program. The maps match what the extension object accepts, and both files give client version `4.0`.

| File | Entry point | Contexts | Interfaces |
|---|---|---|---|
| `RULESWIZ.ECF`, "Rules Wizard" | `1` | `01000111111000`: the main window, send note, read note, post notes, report and resend | `1011000`: commands, session events and message events |
| `RULESWZ2.ECF`, "Rules Wizard Processing/Delivery" | `2` | `10000000000000`: the session | — |

`RULESWZ2.ECF` has no commands. `RULESWIZ.ECF` has three:

| Command | What it adds or does | Text |
|---|---|---|
| "Organizer" | On the Tools menu after the Inbox Assistant, with a separator | "Rules Wi&zard..." |
| "NewRule" | On the read note's Tools menu after AutoSignature | "&Create Rule..." |
| "RemoveDupInboxAsst" | Runs Exchange's `emsuix32.dll` and removes its "Inbox Assistant..." from the Tools menu | |

The file's strings also hold "Run Rules &Now...", which no command uses.

In Outlook 97 itself:

* **Texts.** The Tools menus show the file's texts, and not the ones the extension adds to the window's menu ("&Rules Wizard...", "Create &Rule..."). This works only while both texts have the same words and spaces. "&", capitals and the dots at the end don't matter. With any other text in the file, Tools has the extension's own command, at the end of the menu.
* **"Inbox Assistant..."** is gone from the Tools menu. Outlook 98 and 2000 don't have it there either.
* **When Outlook asks.** Outlook asks the extension for its commands when Tools is first opened in a window, and not again for that window. This holds for the main window and for a message's window. Choosing the file's command runs the extension's own.

`RULESWIZ.ECF` also sets the misc flags `OutlookChooseFolder`, `MoreContexts` and `DelayIdleInstall`.

`OutlookChooseFolder` makes Outlook show its own folder dialog for the Rules Wizard's folder links. Without it, Outlook shows Windows Messaging's folder dialog instead, from `wmsui32.dll`. That dialog has Help and New Folder... buttons, and its folder tree starts at "Microsoft Exchange", with the stores under it. A folder chosen in either becomes the rule's folder.

## 11. How Outlook 97 describes a rule

What follows was seen in Outlook 97's Rules Wizard window. The window's description of every rule in the Outlook 97 corpus was compared with the rule's file ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)). The wizard's pages describe a rule in the same words.

**The lines.** The window's Rule Description box shows one line for each element:

1. "Apply this rule " and the event (next table).
2. The conditions, in the rule's order. The second and later start with "and ".
3. The actions, in the same way.
4. The exceptions. The second and later start with "or ".

`0x0064` ("For each *message*") isn't shown. The box indents the lines: the first of each group by one space, "and" lines by three, and "or" lines by four.

| `0x0190` | The event's text |
|---|---|
| `0x1` | "after the message arrives" |
| `0x4` | "after I send the message" |
| `0x8` | "after the server receives the message" |
| Flags `0`, or no parameter | The placeholder "after arrival" |
| Missing from the rule | No event line |

Several bits are joined with " or ". Flags `0xD` gave "Apply this rule after the message arrives or after I send the message or after the server receives the message", and the window's OK kept `0xD`.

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
* **Templates:** the whole path.
* **Sounds:** only the file's name. A sound saved as `C:\WINDOWS\MEDIA\Ding.wav` is "play Ding.wav".
* **Notification messages:** the text as typed, a line break included.
* **Custom actions:** the action's name, such as "perform AddSenderToContacts".
* **Deferring:** the number of minutes.
* **Forms:** the form's name.
* **Document or form properties:** always the placeholder "selected properties", whatever the criteria.

## 12. The Rules Wizard in Outlook 98

What follows was seen by running Outlook 98's Rules Wizard, which is in `OUTLLIB.DLL`, with MAPI as Outlook 98's setup installs it and an Exchange mailbox ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it), [§4.7](Decompilation.md#47-making-rules-files-conversion-and-failures)). The rules files it wrote are in the Outlook 98 corpus ([list](../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)).

### 12.1 Making a rule

**The first page** is a list of 11 types of rule. Its first two entries are "Check messages when they arrive" and "Check messages after sending", which start a rule with no elements, for messages the user receives or sends. The other nine start a rule that already has elements ([§12.5](#125-the-types-of-rule-on-the-first-page)). The page has no separate choice of event: the type of rule sets it.

**What the lists offer.** Each list offers the elements whose event mask overlaps the rule's ([§1.2](#12-the-masks)), in the order of Outlook 98's definitions, with two exceptions:

* "from senders on my *Exception List*" (`0x00E9`) isn't offered, although its event mask has `0x1`. The conditions and exceptions pages leave out every element whose parameter is of `0x00E9`'s kind, and `0x00E9` is the only such element.
* The junk-mail conditions `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") and `0x00EC` ("containing adult content or from *Adult Content Senders*") aren't offered when the junk filter is disabled in the registry ([Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002), [Decompilation §4.5](Decompilation.md#45-checked-by-running-it), [§4.8](Decompilation.md#48-the-junk-filter-the-assistants-and-size-bounds)).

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
* Reply templates (`0x012F`) and sounds (`0x0136`): Office's own file dialog rather than Windows' Open dialog. As in Outlook 97, choosing a template stores its folder, with no final backslash, as the footer's TemplateDirectory, and the next dialog starts there ([Rules §6](Rules.md#6-rulesfooter)).
* Custom actions (`0x013F`): Microsoft's AdContac action was chosen.
* Words, flags, importance, sensitivity, categories, sizes, dates, minutes and notification messages: the value is typed or chosen in the element's dialog.
* The junk-mail conditions (`0x00EB`, `0x00EC`) keep their list names, "Junk Senders" and "Adult Content Senders", which the wizard stores without the user choosing anything ([SendersListParameter](Parameters/SendersListParameter.md)).
* "received *in a specific date span*" (`0x00E1`) and its exception, with After ticked at 15 March 1997, stored After at 23:59 of that day and Before, not ticked, at midnight ([TimeParameter](Parameters/TimeParameter.md)).

Each export held the rule with the elements and values chosen. This library's tests check every file against the corpus's list of what was chosen.

### 12.2 Finishing a rule

**No conditions.** For a rule with no condition, Next on the conditions page asks the same questions as in Outlook 97 ([§5.4](#54-next-and-finish)): "This rule will be applied to every message you receive. Is this correct?", or "This rule will be applied to every message you send. Is this correct?" for a rule for sent messages.

* Yes keeps the rule, which has no condition in the file.
* No goes back to the conditions page.
* Finish on the first page or on the conditions page, with nothing ticked, asks only about the action ([§12.6](#126-values-that-arent-set-and-rules-with-no-action)).

**The client-only warning.** Finish on some rules shows:

```
This rule, "<name>,' is a client-only rule, and will process only when Outlook is running.
```

The closing quote after the name is a single one, where the opening quote is double ([Outlook bugs §36](OutlookBugs.md#36-outlook-98s-client-only-warning-has-mismatched-quotes)). Outlook 97's warning had a second sentence, "There may be rules on the server that will run before it.", which Outlook 98's doesn't have. A long name is shortened to its first 21 characters and "...": "Alexandra Montgomery-...", "after the message arr...".

These rules get the warning:

* every rule for sent messages, whatever its elements;
* a rule with no action ([§12.6](#126-values-that-arent-set-and-rules-with-no-action));
* a rule for received messages with one of the elements that Outlook 98's definitions mark client-only (next table);
* with Personal Folders as the profile's default store, a rule for received messages that moves or copies to a folder in Personal Folders, whatever its other elements.

| Client-only | Elements |
|---|---|
| Conditions | `0x00D7`, `0x00DF`, `0x00E5`, `0x00EB` and `0x00EC` |
| Actions | `0x012F`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0137` and `0x013F` |
| Exceptions | `0x0203`, `0x020B` and `0x0211` |

A rule for received messages with only other elements gets no warning, for example "sent directly to me" with "delete it", "forward it to" or "stop processing more rules". That is so with Personal Folders as the default store too, for a rule whose only actions are those ([Decompilation §4.6](Decompilation.md#46-running-rules-and-the-exchange-server)).

Which rules run on the server is in [Server rules §1](ServerRules.md#1-which-rules-run-on-the-server).

### 12.3 Export, Import and Options

**Options.** Outlook 98 and 2000 have two dialogs with this title, a full one and a short one:

| Dialog | When it opens | What it has |
|---|---|---|
| 2329 | The profile has an Exchange mailbox that Outlook can open | "Update Exchange server" (Manually, Automatically, Update Now) and "Import and Export" (Export Rules, Import Rules). Outlook 98 also has "Prompt to convert Inbox Assistant rules". |
| 2322 | There is no such mailbox, or Outlook works offline | "Import and Export" only |

The default store doesn't matter. A profile that has a mailbox and delivers mail to Personal Folders gets the full dialog too.

To see whether the mailbox is offline, Outlook reads the mailbox store's property `PR_STORE_OFFLINE` (`0x6632000B`). TRUE gives the short dialog ([Decompilation §4.5](Decompilation.md#45-checked-by-running-it)). In the other versions, Options is the same with the server or without it.

What "Update Exchange server" does is in [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date).

**Export Rules and Import Rules** use Office's own file dialog, titled "Save Exported Rules as" and "Import Rules from", for Rules Wizard rules (\*.rwz). What they say when a file can't be written or read is in [§12.12](#1212-what-export-rules-and-import-rules-say).

* Export Rules writes a G1 file at version 970812 with the rules of the window, in the window's order. It doesn't write Outlook's own `#NET FOLDERS#` rule ([Storage §4](Storage.md#4-outlook-98s-rules-file)).
* Two rules were exported and deleted, and the file was imported. A second export was byte for byte the same as the first.

**Outlook 97's files.** Outlook 97's export of every element, a G0 file, imported with no message. Every rule, element and value came back, including the document properties' MatchIfMissing pairs, and the export written afterwards was a 970812 file.

* The template names after the tab in Outlook 97's rule names were dropped ([Rules §5.1](Rules.md#51-ruleheader)).
* A G0 file has no footer, so the template directory stayed empty.

**ServerRule and Timestamp.** Export Rules writes ServerRule and the footer's Timestamp as Outlook holds them:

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

**Values.** The values seen were shown as in Outlook 97:

| Conditions | Actions |
|---|---|
| "sent to Alice Example (E-mail)" | "move it to the Projects folder" |
| "with report in the subject" | "reply using C:\TEMPLATES\REPLY.OFT" |
| "flagged for Any" | "flag message for Follow up within 3 days" |
| "marked as high importance" | "notify me using New mail from the boss" |
| "marked as confidential" | "perform AddSenderToContacts" |
| "assigned to Business" | "defer delivery by 30 minutes" |
| "with a size at least 10 and at most 100 kilobytes" | |
| "received after 3/15/97" | |
| "uses the Vacation Request form" | |

Document properties have the placeholder "selected properties".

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

* The conditions, actions and exceptions pages list the rule's own elements first, ticked, and then the rest in their usual order ([§1.5](#15-what-the-lists-show)). An element that doesn't fit the rule's event is listed with the others.
* Next on the first page asks "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?" when the rule has an element that doesn't fit its event, as an imported rule can. Yes removes nothing, as in Outlook 97 ([§7](#7-modifying-a-rule-in-outlook-97)).
* Finish on the first page keeps the rule as it is. A modified rule stays at its place in the window's list, and a rule that is turned off stays off.
* Picking a type on the first page empties the rule and its name. It asks "Changing the template will discard previously specified information. Are you sure you want to continue?" first when a value of the rule has been set. Finish is then disabled on the last page until a name is typed.
* Cancel after a change asks "Any changes made to this rule are not yet saved; do you really wish to discard these changes?". Yes discards them, and No goes back to the wizard. Cancel with nothing changed asks nothing.

### 12.10 Create Rule

Create Rule is on the Actions menu of the window of a received message. It opens the wizard on the conditions page with nothing ticked. Outlook 2000's works in the same way, except where [§13.5](#135-the-rest-of-the-window) says so.

**What the pages list first.** The conditions page lists first the conditions that hold the message's own values, and then the others. Unlike Outlook 97, it doesn't list them a second time without a value.

* The first ones are its sender, its recipients, its subject in the subject, and its subject in the subject or body.
* Its flag, importance, sensitivity and categories follow, when it has them.
* A message without a subject or without recipients has the plain conditions instead. One without a sender has "from" with nothing after it, which counts as a value that isn't set.

The actions page lists first "move it to the *folder* folder" (`0x012C`) and "move a copy to the *folder* folder" (`0x0139`) with the folder that the message is in. That includes the Inbox, which Outlook 97 leaves out. Outlook 98 and 2000 mean to leave it out too, but compare the folder's name with an empty text.

**The values:**

* "sent to" holds the To and Cc recipients of the message, for example "Kim Ellis or Bob Jones or Zoë Ångström" for a message to Kim and Bob with Zoë on Cc.
* The subject is used as it is, with its "RE:": "with RE: Budget review in the subject".
* The rule's default name is the first value ticked, such as "RE: Budget review", "high importance", "private", "Call" for a message flagged Call, or "Business; Personal" for two categories.

**Back** reaches the page of types. Picking a type there gives the rule that type's elements, without the message's values. The conditions page still lists the message's own subject and people, so it can show no tick for the type's condition, which is in the description.

**Finish** gives the same questions and warnings as for any other rule ([§12.2](#122-finishing-a-rule)). It writes Outlook's rules file and uploads the rules at once. The new rule is the first in the file, but on the server it comes after the rules that were already there. The next upload puts the server's rules in the file's order.

**Cancel** asks nothing and doesn't write the file.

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
| The disk is full | "Access is denied. Make sure the disk is not full or write-protected and that the file is not being used." The file is left empty or cut short. |

On a full disk with room for one cluster of 4,096 bytes, an export of 4,426 bytes was left at 4,094 bytes, ending after the last field that fits. What the other versions say about files is in [Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors).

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

Turning on the junk filter of Outlook 98, 2000 or 2002 adds up to three rules to the window's list: "Junk E-mail Rule", "Adult Content Rule" and "Exception List" ([Storage §2.3](Storage.md#23-the-junk-filter-in-outlook-98-2000-and-2002)). The window goes by a rule's Flags ([Rules §5.2](Rules.md#52-rule-flags)) and not by its name or elements. All three versions were run ([Decompilation §22.44](Decompilation.md#2244-the-junk-filters-rules-and-lists-in-three-versions)):

| Rule | Flags | Modify | Copy | Turning it off or deleting it |
|---|---|---|---|---|
| Junk E-mail Rule | `0x08` | Off | On | As for other rules |
| Adult Content Rule | `0x10` | Off | On | As for other rules |
| Exception List | `0x20` | Off | Off | Asks first (below) |
| The Download Options rule | `0x40` | On | On | As for other rules |

* **The question** is "Deleting or disabling this rule may cause junk e-mail coloring not to work properly.  Would you like to continue anyway?". No keeps the rule as it was.
* **A copy** is an ordinary rule with Flags `0`, turned off.
* **A renamed rule** keeps its Flags, and Outlook still turns it on and off with the junk e-mail feature.
* **The feature** stays on when its rules are turned off in the window.
* **The order** can be changed: Exception List was moved above Junk E-mail Rule.

**Outlook 2003 and later** leave out the rules with Flags `0x08`, `0x10` or `0x20` as the window opens, and say nothing. The rules are gone from the stored rules once the user saves a change.

### 12.14 The limits Microsoft lists

Microsoft's [Outlook 98 readme](https://ftp.zx.net.nz/pub/archive/ftp.microsoft.com/MISC/KB/en-us/183/129.HTM) lists what doesn't work in Outlook 98's rules. These are its statements. The last column says what Outlook 98 did when a statement was tested by running it.

| Readme | Statement | Run |
|---|---|---|
| §1.2 | After a move to the Internet Mail Only setup, the rules have to be imported again. | Not run |
| §5.1 | Rules on incoming mail don't work with an IMAP account. Rules on outgoing mail do. | Not run |
| §7.1 | Outlook 97's Rules Wizard can't import Outlook 98's rules, and the two shouldn't be used on the same Exchange account. | The first part is the same: Outlook 97 refuses a file with Outlook 98's version stamp ([§4](#4-import-export-and-folders-in-outlook-97)). The second wasn't run. |
| §7.2 | An Inbox Assistant rule is deleted once it has been converted. One that can't be converted is turned off and kept (below). | Partly the same ([Server rules §7](ServerRules.md#7-inbox-assistant-and-out-of-office-rules)) |
| §7.4 | With an Exchange account, "from" and "sent to" a person with an Internet address work only when the person was picked from an address book, because the rule looks at the display name. | The same: a typed address didn't match the person's mail from Exchange, and the person picked from the address book did. The rule compares the address, not the name. |
| §7.5 | "With *specific words* in the sender's address" and "in the recipient's address" work only on Internet mail, not for people in the Global Address List. | The same, with the word "example": it matched lee@example.com, and not Exchange users ([`0x00E6`](Elements/0x00E6.md#running), [`0x00E5`](Elements/0x00E5.md#running)) |
| §7.6 | "Uses the *form name* form" doesn't work with the Report form. The Inbox Assistant is the way to make such a rule. | The same: a report's class, such as `REPORT.IPM.Note.NDR`, is longer than the form's, and Outlook 98 matches only the form's own class ([`0x00E4`](Elements/0x00E4.md#running)). |
| §7.7 | "From" an Exchange distribution list doesn't work in a client-only rule. | The same: it didn't match a message from a member of the list. |
| §7.8 | Words in the body aren't found in mail signed with S/MIME. | The same, for a message whose text is only in the signed attachment |

The statements of §7.4 to §7.8 were tested in every version ([Decompilation §22.52](Decompilation.md#2252-files-accounts-and-clicks-in-the-window)). They also hold in the others, with these exceptions:

* **§7.5.** Outlook 2000 also finds words in the address of an Exchange sender. Outlook 2002 and later also find them in the address of an Exchange recipient.
* **§7.6.** The Report form works in Outlook 2000 and later.

§7.2 says that these aren't converted: several words separated by semicolons in Subject or Message body, specific forms, and document properties.

### 12.15 Rules made on the Organize pane

In Outlook 98 to 2007, the Organize pane's "Using Folders" page can make a rule without the Rules Wizard. The page has the sentence "**Create a rule** to move new messages *from* / *sent to* [name] into [folder]", with a Create button. Outlook 97 has no Organize pane, and Outlook 2010 has replaced it with the commands in [§14.6](#146-always-move-messages).

The rule comes first in the list, is turned on and has these parts:

| Part | What it is |
|---|---|
| Name | "Move messages sent from *name* to *folder*" or "Move messages sent to *name* to *folder*" |
| Condition | [`0x00CB`](Elements/0x00CB.md) for "from" or [`0x00CC`](Elements/0x00CC.md) for "sent to", with the name |
| Action | [`0x012C`](Elements/0x012C.md) with the folder |

It doesn't have "stop processing more rules". Outlook saves it at once, and uploads it if there is an Exchange mailbox.

**When there is already a rule for the name:**

| New rule | What Outlook does |
|---|---|
| Another folder | Asks "There is already a rule to move messages sent from *name*. Would you like to have them moved to *folder* instead?", or the same with "sent to". Yes changes that rule and its name. No leaves it as it is. |
| The same folder | Asks nothing, and still has one rule. |
| "sent to" where the other is "from" | Makes a second rule. |

**Mail that is already there.** Outlook 98 doesn't run the rule on it. Outlook 2000 to 2007 ask "This rule will be applied to new messages as they are received.  Would you also like to run this rule on the current contents of this folder?", and Yes moves the messages at once.

**Rules from an earlier program.** Outlook 2002 to 2007 first ask whether to upgrade them ([Rules §9.3](Rules.md#93-upgrading-rules)). Yes raises them, No adds the new rule and leaves the others as they are, and Cancel makes no rule.

**Names that Outlook can't use** were run in Outlook 98 and 2000:

* A name that isn't in the address book opens Check Names. Cancel there makes no rule.
* Without a name, Outlook 98 says "Could not complete the operation. One or more parameter values are not valid.", and Outlook 2000 "This rule could not be created. Check your folder permissions."

"Rules Wizard..." on the same page opens the Rules Wizard. This was run in Outlook 98 and 2000. The page itself wasn't shown in any version, because it needs Internet Explorer ([Decompilation §22.116](Decompilation.md#22116-rules-made-without-the-rules-wizard)).

## 13. The Rules Wizard in Outlook 2000

The wizard is Outlook 98's ([§12](#12-the-rules-wizard-in-outlook-98)) with more actions and some new questions. This section gives the differences.

This was seen by running Outlook 2000 with Corporate or Workgroup mail support, an Exchange mailbox and automatic updates ([Decompilation §5.2](Decompilation.md#52-checked-by-running-it)). Rules were made, exported, imported and saved with OK. What the rules did to mail is in [Running](Running.md), and the update settings in Options are in [Server rules §2.4](ServerRules.md#24-keeping-the-server-up-to-date). Create Rule was only compared with Outlook 98 in the code ([§13.5](#135-the-rest-of-the-window)).

### 13.1 Making a rule

**The first page** has the same 11 types of rule as Outlook 98's, and each starts a rule with the same elements ([§12.5](#125-the-types-of-rule-on-the-first-page)).

**What the lists offer.** The lists are Outlook 98's ([§12.1](#121-making-a-rule)), with six more actions for received messages:

| Page | For received messages | For sent messages |
|---|---|---|
| Conditions | The same 25 | The same 12 |
| Actions | 19: `0x012C`, `0x0139`, `0x012D`, `0x014A`, `0x012E`, `0x0147`, `0x0148`, `0x0144`, `0x012F`, `0x0146`, `0x0130`, `0x0131`, `0x0132`, `0x0133`, `0x0136`, `0x0149`, `0x0137`, `0x013F`, `0x0142` | The same 11 |
| Exceptions | The same 23 | The same 12 |

These elements of Outlook 2000's weren't offered:

* "through the *specified* account" (`0x00EE`, `0x0214`). It is offered with Internet Only mail support, for received messages ([§3.4](#34-mail-accounts)).
* The relevance elements (`0x00ED`, `0x0145`). They need the registry key `Relevance` under `HKEY_CURRENT_USER\Software\Microsoft\Office\8.0\Outlook`.
* "from senders on my *Exception List*" (`0x00E9`), and the elements with empty masks, `0x00E7`, `0x0140`, `0x0141` and `0x0143`, as in Outlook 98.

**Values.** Every element offered was put in a rule. Most values are chosen as in Outlook 98. These are different:

* **Words.** The dialog for words in the subject, the body, or either (`0x00CD`, `0x00CE`, `0x00CF`, `0x01F9`, `0x01FA`, `0x01FB`) has a list and takes several words. The dialogs for words in addresses (`0x00E5`, `0x00E6`) and in the message header (`0x00E8`) take one.
* **Forms** (`0x00E4`, `0x0210`). The value is chosen in MAPI's Choose Forms dialog, which can take several forms ([FormTypeParameter](Parameters/FormTypeParameter.md#the-choose-forms-dialog)).
* **Reply templates** (`0x012F`). A dialog of Outlook's own, "Select a Reply Template", with "User Templates in File System" in its Look In list, leads to Office's file dialog. It doesn't start in the last template's folder ([TemplateParameter](Parameters/TemplateParameter.md#in-the-rules-wizard)).
* **Applications** (`0x0149`, "start *application*"), which Outlook 98 doesn't have. The program is chosen in Office's file dialog, which gives its path.
* **People** for "redirect it to" (`0x0144`) and "forward it to … as an attachment" (`0x0147`) come from the address book, as for "forward it to".
* **The message for "have server reply using *a specific message*"** (`0x0146`). Clicking the underlined words opens a message window. Closing it asks "Do you want to save changes?", and Yes keeps the message as the reply ([`0x0146`](Elements/0x0146.md), [Decompilation §5.3](Decompilation.md#53-running-rules-and-the-exchange-server)).

### 13.2 Questions and warnings

* **Rules earlier versions can't use.** Ticking `0x0144`, `0x0146`, `0x0147`, `0x0148`, `0x0149` or `0x014A`, or giving a condition several words, asks first ([Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp)).
* **"permanently delete it"** (`0x014A`) also asks "All messages deleted by this rule will be gone from your mailbox with no way to retrieve them. Are you sure you want the permanent delete action?".
* **No conditions.** Outlook 2000 asks Outlook 98's questions, "This rule will be applied to every message you receive. Is this correct?" and "This rule will be applied to every message you send. Is this correct?" ([§12.2](#122-finishing-a-rule)).
* **A value that isn't set.** OK in the Rules Wizard window refused an imported rule whose account Outlook couldn't find ([§3.1](#31-missing-values-and-run-rules-now)): "A value in the 'Rule description' box has not been set. To set a value, click underlined words at the bottom of the Rules Wizard."

**The client-only warning** no longer names the rule: "This rule is a client-only rule, and will process only when Outlook is running."

| Rule | Warning |
|---|---|
| Every rule for sent messages | Yes |
| A rule for received messages with one of the elements that give it in Outlook 98 ([§12.2](#122-finishing-a-rule)) | Yes |
| One with "print it" (`0x0148`), "start *application*" (`0x0149`) or "permanently delete it" (`0x014A`) | Yes |
| One with "redirect it to" (`0x0144`), "have server reply using *a specific message*" (`0x0146`) or "forward it to … as an attachment" (`0x0147`) | No |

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
* A copy of its own rules file can be imported, as in Outlook 98.
* An export of Outlook 97 or 98 with a rule for every element imports with no message. The rules keep their elements and values, and stay at version 970812.
* A file with "through the *specified* account" (`0x00EE` or `0x0214`) imported after the question about Outlook 2000's rules, without its value ([AccountParameter](Parameters/AccountParameter.md#in-the-rules-wizard)).
* The question before importing a file with a newer stamp, and what OK then does, are in [Rules §9.5](Rules.md#95-how-outlook-2000-chooses-the-stamp).

### 13.5 The rest of the window

The pages and the window work as in Outlook 98 ([§12.5](#125-the-types-of-rule-on-the-first-page) to [§12.12](#1212-what-export-rules-and-import-rules-say)), apart from the differences below. This was seen by running both versions ([Decompilation §22.52](Decompilation.md#2252-files-accounts-and-clicks-in-the-window)), except where it says "read from the code".

**The same in both versions:**

* **The wizard's pages:** the question about changing the type, the question about a rule with no action, the message about an empty name, and the question when Cancel follows a change.
* **Back.** The elements ticked and the name typed are kept. "Turn on this rule" is stored only by Finish, so for a new rule it is ticked again each time the last page is shown. Picking another type empties the name.
* **Rename, Move Up, Move Down and the check boxes.**
* **Copy** gives the copy the same name and turns it off.
* **OK** asks the same question about "stop processing more rules" (`0x0142`).
* **OK with a full server** says "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated."
* **Create Rule** ([§12.10](#1210-create-rule)). It lists the same conditions and actions with the message's own values, and names the rule in the same way. That it is on the Actions menu was read from the code.

**The differences:**

| Part | Outlook 98 | Outlook 2000 |
|---|---|---|
| The icon of the message about a value that isn't set | A stop sign | An exclamation mark |
| Delete's question about a rule with a long name | Shortens the name to 22 characters | Shows the whole name |
| Create Rule's Finish, when another computer has uploaded rules since | Adds the rule, and asks nothing | Asks which rules to keep, Client or Server ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). The rule is added after either. After Cancel it isn't added. |
| Create Rule while Outlook works offline | Opens the wizard as usual | "You are currently working offline. To use this command you must restart Outlook and choose to connect to the Exchange server." |
| Opening the window | — | Can show a message about HTTP accounts ([§3.4](#34-mail-accounts)) |

**Export Rules and Import Rules:**

| Case | What Outlook 2000 did |
|---|---|
| A name with no extension, or with another one | Added `.RWZ` to it, as in Outlook 98. |
| The folder doesn't exist | "The folder 'C:\NOWHERE\A.RWZ' isn't accessible. The folder may be located on an unavailable volume or protected with a password." The dialog stays open. |
| Import Rules, and the file doesn't exist | No message, and the dialog stays open. |
| Export Rules, and the file is read-only | "Cannot save the file 'OLD.RWZ'. The file exists and is marked Read-Only. Save the file with another file name or to another location." Outlook 98 names the whole path. |
| Export Rules, and another program has the file open | "Unable to write to ; it is read-only or someone else has it open.", with no file name ([Outlook bugs §27](OutlookBugs.md#27-export-rules-and-import-rules-misreport-file-errors)). |
| Import Rules, and the file is stamped 1000000 | "Could not import rules.  The rules were created with a later version." |
| Import Rules, for any other error | "The file you are trying to import has an improper format. No rules were added." Which damaged files give an error is in [Storage §5](Storage.md#5-outlook-2000s-rules-file). |

## 14. Create Rule in Outlook 2002 and later

In Outlook 2002, Create Rule opens the wizard, as in earlier versions. From Outlook 2003 it opens a small dialog, "Create Rule", and the wizard is behind its button Advanced Options.

This was seen by calling each version's own command or dialog on test messages ([Decompilation §22.61](Decompilation.md#2261-the-office-assistant-and-create-rule)). Which menus have the command wasn't checked.

### 14.1 The wizard

The wizard opens on the conditions page. Outlook 2002 ticks nothing. Later versions take over the ticks of the dialog.

**The message's values.** These conditions come first, with the message's values filled in. They are in the order of the usual list, and aren't listed a second time without a value:

| Condition | Value |
|---|---|
| "from" (`0x00CB`) | The sender |
| "with *specific words* in the subject" (`0x00CD`) and "in the subject or body" (`0x00CF`) | The whole subject, with its "RE:" |
| "marked as *importance*" (`0x00D2`) and "marked as *sensitivity*" (`0x00D3`) | The message's own, when they aren't normal |
| "flagged for *action*" (`0x00D0`) | The message's flag, when it has one |
| "sent to" (`0x00CC`) | The recipients of To and Cc, joined with "or" |
| "assigned to *category*" (`0x00D7`) | The categories, when it has any |

On the actions page, "move it to the *specified* folder" (`0x012C`) and "move a copy to the *specified* folder" (`0x0139`) have the message's folder, unless that is the Inbox. The other actions aren't filled in.

**A message without a value.** Without a subject or recipients, those conditions have no value. A message without a sender differs by version:

| Versions | A message without a sender |
|---|---|
| Outlook 2002 | "from" is listed with nothing after it. Next says that the value hasn't been set. |
| Outlook 2003–2019 | The dialog's "From" is greyed out, and the wizard lists "from" without a value. |
| Outlook 2021–2024 and Microsoft 365 | The dialog doesn't open. The command gets the error `0x8004010F` ("not found"). |

**Back** is greyed out on the first page, so the types of rule can't be reached.

**The name.** The rule is named after its first value, such as the sender. When another rule has that name, a number is added, as in "Bob Jones (1)". Outlook 97, 98 and 2000 make a second rule with the same name.

In Outlook 2003 the dialog has already named the rule when the wizard opens, and the name stays. If nothing was ticked in the dialog, the rule is called "after the message arrives".

**Finish** puts the rule at the top of the list, saves the rules and uploads them. It asks the same questions as for any other rule. **Cancel** makes no rule. From Outlook 2003 it goes back to the dialog, which has kept its ticks.

### 14.2 The dialog "Create Rule"

Dialog 3002 has these parts in Outlook 2003 and later, for a received message:

| Part | What it shows |
|---|---|
| "When I get e-mail with all of the selected conditions" | "email" from Outlook 2019 |
| "From *name*" | The sender |
| "Subject contains" | A box with the subject, without its "RE:" |
| "Sent to" | A list of the recipients, groups included, and then "me only" |
| "Do the following" | |
| "Display in the New Item Alert window" | |
| "Play a selected sound:" | The file's name, with Play, Stop and Browse... |
| "Move e-mail to folder:" | The folder's name, with Select Folder... From Outlook 2007 it is "Move the item to folder:". |
| "Advanced Options..." | Opens the wizard |

Nothing is ticked at first. OK needs a condition and an action.

* **The subject.** Changing the text ticks its box, and emptying it takes the tick away.
* **A sound.** Ticking the box opens the file dialog, and so does Browse. Choosing a file ticks the box. Closing the file dialog leaves the box unticked. Play and Stop work once a file is chosen.
* **A folder.** Ticking the box opens the folder dialog, and so does Select Folder. Choosing a folder ticks the box. Closing the folder dialog leaves the box unticked.
* **Keys.** Enter is OK and Escape is Cancel.

### 14.3 The rule that the dialog makes

| Tick | Element |
|---|---|
| "From" | `0x00CB`, with the sender |
| "Sent to" and a recipient | `0x00CC`, with that recipient |
| "Sent to" and "me only" | `0x00C9` ("sent only to me") |
| "Subject contains" | `0x00CD`, with the text of the box |
| "Display in the New Item Alert window" | `0x0130`. The alert's text is the rule's name. |
| "Play a selected sound" | `0x0136`, and `0x00EF` ("on this computer only") |
| "Move the item to folder" | `0x012C`, and a second element that depends on the version |

**The second element of a move.** Outlook 2003 and 2007 add `0x00EF` for a folder in a Personal Folders file. Outlook 2010 and later add `0x0142` ("stop processing more rules") instead.

**The name** is the first of these that is ticked: the sender, the recipient, the subject. With "me only" it is "sent only to me". A name that another rule has gets a number, as in [§14.1](#141-the-wizard).

**After OK** the rule is at the top of the list, saved and uploaded. A second dialog, "Success", says "The rule "Bob Jones" has been created." It has the box "Run this rule now on messages already in the current folder". With that ticked, OK runs the rule on the folder.

A sound rule, or a move rule in Outlook 2003, may never run if it is the first thing for which Outlook needs this computer's ID ([Outlook bugs §90](OutlookBugs.md#90-create-rule-can-make-a-rule-that-never-runs)).

### 14.4 A message that isn't sent yet

For a draft, the dialog makes a rule for messages *from* its recipients. The parts that differ:

| Part | What it shows |
|---|---|
| "From" | A list of the recipients without the groups, and then "Any one of the recipients listed" |
| "Subject contains *subject*" | The subject can't be changed here |
| "Sent to" | Isn't there |

* "Any one of the recipients listed" makes one condition with all of them, and the rule is named after them, for example "Kim Ellis or Zoë Ångström".
* "From" is greyed out when all the recipients are groups. "Subject contains" is greyed out when there is no subject.
* When both would be greyed out, the dialog doesn't open, and the command gets this text to show: "To create a rule from this message, you must add a subject or at least one individual recipient. The rule can't be based on a message sent only to a public group." Outlook 2003 and 2007 say "distribution list" there.
* The "Success" dialog has no box for running the rule.

### 14.5 Before the dialog, and errors

These checks come before the dialog, or before Outlook 2002's wizard:

| Case | What Outlook does |
|---|---|
| Another computer has uploaded rules since | Asks which rules to keep ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)). After Client or Server it goes on. After Cancel it doesn't open. |
| Outlook works offline with an Exchange mailbox | Shows the message below, and doesn't open. |
| The item is from an RSS Feed (Outlook 2007 and later) | Asks the question about RSS Feeds ([§3](#outlook-2007)). The dialog opens after Yes and after No. |

The message about working offline:

| Versions | Text |
|---|---|
| Outlook 2002 | "You are currently working offline. To use this command you must restart Outlook and choose to connect to the Exchange server." |
| Outlook 2003 | "You are currently working offline. To use this command, you must go online and connect to the Microsoft Exchange Server." |
| Outlook 2007 and later | "You are currently working offline. To use this command, you must go online and connect to Microsoft Exchange." |

**A server without room** for the rule: Outlook makes the rule, turns it off and says so. Earlier versions leave it on ([§9](#9-create-rule-in-outlook-97)).

* Outlook 2002 and 2003: "One or more rules could not be uploaded to Exchange server and have been deactivated. This could be because some of the parameters are not supported or there is insufficient space to store all of your rules."
* Outlook 2007 and later: "One or more rules cannot be uploaded to Microsoft Exchange and have been deactivated. …" Outlook 2007 and 2010 show it twice, the second time for their own rule "Clear categories on mail (recommended)".

"Success" still says that the rule has been created.

### 14.6 Always Move Messages

Outlook 2010 and later can make a rule from the Rules menu without the wizard or the Create Rule dialog. For the selected message, the menu has "Always Move Messages From: *name*" and a "To" command for each recipient, also those on the Cc line.

Each command asks for a folder in a dialog titled "Rules and Alerts", where the Inbox is selected. Cancel makes no rule. After OK, Outlook saves the rule and uploads it if there is an Exchange mailbox. The rule comes first in the list, is turned on and has these parts:

| Part | What it is |
|---|---|
| Name | The person's name, for example "Bob Jones" |
| Condition | [`0x00CB`](Elements/0x00CB.md) for "From" or [`0x00CC`](Elements/0x00CC.md) for "To", with the person |
| Actions | [`0x012C`](Elements/0x012C.md) with the folder, and [`0x0142`](Elements/0x0142.md) "stop processing more rules" |

It differs from the Organize pane's rule ([§12.15](#1215-rules-made-on-the-organize-pane)) in these ways:

* The rule runs at once on every message in the folder that is shown. Outlook doesn't ask first.
* Outlook doesn't look for a rule that the person already has. A second one is named "Bob Jones (1)", even when it moves to the same folder.
* It has "stop processing more rules".

When the rules are from an earlier program, Outlook asks before the folder dialog whether to upgrade them ([Rules §9.3](Rules.md#93-upgrading-rules)). No makes the new rule and leaves the others as they are, and Cancel makes no rule.

The commands were run in every version from Outlook 2010 to Microsoft 365. The menu itself wasn't shown. "Always Move Messages in This Conversation" is another command, and it wasn't checked.
