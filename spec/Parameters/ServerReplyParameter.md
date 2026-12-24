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

The user writes the reply in a message window. Outlook keeps it as a message in the Inbox, and puts the message's entry ID and subject in the parameter.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version | |
| Outlook 2000 | Ran it | Clicking the underlined words of `0x0146` opens the window. Closing it and answering Yes to "Do you want to save changes?" stores an associated message in the Inbox, whose entry ID has 70 bytes ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | Opens a new message, or the one the rule already has. Name is "[No Subject]" when the subject is empty. |
| Outlook 2003–Microsoft 365 | Read the code | Like Outlook 2002. The new message is hidden, with the class `IPM.Note.Rules.ReplyTemplate.Microsoft`. If the rule's own message can't be opened, the value is cleared. |

**Closing without saving**, in Outlook 2002 and later:

* A new message is deleted, and the value is cleared.
* A message the rule already had is left as it was, with the value unchanged.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§5.3](../Decompilation.md#53-running-rules-and-the-exchange-server).
