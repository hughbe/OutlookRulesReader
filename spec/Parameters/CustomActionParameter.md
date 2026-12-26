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
| Location | variable | String. The registry data of the action as it is, which names the DLL that implements it, for example `4.0;C:\TOOLS\ARCH.DLL;3`. |
| Name | variable | String. The action's name. |
| Options | variable | String. The command the action gets when it runs. |
| Value | variable | String. The display name shown in the rule's description. |

In Outlook 97, Options and Value come from the action's DLL, when the user clicks the dialog's Change button. Each is up to 255 characters, and both can be empty.

## Versions

Every version has this layout. Its strings are ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

Outlook 2013–2024 and Microsoft 365 no longer run the action ([`0x013F`](../Elements/0x013F.md#running)). The samples from Outlook 97 and 2007 are listed on [`0x013F`](../Elements/0x013F.md#samples).

## In the Rules Wizard

The wizard fills it in from the "Select Custom Action" dialog (2309), in the versions that offer the action.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The dialog lists the custom actions registered on the computer. Choosing one sets Name and Location and leaves the other two empty, and Finish accepts them empty. The Change button lets the action's DLL fill in Options and Value ([`0x013F`](../Elements/0x013F.md#the-custom-action-interface)). |
| Outlook 98–2000 | Ran it | The dialog lists the installed actions. The rule's description shows the action's name, as in "perform AddSenderToContacts" for Microsoft's AdContac action ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule), [§13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | The dialog has the action and "Action value" ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003–2007 | Read the code | The dialog lists the installed actions, and its Change button lets the action's own DLL set the action value. Choosing another action clears the value. Cancel puts back what the parameter had. |
| Outlook 2010 | Read the code | The dialog is still there in RTM ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). Later updates don't offer the action unless unsafe actions are allowed ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–Microsoft 365 | Read the code | The dialog is gone, and the wizard no longer offers the action ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version), [§1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |

**OK with no action chosen** closes the dialog without a message:

* Outlook 97, 98 and 2000 leave the value unset.
* Outlook 2007 and 2010 store a value whose four texts are empty.
* In Outlook 2002 and 2003 this wasn't checked.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§22.52](../Decompilation.md#2252-files-accounts-and-clicks-in-the-window) (OK with nothing chosen).
