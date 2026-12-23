# Parameters

There is one page for each kind of parameter that Outlook keeps apart. Several elements can use the same kind, so each page lists the elements that use it. Some kinds have the same layout. WordParameter, CategoryParameter, SendersListParameter, AlertParameter, TemplateParameter, MessageParameter, SoundParameter, ApplicationParameter and StringParameter are each one String. Every page has the same sections, in this order:

1. **A summary table:** the elements that use it, its fields after Reserved, and its name in this library.
2. **Layout:** its fields after the Reserved field ([Rules §8](../Rules.md#8-parameters)), and what the values mean.
3. **Versions:** the format each version writes, its strings, and how the layout is known in each version.
4. **In the Rules Wizard:** how each version fills it in.
5. **Evidence:** the sections of the [decompilation notes](../Decompilation.md) behind the page.

Pages with more to say about the values add sections of their own after Layout. As on the element pages, the Versions and Rules Wizard tables have one row for each version, every version appears exactly once, and the Checked column says how each row is known ([Rules §1.5](../Rules.md#15-conventions)). Rows are filled in as on the [element pages](../Elements/README.md).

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
| [FlagColorParameter](FlagColorParameter.md) | `u32` | coloured flag |
