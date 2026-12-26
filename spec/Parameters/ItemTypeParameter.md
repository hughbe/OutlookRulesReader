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

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Every rule has one, and so does every sample.

## In the Rules Wizard

The wizard set it to `1`, "message", in every rule made in Outlook 97, 98 and 2000. From Outlook 2003, "message" is the only item type that the elements allow.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Loading and saving keep any value, but Modify saves `1`, whatever was read ([Rules Wizard §7](../RulesWizard.md#7-modifying-a-rule-in-outlook-97)). Only Finish reads the value's text, "message", to check that every value is set. |
| Outlook 98 | Ran it | Every rule the wizard made has `1`, and no rule description shows it ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). The elements' item-type masks are `7`, `5` or `1`. |
| Outlook 2000 | Ran it | Every rule the wizard made has `1`. The elements' item-type masks are the same as Outlook 98's. |
| Outlook 2002 | Ran it | The elements' item-type masks are the same as Outlook 98's. |
| Outlook 2003–Microsoft 365 | Ran it | Every element's item-type mask is `1` or `0`, and only `0x1` of the value counts, so "message" is the only item type left ([Decompilation §2.9](../Decompilation.md#29-parameters)). |

**The other bits.** Outlook 97–2002 also copy `0x2` and `0x4` of the value to the rule's mask, and the masks `7` and `5` have them, but no version has a name for those kinds of item ([Rules Wizard §1.2](../RulesWizard.md#12-the-masks)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§3.1](../Decompilation.md#31-element-definitions), [§22.51](../Decompilation.md#2251-the-element-definitions).
