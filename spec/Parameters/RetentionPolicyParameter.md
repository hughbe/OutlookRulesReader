# RetentionPolicyParameter

RetentionPolicyParameter holds the GUID and the name of an Exchange retention policy.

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
| PolicyId | 16 | The GUID of the policy's retention tag. |
| Name | variable | StringW. The policy's name. |

Outlook writes Name as a String, which would be String8 below version 1000000, but `0x0153` needs version `0x140000`. The policy's retention period isn't written, because Outlook takes it from the policy. Outlook 2010's later updates also look the policy up by its GUID when loading. What the action does is in [`0x0153`](../Elements/0x0153.md#running).

## Versions

Outlook 2010 added it, and the layout is the same in every version since. Its string is UTF-16 in every format that can hold it ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97–2007 | Not in this version | — | — |  |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | Outlook 2010's own load and save functions read and wrote this layout, in files made with this library ([Decompilation §2.1](../Decompilation.md#21-archive-and-object-tags)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)), and its rules code used the policy ([§18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365), [§19](../Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The policies come from Outlook's retention dialogs, outside the wizard.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2007 | Not in this version |  |
| Outlook 2010 | Read the code | The rule's text is "apply retention policy: %s", with the placeholder "retention policy". The new dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361) are used outside the Rules Wizard ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013–Microsoft 365 | Read the code | The retention dialogs (3663, 1361) are unchanged. In Outlook 2021 and later they are the same as Outlook 2019's, byte for byte ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§9.4](../Decompilation.md#94-running-client-rules), [§10.2](../Decompilation.md#102-definitions-and-parameters).
