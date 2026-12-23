# DeferParameter

DeferParameter holds the number of minutes by which delivery is deferred.

| | |
|---|---|
| Used by | [`0x013E`](../Elements/0x013E.md) ("defer delivery by *a number of* minutes") |
| Fields after Reserved | `u32` |
| In this library | `DeferParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Minutes | 4 | The number of minutes. |

Outlook 97's dialog accepts only 1 to 120 minutes ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x013E`](../Elements/0x013E.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98, whose layouts its code keeps ([Decompilation §5](../Decompilation.md#5-outlook-2000), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | — | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | — | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)). It is Reserved and one number of 4 bytes ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Deferred Delivery dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Deferred Delivery dialog (2310) takes from 1 to 120 minutes ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The Deferred Delivery dialog took 30 minutes, shown as "defer delivery by 30 minutes" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | The Deferred Delivery dialog (2310) takes the minutes ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Deferred Delivery dialog takes a whole number of minutes from 1 to 120. Anything else gives "Please enter a whole number between 1 and 120." ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–2010 | Read the code | The Deferred Delivery dialog takes a whole number of minutes from 1 to 120. Anything else gives "Enter a whole number between 1 and 120." ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013–Microsoft 365 | Read the code | The Deferred Delivery dialog (2310) is still there, unchanged. In Outlook 2021 and later it is the same as Outlook 2019's, byte for byte ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
