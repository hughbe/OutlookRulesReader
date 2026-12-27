# ServerReplyParameter

ServerReplyParameter holds the entry ID and the name of a reply message that is stored in the mailbox.

| | |
|---|---|
| Used by | [`0x0146`](../Elements/0x0146.md) ("have server reply using *a specific message*") |
| Fields after Reserved | entry ID, String |
| In this library | `ServerReplyParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| MessageEntryID | variable | Counted entry ID of the reply message. |
| Name | variable | String. The reply message's subject. |

The action is sent to the Exchange server ([Server rules §3](../ServerRules.md#3-server-forms-of-elements)). When Outlook runs it itself, it replies as it does for "reply using *a specific template*" (`0x012F`) ([`0x0146`](../Elements/0x0146.md#running)).

## Versions

Outlook 2000 added it, and every version since has this layout. Its strings are ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Wrote files with this layout, stamped 980413, when it was run. This library reads them and writes them back byte for byte ([Decompilation §5.3](../Decompilation.md#53-running-rules-and-the-exchange-server)). |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

## In the Rules Wizard

The user writes the reply in a message window. Outlook keeps it as a hidden (associated) message in the Inbox, with the class `IPM.Note.Rules.ReplyTemplate.Microsoft`. It puts the message's entry ID and subject in the parameter.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Clicking the underlined words of `0x0146` opens the window, and closing it asks "Do you want to save changes?" if something was written ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). The entry ID has 70 bytes in an Exchange mailbox. |
| Outlook 2002–Microsoft 365 | Ran it | The same as Outlook 2000. The message window itself wasn't run. |

What happens to the reply when the window closes is the same in every version:

| The rule's reply | The user saves it | The user closes it without saving |
|---|---|---|
| A new message | The parameter gets its entry ID and subject | The message is deleted or never made, and the value stays unset |
| The message the rule already has | Name becomes the new subject | Nothing changes |

**No subject.** Name is "[No Subject]" when the reply has no subject.

**A message that can't be opened.** When the rule's own message is gone, Outlook 2000 shows the value as one that isn't set. A click opens a new message, and OK in the rules window asks for the value. Outlook 2002 and later say "The message you specified cannot be found." and clear the value. Outlook 2010 and later do this only in the user's own Exchange mailbox. In any other store the value stays, and Outlook says "You don't have appropriate permission to perform this operation."

All of this is tested ([Decompilation §22.113](../Decompilation.md#22113-writing-the-reply-for-the-server)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§5.3](../Decompilation.md#53-running-rules-and-the-exchange-server), [§22.113](../Decompilation.md#22113-writing-the-reply-for-the-server).
