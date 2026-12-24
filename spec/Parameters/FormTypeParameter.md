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

The wizard fills it in from a dialog that lists forms. It keeps the form's display name and message class.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The form chooser of MAPI's forms registry picks one form ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Outlook's own Choose Form dialog picks one form ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | MAPI's Choose Forms dialog can take several forms ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | MAPI's "Choose Forms" dialog can take several forms, and gives one parameter for each form. |
| Outlook 2003 | Read the code | Like Outlook 2002, but choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. |
| Outlook 2007–2013 | Read the code | Like Outlook 2003 for `0x00E4` and its exception. `0x00F4` and its exception have their own dialog for an InfoPath form. |
| Outlook 2016–Microsoft 365 | Read the code | Like Outlook 2007 for `0x00E4` and its exception. `0x00F4` and its exception no longer have a dialog. |

In Outlook 2016 and later, clicking the underlined value of `0x00F4` or its exception does nothing. The value can't be set, so the wizard doesn't finish the rule.

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters).
