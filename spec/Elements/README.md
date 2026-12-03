# Elements

One page for each element: a condition with its exception, an action, or one of the two elements every rule has. Every page has the same sections, in this order:

1. **A summary table:** the IDs and UI text, the parameter, the versions that define it, where it can run, the name an earlier analysis gave it, and its name in this library.
2. **About**, where there is more to say: what it means, and notes from the format specification.
3. **Parameter:** its parameter, with the bytes of an example from a sample.
4. **In the file:** which versions define it, what it is stored as, whether an export to an older format keeps it, and which samples have it. How the bytes differ between versions is on its parameter's page.
5. **Running:** what each version does when a rule with it runs.
6. **On the Exchange server:** what each version uploads to the server, and what it makes when reading server rules back, including the Inbox Assistant's.
7. **In the Rules Wizard:** its text, how its value is filled in, and the templates and commands that use it.
8. **Importing from Outlook Express**, for the elements Outlook's import makes.
9. **Related elements**, where it has any.
10. **Samples:** the test files that contain it.
11. **See also:** the sections of the other documents that mention it.
12. **Evidence:** the sections of the [decompilation notes](../Decompilation.md) behind the page.

Sections 5 to 8 open with a sentence or two that sum up the answer, followed by a table with one row for each version, from Outlook 97 to Microsoft 365. Versions that behave the same share a row, and every version appears exactly once, so a version that hasn't been looked at shows as "Not checked" rather than being left out. The Checked column says how each row is known ([Rules §1.5](../Rules.md#15-conventions)).

How to fill in a row:

* Versions that behave the same, and are known the same way, share one row.
* A version that behaves exactly like an earlier one, but is known another way, says "No change from Outlook *n*.", naming that version, and adds only what is particular to it, such as a sample's name.
* A version that differs says "Like Outlook *n*, but …" and gives only the difference, or describes itself in full when most of it is new.

"No change from" and "Like" only name a version whose row has been checked.

Statements read from Outlook's code give no addresses; those are in the decompilation notes. Parameter layouts have [pages of their own](../Parameters/README.md). [Rules §7](../Rules.md#7-elements) describes the identifier ranges and which version defines what.

## Mandatory

| ID | UI text | Exception | Parameter |
|---|---|---|---|
| [`0x0064`](0x0064.md) | for each *message* | — | [ItemTypeParameter](../Parameters/ItemTypeParameter.md) |
| [`0x0190`](0x0190.md) | apply this rule *after the message arrives* | — | [EventParameter](../Parameters/EventParameter.md) |

## Conditions

| ID | UI text | Exception | Parameter |
|---|---|---|---|
| [`0x00C8`](0x00C8.md) | where my name is in the To box ("sent directly to me" in Outlook 97) | `0x01F4` | — |
| [`0x00C9`](0x00C9.md) | sent only to me | `0x01F5` | — |
| [`0x00CA`](0x00CA.md) | where my name is not in the To box | `0x01F6` | — |
| [`0x00CB`](0x00CB.md) | from *people or public group* | `0x01F7` | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x00CC`](0x00CC.md) | sent to *people or public group* | `0x01F8` | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x00CD`](0x00CD.md) | with *specific words* in the subject | `0x01F9` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00CE`](0x00CE.md) | with *specific words* in the body | `0x01FA` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00CF`](0x00CF.md) | with *specific words* in the subject or body | `0x01FB` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00D0`](0x00D0.md) | flagged for *action* | `0x01FC` | [FlaggedForActionParameter](../Parameters/FlaggedForActionParameter.md) |
| [`0x00D2`](0x00D2.md) | marked as *importance* | `0x01FE` | [ImportanceParameter](../Parameters/ImportanceParameter.md) |
| [`0x00D3`](0x00D3.md) | marked as *sensitivity* | `0x01FF` | [SensitivityParameter](../Parameters/SensitivityParameter.md) |
| [`0x00D7`](0x00D7.md) | assigned to *category* category | `0x0203` | [CategoryParameter](../Parameters/CategoryParameter.md) |
| [`0x00DC`](0x00DC.md) | which is an automatic reply ("which is an Out of Office message" before Outlook 2010) | `0x0208` | — |
| [`0x00DE`](0x00DE.md) | which has an attachment | `0x020A` | — |
| [`0x00DF`](0x00DF.md) | with *selected properties* of documents or forms | `0x020B` | [FormParameter](../Parameters/FormParameter.md) |
| [`0x00E0`](0x00E0.md) | with a size *in a specific range* | `0x020C` | [SizeParameter](../Parameters/SizeParameter.md) |
| [`0x00E1`](0x00E1.md) | received *in a specific date span* | `0x020D` | [TimeParameter](../Parameters/TimeParameter.md) |
| [`0x00E2`](0x00E2.md) | where my name is in the Cc box | `0x020E` | — |
| [`0x00E3`](0x00E3.md) | where my name is in the To or Cc box | `0x020F` | — |
| [`0x00E4`](0x00E4.md) | uses the *form name* form | `0x0210` | [FormTypeParameter](../Parameters/FormTypeParameter.md) |
| [`0x00E5`](0x00E5.md) | with *specific words* in the recipient's address | `0x0211` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00E6`](0x00E6.md) | with *specific words* in the sender's address | `0x0212` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00E7`](0x00E7.md) | *none* (Net Folders) | — | — |
| [`0x00E8`](0x00E8.md) | with *specific words* in the message header | `0x0213` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00E9`](0x00E9.md) | from senders on my *Exception List* | — | [SendersListParameter](../Parameters/SendersListParameter.md) |
| [`0x00EB`](0x00EB.md) | suspected to be junk e-mail or from *Junk Senders* | — | [SendersListParameter](../Parameters/SendersListParameter.md) |
| [`0x00EC`](0x00EC.md) | containing adult content or from *Adult Content Senders* | — | [SendersListParameter](../Parameters/SendersListParameter.md) |
| [`0x00ED`](0x00ED.md) | with a relevance *in a specific range* | — | [RelevanceRangeParameter](../Parameters/RelevanceRangeParameter.md) |
| [`0x00EE`](0x00EE.md) | through the *specified* account | `0x0214` | [AccountParameter](../Parameters/AccountParameter.md) |
| [`0x00EF`](0x00EF.md) | on this computer only ("on this machine only" in Outlook 2002–2007) | — | [ProfileStampParameter](../Parameters/ProfileStampParameter.md) |
| [`0x00F0`](0x00F0.md) | sender is in *specified* Address Book | `0x0215` | [AddressBookParameter](../Parameters/AddressBookParameter.md) |
| [`0x00F1`](0x00F1.md) | which is a meeting invitation or update | `0x0216` | — |
| [`0x00F3`](0x00F3.md) | which is an *Alert E-mail* | — | [AlertParameter](../Parameters/AlertParameter.md) |
| [`0x00F4`](0x00F4.md) | of the *specific* form type (InfoPath) | `0x0218` | [FormTypeParameter](../Parameters/FormTypeParameter.md) |
| [`0x00F5`](0x00F5.md) | from RSS feeds with *specified text* in the title | `0x0219` | [WordParameter](../Parameters/WordParameter.md) |
| [`0x00F6`](0x00F6.md) | assigned to any category | `0x021A` | — |
| [`0x00F7`](0x00F7.md) | from any RSS feed | `0x021B` | — |

## Actions

| ID | UI text | Exception | Parameter |
|---|---|---|---|
| [`0x012C`](0x012C.md) | move it to the *specified* folder | — | [FolderParameter](../Parameters/FolderParameter.md) |
| [`0x012D`](0x012D.md) | delete it | — | — |
| [`0x012E`](0x012E.md) | forward it to *people or public group* | — | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x012F`](0x012F.md) | reply using *a specific template* | — | [PathParameter / MessageParameter](../Parameters/PathParameter.md) |
| [`0x0130`](0x0130.md) | display *a specific message* in the New Item Alert window ("notify me using …" in Outlook 97–2002) | — | [PathParameter / MessageParameter](../Parameters/PathParameter.md) |
| [`0x0131`](0x0131.md) | flag message for *action in a number of days* | — | [FlagParameter](../Parameters/FlagParameter.md) |
| [`0x0132`](0x0132.md) | clear the Message flag | — | — |
| [`0x0133`](0x0133.md) | assign it to the *category* category | — | [CategoryParameter](../Parameters/CategoryParameter.md) |
| [`0x0136`](0x0136.md) | play *a sound* | — | [PathParameter / MessageParameter](../Parameters/PathParameter.md) |
| [`0x0137`](0x0137.md) | mark it as *importance* | — | [ImportanceParameter](../Parameters/ImportanceParameter.md) |
| [`0x0138`](0x0138.md) | mark it as *sensitivity* | — | [SensitivityParameter](../Parameters/SensitivityParameter.md) |
| [`0x0139`](0x0139.md) | move a copy to the *specified* folder | — | [FolderParameter](../Parameters/FolderParameter.md) |
| [`0x013A`](0x013A.md) | notify me when it is read | — | — |
| [`0x013B`](0x013B.md) | notify me when it is delivered | — | — |
| [`0x013C`](0x013C.md) | Cc the message to *people or public group* | — | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x013E`](0x013E.md) | defer delivery by *a number of* minutes | — | [DeferParameter](../Parameters/DeferParameter.md) |
| [`0x013F`](0x013F.md) | perform *a custom action* | — | [CustomActionParameter](../Parameters/CustomActionParameter.md) |
| [`0x0140`](0x0140.md) | *none* | — | — |
| [`0x0141`](0x0141.md) | *none* (Net Folders) | — | — |
| [`0x0142`](0x0142.md) | stop processing more rules | — | — |
| [`0x0143`](0x0143.md) | do not search message for commercial or adult content | — | — |
| [`0x0144`](0x0144.md) | redirect it to *people or public group* | — | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x0145`](0x0145.md) | add *number* to relevance | — | [RelevanceParameter](../Parameters/RelevanceParameter.md) |
| [`0x0146`](0x0146.md) | have server reply using *a specific message* | — | [ServerReplyParameter](../Parameters/ServerReplyParameter.md) |
| [`0x0147`](0x0147.md) | forward it to *people or public group* as an attachment | — | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x0148`](0x0148.md) | print it | — | — |
| [`0x0149`](0x0149.md) | start *application* | — | [PathParameter / MessageParameter](../Parameters/PathParameter.md) |
| [`0x014A`](0x014A.md) | permanently delete it | — | — |
| [`0x014B`](0x014B.md) | run *a script* | — | [ScriptParameter](../Parameters/ScriptParameter.md) |
| [`0x014C`](0x014C.md) | mark it as read | — | — |
| [`0x014D`](0x014D.md) | have server reply using *a specific message* | — | [PathParameter / MessageParameter](../Parameters/PathParameter.md) |
| [`0x014E`](0x014E.md) | notify me using a .NET notification | — | — |
| [`0x014F`](0x014F.md) | display a Desktop Alert | — | — |
| [`0x0150`](0x0150.md) | flag message with *a colored flag* (`RuleElementFlagColorAction`) | — | [FlagColorParameter](../Parameters/FlagColorParameter.md) |
| [`0x0151`](0x0151.md) | flag message for *follow up at this time* | — | [FlagForFollowUpParameter](../Parameters/FlagForFollowUpParameter.md) |
| [`0x0152`](0x0152.md) | clear message's categories | — | — |
| [`0x0153`](0x0153.md) | apply retention policy: *retention policy* | — | [RetentionPolicyParameter](../Parameters/RetentionPolicyParameter.md) |

## Outside the definition tables

| ID | UI text | Exception | Parameter |
|---|---|---|---|
| [`0x00D4`](0x00D4.md) | where my name is in the To box and it is a meeting | `0x0200` | — |
| [`0x00D5`](0x00D5.md) | where my name is not in the To box and it is a meeting | `0x0201` | — |
| [`0x00DA`](0x00DA.md) | sent to *people or public group* as Cc | `0x0206` | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x00DB`](0x00DB.md) | sent to *people or public group* | `0x0207` | [AddressParameter](../Parameters/AddressParameter.md) |
| [`0x00EA`](0x00EA.md) | *older form of `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*")* | — | [SendersListParameter](../Parameters/SendersListParameter.md) |
