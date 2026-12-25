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
* **Outlook 97's dialog** trims spaces from each name, drops empty names, and joins the rest with `;` and no space. So `  Alpha ;; Beta, Gamma;  ` becomes `Alpha;Beta, Gamma`, because a comma is part of a name. It doesn't accept a list with no name ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)).
* **Outlook 97's Create Rule** takes a message's categories and joins them with a semicolon and a space ([Rules Wizard §9](../RulesWizard.md#9-create-rule-in-outlook-97)).

**Comparing with a message.** A message's categories are its `Keywords`, a multi-valued string property. Outlook 97 splits the parameter at `;`, trims the spaces around each name and skips empty names. So `Work; Home` and `Work;Home` are the same list. It then compares each name with each keyword, ignoring case, and doesn't split the keywords ([`0x0133`](../Elements/0x0133.md#running), [`0x00D7`](../Elements/0x00D7.md#running)).

## Versions

Every version has this layout. Its string is ANSI before version 1000000 and UTF-16 from it ([Rules §2.2](../Rules.md#22-string)). [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x0133`](../Elements/0x0133.md#samples) and [`0x00D7`](../Elements/0x00D7.md#samples).

## In the Rules Wizard

The wizard fills it in from the Categories dialog, called Color Categories from Outlook 2007.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Categories dialog (2308) takes names separated by `;`, and tidies them ([Values](#values)). |
| Outlook 98–2000 | Ran it | The Categories dialog stores the name as typed, and the rule's description shows it, as in "assigned to Business" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2002–2003 | Ran it | The rule's description shows " and " in place of each semicolon. Read from the code: the Categories dialog opens with the parameter's categories ticked. OK stores the ticked ones, joined with a semicolon and a space, and Cancel changes nothing. |
| Outlook 2007–Microsoft 365 | Ran it | The description is like Outlook 2003's. Read from the code: the dialog is Color Categories, and says "To select a Color Category, select its category check box." OK stores the ticked categories in one string, separated by `;`. |

## Evidence

* Outlook 97's parameter kind for it, `0x08`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes) and [§3.1](../Decompilation.md#31-element-definitions).
* What Outlook 97 does with it: [Decompilation §3.4](../Decompilation.md#34-the-rule-evaluator).
