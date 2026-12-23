# TimeParameter

Two optional dates: after and before.

| | |
|---|---|
| Used by | [`0x00E1`](../Elements/0x00E1.md) received *in a specific date span*, and its exception `0x020D` |
| Fields after Reserved | HasAfter, After, HasBefore, Before |
| Size | 36 bytes, in every generation |
| In this library | `TimeParameter` |

## Layout

| Field | Size | Description |
|---|---|---|
| Reserved | 4 | MUST be `0` ([Rules §8](../Rules.md#8-parameters)). |
| HasAfter | 4 | Non-zero if the After bound applies. |
| After | 12 | [OleDateTime](../Rules.md#24-oledatetime). |
| HasBefore | 4 | Non-zero if the Before bound applies. |
| Before | 12 | OleDateTime. |

## Values

* **The dates are days.** Outlook 97 tests "after the end of the After day" and "no later than the start of the Before day", whatever time of day is stored ([0x00E1](../Elements/0x00E1.md#running)). Outlook 97's dialog writes the chosen day at midnight ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). Outlook 98 writes After at 23:59 on the chosen day and Before at midnight. Outlook 98's wizard did this when run, with After ticked and Before not ticked ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)).
* **Time zone.** After and Before are local times, and carry no time zone. The condition that Outlook 2016 uploads to an Exchange server converts them from local time to UTC. From Outlook 2016's later updates, and in Outlook 2019–2024 and Microsoft 365, Outlook converts the message's received time from UTC to this computer's local time before comparing it with them.
* **A bound that doesn't apply** still has a date stored; it is ignored.

## Versions

The layout is the same in every version. It has no strings, so its bytes are the same in every format. Outlook 2013 and later, and Microsoft 365, write Outlook 2010's format.

| Versions | Checked | Format it writes | Strings | This layout |
|---|---|---|---|---|
| Outlook 97 | Ran it | Its exports (G0, no stamp) and its own copy (G1, 970102) | — | Outlook 97's own code read and wrote every Outlook 97 sample back byte for byte ([Decompilation §3.6](../Decompilation.md#36-checked-by-running-it)). Samples: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 98 | Ran it | G1, 970812 | — | Outlook 98's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook98Corpus/Outlook98Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §4.5](../Decompilation.md#45-checked-by-running-it)). Outlook 98's samples have this layout: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 2000 | Ran it | G1, 970812 or 980413 | — | Outlook 2000's own code wrote this layout in its corpus ([list](../../Tests/OutlookRulesReaderTests/Resources/Outlook2000Corpus/Outlook2000Corpus.md)), which this library reads and writes back byte for byte ([Decompilation §5.2](../Decompilation.md#52-checked-by-running-it)). No change from Outlook 98 ([Rules §8](../Rules.md#8-parameters)). |
| Outlook 2002 | Read the code | G2, 1000000 | — | No change from Outlook 2000 ([Rules §8](../Rules.md#8-parameters), [Decompilation §6.2](../Decompilation.md#62-definitions-and-parameters)). |
| Outlook 2003 | Read the code | G2, 1100000 | — | No change from Outlook 2002: its code keeps every older layout ([Decompilation §7.2](../Decompilation.md#72-definitions-and-parameters)). |
| Outlook 2007 | Sample | G2, 1200000 | — | No change from Outlook 2003: Outlook 2007's samples have this layout: [`0x00E1`](../Elements/0x00E1.md#samples). |
| Outlook 2010 | Read the code | G2, `0x140000` | — | No change from Outlook 2007, checked field by field ([Rules §8](../Rules.md#8-parameters), [Decompilation §9.2](../Decompilation.md#92-definitions-and-parameters)). |
| Outlook 2013–2024 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2010, checked field by field in each ([Rules §8](../Rules.md#8-parameters)). |
| Microsoft 365 | Read the code | Outlook 2010's format (G2, `0x140000`) | — | No change from Outlook 2024 in its parameter classes, which weren't compared field by field ([Decompilation §15.3](../Decompilation.md#153-definitions-and-parameters)). |

## In the Rules Wizard

The wizard fills it in from the Date Received dialog.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | The Date Received dialog (2318) has After and Before, each with a box to tick. It writes the chosen day at midnight, and keeps the date of a bound whose box isn't ticked ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | With After ticked at 15 March 1997, the wizard stored After at 23:59 of that day (`35504.9993`) and Before, not ticked, at midnight, and showed "received after 3/15/97" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | Stores the same values as Outlook 98: After at 23:59 of the day chosen. It shows the date in full, "received after Saturday, March 15, 1997" ([Rules Wizard §13.3](../RulesWizard.md#133-how-outlook-2000-describes-a-rule)). |
| Outlook 2002 | Read the code | The Date Received dialog (2318) ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version)). |
| Outlook 2003 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. A Before date that isn't after the After date is refused ([Decompilation §7.11](../Decompilation.md#711-evidence-for-each-element)). |
| Outlook 2007 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §8.10](../Decompilation.md#810-evidence-for-each-element)) |
| Outlook 2010 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §9.9](../Decompilation.md#99-evidence-for-each-element)) |
| Outlook 2013 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §10.9](../Decompilation.md#109-evidence-for-each-element)). |
| Outlook 2016 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §11.10](../Decompilation.md#1110-evidence-for-each-element)). |
| Outlook 2019 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §12.10](../Decompilation.md#1210-evidence-for-each-element)). |
| Outlook 2021 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §13.10](../Decompilation.md#1310-evidence-for-each-element)). |
| Outlook 2024 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §14.10](../Decompilation.md#1410-evidence-for-each-element)). |
| Microsoft 365 | Read the code | The Date Received dialog has a check box and a date for After and for Before. OK stores the After date at 23:59 and the Before date at 0:00, so the span begins with the last minute of the After day and ends with the first minute of the Before day. When both are ticked, a Before date that isn't later than the After date is refused with "Enter a date in the 'Before' box that is after *date*." ([Decompilation §15.10](../Decompilation.md#1510-evidence-for-each-element)). |

## Evidence

* Outlook 97's parameter kind for it, `0x15`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* The Outlook 2016 update's reading of the four fields: [Decompilation §11.7](../Decompilation.md#117-the-2021-update).
