# ItemTypeParameter

ItemTypeParameter holds the flags for the kinds of item a rule applies to.

| | |
|---|---|
| Used by | [`0x0064`](../Elements/0x0064.md) ("for each *message*") |
| Fields after Reserved | ItemTypes |
| In this library | `ItemTypeParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| ItemTypes | 4 | A bitmask of the kinds of item the rule applies to. It is `1`, "message", in every sample. |

Outlook 97 defines only `0x1`, which is also the default, and never shows it ([`0x0064`](../Elements/0x0064.md#in-the-rules-wizard)). When it runs rules, it treats this element as always matching. No later version defines another item type ([below](#in-the-rules-wizard)).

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

The wizard set it to `1`, "message", in every rule made in Outlook 97, 98 and 2000. From Outlook 2003, "message" is the only item type that the elements allow.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Loading and saving keep any value, but Modify saves `1`, whatever was read ([Rules Wizard §7](../RulesWizard.md#7-modifying-a-rule-in-outlook-97)). Only Finish reads the value's text, "message", to check that every value is set. |
| Outlook 98 | Ran it | Every rule the wizard made had ItemTypes `1`, and no rule description shows it ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). Read from the code: the elements' item-type masks are `7`, `5` or `1`. They reserve bits `0x2` and `0x4`, which no item type uses. |
| Outlook 2000 | Ran it | Every rule the wizard made had ItemTypes `1`. Read from the code: the elements' item-type masks are the same as Outlook 98's. |
| Outlook 2002 | Read the code | The elements' item-type masks are the same as Outlook 98's. |
| Outlook 2003–Microsoft 365 | Read the code | Every element's item-type mask is `1` or `0`, so "message" is the only item type left ([Decompilation §2.9](../Decompilation.md#29-parameters), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions).
