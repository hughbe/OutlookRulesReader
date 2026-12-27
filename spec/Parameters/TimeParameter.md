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

**The dates are days.** Outlook 97's dialog writes both chosen days at midnight. Outlook 98 and later write After at 23:59 on its day and Before at midnight ([below](#in-the-rules-wizard)). Outlook 97 matches a message received after the end of the After day and no later than the start of the Before day, whatever time of day is stored ([`0x00E1`](../Elements/0x00E1.md#running)).

**A bound that doesn't apply** still has a date stored, which is ignored. With neither bound, every message matches ([Decompilation §22.114](../Decompilation.md#22114-what-a-save-keeps-and-the-dialogs-of-the-values)).

**Dates that Outlook doesn't write** load without a message in every version. What a version saves and shows for them differs ([Decompilation §22.38](../Decompilation.md#2238-what-the-rules-window-saves)):

| After | Outlook 97 saves | Outlook 98 and later save |
|---|---|---|
| Status `1` (invalid) | The same | Status `0` and the date `0`, 30 December 1899 |
| Status `2` (null) | The same | The same |
| `3000000.0`, after the year 9999 | The same | `17383.82`, 4 August 1947 |
| `-700000.0`, before the year 100 | The same | The same date, to within a minute |

* From Outlook 98, a date is kept as a number of minutes in 32 bits, and a later date starts again from 1899.
* Writers MUST write a valid date for a bound that applies.

The rule's description shows these dates as follows:

| After | Outlook 97 | Outlook 98 | Outlook 2000 and later |
|---|---|---|---|
| Status `1` (invalid) | Whatever was in its memory | 12/30/99 | Saturday, December 30, 1899 |
| Status `2` (null) | Whatever was in its memory | 1/1/01 | None |
| `3000000.0`, after the year 9999 | Whatever was in its memory | 8/4/47 | Monday, August 04, 1947 |
| `-700000.0`, before the year 100 | Whatever was in its memory | 8/2/49 | See below |

For the year before 100, Outlook 2000 to 2003 show "Sunday", a date without a month, and the year 65520. Outlook 2007 and 2010 show "Sunday, January 01, 1601", and Outlook 2013 and later "Thursday, January 01, 1601". That day was a Monday.

**Time zone.** After and Before are local times, and the file doesn't say in which time zone:

* **Uploading to an Exchange server.** Every version converts them to UTC ([`0x00E1`](../Elements/0x00E1.md#on-the-exchange-server)).
* **Running the rule in Outlook.** Outlook 2016's later updates, Outlook 2019–2024 and Microsoft 365 first convert the message's received time to this computer's local time. Outlook 97 does too. Outlook 98–2013 and Outlook 2016 before those updates compare it in UTC ([Outlook bugs §5](../OutlookBugs.md#5-outlook-98-to-2016-compare-the-date-span-in-utc)).

## Versions

Every version has this layout. It has no strings, so its bytes are the same in every format. [Parameters](README.md#how-the-versions-were-checked) has the format each version writes and the evidence for each row.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Reads every Outlook 97 sample and writes it back byte for byte. |
| Outlook 98–2000 | Ran it | Each version, when run, wrote files with this layout, which this library reads and writes back byte for byte. |
| Outlook 2002–Microsoft 365 | Ran it | Each version's own load and save functions read and write this layout. |

The samples from Outlook 97, 98 and 2007 are listed on [`0x00E1`](../Elements/0x00E1.md#samples).

## In the Rules Wizard

The wizard fills it in from the Date Received dialog (2318), which has After and Before, each with a box to tick.

| Versions | Checked | What it does |
|---|---|---|
| Outlook 97 | Ran it | Stores both days at midnight. A bound whose box isn't ticked keeps its date ([Rules Wizard §5](../RulesWizard.md#5-making-a-rule-in-outlook-97)). |
| Outlook 98 | Ran it | Stores After at 23:59 of its day and Before at midnight. The rule's description shows the date as in "received after 3/15/97" ([Rules Wizard §12.1](../RulesWizard.md#121-making-a-rule)). |
| Outlook 2000 | Ran it | Like Outlook 98, but the description shows the date in full, as in "received after Saturday, March 15, 1997" ([Rules Wizard §13.3](../RulesWizard.md#133-how-outlook-2000-describes-a-rule)). |
| Outlook 2002 | Ran it | OK stores After at 23:59 and Before at 0:00 ([Rules Wizard §3](../RulesWizard.md#3-dialogs-by-version), [Decompilation §22.17](../Decompilation.md#2217-values-and-dialogs)). |
| Outlook 2003 | Ran it | Like Outlook 2002. Read from the code: a Before date that isn't after the After date is refused. |
| Outlook 2007–Microsoft 365 | Ran it | Like Outlook 2003. Read from the code: when both dates are ticked, the refusal says "Enter a date in the 'Before' box that is after *date*." |

So from Outlook 98 the span begins with the last minute of the After day and ends with the first minute of the Before day. An After of 15 March 1997 is stored as `35504.9993`.

## Evidence

* Outlook 97's parameter kind for it, `0x15`: [Decompilation §3.2](../Decompilation.md#32-parameter-classes).
* The Outlook 2016 update's reading of the four fields: [Decompilation §11.7](../Decompilation.md#117-the-2021-update).
