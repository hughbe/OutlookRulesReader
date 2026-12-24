# ImportanceParameter

ImportanceParameter holds low, normal or high importance.

| | |
|---|---|
| Used by | [`0x00D2`](../Elements/0x00D2.md) ("marked as *importance*"), [`0x0137`](../Elements/0x0137.md) ("mark it as *importance*") and `0x01FE` ("except if it is marked as *importance*") |
| Fields after Reserved | `u32` |
| In this library | `ImportanceParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Importance | 4 | A value of `PR_IMPORTANCE` (`0x00170003`): `0` is low, `1` normal and `2` high. |

Outlook 2003 and later tell the action `0x0137` ("mark it as *importance*") apart from the importance conditions in memory. Nothing about that is written, so the layout is the same ([Decompilation §2.9](../Decompilation.md#29-parameters)).

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00D2`](../Elements/0x00D2.md#samples) and [`0x0137`](../Elements/0x0137.md#samples).

## In the Rules Wizard

The wizard fills it in from the Importance dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Importance dialog (2312) fills it in ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | High importance is stored as `2` and shown as "high importance" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The Importance dialog (2312) fills it in ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–Microsoft 365 | Read the code | The dialog offers low, normal and high importance. Its label is "Specify the importance to set:" for the action "mark it as *importance*" (`0x0137`) and "Specify the importance to look for:" for the condition and exception. |

Outlook 2013–2024 and Microsoft 365 don't offer the action for some stores ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)).

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§7.2](../Decompilation.md#72-definitions-and-parameters).
