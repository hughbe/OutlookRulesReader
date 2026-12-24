# TimeParameter

TimeParameter holds two optional dates, After and Before.

| | |
|---|---|
| Used by | [`0x00E1`](../Elements/0x00E1.md) ("received *in a specific date span*") and `0x020D` ("except if received *in a specific date span*") |
| Fields after Reserved | HasAfter, After, HasBefore, Before |
| In this library | `TimeParameter` |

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
| HasAfter | 4 | Non-zero if the After bound applies. |
| After | 12 | [OleDateTime](../Rules.md#24-oledatetime). |
| HasBefore | 4 | Non-zero if the Before bound applies. |
| Before | 12 | [OleDateTime](../Rules.md#24-oledatetime). |

The parameter is 36 bytes in every format.

## Values

* **The dates are days.** Outlook 97's dialog writes both chosen days at midnight. Outlook 98 writes After at 23:59 on its day and Before at midnight, and so do Outlook 2000 and later ([below](#in-the-rules-wizard)). Outlook 97 matches a message received after the end of the After day and no later than the start of the Before day, whatever time of day is stored ([`0x00E1`](../Elements/0x00E1.md#running)).
* **Time zone.** After and Before are local times, and the file doesn't say in which time zone. When Outlook 2002–2024 and Microsoft 365 upload the condition to an Exchange server, they convert them to UTC ([`0x00E1`](../Elements/0x00E1.md#on-the-exchange-server)). When they run the rule themselves, Outlook 2016's later updates, Outlook 2019–2024 and Microsoft 365 convert the message's received time to this computer's local time before comparing it with them. Outlook 2002–2013 and Outlook 2016 before those updates compare it in UTC ([Outlook bugs §5](../OutlookBugs.md#5-outlook-2002-to-2016-compare-the-date-span-in-utc)).
* **A bound that doesn't apply** still has a date stored, which is ignored.

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013–2024 and Microsoft 365 write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Ran it | G2, 1000000 | — | No change from Outlook 2000. Outlook 2002's own load and save functions read and wrote this layout ([Decompilation §6.7](../Decompilation.md#67-running-its-load-and-save-functions), [§6.2](../Decompilation.md#62-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2003 | Ran it | G2, 1100000 | — | No change from Outlook 2002. Outlook 2003's own load and save functions read and wrote this layout ([Decompilation §7.10](../Decompilation.md#710-running-its-load-and-save-functions)), and its code keeps every older one ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Ran it | G2, 1200000 | — | No change from Outlook 2003. Outlook 2007's own load and save functions read and wrote this layout ([Decompilation §8.9](../Decompilation.md#89-running-its-load-and-save-functions)), and its samples have it: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 2010 | Ran it | G2, `0x140000` | — | No change from Outlook 2007. Outlook 2010's own load and save functions read and wrote this layout ([Decompilation §9.8](../Decompilation.md#98-running-its-load-and-save-functions)). The fields were also compared one by one in its code ([Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters), [Rules §8](../Rules.md#8-parameters)). |
| Outlook 2013–Microsoft 365 | Ran it | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010. Each version's own load and save functions read and wrote this layout ([Decompilation §10.8](../Decompilation.md#108-running-its-load-and-save-functions), [§11.9](../Decompilation.md#119-running-its-load-and-save-functions), [§12.9](../Decompilation.md#129-running-its-load-and-save-functions), [§13.9](../Decompilation.md#139-running-its-load-and-save-functions), [§14.9](../Decompilation.md#149-running-its-load-and-save-functions), [§15.9](../Decompilation.md#159-running-its-load-and-save-functions)). The fields were also compared one by one in the code of Outlook 2013–2024 ([Rules §8](../Rules.md#8-parameters)), but not in Microsoft 365's, which defines the same parameters as Outlook 2024's ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Date Received dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Date Received dialog (2318) has After and Before, each with a box to tick. It writes the chosen day at midnight, and keeps the date of a bound whose box isn't ticked ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | With After ticked at 15 March 1997, the wizard stored After at 23:59 of that day (`35504.9993`) and Before, not ticked, at midnight, and showed "received after 3/15/97" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | Stores the same values as Outlook 98, with After at 23:59 of the day chosen. It shows the date in full, "received after Saturday, March 15, 1997" ([Rules Wizard §13.3](../RulesWizard.md#133-how-outlook-2000-describes-a-rule)). |
| Outlook 2002 | Ran it | The Date Received dialog (2318) takes an After date and a Before date. OK stores the After date at 23:59 and the Before date at 0:00 ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version), [Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)). |
| Outlook 2003 | Ran it | Like Outlook 2002, so the span begins with the last minute of the After day and ends with the first minute of the Before day. Read from the code: a Before date that isn't after the After date is refused ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007–Microsoft 365 | Ran it | Like Outlook 2003. Read from the code: when both dates are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element), [§9.9](../Decompilation.md#99-evidence-for-each-element), [§10.9](../Decompilation.md#109-evidence-for-each-element), [§11.10](../Decompilation.md#1110-evidence-for-each-element), [§12.10](../Decompilation.md#1210-evidence-for-each-element), [§13.10](../Decompilation.md#1310-evidence-for-each-element), [§14.10](../Decompilation.md#1410-evidence-for-each-element), [§15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* Outlook 97's parameter kind for it, `0x15`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* The Outlook 2016 update's reading of the four fields: [Decompilation §11.7](../Decompilation.md#117-the-2021-update).
