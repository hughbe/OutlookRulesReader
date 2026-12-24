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
| Flags | 4 | When the rule runs, as a bitmask. `0x01` is "after the message arrives", `0x04` "after I send the message" and `0x08` "after the server receives the message". The rule's description joins several with " or ". |

Every rule in the samples has `0x01` or `0x04`, apart from a rule in Outlook 97's corpus that was given `0x0D`, all three bits. Outlook 97 kept that value and described the rule with all three choices ([Rules Wizard §11](../RulesWizard.md#11-how-outlook-97-describes-a-rule)).

* **Which rules run.** In every version, `0x01` matches received messages and `0x04` sent ones ([Running §1](../Running.md#1-when-rules-run)). In Outlook 97 no other bit matches, so a rule with only `0x08` never runs ([`0x0190`](../Elements/0x0190.md#running)).
* **What the wizard offers.** Outlook 98's resources still have all three choices. Outlook 2003 and later offer only "after the message arrives" and "after I send the message" ([Decompilation §2.9](../Decompilation.md#29-parameters)).

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte, and every rule has it ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Every Outlook 98 sample has it, since every rule does. |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | — | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | — | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and every sample has it, since every rule does. |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard sets it from the kind of message the rule is for.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The first page chooses received or sent messages. Choosing the other kind later empties the rule, asking first once the rule has been changed ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Modify saves `1` or `4`. With flags that have neither bit, it can open with neither kind chosen, and Finish then refuses the rule ([Rules Wizard §7](../RulesWizard.md#7-modifying-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The first page's type of rule sets the event: "Check messages when they arrive" gives `1` and "Check messages after sending" gives `4` ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98 ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002–2003 | Read the code | The first page's type of rule sets it. "Check messages when they arrive" gives `0x1` and "Check messages after sending" gives `0x4` ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui), [§7.11](../Decompilation.md#711-evidence-for-each-element)). A rule that has neither bit leaves the page's choice unset ([Outlook bugs §12](../OutlookBugs.md#12-modify-in-outlook-97-to-2003-reads-an-event-choice-it-never-set)). |
| Outlook 2007 | Read the code | The first page's type of rule sets it, with the same two choices as in Outlook 2003 ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010–Microsoft 365 | Read the code | The first page's type of rule sets it. "Apply rule on messages I receive" gives `0x1` and "Apply rule on messages I send" gives `0x4` ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element), [Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.7](../Decompilation.md#27-elements), [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions), [§7.4](../Decompilation.md#74-running-client-rules), [§9.2](../Decompilation.md#92-definitions-and-parameters).
