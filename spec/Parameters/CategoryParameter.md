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
* **What the dialogs store.** Every version's dialog trims the spaces around each name, drops empty names, and joins the rest with `;` and no space. Whether a comma separates names depends on the version ([In the Rules Wizard](#in-the-rules-wizard)).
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

The value is chosen in a dialog called Categories up to Outlook 2003, and Color Categories from Outlook 2007.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97–2000 | Ran it | The user types the names in a box. |
| Outlook 2002–2003 | Ran it | The user types the names in a box, or ticks them in a list. |
| Outlook 2007–Microsoft 365 | Ran it | The user ticks names in a list. |

Here is what each dialog stores for the same names.

| Names | Outlook 97–2000 | Outlook 2002–2003 | Outlook 2007–Microsoft 365 |
|---|---|---|---|
| ` Alpha ;; Beta, Gamma;  ` | `Alpha;Beta, Gamma`, as a comma is part of a name | `Alpha;Beta;Gamma` | `Alpha;Beta;Gamma` |
| `Zebra;Business` | in that order | `Business;Zebra` | `Business;Zebra` |
| No name | The dialog says "The message category must have a description. Please type one in the Message Categories box." | An empty string | An empty string |

The rule's description shows " and " in place of each semicolon, except in Outlook 98 and 2000, which show the semicolon.

An empty string counts as not set in every version. The description then shows the placeholder instead of a name.

### Categories in Outlook 2002 and 2003

The list has Outlook's 20 categories, from Business to Waiting, and the names in the rule.

* **Ticking** a name, with a click on its tick box or with the space bar, updates the box. The box shows the ticked names in alphabetical order with a comma between them, but the value that OK stores has semicolons.
* **Add to List** puts new names from the box in the list.
* **One name too many.** When the rule has several categories, the list also has their whole text as one name, such as "Business;Gifts (not in Master Category List)". Ticking it doesn't change what OK stores.

### Color Categories

The list has the names of the store's master category list and the names in the rule, in alphabetical order.

* **Ticks.** The rule's categories are ticked, whatever their case. The space bar ticks and unticks the selected name.
* **A name that isn't in the master category list** has " (not in Master Category List)" after it.
* **A name that the rule has twice** is in the list once, and OK stores it once. In Outlook 2007 it has a grey tick instead of the usual one. From Outlook 2010 the tick is grey only when the two differ in case.
* **OK** stores the ticked names in the order of the list. **Cancel** leaves the value as it was.

**The six categories that Outlook starts with** are Blue, Green, Orange, Purple, Red and Yellow Category. The first time that one of them is used, OK asks "This is the first time you have used "Blue Category." Do you want to rename it?". It asks this even if the user changed nothing. The rule gets the new name, if there is one.

**The dialog's buttons change the master category list.** This is how they affect the rule:

| Button | What happens |
|---|---|
| New... | The new category goes to the end of the list, ticked. A name can't have a comma or semicolon and has at most 255 characters. A name that is already in the list is refused: "You already created a category called "Blue Category". Select another category name." |
| Rename | A ticked category has its new name in the rule. If another category has that name, Outlook asks whether to merge the two. |
| Delete | Outlook asks "Are you sure you want to delete the category "Blue Category"? Deleting this category removes it from your category list but does not affect your previously categorized items." A ticked category stays in the list and in the rule. |

Rename and Delete are off for a name that isn't in the master category list.

## Evidence

* Outlook 97's parameter kind for it, `0x08`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes) and [§3.1](../Decompilation.md#31-element-definitions).
* What Outlook 97 does with it: [Decompilation §3.4](../Decompilation.md#34-the-rule-evaluator).
* The dialogs in every version: [Decompilation §22.59](../Decompilation.md#2259-choosing-categories).
