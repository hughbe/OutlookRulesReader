# FormTypeParameter

FormTypeParameter holds a form's name and message class.

| | |
|---|---|
| Used by | [`0x00E4`](../Elements/0x00E4.md) ("uses the *form name* form"), `0x0210` ("except if it uses the *form name* form"), [`0x00F4`](../Elements/0x00F4.md) ("of the *specific* form type (InfoPath)") and `0x0218` ("except if it is of the *specific* form type (InfoPath)") |
| Fields after Reserved | String, String8 |
| In this library | `FormTypeParameter` |

## Contents

* [Layout](#layout)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Name | variable | String. The form's display name. |
| MessageClass | variable | String8, ANSI in every generation. The form's message class, for example `IPM.Contact` or `IPM.InfoPathForm.<id>$<id>`. |

## Versions

Every version has this layout. Name is ANSI before version 1000000 and UTF-16 from it, and MessageClass is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00E4`](../Elements/0x00E4.md#samples), and Outlook 2007's for InfoPath forms on [`0x00F4`](../Elements/0x00F4.md#samples).

## In the Rules Wizard

The user fills it in by choosing forms in a dialog. The wizard keeps each form's display name and message class.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The form chooser of MAPI's forms registry, titled "Rules Wizard", picks one form ([Rules Wizard §5.2](../RulesWizard.md#the-form-choosers)). |
| Outlook 98 | Ran it | Outlook's own dialog, "Choose Form", picks one form ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000–Microsoft 365 | Ran it | MAPI's dialog "Choose Forms" takes several forms. The rule gets one parameter for each. |

**InfoPath forms.** `0x00F4` and its exception are filled in differently:

* **Outlook 2007–2013** ask InfoPath to show its own dialog, and keep the form's name and message class that it gives back. This was read from the code. InfoPath itself wasn't run.
* **Outlook 2016 and later** do nothing when the user clicks the underlined value. The value can't be set, so the wizard doesn't finish the rule.

### The Choose Forms dialog

Outlook 2000 and later show these things:

* **The libraries.** The list has "Personal Forms", where the dialog starts, and "Application Forms", which holds the forms that programs have installed. Outlook 2010 and later also have "Form Regions".
* **The forms of the library.** "Add ->" puts the selected one in "Selected Forms:", which is in the order of the names. A form added twice is there once.
* **The rule's own forms.** They are already in "Selected Forms:", with the names that the installed forms have now. "<- Remove" takes one out.
* **Close.** It keeps what "Selected Forms:" shows. There is no Cancel button. Escape closes the dialog and leaves the rule as it was.

A form of the rule that isn't installed on the computer isn't shown, and Close drops it from the rule ([Outlook bugs §85](../OutlookBugs.md#85-outlook-2000-to-microsoft-365-drop-a-rules-form-that-isnt-installed)).

**The order in the file.** It doesn't follow the order in which the user chose the forms. Outlook keeps the chosen forms in a table of 17 slots and saves them slot by slot. The number of the slot comes from the message class in capital letters: start with 0, and for each letter multiply by 33 and add the letter's code. The remainder of the 32-bit result divided by 17 is the slot. In one slot, the form chosen last comes first.

**Rules that Outlook 98 can read.** A rule below version 980413 holds one form. When the user chooses more, Outlook asks "You are creating a rule that will be incompatible with versions of Outlook earlier than Outlook 2000. … Are you sure you want to create this rule?" Yes keeps the forms and makes the rule newer. No keeps the rule as it was. Outlook 2000 and 2002 name the help topic "Upgrading Rules" in this message, and later versions "Upgrade my rules from a previous version".

### Outlook 97 and 98

Their dialogs don't show the form that the rule has. They start on the first form of the library, and OK takes that one: Appointment in Outlook 97, and Accept Meeting Response in Outlook 98 (whose button is called Open). Cancel and Escape leave the rule as it was.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters), [§22.54](../Decompilation.md#2254-choosing-forms).
