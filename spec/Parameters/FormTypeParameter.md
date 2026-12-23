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

The layout is the same in every version. Its Strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), and its String8 is ANSI in every format ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00E4`](../Elements/0x00E4.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00E4`](../Elements/0x00E4.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16, and ANSI for the String8 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16, and ANSI for the String8 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16, and ANSI for the String8 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00E4`](../Elements/0x00E4.md#samples), [`0x00F4`](../Elements/0x00F4.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16, and ANSI for the String8 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16, and ANSI for the String8 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from a dialog that lists forms.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The form chooser of MAPI's forms registry picks one form, whose display name and message class the wizard keeps ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Outlook 98's own Choose Form dialog gave a form from the Standard Forms Library, and the wizard kept its display name, "Vacation Request", and message class, `IPM.Note.Vacation` ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | MAPI's Choose Forms dialog, which can take several forms, gave one from the Standard Forms Library. The wizard kept its display name, "Vacation Request", and message class, `IPM.Note.Vacation` ([Rules Wizard §13.1](../RulesWizard.md#131-making-a-rule)). |
| Outlook 2002 | Read the code | MAPI's "Choose Forms" dialog, which can take several forms, gives each form's display name and message class, one parameter for each form ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | Like Outlook 2002, but choosing more than one form in a rule below version 980413 asks whether to make a rule that versions before Outlook 2000 can't use ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–2013 | Read the code | Like Outlook 2003 for `0x00E4` and its exception. `0x00F4` and its exception have their own dialog for an InfoPath form ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016–Microsoft 365 | Read the code | Like Outlook 2007 for `0x00E4` and its exception. `0x00F4` and its exception no longer have a dialog. Clicking their underlined value does nothing, so the value can't be set and the wizard doesn't finish the rule ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

Decompilation notes: [§2.9](../Decompilation.md#29-parameters), [§8.3](../Decompilation.md#83-definitions-and-parameters).
