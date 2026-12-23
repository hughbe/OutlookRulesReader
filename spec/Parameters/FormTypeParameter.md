# FormTypeParameter

FormTypeParameter holds a form name and a message class.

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
| Name | variable | String. Form display name. |
| MessageClass | variable | String8 (ANSI in every generation). For example `IPM.Contact` or `IPM.InfoPathForm.<id>$<id>`. |

Outlook 97's wizard fills it from the form chooser of MAPI's forms registry, which picks one form: its display name and message class ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).

## Versions

The layout is the same in every version. Its Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), and its String8 is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00E4`](../Elements/0x00E4.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00E4`](../Elements/0x00E4.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16, and ANSI for the String8 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16, and ANSI for the String8 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16, and ANSI for the String8 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00E4`](../Elements/0x00E4.md#samples), [`0x00F4`](../Elements/0x00F4.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16, and ANSI for the String8 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16, and ANSI for the String8 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16, and ANSI for the String8 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from Outlook's form chooser.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Outlook's form chooser picks one form, whose display name and message class the wizard keeps ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Outlook 98's own Choose Form dialog gave a form from the Standard Forms Library, and the wizard kept its display name, "Vacation Request", and message class, `IPM.Note.Vacation` ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | MAPI's Choose Forms dialog, which can take several forms, gave one from the Standard Forms Library. The wizard kept its display name, "Vacation Request", and message class, `IPM.Note.Vacation` ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have their own dialog for an InfoPath form ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have their own dialog for an InfoPath form ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have their own dialog for an InfoPath form ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have no dialog any more: clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have no dialog any more: clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have no dialog any more: clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have no dialog any more: clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | For `0x00E4` and its exception, MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form. Choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use. `0x00F4` and its exception have no dialog any more: clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters).
