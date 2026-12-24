# Parameters

There is one page for each kind of parameter that Outlook keeps apart. Several elements can use the same kind, so each page lists the elements that use it.

Some kinds have the same layout. AlertParameter, ApplicationParameter, CategoryParameter, MessageParameter, SendersListParameter, SoundParameter, StringParameter, TemplateParameter and WordParameter are each one String.

Every page has the same sections, in this order:

1. **A summary table:** the elements that use it, its fields after Reserved, and its name in this library.
2. **Layout:** its fields after the Reserved field ([Rules §8](../Rules.md#8-parameters)), and what the values mean.
3. **Versions:** the versions that have the layout, how its strings are written, and how that is known.
4. **In the Rules Wizard:** how each version fills it in.
5. **Evidence:** the sections of the [decompilation notes](../Decompilation.md) behind the page.

Pages with more to say about the values add sections of their own after Layout. The tables of versions are filled in as on the [element pages](../Elements/README.md). Every version appears exactly once, and the Checked column says how each row is known ([Rules §1.5](../Rules.md#15-conventions)).

| Parameter | Fields after Reserved | Used by |
|---|---|---|
| [EventParameter](EventParameter.md) | Flags | "apply this rule *after the message arrives*" |
| [ItemTypeParameter](ItemTypeParameter.md) | ItemTypes | "for each *message*" |
| [WordParameter](WordParameter.md) | String | the word conditions and exceptions |
| [AddressParameter](AddressParameter.md) | address list, MatchAny, IsCc | "from", "sent to", forward, Cc and redirect |
| [ImportanceParameter](ImportanceParameter.md) | `u32` | importance |
| [SensitivityParameter](SensitivityParameter.md) | `u32` | sensitivity |
| [CategoryParameter](CategoryParameter.md) | String | categories |
| [FormParameter](FormParameter.md) | String, document properties, message classes | "with *selected properties* of documents or forms" |
| [SizeParameter](SizeParameter.md) | two `u32` | size |
| [TimeParameter](TimeParameter.md) | two flags and dates | date span |
| [FormTypeParameter](FormTypeParameter.md) | String, String8 | form, InfoPath form type |
| [SendersListParameter](SendersListParameter.md) | String | the junk-mail lists |
| [RelevanceRangeParameter](RelevanceRangeParameter.md) | two `u32` | relevance range |
| [AccountParameter](AccountParameter.md) | String, String8 | account |
| [ProfileStampParameter](ProfileStampParameter.md) | GUID | "on this computer only" |
| [AddressBookParameter](AddressBookParameter.md) | entry ID, String | address book |
| [AlertParameter](AlertParameter.md) | String | Alert E-mail |
| [FolderParameter](FolderParameter.md) | two entry IDs, String, `u32` | move or copy to a folder |
| [TemplateParameter](TemplateParameter.md) | String | reply template |
| [SoundParameter](SoundParameter.md) | String | sound |
| [ApplicationParameter](ApplicationParameter.md) | String | application |
| [StringParameter](StringParameter.md) | String | RSS feed name, hidden server reply |
| [MessageParameter](MessageParameter.md) | String | alert message |
| [FlagParameter](FlagParameter.md) | Days, String, IsCondition | "flag message for *action in a number of days*" and "flagged for *action*" |
| [DeferParameter](DeferParameter.md) | `u32` | defer delivery |
| [CustomActionParameter](CustomActionParameter.md) | four Strings | custom action |
| [RelevanceParameter](RelevanceParameter.md) | `u32` | add to relevance |
| [ServerReplyParameter](ServerReplyParameter.md) | entry ID, String | server reply |
| [ScriptParameter](ScriptParameter.md) | two Strings | run a script |
| [FlagForFollowUpParameter](FlagForFollowUpParameter.md) | `u32`, StringW | follow-up flag |
| [RetentionPolicyParameter](RetentionPolicyParameter.md) | GUID, StringW | retention policy |
| [FlagColorParameter](FlagColorParameter.md) | `u32` | colored flag |

## How the versions were checked

This table gives the format each version writes, and the evidence for the tables on the parameter pages. A page names other evidence only where it has some.

| Version | Format it writes | Strings | Its code run on rules files | Layouts in its code | Its dialogs |
|---|---|---|---|---|---|
| Outlook 97 | Exports: no version stamp (G0). Its own copy: 970102 (G1) | ANSI | [§3.6](../Decompilation.md#36-checked-by-running-it) | [§3.2](../Decompilation.md#32-parameter-classes) | [Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97) |
| Outlook 98 | 970812 (G1) | ANSI | [§4.5](../Decompilation.md#45-checked-by-running-it) | [§2.9](../Decompilation.md#29-parameters) | [Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule) |
| Outlook 2000 | 970812 or 980413 (G1) | ANSI | [§5.2](../Decompilation.md#52-checked-by-running-it) | [§5](../Decompilation.md#5-outlook-2000) | [Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule) |
| Outlook 2002 | 1000000 (G2) | UTF-16 | [§6.7](../Decompilation.md#67-running-its-load-and-save-functions) | [§6.2](../Decompilation.md#62-definitions-and-parameters) | [§6.5](../Decompilation.md#65-rules-wizard-ui) |
| Outlook 2003 | 1100000 (G2) | UTF-16 | [§7.10](../Decompilation.md#710-running-its-load-and-save-functions) | [§7.2](../Decompilation.md#72-definitions-and-parameters) | [§7.11](../Decompilation.md#711-evidence-for-each-element) |
| Outlook 2007 | 1200000 (G2) | UTF-16 | [§8.9](../Decompilation.md#89-running-its-load-and-save-functions) | [§8.3](../Decompilation.md#83-definitions-and-parameters) | [§8.10](../Decompilation.md#810-evidence-for-each-element) |
| Outlook 2010 | `0x140000` (G2) | UTF-16 | [§9.8](../Decompilation.md#98-running-its-load-and-save-functions) | [§9.2](../Decompilation.md#92-definitions-and-parameters) | [§9.9](../Decompilation.md#99-evidence-for-each-element) |
| Outlook 2013 | `0x140000` (G2) | UTF-16 | [§10.8](../Decompilation.md#108-running-its-load-and-save-functions) | [§10.2](../Decompilation.md#102-definitions-and-parameters) | [§10.9](../Decompilation.md#109-evidence-for-each-element) |
| Outlook 2016 | `0x140000` (G2) | UTF-16 | [§11.9](../Decompilation.md#119-running-its-load-and-save-functions) | [§11.2](../Decompilation.md#112-definitions-and-parameters) | [§11.10](../Decompilation.md#1110-evidence-for-each-element) |
| Outlook 2019 | `0x140000` (G2) | UTF-16 | [§12.9](../Decompilation.md#129-running-its-load-and-save-functions) | [§12.3](../Decompilation.md#123-definitions-and-parameters) | [§12.10](../Decompilation.md#1210-evidence-for-each-element) |
| Outlook 2021 | `0x140000` (G2) | UTF-16 | [§13.9](../Decompilation.md#139-running-its-load-and-save-functions) | [§13.3](../Decompilation.md#133-definitions-and-parameters) | [§13.10](../Decompilation.md#1310-evidence-for-each-element) |
| Outlook 2024 | `0x140000` (G2) | UTF-16 | [§14.9](../Decompilation.md#149-running-its-load-and-save-functions) | [§14.3](../Decompilation.md#143-definitions-and-parameters) | [§14.10](../Decompilation.md#1410-evidence-for-each-element) |
| Microsoft 365 | `0x140000` (G2) | UTF-16 | [§15.9](../Decompilation.md#159-running-its-load-and-save-functions) | [§15.3](../Decompilation.md#153-definitions-and-parameters) | [§15.10](../Decompilation.md#1510-evidence-for-each-element) |

Section numbers with no page name are in the [decompilation notes](../Decompilation.md). The String8 parameters are ANSI in every format.

**Running its code on rules files** was done in three ways:

* **Outlook 97** read every Outlook 97 sample and wrote it back byte for byte.
* **Outlook 98 and 2000** were run to make a corpus of files each ([Outlook 98's](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md), [Outlook 2000's](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)). This library reads those files and writes them back byte for byte.
* **Outlook 2002–2024 and Microsoft 365** each ran their own load and save functions on the samples.

Some elements have no sample from some versions. Those versions were given files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags)), and the parameter's page says so.

**Reading its code.** Outlook 2003 keeps every older layout. In Outlook 2010–2024 the fields were compared one by one ([Rules §8](../Rules.md#8-parameters)). They weren't in Microsoft 365, which defines the same parameters as Outlook 2024.
