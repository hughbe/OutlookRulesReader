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

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97 and 98 are listed on [`0x0131`](../Elements/0x0131.md#samples) and [`0x00D0`](../Elements/0x00D0.md#samples), and Outlook 2007's on [`0x00D0`](../Elements/0x00D0.md#samples).

In Outlook 97 the action's parameter has kind `0x0C` and the condition's `0x11`, with the same layout ([Decompilation §3.2](../Decompilation.md#32-parameter-classes)).

## In the Rules Wizard

The wizard fills it in from the Flag Message dialog (2316) for the action, and the Flagged Message dialog (2307) for the condition.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Flag Message dialog takes a flag, and "By" a number of days. The Flagged Message dialog takes a flag from a list that starts with "Any" ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | The dialogs take the same values. The description shows the action's as in "Follow up within 3 days" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The Flag Message dialog takes the flag and the "by" days, and the Flagged Message dialog takes the flag ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The action's dialog takes a flag text, chosen from ten or typed, and a number of days from 0 to 365. The condition's takes the text alone, and starts at "Any". |
| Outlook 2007–2010 | Read the code | Like Outlook 2003. The list of texts starts at "Follow up". |
| Outlook 2013–Microsoft 365 | Read the code | Both dialogs are still there, unchanged. The Flag Message dialog is the same as Outlook 2010's, byte for byte ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version), [Decompilation §22.13](../Decompilation.md#2213-points-in-one-version)). |

**The ten texts** in Outlook 2003 are "Call", "Do not Forward", "Follow up", "For Your Information", "Forward", "No Response Necessary", "Read", "Reply", "Reply to All" and "Review".

**Refused values** in the action's dialog:

| Value | Version | Message |
|---|---|---|
| An empty text | Outlook 2003 | "The message flag must have a description. Please click a description or type your own text in the Flag box." |
| An empty text | Outlook 2007–2010 | "The message flag must have a description. Click a description or type your own text in the Flag box." |
| A wrong number of days | Outlook 2007–2010 | "Enter a whole number between 0 and 365." |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes).
