# CategoryParameter

Category names, separated by `;`.

| | |
|---|---|
| Used by | [`0x0133`](../Elements/0x0133.md) assign it to the *category* category, `0x00D7` assigned to *category* category, and its exception `0x0203` |
| Fields after Reserved | Categories |
| In this library | `CategoryParameter` |

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| Categories | variable | [String](../Rules.md#22-string). Category names separated by `;`, ANSI before version 1000000 and UTF-16 from it. |

## Values

* **One string for all the categories**, unlike WordParameter, which has one parameter per word. For example "Blue Category;Orange Category" (Outlook 2007's sample).
* **Outlook 97's dialog** trims spaces from each name, drops empty names, and joins the rest with `;` and no space. So `  Alpha ;; Beta, Gamma;  ` becomes `Alpha;Beta, Gamma`: a comma is part of a name. It doesn't accept a list with no name ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Outlook 97's Create Rule takes a message's categories and joins them with `; `, a semicolon and a space ([Rules Wizard §9](../RulesWizard.md#9-create-rule-in-outlook-97)).
* **The message's side.** A message's categories are its `Keywords`, a multi-valued string property. Outlook 97 splits the parameter at `;`, trims the spaces around each name, skips empty names, compares each name with each keyword ignoring case, and doesn't split the keywords ([0x0133](../Elements/0x0133.md#running), [`0x00D7`](../Elements/0x00D7.md#running)). So `Work; Home` and `Work;Home` are the same list.

## Versions

The layout is the same in every version. Its strings are ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (version 1000000), so the bytes differ between those formats ([Rules §2.2](../Rules.md#22-string)). Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | ANSI | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | ANSI | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | ANSI | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | UTF-16 | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | UTF-16 | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | UTF-16 | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x0133`](../Elements/0x0133.md#samples), [`0x00D7`](../Elements/0x00D7.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | UTF-16 | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | UTF-16 | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Categories dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Categories dialog (2308) takes names separated by `;`, and tidies them as [Layout](#layout) describes ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | The Categories dialog took "Business", stored as typed and shown as "assigned to Business" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | No change from Outlook 98. |
| Outlook 2002 | Read the code | Outlook's Categories dialog opens with the parameter's categories ticked. OK stores the ticked ones, joined with "; ", and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §6.5](../Decompilation.md#65-rules-wizard-ui)). |
| Outlook 2003 | Read the code | The Categories dialog opens with the parameter's categories ticked. OK stores the ticked ones joined with "; ", and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | Outlook 2007's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)). |
| Outlook 2010 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)). |
| Outlook 2013 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | Outlook's Color Categories dialog opens with the parameter's categories ticked, and says "To select a Color Category, select its category check box." OK stores the ticked ones in one string, separated by `;`, and Cancel changes nothing. The rule's description joins them with " and " ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* Outlook 97's parameter kind for it, `0x08`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes) and [§3.1](../Decompilation.md#31-element-definitions).
* What Outlook 97 does with it: [Decompilation §3.4](../Decompilation.md#34-the-rule-evaluator).
