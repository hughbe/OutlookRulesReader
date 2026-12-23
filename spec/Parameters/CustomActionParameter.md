# CustomActionParameter

CustomActionParameter holds the DLL, the name, the command and the display text of a custom action.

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
| Location | variable | String. The registry data of the action, which names the DLL that implements it. |
| Name | variable | String. The action's name. |
| Options | variable | String. The command the action gets when it runs. |
| Value | variable | String. The display name shown in the rule's description. |

Outlook 97's dialog lists the custom actions registered on the computer. Choosing one sets Name to the action's name, and Location to its registry data as it is, for example `4.0;C:\TOOLS\ARCH.DLL;3`. Options and Value stay empty, and Finish accepts them empty. The dialog's Change button asks the action's DLL for them ([`0x013F`](../Elements/0x013F.md#the-custom-action-interface)). Each is up to 255 characters.

Outlook 2013–2024 and Microsoft 365 still read and write this layout, but no longer run the action ([`0x013F`](../Elements/0x013F.md#running)).

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x013F`](../Elements/0x013F.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98, whose layouts its code keeps ([Decompilation §5](../Decompilation.md#5-outlook-2000), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x013F`](../Elements/0x013F.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the "Select Custom Action" dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The "Select Custom Action" dialog (2309) lists the actions installed on this computer. Choosing one sets Name and Location, and its Change button lets the action fill in Options and Value ([`0x013F`](../Elements/0x013F.md#the-custom-action-interface), [Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | "Select Custom Action" offered Microsoft's AdContac action, stored with the name `AddSenderToContacts` and shown as "perform AddSenderToContacts" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | The "Select Custom Action" dialog took Microsoft's AdContac action, shown as "perform AddSenderToContacts" ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The "Select Custom Action" dialog (2309) has the action and "Action value" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Read the code | The "Select Custom Action" dialog lists the custom actions that are installed, and its Change button lets the action's own DLL set the action value. Choosing another action clears the value. Cancel puts back what the parameter had ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element), [§8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | The "Select Custom Action" dialog (2309) is still there in RTM ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). Later updates don't offer the action unless unsafe actions are allowed ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–Microsoft 365 | Read the code | The dialog is gone, and the wizard no longer offers the action ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version), [§1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters).
