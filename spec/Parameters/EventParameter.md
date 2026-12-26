# EventParameter

EventParameter holds the flags that say when a rule runs.

| | |
|---|---|
| Used by | [`0x0190`](../Elements/0x0190.md) ("apply this rule *after the message arrives*") |
| Fields after Reserved | Flags |
| In this library | `EventParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Flags | 4 | When the rule runs, as a bitmask (next table). |

| Bit | Meaning |
|---|---|
| `0x01` | "after the message arrives" |
| `0x04` | "after I send the message" |
| `0x08` | "after the server receives the message" |

Every rule in the samples has `0x01` or `0x04`. The rule's description joins several bits with " or ". A rule in Outlook 97's corpus was given `0x0D`, all three bits. Outlook 97 kept that value and described the rule with all three choices ([Rules Wizard §11](../RulesWizard.md#11-how-outlook-97-describes-a-rule)).

* **Which rules run.** In every version, `0x01` matches received messages and `0x04` sent ones ([Running §1](../Running.md#1-when-rules-run)). In Outlook 97 no other bit matches, so a rule with only `0x08` never runs ([`0x0190`](../Elements/0x0190.md#running)).
* **What the wizard offers.** Outlook 98's resources still have all three choices. Outlook 2003 and later offer only "after the message arrives" and "after I send the message" ([Decompilation §2.9](../Decompilation.md#29-parameters)).

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Every rule has one, and so does every sample.

## In the Rules Wizard

The wizard sets it from the first page's choice between received and sent messages.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The first page chooses received or sent messages. Choosing the other kind later empties the rule, asking first once the rule has been changed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | "Check messages when they arrive" gives `1` and "Check messages after sending" gives `4` ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule), [§13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–2007 | Ran it | The same two choices, which give `0x1` and `0x4`. |
| Outlook 2010–Microsoft 365 | Ran it | "Apply rule on messages I receive" gives `0x1` and "Apply rule on messages I send" gives `0x4` ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

**What Modify does with the flags.** Outlook 97–2002 save one event: `1` when the flags have `0x1`, and otherwise `4`. Outlook 2003 and later keep the flags as they were, and the wizard has no way to change them.

**A rule with neither bit.** Modify in Outlook 97–2002 leaves the first page's choice unset, and later versions can't finish such a rule ([Outlook bugs §12](../OutlookBugs.md#12-modify-in-outlook-97-to-2002-reads-an-event-choice-it-never-set)).

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions), [§7.4](../Decompilation.md#74-running-client-rules), [§9.2](../Decompilation.md#92-definitions-and-parameters).
