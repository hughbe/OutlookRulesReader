# Parameters

One page for each parameter layout. A layout can serve several elements, so each page lists the elements that use it. Each page gives the layout after the Reserved field ([Rules §8](../Rules.md#8-parameters)), what the values mean, how the versions differ, and the evidence.

| Parameter | Fields after Reserved | Used by |
|---|---|---|
| [EventParameter](EventParameter.md) | Flags | "apply this rule *after the message arrives*" |
| [ItemTypeParameter](ItemTypeParameter.md) | ItemTypes | "for each *message*" |
| [WordParameter](WordParameter.md) | String | the word conditions and exceptions |
| [AddressParameter](AddressParameter.md) | address list, MatchAny, IsCc | "from", "sent to", forward, Cc and redirect |
| [FlaggedForActionParameter](FlaggedForActionParameter.md) | Days, String, IsCondition | "flagged for *action*" |
| [ImportanceParameter](ImportanceParameter.md) | `u32` | importance |
| [SensitivityParameter](SensitivityParameter.md) | `u32` | sensitivity |
| [CategoryParameter](CategoryParameter.md) | String | categories |
| [FormParameter](FormParameter.md) | String, document properties, message classes | "with *selected properties* of documents or forms" |
| [SizeParameter](SizeParameter.md) | two `u32` | size |
| [TimeParameter](TimeParameter.md) | two flags and dates | date span |
| [FormTypeParameter](FormTypeParameter.md) | String, String8 | form, InfoPath form type |
| [SendersListParameter](SendersListParameter.md) | String8 | the junk-mail lists |
| [RelevanceRangeParameter](RelevanceRangeParameter.md) | two `u32` | relevance range |
| [AccountParameter](AccountParameter.md) | String, String8 | account |
| [ProfileStampParameter](ProfileStampParameter.md) | GUID | "on this computer only" |
| [AddressBookParameter](AddressBookParameter.md) | entry ID, String | address book |
| [AlertParameter](AlertParameter.md) | String | Alert E-mail |
| [FolderParameter](FolderParameter.md) | two entry IDs, String, `u32` | move or copy to a folder |
| [PathParameter / MessageParameter](PathParameter.md) | String | template, alert message, sound, application |
| [FlagParameter](FlagParameter.md) | Days, String, IsCondition | "flag message for *action in a number of days*" |
| [DeferParameter](DeferParameter.md) | `u32` | defer delivery |
| [CustomActionParameter](CustomActionParameter.md) | four Strings | custom action |
| [RelevanceParameter](RelevanceParameter.md) | `u32` | add to relevance |
| [ServerReplyParameter](ServerReplyParameter.md) | entry ID, String | server reply |
| [ScriptParameter](ScriptParameter.md) | two Strings | run a script |
| [FlagForFollowUpParameter](FlagForFollowUpParameter.md) | `u32`, StringW | follow-up flag |
| [RetentionPolicyParameter](RetentionPolicyParameter.md) | GUID, StringW | retention policy |
| [FlagColorParameter](FlagColorParameter.md) | `u32` | coloured flag |
