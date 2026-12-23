# EventParameter

EventParameter holds flags for when the rule runs.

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
| Flags | 4 | When the rule runs. A bitmask; the UI joins set bits with " or ". `0x01` = after the message arrives, `0x04` = after I send the message, `0x08` = after the server receives the message. |

Observed values: `0x01` (272 rules) and `0x04` (6 rules).

What each bit means was traced only in Outlook 97. Outlook 98–2024 read and write this parameter the same way.

* Outlook 98's resources still offer all three choices, including "after the server receives the message".
* Outlook 2003–2016 offer only "after the message arrives" and "after I send the message" (Outlook 2010 and 2013 name their blank-rule templates "Apply rule on messages I receive" and "Apply rule on messages I send").
* When Outlook 2003–2016 run rules, `0x01` matches received messages and `0x04` sent ones ([Running §1](../Running.md#1-when-rules-run)).

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte, and every rule has it ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Every Outlook 98 sample has it, since every rule does. |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: every Outlook 2007 sample has it, since every rule does. |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard sets it from the kind of message the rule is for.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The first page chooses received or sent messages. Choosing the other kind later empties the rule, asking first once the rule has been changed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Modify saves `1` or `4`, and refuses flags with neither bit ([Rules Wizard §7](../RulesWizard.md#7-modifying-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The first page's type of rule sets the event: "Check messages when they arrive" gives `1` and "Check messages after sending" gives `4` ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). Its resources still offer all three choices, including "after the server receives the message". |
| Outlook 2000 | Ran it | No change from Outlook 98: the first page's type of rule sets it ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The first page's type of rule sets it: "Check messages when they arrive" gives `0x1` and "Check messages after sending" gives `0x4`. A rule that has neither bit leaves the page's choice unset ([Outlook bugs §12](../OutlookBugs.md#12-modify-in-outlook-97-to-2003-reads-an-event-choice-it-never-set)) ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003–2016 | Read the code | Offer only "after the message arrives" and "after I send the message". Outlook 2010 and 2013 name their blank-rule templates "Apply rule on messages I receive" and "Apply rule on messages I send" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2019 | Read the code | Offers only "after the message arrives" and "after I send the message". The blank-rule templates are named "Apply rule on messages I receive" and "Apply rule on messages I send" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)) ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | Offers only "after the message arrives" and "after I send the message". The blank-rule templates are named "Apply rule on messages I receive" and "Apply rule on messages I send" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)) ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | Offers only "after the message arrives" and "after I send the message". The blank-rule templates are named "Apply rule on messages I receive" and "Apply rule on messages I send" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)) ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | Offers only "after the message arrives" and "after I send the message". The blank-rule templates are named "Apply rule on messages I receive" and "Apply rule on messages I send" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)) ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions), [§7.4](../Decompilation.md#74-running-client-rules), [§9.2](../Decompilation.md#92-definitions-and-parameters).
