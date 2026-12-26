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

The wizard fills it in from the Flag Message dialog (2316) for the action, and from the Flagged Message dialog (2307) for the condition.

Both dialogs offer the same ten texts: "Call", "Do not Forward", "Follow up", "For Your Information", "Forward", "No Response Necessary", "Read", "Reply", "Reply to All" and "Review". The user can also type another one, and a space at its start is kept.

* **Flag Message** starts at "Follow up" and 1 day. "By" takes a whole number of days from 0 to 365.
* **Flagged Message** has "Any" above the ten texts. When the user empties the text, the condition counts as not set.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Ran it | An empty "By" is saved as 0 days. More than 365 days gives "Please enter a whole number between 0 and 365." |
| Outlook 2000 | Ran it | An empty "By" is refused with the same message. |
| Outlook 2002–2003 | Ran it | Like Outlook 97. |
| Outlook 2007–Microsoft 365 | Ran it | Like Outlook 97, but the message is "Enter a whole number between 0 and 365." |

An empty text in Flag Message is refused in every version: "The message flag must have a description. Please click a description or type your own text in the Flag box." From Outlook 2007 on, the second sentence starts with "Click".

A rule's description shows the action's value as in "Follow up within 3 days" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.2](../Decompilation.md#32-parameter-classes).
