# RetentionPolicyParameter

RetentionPolicyParameter holds the GUID and the name of an Exchange retention policy.

| | |
|---|---|
| Used by | [`0x0153`](../Elements/0x0153.md) ("apply retention policy: *retention policy*") |
| Fields after Reserved | GUID, String |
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
| Name | variable | String. The policy's name. |

The policy's retention period isn't written, because Outlook takes it from the policy. Outlook 2016 and later look the policy up by its GUID when they load a rule. Outlook 2010 and 2013 as first released don't, and Outlook 2010's later updates do (14.0.7261.5000 was run). What the action does is in [`0x0153`](../Elements/0x0153.md#running).

## Versions

Outlook 2010 added it, and every version since has this layout. Its string is ANSI below version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). Outlook writes the element only at `0x140000` and above, so only a file from another program can have the ANSI form. Outlook reads that too. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2007 | Not in this version | |
| Outlook 2010 | Ran it | Its own load and save functions read and write this layout, in files made with this library. |
| Outlook 2013–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The runs of Outlook 2013 and later are in [Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs). Their rules code also used the policy ([§18](../Decompilation.md#18-running-rules-on-messages-in-outlook-2002-to-microsoft-365), [§19](../Decompilation.md#19-server-rules-in-outlook-2002-to-microsoft-365)).

## In the Rules Wizard

The policies come from Outlook's retention dialogs, outside the wizard.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2007 | Not in this version | |
| Outlook 2010 | Read the code | The rule's text is "apply retention policy: %s", with the placeholder "retention policy". The dialogs "Retention Policies" (3663) and "Add or Remove Retention Policies" (1361) are new ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013–Microsoft 365 | Read the code | The retention dialogs are unchanged ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§9.2](../Decompilation.md#92-definitions-and-parameters), [§9.4](../Decompilation.md#94-running-client-rules), [§10.2](../Decompilation.md#102-definitions-and-parameters).
