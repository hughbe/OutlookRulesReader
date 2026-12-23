# ItemTypeParameter

ItemTypeParameter holds flags for the kinds of item the rule applies to.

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
| ItemTypes | 4 | A bitmask of the kinds of item the rule applies to. Outlook 97 defines only `0x1` = "message", which is also the default, and never shows it ([0x0064](../Elements/0x0064.md#in-the-rules-wizard)). When running rules, it treats this element as always matching. Always `1` (278 of 278). |

Outlook 98–2024 read and write this parameter the same way, and every sample uses `1`. In Outlook 98–2002 the element definitions' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type ever uses. From Outlook 2003 every mask is `1` (or `0`), so "message" is the only item type left.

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

The wizard always sets it to `1`, "message".

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Loading and saving keep any value, but Modify saves `1`, whatever was read ([Rules Wizard §7](../RulesWizard.md#7-modifying-a-rule-in-outlook-97)). Its value, "message", is read only by Finish's check that every value is set. |
| Outlook 98 | Ran it | Every rule the wizard made had ItemTypes `1`, and no rule description shows it ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). The elements' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type uses. |
| Outlook 2000 | Ran it | Every rule the wizard made had ItemTypes `1`. Read from the code: the elements' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type uses. |
| Outlook 2002 | Read the code | The elements' item-type masks are `7`, `5` or `1`, reserving bits `0x2` and `0x4` that no item type uses. |
| Outlook 2003–2024 | Read the code | Every element's item-type mask is `1` or `0`, so "message" is the only item type left. |
| Microsoft 365 | Read the code | Every element's item-type mask is `1` or `0`, so "message" is the only item type left ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions).
