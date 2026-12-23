# FlagParameter

FlagParameter holds a flag's text and the number of days it is due in. The flag action and the "flagged for" condition share it, and IsCondition says which of them it belongs to.

| | |
|---|---|
| Used by | [`0x0131`](../Elements/0x0131.md) ("flag message for *action in a number of days*"), [`0x00D0`](../Elements/0x00D0.md) ("flagged for *action*") and `0x01FC` ("except if it is flagged for *action*") |
| Fields after Reserved | Days, String, IsCondition |
| In this library | `FlagParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Days | 4 | For the action, the flag is due in this many days, shown as "*action* within *days* days". The condition doesn't use it, and it is always `0` there. |
| Action | variable | String. The flag's text in Outlook's language, for example `Follow up`, `Forward`, `Do not Forward` or `Any`. Outlook offers "Any" only when IsCondition is set. |
| IsCondition | 4 | `1` for `0x00D0` and `0x01FC`, and `0` for `0x0131`. With `1`, Outlook shows "*action*" instead of "*action* within *days* days". |

Every version sets IsCondition to `1` for the condition and leaves it `0` for the action. Outlook 2007–2024 and Microsoft 365 offer `0x0131` only for rules on sent messages ([`0x0131`](../Elements/0x0131.md#in-the-rules-wizard)).

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). The action's parameter has kind `0x0C` there and the condition's `0x11`, with the same layout ([Decompilation §3.2](../Decompilation.md#32-parameter-classes)). Samples: [`0x0131`](../Elements/0x0131.md#samples), [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x0131`](../Elements/0x0131.md#samples), [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00D0`](../Elements/0x00D0.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Flag Message dialog for the action, and the Flagged Message dialog for the condition.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Flag Message dialog (2316) takes a flag, and "By" a number of days. The Flagged Message dialog (2307) takes a flag from a list that starts with "Any" ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | "flagged for" took "Any", and "flag message for" took "Follow up" and 3 days, shown as "Follow up within 3 days" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | The Flag Message dialog (2316) takes the flag and the "by" days, and the Flagged Message dialog (2307) takes the flag ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | For the action `0x0131`, the dialog takes a flag text and a number of days from 0 to 365. The text is one of ten in a list ("Call", "Do not Forward", "Follow up", "For Your Information", "Forward", "No Response Necessary", "Read", "Reply", "Reply to All" and "Review") or is typed. An empty text is refused with "The message flag must have a description. Please click a description or type your own text in the Flag box." The condition `0x00D0` has a dialog for the text alone, which starts at "Any" ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–2010 | Read the code | For the action `0x0131`, the dialog takes a flag text and a number of days from 0 to 365. The text is one of ten in a list, which starts at "Follow up", or is typed. An empty text is refused with "The message flag must have a description. Click a description or type your own text in the Flag box.", and a wrong number of days with "Enter a whole number between 0 and 365." The condition `0x00D0` has a dialog for the text alone, which starts at "Any" ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013–Microsoft 365 | Read the code | The Flagged Message dialog (2307) is still there, unchanged. In Outlook 2021 and later it is the same as Outlook 2019's, byte for byte ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). The Flag Message dialog (2316) is the same as Outlook 2010's, byte for byte ([Decompilation §22.13](../Decompilation.md#2213-points-in-one-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes).
