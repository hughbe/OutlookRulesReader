# RetentionPolicyParameter

RetentionPolicyParameter holds a GUID and a name.

| | |
|---|---|
| Used by | [`0x0153`](../Elements/0x0153.md) ("apply retention policy: *retention policy*") |
| Fields after Reserved | GUID, StringW |
| In this library | `RetentionPolicyParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| PolicyId | 16 | GUID of the retention tag. |
| Name | variable | StringW. |

New in Outlook 2010. Outlook writes Reserved, the 16-byte GUID and then Name as a String (so String8 below version 1000000, though `0x0153` itself needs `0x140000`). The policy's retention period isn't written: Outlook takes it from the policy. The UI text is "apply retention policy: %s", with the placeholder "retention policy". Outlook 2010's later updates also look the policy up by its GUID when loading. Outlook 2013–2024 are the same as Outlook 2010. What the action does is in [`0x0153`](../Elements/0x0153.md#running).

## Versions

Outlook 2010 added it, and the layout is the same in every version since. Its string is UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2007 | Not in this version | — | — |  |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | Reads and writes this layout, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The policies come from Outlook's retention dialogs, outside the wizard.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2007 | Not in this version |  |
| Outlook 2010 | Read the code | The rule's parameter text is "retention policy". The new dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361) are used outside the Rules Wizard ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013 | Read the code | The retention dialogs (3663, 1361) are unchanged ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2016–2019 | Read the code | No change from Outlook 2013 ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2021–Microsoft 365 | Read the code | No change from Outlook 2019: every rules dialog is byte for byte the same ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§9.4](../Decompilation.md#94-running-client-rules), [§10.2](../Decompilation.md#102-definitions-and-parameters).
