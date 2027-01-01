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

Options and Value come from the action's DLL, when the user clicks the dialog's Change button. Each is up to 255 characters in every version that has the dialog. Both can be empty, and the wizard still accepts the rule.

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
| Outlook 97 | Ran it | The dialog lists the custom actions registered on the computer. Setup registers one, AddSenderToContacts, whose DLL is `AdContac.DLL`. With several actions, OK can store the DLL of another one ([Outlook bugs §87](../OutlookBugs.md#87-outlook-97-can-store-another-actions-dll-for-a-custom-action)). |
| Outlook 98–2000 | Ran it | The dialog lists the custom actions, AddSenderToContacts among them. |
| Outlook 2002 | Ran it | The dialog lists the actions with wrong names, and Outlook can end ([Outlook bugs §86](../OutlookBugs.md#86-outlook-2002-garbles-the-names-of-custom-actions-and-can-end)). |
| Outlook 2003–2010 | Ran it | The dialog lists the actions. From Outlook 2010's later updates the wizard doesn't offer the action unless unsafe actions are allowed ([Rules Wizard §1.3](../RulesWizard.md#13-hidden-and-refused-elements)). |
| Outlook 2013–Microsoft 365 | Ran it | There is no dialog. A click on the value of a rule that has the action says "This action is not available in the current mode." |

These parts of the dialog work alike in every version that has it:

* **The list** is in the order of the names. Choosing an action empties "Action value:".
* **Change...** asks the action's own DLL for Options and Value ([`0x013F`](../Elements/0x013F.md#the-custom-action-interface)). It does nothing, and says nothing, when the DLL can't be used. That is so when the DLL or its export isn't there, when the version in the registration isn't 4.0, or when the first `;` is missing.
* **OK** stores the action's name and registration as Name and Location. Options and Value stay empty until the action's DLL fills them in.
* **Cancel** leaves the parameter as it was.

**OK with no action chosen** closes the dialog without a message. Outlook 97, 98 and 2000 leave the value unset. Outlook 2002 to 2010 store a value whose four texts are empty.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§22.52](../Decompilation.md#2252-files-accounts-and-clicks-in-the-window) (OK with nothing chosen).
