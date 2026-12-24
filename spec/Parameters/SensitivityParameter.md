# SensitivityParameter

SensitivityParameter holds a sensitivity: normal, personal, private or confidential.

| | |
|---|---|
| Used by | [`0x00D3`](../Elements/0x00D3.md) ("marked as *sensitivity*"), [`0x0138`](../Elements/0x0138.md) ("mark it as *sensitivity*") and `0x01FF` ("except if it is marked as *sensitivity*") |
| Fields after Reserved | `u32` |
| In this library | `SensitivityParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Sensitivity | 4 | A value of `PR_SENSITIVITY` (`0x00360003`): `0` is normal, `1` personal, `2` private and `3` confidential. |

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00D3`](../Elements/0x00D3.md#samples), and more from Outlook 97 on [`0x0138`](../Elements/0x0138.md#samples).

## In the Rules Wizard

The wizard fills it in from the Sensitivity dialog (2314).

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The dialog fills it in ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98–2000 | Ran it | Confidential is stored as `3` and shown as "confidential" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002 | Read the code | The dialog fills it in ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The dialog offers the sensitivity values. |
| Outlook 2007–Microsoft 365 | Read the code | Like Outlook 2003. The dialog's label is "Specify the sensitivity to look for:". |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
