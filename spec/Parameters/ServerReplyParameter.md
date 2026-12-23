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

Outlook 2000 added it, and the layout is the same in every version since. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–98 | Not in this version | — | — |  |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), stamped 980413, which this library reads and writes back byte for byte ([Decompilation §5.3](../Decompilation.md#53-running-rules-and-the-exchange-server)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The user writes the reply in a message window. Outlook 2000 stores the reply as an associated message in the Inbox, and puts its entry ID and subject in the parameter.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–98 | Not in this version |  |
| Outlook 2000 | Ran it | Clicking the underlined words of `0x0146` opens a message window, where the user writes the reply. Closing it and answering Yes to "Do you want to save changes?" stored a 70-byte MessageEntryID and the reply's subject, "Away", as Name ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | Outlook creates a message in the Inbox and opens it for the user to write the reply, or opens the one the rule already has. After it is saved, the parameter gets its entry ID, and its subject as Name, or "[No Subject]" when it is empty. Closing a new one without saving deletes the message and clears the value. Closing one the rule already had without saving changes nothing ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003–Microsoft 365 | Read the code | Outlook creates a hidden message of class `IPM.Note.Rules.ReplyTemplate.Microsoft` in the Inbox and opens it for editing. If the rule already has a message, Outlook opens that one, and clears the value if it can't. The parameter stores the message's entry ID and subject, or "[No Subject]" if the subject is empty. Closing a new message without saving it deletes it and clears the value. Closing one the rule already had without saving it changes nothing ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element), [§8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§5.3](../Decompilation.md#53-running-rules-and-the-exchange-server).
