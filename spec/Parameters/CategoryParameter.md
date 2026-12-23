# CategoryParameter

CategoryParameter holds the names of one or more categories, separated by `;`.

| | |
|---|---|
| Used by | [`0x0133`](../Elements/0x0133.md) ("assign it to the *category* category"), [`0x00D7`](../Elements/0x00D7.md) ("assigned to *category* category") and its exception `0x0203` |
| Fields after Reserved | String |
| In this library | `CategoryParameter` |

## Contents

* [Layout](#layout)
* [Values](#values)
* [Versions](#versions)
* [In the Rules Wizard](#in-the-rules-wizard)
* [Evidence](#evidence)

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Categories | variable | [String](../Rules.md#22-string). The category names, separated by `;`. It is ANSI before version 1000000 and UTF-16 from it. |

## Values

* **Several categories.** One string holds all the categories, as in "Blue Category;Orange Category" in Outlook 2007's samples. A word condition has one [WordParameter](WordParameter.md) for each word instead.
* **Outlook 97's dialog** trims spaces from each name, drops empty names, and joins the rest with `;` and no space. So `  Alpha ;; Beta, Gamma;  ` becomes `Alpha;Beta, Gamma`, because a comma is part of a name. It doesn't accept a list with no name ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Outlook 97's Create Rule takes a message's categories and joins them with a semicolon and a space ([Rules Wizard §9](../RulesWizard.md#9-create-rule-in-outlook-97)).
* **The message's side.** A message's categories are its `Keywords`, a multi-valued string property. Outlook 97 splits the parameter at `;`, trims the spaces around each name, skips empty names, compares each name with each keyword ignoring case, and doesn't split the keywords ([`0x0133`](../Elements/0x0133.md#running), [`0x00D7`](../Elements/0x00D7.md#running)). So `Work; Home` and `Work;Home` are the same list.

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | UTF-16 | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | UTF-16 | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | UTF-16 | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | UTF-16 | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Categories dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Categories dialog (2308) takes names separated by `;`, and tidies them as [Values](#values) describes ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The Categories dialog took "Business", stored as typed and shown as "assigned to Business" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002–2003 | Read the code | The Categories dialog opens with the parameter's categories ticked. OK stores the ticked ones, joined with a semicolon and a space, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui), [§7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–Microsoft 365 | Read the code | The Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* Outlook 97's parameter kind for it, `0x08`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes) and [§3.1](../Decompilation.md#31-element-definitions).
* What Outlook 97 does with it: [Decompilation §3.4](../Decompilation.md#34-the-rule-evaluator).
