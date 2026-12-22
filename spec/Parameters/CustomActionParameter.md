# CustomActionParameter

CustomActionParameter holds four strings.

| | |
|---|---|
| Used by | [`0x013F`](../Elements/0x013F.md) ("perform *a custom action*") |
| Fields after Reserved | four Strings |
| In this library | `CustomActionParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Location | variable | String. The DLL implementing the action. |
| Name | variable | String. |
| Options | variable | String. |
| Value | variable | String. |

Outlook 97's dialog lists the custom actions registered on the computer, and choosing one sets Name to the action's name and Location to its registry data as it is, for example `4.0;C:\TOOLS\ARCH.DLL;3`. Options and Value stay empty, and Finish accepts them so. The dialog's Change button asks the action's DLL for them: Options is the command the action gets when it runs, and Value is the display name shown in the rule's description ([0x013F: The custom action interface](../Elements/0x013F.md#the-custom-action-interface)). Each is up to 255 characters.

Outlook 2013–2024 still read and write this layout, but no longer run the action ([Rules §7.4](../Rules.md#74-actions)).

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x013F`](../Elements/0x013F.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 2000's code keeps every older layout as Outlook 98 had it ([Decompilation §5](../Decompilation.md#5-outlook-2000)). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x013F`](../Elements/0x013F.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). Outlook no longer runs the action ([`0x013F`](../Elements/0x013F.md#running)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the "Select Custom Action" dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The "Select Custom Action" dialog (2309) lists the actions installed on this computer. Choosing one sets Name and Location, and its Change button lets the action fill in Options and Value ([`0x013F`](../Elements/0x013F.md#the-custom-action-interface)) ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | "Select Custom Action" offered Microsoft's AdContac action, stored with the name `AddSenderToContacts` and shown as "perform AddSenderToContacts" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | The "Select Custom Action" dialog took Microsoft's AdContac action, shown as "perform AddSenderToContacts" ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The "Select Custom Action" dialog (2309), with the action and "Action value" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | A dialog lists the custom actions that are installed, and a button lets the action's own DLL set the action value. Choosing another action clears the value. Cancel puts back what the parameter had ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The "Select Custom Action" dialog lists the custom actions that are installed, and its Change button lets the action's own DLL set the action value. Choosing another action clears the value. Cancel puts back what the parameter had ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The "Select Custom Action" dialog (2309) is still there ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2013 | Read the code | The dialog is gone, with the action ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2016–Microsoft 365 | Read the code | No change from Outlook 2013 ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
