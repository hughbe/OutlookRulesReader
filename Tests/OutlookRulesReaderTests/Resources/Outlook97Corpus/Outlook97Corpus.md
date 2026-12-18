# Outlook 97 corpus

Rules files made by Outlook 97's own Rules Wizard (`RULESWIZ.DLL` 97.04.30), run in the emulator harness (`windowsharness/o97corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook97_<section>_<case>.rwz` is what Export Rules wrote, and `_Own.rwz` is Outlook 97's own copy, which OK writes. `Outlook97Corpus.json` says what was typed in for each case.

Outlook 97 ran on real MAPI: Windows Messaging's MAPI32, Personal Folders and the Outlook Address Book, the CD's Exchange client, and `AdContac.dll` as the custom action. The forms were installed by MAPI's own form installer. Only the Exchange server is the harness's model, built from the Exchange protocol documents.

## Conditions

Every condition the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

| Case | What it covers |
|---|---|
| `0x00C8` | `0x00C8` alone on its page, in a rule for received messages |
| `0x00C9` | `0x00C9` alone on its page, in a rule for received messages |
| `0x00E2` | `0x00E2` alone on its page, in a rule for received messages |
| `0x00E3` | `0x00E3` alone on its page, in a rule for received messages |
| `0x00CA` | `0x00CA` alone on its page, in a rule for received messages |
| `0x00CB` | `0x00CB` alone on its page, in a rule for received messages |
| `0x00CC` | `0x00CC` alone on its page, in a rule for received messages |
| `0x00E5` | `0x00E5` alone on its page, in a rule for received messages |
| `0x00E6` | `0x00E6` alone on its page, in a rule for received messages |
| `0x00CD` | `0x00CD` alone on its page, in a rule for received messages |
| `0x00CE` | `0x00CE` alone on its page, in a rule for received messages |
| `0x00CF` | `0x00CF` alone on its page, in a rule for received messages |
| `0x00D0` | `0x00D0` alone on its page, in a rule for received messages |
| `0x00D2` | `0x00D2` alone on its page, in a rule for received messages |
| `0x00D3` | `0x00D3` alone on its page, in a rule for received messages |
| `0x00D7` | `0x00D7` alone on its page, in a rule for received messages |
| `0x00DC` | `0x00DC` alone on its page, in a rule for received messages |
| `0x00DE` | `0x00DE` alone on its page, in a rule for received messages |
| `0x00DF` | `0x00DF` alone on its page, in a rule for received messages |
| `0x00E0` | `0x00E0` alone on its page, in a rule for received messages |
| `0x00E1` | `0x00E1` alone on its page, in a rule for received messages |
| `0x00E4` | `0x00E4` alone on its page, in a rule for received messages |
| `0x00CC_Sent` | `0x00CC` alone on its page, in a rule for sent messages |
| `0x00E5_Sent` | `0x00E5` alone on its page, in a rule for sent messages |
| `0x00CD_Sent` | `0x00CD` alone on its page, in a rule for sent messages |
| `0x00CE_Sent` | `0x00CE` alone on its page, in a rule for sent messages |
| `0x00CF_Sent` | `0x00CF` alone on its page, in a rule for sent messages |
| `0x00D2_Sent` | `0x00D2` alone on its page, in a rule for sent messages |
| `0x00D3_Sent` | `0x00D3` alone on its page, in a rule for sent messages |
| `0x00D7_Sent` | `0x00D7` alone on its page, in a rule for sent messages |
| `0x00DE_Sent` | `0x00DE` alone on its page, in a rule for sent messages |
| `0x00DF_Sent` | `0x00DF` alone on its page, in a rule for sent messages |
| `0x00E0_Sent` | `0x00E0` alone on its page, in a rule for sent messages |
| `0x00E4_Sent` | `0x00E4` alone on its page, in a rule for sent messages |

## Actions

Every action the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

| Case | What it covers |
|---|---|
| `0x012C` | `0x012C` alone on its page, in a rule for received messages |
| `0x0139` | `0x0139` alone on its page, in a rule for received messages |
| `0x012D` | `0x012D` alone on its page, in a rule for received messages |
| `0x012E` | `0x012E` alone on its page, in a rule for received messages |
| `0x012F` | `0x012F` alone on its page, in a rule for received messages |
| `0x0130` | `0x0130` alone on its page, in a rule for received messages |
| `0x0131` | `0x0131` alone on its page, in a rule for received messages |
| `0x0132` | `0x0132` alone on its page, in a rule for received messages |
| `0x0133` | `0x0133` alone on its page, in a rule for received messages |
| `0x0136` | `0x0136` alone on its page, in a rule for received messages |
| `0x0137` | `0x0137` alone on its page, in a rule for received messages |
| `0x013F` | `0x013F` alone on its page, in a rule for received messages |
| `0x0139_Sent` | `0x0139` alone on its page, in a rule for sent messages |
| `0x0131_Sent` | `0x0131` alone on its page, in a rule for sent messages |
| `0x0133_Sent` | `0x0133` alone on its page, in a rule for sent messages |
| `0x0137_Sent` | `0x0137` alone on its page, in a rule for sent messages |
| `0x0138_Sent` | `0x0138` alone on its page, in a rule for sent messages |
| `0x013A_Sent` | `0x013A` alone on its page, in a rule for sent messages |
| `0x013B_Sent` | `0x013B` alone on its page, in a rule for sent messages |
| `0x013C_Sent` | `0x013C` alone on its page, in a rule for sent messages |
| `0x013E_Sent` | `0x013E` alone on its page, in a rule for sent messages |
| `0x013F_Sent` | `0x013F` alone on its page, in a rule for sent messages |

## Exceptions

Every exception the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

| Case | What it covers |
|---|---|
| `0x01F4` | `0x01F4` alone on its page, in a rule for received messages |
| `0x01F5` | `0x01F5` alone on its page, in a rule for received messages |
| `0x020E` | `0x020E` alone on its page, in a rule for received messages |
| `0x020F` | `0x020F` alone on its page, in a rule for received messages |
| `0x01F6` | `0x01F6` alone on its page, in a rule for received messages |
| `0x01F7` | `0x01F7` alone on its page, in a rule for received messages |
| `0x01F8` | `0x01F8` alone on its page, in a rule for received messages |
| `0x0211` | `0x0211` alone on its page, in a rule for received messages |
| `0x0212` | `0x0212` alone on its page, in a rule for received messages |
| `0x01F9` | `0x01F9` alone on its page, in a rule for received messages |
| `0x01FA` | `0x01FA` alone on its page, in a rule for received messages |
| `0x01FB` | `0x01FB` alone on its page, in a rule for received messages |
| `0x01FC` | `0x01FC` alone on its page, in a rule for received messages |
| `0x01FE` | `0x01FE` alone on its page, in a rule for received messages |
| `0x01FF` | `0x01FF` alone on its page, in a rule for received messages |
| `0x0203` | `0x0203` alone on its page, in a rule for received messages |
| `0x0208` | `0x0208` alone on its page, in a rule for received messages |
| `0x020A` | `0x020A` alone on its page, in a rule for received messages |
| `0x020B` | `0x020B` alone on its page, in a rule for received messages |
| `0x020C` | `0x020C` alone on its page, in a rule for received messages |
| `0x020D` | `0x020D` alone on its page, in a rule for received messages |
| `0x0210` | `0x0210` alone on its page, in a rule for received messages |
| `0x01F8_Sent` | `0x01F8` alone on its page, in a rule for sent messages |
| `0x0211_Sent` | `0x0211` alone on its page, in a rule for sent messages |
| `0x01F9_Sent` | `0x01F9` alone on its page, in a rule for sent messages |
| `0x01FA_Sent` | `0x01FA` alone on its page, in a rule for sent messages |
| `0x01FB_Sent` | `0x01FB` alone on its page, in a rule for sent messages |
| `0x01FE_Sent` | `0x01FE` alone on its page, in a rule for sent messages |
| `0x01FF_Sent` | `0x01FF` alone on its page, in a rule for sent messages |
| `0x0203_Sent` | `0x0203` alone on its page, in a rule for sent messages |
| `0x020A_Sent` | `0x020A` alone on its page, in a rule for sent messages |
| `0x020B_Sent` | `0x020B` alone on its page, in a rule for sent messages |
| `0x020C_Sent` | `0x020C` alone on its page, in a rule for sent messages |
| `0x0210_Sent` | `0x0210` alone on its page, in a rule for sent messages |

## Values

Every choice and edge of each value's dialog.

| Case | What it covers |
|---|---|
| `Words_Phrase` | Words: a phrase of several words |
| `Words_Semicolon` | Words: a semicolon, which Outlook 97 keeps as part of the phrase |
| `Words_Accents` | Words: characters outside ASCII (Windows-1252) |
| `Words_Spaces` | Words: spaces before and after |
| `Words_Quotes` | Words: quotation marks |
| `Words_One` | Words: one character |
| `Words_Long` | Words: 255 characters |
| `Categories_Several` | Categories: two names |
| `Categories_Tidied` | Categories: spaces and empty names, tidied |
| `Categories_Accents` | Categories: characters outside ASCII |
| `Categories_Long` | Categories: a 255-character name |
| `Flagged_Any` | Flagged for: "Any" |
| `Flagged_Call` | Flagged for: "Call" |
| `Flagged_DonotForward` | Flagged for: "Do not Forward" |
| `Flagged_Followup` | Flagged for: "Follow up" |
| `Flagged_ForYourInformation` | Flagged for: "For Your Information" |
| `Flagged_Forward` | Flagged for: "Forward" |
| `Flagged_NoResponseNecessary` | Flagged for: "No Response Necessary" |
| `Flagged_Read` | Flagged for: "Read" |
| `Flagged_Reply` | Flagged for: "Reply" |
| `Flagged_ReplytoAll` | Flagged for: "Reply to All" |
| `Flagged_Review` | Flagged for: "Review" |
| `Flagged_Typed` | Flagged for: a flag typed in |
| `Flag_Call` | Flag message: "Call" in 1 day |
| `Flag_DonotForward` | Flag message: "Do not Forward" in 1 day |
| `Flag_Followup` | Flag message: "Follow up" in 1 day |
| `Flag_ForYourInformation` | Flag message: "For Your Information" in 1 day |
| `Flag_Forward` | Flag message: "Forward" in 1 day |
| `Flag_NoResponseNecessary` | Flag message: "No Response Necessary" in 1 day |
| `Flag_Read` | Flag message: "Read" in 1 day |
| `Flag_Reply` | Flag message: "Reply" in 1 day |
| `Flag_ReplytoAll` | Flag message: "Reply to All" in 1 day |
| `Flag_Review` | Flag message: "Review" in 1 day |
| `Flag_Typed` | Flag message: a flag typed in |
| `Flag_0Days` | Flag message: by 0 days |
| `Flag_30Days` | Flag message: by 30 days |
| `Flag_365Days` | Flag message: by 365 days |
| `Importance_Low` | Marked as importance: Low |
| `MarkImportance_Low` | Mark it as importance: Low |
| `Importance_Normal` | Marked as importance: Normal |
| `MarkImportance_Normal` | Mark it as importance: Normal |
| `Importance_High` | Marked as importance: High |
| `MarkImportance_High` | Mark it as importance: High |
| `Sensitivity_Normal` | Marked as sensitivity: Normal |
| `MarkSensitivity_Normal` | Mark it as sensitivity: Normal |
| `Sensitivity_Personal` | Marked as sensitivity: Personal |
| `MarkSensitivity_Personal` | Mark it as sensitivity: Personal |
| `Sensitivity_Private` | Marked as sensitivity: Private |
| `MarkSensitivity_Private` | Mark it as sensitivity: Private |
| `Sensitivity_Confidential` | Marked as sensitivity: Confidential |
| `MarkSensitivity_Confidential` | Mark it as sensitivity: Confidential |
| `Size_1_1` | Size: at least 1 KB, at most 1 KB |
| `Size_1_999999` | Size: at least 1 KB, at most 999999 KB |
| `Size_500_500` | Size: at least 500 KB, at most 500 KB |
| `Size_999999_999999` | Size: at least 999999 KB, at most 999999 KB |
| `Dates_Before` | Date received: before only |
| `Dates_Both` | Date received: after and before |
| `Dates_Early` | Date received: 1 January 1980 |
| `Message_Accents` | Notify me using: characters outside ASCII |
| `Message_Lines` | Notify me using: two lines |
| `Message_Long` | Notify me using: 255 characters |
| `Defer_1` | Defer delivery: 1 minutes |
| `Defer_120` | Defer delivery: 120 minutes |
| `From_Exchange` | From: a mailbox from the Exchange directory |
| `Forward_Exchange` | Forward it to: a mailbox from the Exchange directory |
| `From_List` | From: a distribution list |
| `Forward_List` | Forward it to: a distribution list |
| `From_Several` | From: three people |
| `Forward_Several` | Forward it to: three people |
| `From_Accents` | From: a name and address outside ASCII |
| `Forward_Accents` | Forward it to: a name and address outside ASCII |
| `From_Long` | From: a 255-character name |
| `Forward_Long` | Forward it to: a 255-character name |
| `SentTo_Several` | Sent to: three people |
| `Cc_Several` | Cc the message to: three people |
| `ExceptFrom_Several` | Except if from: three people |
| `ExceptSentTo_Several` | Except if sent to: three people |
| `Move_Customers` | Move it to: another mailbox folder |
| `Copy_Customers` | Move a copy to: another mailbox folder |
| `Move_Accents` | Move it to: a folder name outside ASCII |
| `Copy_Accents` | Move a copy to: a folder name outside ASCII |
| `Move_LongName` | Move it to: a 255-character folder name |
| `Copy_LongName` | Move a copy to: a 255-character folder name |
| `Move_Inbox` | Move it to: a mailbox's own Inbox |
| `Copy_Inbox` | Move a copy to: a mailbox's own Inbox |
| `Move_Personal` | Move it to: a folder in Personal Folders, not the mailbox |
| `Copy_Personal` | Move a copy to: a folder in Personal Folders, not the mailbox |
| `Form_Expense` | Uses the form: another form |
| `Template_Accents` | Reply using: a path accents |
| `Template_Long` | Reply using: a path long |
| `Sound_Long` | Play a sound: a long path |
| `Property_Author` | Document field Author |
| `Property_Category` | Document field Category |
| `Property_Comments` | Document field Comments |
| `Property_Company` | Document field Company |
| `Property_DocumentSubject` | Document field Document Subject |
| `Property_EditTime` | Document field Edit Time |
| `Property_Keywords` | Document field Keywords |
| `Property_LastAuthor` | Document field Last Author |
| `Property_Manager` | Document field Manager |
| `Property_PresentationFormat` | Document field Presentation Format |
| `Property_RevisionNumber` | Document field Revision Number |
| `Property_Template` | Document field Template |
| `Property_Title` | Document field Title |
| `Property_Bytes` | Document field Bytes |
| `Property_Characters` | Document field Characters |
| `Property_HiddenSlides` | Document field Hidden Slides |
| `Property_Lines` | Document field Lines |
| `Property_MultimediaClips` | Document field Multimedia Clips |
| `Property_Notes` | Document field Notes |
| `Property_Pages` | Document field Pages |
| `Property_Paragraphs` | Document field Paragraphs |
| `Property_Slides` | Document field Slides |
| `Property_Words` | Document field Words |
| `Property_CreationTime` | Document field Creation Time |
| `Property_LastSavedTime` | Document field Last Saved Time |
| `Property_Printed` | Document field Printed |
| `Property_Text_contains` | A text field's condition "contains" |
| `Property_Text_is` | A text field's condition "is" |
| `Property_Text_doesnt_contain` | A text field's condition "doesnt_contain" |
| `Property_Number_equals` | A number field's condition "equals" |
| `Property_Number_not_equal` | A number field's condition "not_equal" |
| `Property_Number_at_most` | A number field's condition "at_most" |
| `Property_Number_at_least` | A number field's condition "at_least" |
| `Property_Number_more_than` | A number field's condition "more_than" |
| `Property_Number_less_than` | A number field's condition "less_than" |
| `Property_Date_before` | A date field's condition "before" |
| `Property_Date_after` | A date field's condition "after" |
| `Property_Several` | Three criteria at once |
| `Property_Accents` | A text value outside ASCII |
| `Property_FormShort` | A form's field of type short |
| `Property_FormLong` | A form's field of type long |
| `Property_FormText` | A form's field of type text |
| `Property_FormDate` | A form's field of type date |
| `Property_TwoForms` | Two forms chosen |
| `Categories_Empty` | Categories: nothing typed, refused ("The message category must have a description"); then Business |
| `Categories_Semicolons` | Categories: ";;", which tidies to nothing and leaves the value unset; then Business |
| `Flag_Blank` | Flag message: the flag emptied, refused ("The message flag must have a description"); then Follow up |
| `Flag_LeadingSpace` | Flag message: a flag typed with a space before it |
| `Flag_DaysLetter` | Flag message: a letter in the days, refused ("Please enter a whole number between 0 and 365."); then 1 day |
| `Flag_DaysHuge` | Flag message: more days than an int holds, refused ("Please enter a whole number between 0 and 365."); then 1 day |
| `Flag_366Days` | Flag message: 366 days, refused ("Please enter a whole number between 0 and 365."); then 1 day |
| `Flagged_Reopen` | Flagged for: Follow up, then opened again and changed to Call |
| `Flag_Reopen` | Flag message: Follow up in 3 days, then opened again and changed to Call in 5 |
| `Sensitivity_ReopenPersonal` | Marked as sensitivity: Personal, then opened again (it shows Personal) and OK |
| `Sensitivity_ReopenPrivate` | Marked as sensitivity: Private, then opened again (it shows Private) and OK |
| `Sensitivity_ReopenConfidential` | Marked as sensitivity: Confidential, then opened again (it shows Confidential) and OK |
| `Importance_ReopenLow` | Marked as importance: Low, then opened again (it shows Low) and OK |
| `Importance_ReopenHigh` | Marked as importance: High, then opened again (it shows High) and OK |
| `Dates_Reopen` | Date received: after and before, then opened again (it shows both) and OK |
| `CustomAction_Again` | Perform a custom action: chosen, then opened again and OK |
| `Move_Twice` | Move it to: Projects, then opened again and changed to Customers |
| `From_Cancel` | From: the address book cancelled, then Bob Jones chosen |
| `Move_Cancel` | Move it to: the folder chooser cancelled, then Projects chosen |
| `Form_Cancel` | Uses the form: the form chooser cancelled, then Vacation Request chosen |
| `Move_StoreTop` | Move it to: the top of the mailbox itself |
| `Move_NoRights` | Move it to: a public folder Kim may only read, refused ("You don't have appropriate permissions for this folder."); then Projects |
| `Words_EmptyOK` | Specific words: OK with nothing typed, which leaves the value unset; then report |
| `Size_Letter` | Size: "1a0" typed at least, whose letter is refused with a beep, and 100 at most |
| `Size_SevenDigits` | Size: seven digits typed at most, whose last is refused with a beep |
| `Size_MostBelowLeast` | Size: at least 500 and at most 100, refused ("Please enter an integer between 500 and 999999."); then at most 1000 |
| `Defer_Letters` | Defer delivery: "abc", refused ("Please enter a positive integer."); then 30 |
| `Defer_Minus` | Defer delivery: "-5", refused ("Please enter an integer between 1 and 120."); then 30 |
| `Defer_Huge` | Defer delivery: "99999999999", refused ("Please enter an integer between 1 and 120."); then 30 |
| `Defer_0` | Defer delivery: "0", refused ("Please enter an integer between 1 and 120."); then 30 |
| `Defer_121` | Defer delivery: "121", refused ("Please enter an integer between 1 and 120."); then 30 |
| `Defer_Trailing` | Defer delivery: "30 min", a word after the number, refused ("Please enter a positive integer."); then 30 |
| `Defer_Plus` | Defer delivery: "+5", taken as 5 |
| `Defer_Spaces` | Defer delivery: " 30 ", taken as 30 |
| `Dates_Invalid` | Date received: "someday" after, refused ("Please enter a valid date."); then 3/15/97 |
| `Dates_Reversed` | Date received: before earlier than after, refused ("Please enter a date in the 'Before' box that is after"); then before 12/31/98 |
| `Dates_Untick` | Date received: after ticked and typed, then unticked; before 12/31/97 |
| `Dates_UntickBefore` | Date received: after 1/1/97, and before ticked and typed, then unticked |
| `Dates_Weekday` | Date received: "Mon 3/17/97", a weekday before the date |
| `Dates_Trailing` | Date received: "3/17/97 xyz", a word after the date |
| `Dates_Feb29` | Date received: 2/29/96, then opened again and OK |
| `Dates_1901` | Date received: 1/1/1901 |
| `Dates_1900` | Date received: 1/1/1900 |
| `Dates_Before1900` | Date received: after 12/1/1899 and before 12/15/1899, both before OLE's day 0 (12/30/1899), refused ("Please enter a date in the 'Before' box that is after 12/1/99 .", and so is 1/1/1900); then before 1/1/2000, which is taken |
| `Dates_Year10000` | Date received: 1/1/10000 after, which Outlook takes without a message, keeping the date the box had |
| `From_PersonalList_Yes` | From: a personal distribution list, Friends, answered Yes to "'Friends' is a personal distribution list that may not be used with this feature": its members are used |
| `From_PersonalList_No` | From: a personal distribution list, Friends, answered No to "'Friends' is a personal distribution list that may not be used with this feature": the value is left unset, and Bob Jones is then chosen |
| `CustomAction_ChangeTwice` | Perform a custom action: its Change... dialog opened twice |
| `Sound_Cancel` | Play a sound: Escape in "Select a Sound to Play" leaves the value unset; then a sound chosen |
| `Template_Cancel` | Reply using: Cancel in "Select a Reply Template" leaves the value unset; then a template chosen |
| `Template_Reopen` | Reply using: a template chosen, then the value clicked again (the dialog opens in the template's folder) and another chosen |
| `Template_Reopen_Cancel` | Reply using: a template chosen, then the value clicked again and Cancel: the template is kept |
| `Sound_AllFiles` | Play a sound: "All Files (*.*)" picked from "Files of type", and a file that isn't a .wav clicked in the list, then Open |
| `Property_Remove` | Document properties: two criteria added, the first selected and Removed |
| `Property_NotAdded_Yes` | Document properties: OK with a criterion not added to the list, and Yes to "You have a partially-specified criterion...": Outlook puts back the value box as it last took it (empty), so the value is typed again, Add to List, then OK |
| `Property_NotAdded_No` | Document properties: one criterion added, a second not, and No to "You have a partially-specified criterion...": the dialog closes with the first |
| `Property_Reopen` | Document properties: one criterion, then the value clicked again and a second added |
| `Property_FormReopen` | Document properties: a form's field, then the value clicked again and OK |
| `Property_Date_Invalid` | Document properties: the date "notadate" (refused or not), then 3/15/97 if refused |
| `Property_Date_Weekday` | Document properties: the date "Sat 3/15/97" (refused or not), then 3/15/97 if refused |
| `Property_Date_Trailing` | Document properties: the date "3/15/97 xyz" (refused or not), then 3/15/97 if refused |
| `Property_Number_0` | Document properties: Pages "0" refused, then 7 |
| `Property_Number_Letters` | Document properties: Pages "abc" refused, then 7 |
| `Property_Number_3000000000` | Document properties: Pages "3000000000" refused, then 7 |
| `Property_Number_26Digits` | Document properties: Pages "11111111111111111111111111" refused, then 7 |
| `Property_Number_2pow54` | Document properties: Pages "18014398509481983" refused, then 7 |
| `Property_Number_1e-400` | Document properties: Pages "1e-400" refused, then 7 |
| `Property_Number_1e400` | Document properties: Pages "1e400" refused, then 7 |
| `Property_Number_1e5000` | Document properties: Pages "1e5000" refused, then 7 |
| `Property_Number_1e-5000` | Document properties: Pages "1e-5000" refused, then 7 |
| `Property_Number_1e6000` | Document properties: Pages "1e6000" refused, then 7 |
| `Property_Number_1e-6000` | Document properties: Pages "1e-6000" refused, then 7 |
| `Property_Number_2pow64` | Document properties: Pages "18446744073709551615" refused, then 7 |
| `Property_Number_Minus` | Document properties: Pages "-7", saved as -7 |
| `Property_Number_Plus` | Document properties: Pages "+7", saved as 7 |
| `Property_Number_Space` | Document properties: Pages " 7", saved as 7 |
| `Property_Number_Decimal` | Document properties: Pages "1.1", saved as 1 |
| `Property_Number_1e3` | Document properties: Pages "1e3", saved as 1 |
| `Property_Number_1e-320` | Document properties: Pages "1e-320", saved as 1 |
| `Property_Number_Max` | Document properties: Pages "2147483647", saved as 2147483647 |
| `Property_Number_Min` | Document properties: Pages "-2147483648", saved as -2147483648 |
| `Property_Number_AlmostOne` | Document properties: Pages "0.99999999999999999999", saved as 0 |
| `Property_FormShort_0` | A form's short field Days: "0", then 7 if refused |
| `Property_FormShort_Minus` | A form's short field Days: "-7", then 7 if refused |
| `Property_FormShort_40000` | A form's short field Days: "40000", then 7 if refused |
| `Property_FormShort_3000000000` | A form's short field Days: "3000000000", then 7 if refused |
| `Property_FormLong_0` | A form's long field Total: "0", then 7 if refused |
| `Property_FormLong_Minus` | A form's long field Total: "-7", then 7 if refused |
| `Property_FormLong_40000` | A form's long field Total: "40000", then 7 if refused |
| `Property_FormLong_3000000000` | A form's long field Total: "3000000000", then 7 if refused |
| `Property_FormYesNo` | A form's yes/no field (Approved, PT_BOOLEAN): its Condition list is Yes and No, and No is picked |
| `Property_FormEnum` | A form's enumerated field (SpecialType=1, Low/Normal/High), High picked from the list |
| `Property_FormMapiField` | A form's field that is a MAPI property (NmidInteger 0x0037 in PS_MAPI) |
| `Property_FormTypes` | A form's Unicode, multi-valued text and multi-valued number fields; its double and currency fields aren't offered |
| `Property_FormNoFields` | A form with no fields chosen, then a document field |
| `Property_FormsNone` | Forms... and Close with no form chosen, then a document field |
| `Property_FormsCancel` | Forms... and Escape in the Select Forms dialog, then a document field |
| `Property_FormsTwice` | Forms... twice: Vacation Request, then Expense Report added |
| `Property_Many` | Document properties: 33 criteria |
| `Property_LongValue` | Document properties: a text value of 3001 characters |
| `From_TwelveLong` | From: the 255-character name twelve times, a description line of over 3000 characters |
| `Property_RemoveLast` | Document properties: two criteria added, the second selected and Removed |
| `Property_RemoveOnly` | Document properties: one criterion added and Removed, leaving the list empty; then another added |
| `Property_FormEnum_Copy` | Property_FormEnum's rule (a form's enumerated field, High) copied with the window's Copy |
| `Property_Number_Syntax_Point5` | Document properties: Pages ".5", saved as 0 |
| `Property_Number_Syntax_07` | Document properties: Pages "07", saved as 7 |
| `Property_Number_Syntax_0e1` | Document properties: Pages "0e1", refused, then 7 |
| `Property_Number_Syntax_PointE` | Document properties: Pages ".e", refused, then 7 |
| `Property_Number_Syntax_0Point05` | Document properties: Pages "0.05", saved as 0 |
| `Property_Number_Syntax_1Point5e3` | Document properties: Pages "1.5e3", saved as 1 |
| `Property_Number_Syntax_1ePlus3` | Document properties: Pages "1e+3", saved as 1 |
| `Property_Number_Syntax_1e3Plain` | Document properties: Pages "1e3", saved as 1 |
| `Property_Number_Syntax_1eMinus0` | Document properties: Pages "1e-0", saved as 1 |
| `Property_Number_Syntax_1ePlusX` | Document properties: Pages "1e+x", saved as 1 |
| `Property_Number_Syntax_26Nines` | Document properties: Pages "99999999999999999999999999", refused, then 7 |
| `Defer_Overflow` | Defer delivery: "4294967295", the largest unsigned long, refused ("Please enter an integer between 1 and 120."); then 30 |
| `CustomAction_NoChoice` | Perform a custom action: OK in Select Custom Action with no action chosen, which leaves the value unset; then chosen |
| `CustomAction_BadLocation` | Perform a custom action, with a registration for another version ("3.0;...") registered before the Rules Wizard opens: the action picked and Change... pressed, then whatever opened closed and the dialog cancelled; the registration put right and the action chosen |
| `CustomAction_BadLocation_NoSemicolon` | Perform a custom action, with "4.0" without the ";" after it registered before the Rules Wizard opens: the action picked and Change... pressed, then whatever opened closed and the dialog cancelled; the registration put right and the action chosen |
| `CustomAction_MissingDll` | Perform a custom action, with a DLL that isn't there registered before the Rules Wizard opens: the action picked and Change... pressed, then whatever opened closed and the dialog cancelled; the registration put right and the action chosen |
| `CustomAction_BadOrdinal` | Perform a custom action, with an ordinal the DLL doesn't export registered before the Rules Wizard opens: the action picked and Change... pressed, then whatever opened closed and the dialog cancelled; the registration put right and the action chosen |
| `Property_Number_Syntax_1eMinus005` | Document properties: Pages "1e-005" (an exponent with leading zeros) |
| `Property_Number_Syntax_1e05` | Document properties: Pages "1e05" (an exponent with leading zeros) |
| `R4x_Property_Number7` | Outlook started with Property_Number_equals's own copy, its document property Pages with NumberMatch 7 (outside the dialog's list of conditions); Modify, Next, and the value clicked in the conditions page's description opens the Document or Form Properties dialog; the criterion double-clicked in its list, Cancel, and Cancel in the wizard (Yes to "...discard these changes?") |
| `R4x_Property_Text3` | Outlook started with Property_Text_is's own copy, its document property Title with StringMatch 3 (outside the dialog's list of conditions); Modify, Next, and the value clicked in the conditions page's description opens the Document or Form Properties dialog; the criterion double-clicked in its list, Cancel, and Cancel in the wizard (Yes to "...discard these changes?") |
| `R4x_Property_Date2` | Outlook started with Property_Date_before's own copy, its document property Creation Time with DateMatch 2 (outside the dialog's list of conditions); Modify, Next, and the value clicked in the conditions page's description opens the Document or Form Properties dialog; the criterion double-clicked in its list, Cancel, and Cancel in the wizard (Yes to "...discard these changes?") |
| `R4x_Property_ShortNumber7` | Outlook started with Property_Number_equals's own copy, its document property's tag made PT_I2 (a short number) with NumberMatch 7; Modify, Next, the value clicked, the criterion double-clicked in the Document or Form Properties dialog's list, Cancel, and Cancel in the wizard (Yes to "...discard these changes?") |
| `R4x_Export_ClassCountBoundary` | Outlook started with Property_TwoForms's own copy, the rule's name made longer ("Value" and 3,800-odd x's) so that Export writes the 0x00DF parameter's NumberOfClasses (2: Vacation Request's and Expense's classes) at byte 4094 of the export, across the end of CArchive's 4096-byte buffer |
| `R4x_Property_None` | Outlook started with Property_Number_equals's own copy, its 0x00DF parameter with no document properties (NumberOfProperties 0) |
| `Y_Property_Number_Syntax_1e` | Document properties: Pages "1e" (an exponent letter with no digit after it: strtod backs up to before the letter) |

## Rules

A rule's name, "Turn on this rule", a rule for every message, and every element at once.

| Case | What it covers |
|---|---|
| `Name_Default` | the name Outlook gives a rule |
| `Name_Accents` | a name outside ASCII |
| `Name_Long` | a 255-character name |
| `Off` | a rule with "Turn on this rule" cleared |
| `NoCondition` | a rule for every message |
| `Sent_NoCondition` | a rule for every message sent |
| `EveryCondition` | every condition for received messages, in one rule |
| `EveryAction` | every action for received messages, in one rule |
| `EveryException` | every exception for received messages, in one rule |
| `Sent_Everything` | every condition, action and exception for sent messages, in one rule |
| `Template_MoveFromSomeone` | a rule from the template #0, its values filled in |
| `Template_MoveSentToList` | a rule from the template #2, its values filled in |
| `Template_NotifyImportant` | a rule from the template #3, its values filled in |
| `Template_MoveContent` | a rule from the template #4, its values filled in |
| `Template_DeleteConversation` | a rule from the template #5, its values filled in |
| `Template_FlagFromSomeone` | a rule from the template #6, its values filled in |
| `Template_AssignSent` | a rule from the template #7, its values filled in |
| `Template_AssignContent` | a rule from the template #8, its values filled in |
| `Template_MoveSent` | a rule from the template #9, its values filled in |
| `Template_NotifyPrivate` | a rule from the template #10, its values filled in |
| `Back_Conditions` | a condition ticked, Next, < Back, Next, and an action ticked |
| `Back_Exception` | an exception ticked, Next, < Back to the exceptions, and Finish there |
| `Untick` | two conditions ticked, and the first unticked |
| `Event_No` | a condition ticked, < Back, "When I send a message", and No to "Changing the event type will remove all conditions...": the rule is kept |
| `Event_ClearAll` | a condition, an action and an exception ticked, then "When I send a message" and Yes: the rule is emptied, and made again for sent messages |
| `Event_FromTemplate` | the template "Move messages sent to a distribution list" picked, then "When I send a message" and Yes: the template's condition and action are removed |
| `NoCondition_No` | Next with no condition, and No to "This rule will be applied to every message you receive. Is this correct?": a condition is ticked then |
| `NoAction_Yes` | Finish with no action, and Yes to "This rule does not specify an action to be taken. Continue anyway?" |
| `NoAction_No` | Finish with no action, and No to "Continue anyway?": back to the actions, one ticked, and Finish again |
| `Rule_Empty` | nothing ticked on any page, and Yes to both questions: the name is the event's |
| `Next_Unset` | "with specific words in the subject" ticked and Next before its words are set: refused, then set |
| `Finish_Unset` | Finish with "from" not set (the first template's) on the first page and on the conditions page, and with its folder not set on the actions page: each refused, then the value set |
| `Finish_ValueEmptied` | the category changed to ";;" on the last page, which leaves it not set: Finish refused, then the category set again |
| `Finish_Conditions` | Finish on the conditions page, back from the actions |
| `Finish_Actions` | Finish on the actions page |
| `Finish_Exceptions` | Finish on the exceptions page |
| `Finish_Page1` | Finish on the first page, after the condition and action were ticked |
| `Name_Cleared` | the name emptied: Finish is disabled, so clicking it does nothing; then a name typed |
| `Name_Spaces` | a name of spaces only and Finish: "This rule must have a name...", then a name typed |
| `Name_LeadingSpace` | a name with spaces before it |
| `ClientOnly_LongName` | a client-only rule with a long name: the message shortens it |
| `Wizard_Cancel` | a rule made, then New, a condition ticked and Cancel: no rule added |
| `Tick_Click` | an element ticked with the mouse on its check box |
| `Wizard_CtrlTab` | Ctrl+Tab on the conditions page (Ctrl held down while the wizard takes Tab), then the rule made |
| `CreateRule_From` | Create Rule on a message received from Bob Jones: "from Bob Jones" and "delete it" |
| `CreateRule_Subject` | Create Rule on a received message: "with Budget review in the subject" and "delete it" |
| `CreateRule_ClientOnly` | Create Rule on a received message: "from Bob Jones" and "assign it to the Business category", a client-only rule |
| `CreateRule_Second` | a rule made in the Rules Wizard and OK; then Create Rule on mail from Bob Jones ("from Bob Jones", "delete it"): the new rule goes at the top of the list, before the one already there |
| `Name_FireDam` | two rules, the second named __%FIRE%DAM__, and OK; the window opened again, where that rule isn't listed, the other renamed, and OK, which drops it from the file |
| `Finish_Conditions_Empty` | New, Next and Finish on the conditions page with nothing ticked: only "This rule does not specify an action to be taken. Continue anyway?" (Yes), not "...every message..."; the rule is client-only |
| `Finish_Page1_Empty` | New, and Finish at once on the first page: only "This rule does not specify an action..." (Yes) |
| `Event_Finish` | a condition ticked, < Back, "When I send a message", and Finish (not Next): Yes to "Changing the event type will remove all conditions...", then to "...does not specify an action...": an empty rule for sent messages |
| `Event_Finish_No` | a condition ticked, < Back, "When I send a message", and Finish: No to "Changing the event type...", and the wizard finishes the rule as it was, for received messages (Yes to "...does not specify an action...") |
| `Event_No_Sent` | "When I send a message..." on a new rule, and No to "Changing the event type...": the rule stays for received messages; a condition, < Back, "When I receive a message..." (already chosen), and an action ("mark it as high importance") |
| `Next_Unset_Exception` | "except if from people" ticked on the exceptions page and Next before it is set: refused, then set |
| `Finish_LaterUnset` | the first template ("from" and "move it to the specified folder") with its person set, then Finish on the conditions page while the folder isn't: refused, then the folder set |
| `CreateRule_Importance` | Create Rule on a message of high importance (PR_IMPORTANCE 2): "marked as high importance" ticked, its value the message's, and "delete it" |
| `CreateRule_Sensitivity` | Create Rule on a private message (PR_SENSITIVITY 2): "marked as private" ticked, and "delete it" |
| `CreateRule_Flagged` | Create Rule on a message flagged "Call" (PidLidFlagRequest, PR_FLAG_STATUS 2): "flagged for Call" ticked, its value the message's, and "delete it" |
| `CreateRule_Categories` | Create Rule on a message with the categories Business and Personal (Keywords): "assigned to the categories" ticked, its value the message's, and "delete it" |
| `CreateRule_NoRecipients` | Create Rule on a message with no recipients (sent with everyone on Bcc): "sent to" gets no value of the message's; "from Bob Jones" ticked and "delete it" |
| `CreateRule_Back` | Create Rule on a received message: "from Bob Jones" ticked, Next, < Back (the condition is still ticked), Next, "delete it" and Finish |
| `Wizard_TabToValue` | "with budget in the subject", then on the actions page "move it to the specified folder" ticked, Tab into the rule description (its first value is selected), Down to the folder's value and Enter, which opens the folder chooser |
| `Wizard_ShiftTabDescription` | "sent directly to me" ticked (a description with no value), Tab, and Shift+Tab round the page and the wizard's buttons into the description from the control after it: the description passes the focus on each way |
| `Description_ClickPlainText` | a click on the rule description's text that isn't a value (its first line): nothing opens |
| `Description_DragToOtherValue` | "with specific words in the subject" and "from people" ticked, the button pressed on one value and let go on the other: the second's dialog opens |
| `Wizard_OwnButton_Pressed` | the wizard's owner-drawn button (0x4001, left of Cancel) held down with the mouse and let go |
| `Wizard_Tooltips` | the mouse left on the wizard's controls (EnableToolTips): on its own button (0x4001) but moved off the wizard before the tip's delay; on 0x4001 for a second; on Next, on the first page's list and on a bare part of the wizard; on 0x4001 again and a key pressed; then left there past the tip's autopop delay. The tip "Office Assistant" shows each time the mouse rests on 0x4001 |
| `R3a_Finish_Unset_Exception` | "except if from people" ticked on the exceptions page and Finish before it is set: "A value in the Rule Description box has not been set.", then set and Finish |
| `R3a_Finish_EveryMessage_DontResolve` | rulewiz.ini with DontResolve=1 in Outlook's folder, so the conditions page's Next doesn't ask about a rule with no condition; nothing ticked there, "delete it" on the actions page, and Finish on the last page: Finish asks "This rule will be applied to every message you receive. Is this correct?" (Yes) |
| `Finish_Page1_NoAction_No` | New, and Finish at once on the first page: No to "This rule does not specify an action...", which keeps the wizard open; then a condition, an action, a name and Finish |
| `Finish_Page1_NoCondition` | New, Next with no condition (Yes to "...every message..."), "delete it" ticked, < Back twice and Finish on the first page: the first page asks again "This rule will be applied to every message you receive. Is this correct?" (Yes) |
| `Event_Sent_No` | New, "When I send a message" (Yes to "Changing the event type..."), Next, "which has an attachment" ticked, < Back, "When I receive a message..." and No: Outlook puts the sent event back and its button takes the focus; then "notify me when it is read", a name and Finish: a rule for sent messages |
| `Finish_Conditions_NoAction_No` | a condition ticked and Finish on the conditions page: No to "This rule does not specify an action to be taken. Continue anyway?" keeps the wizard on the page; Next, "delete it" and Finish |
| `Wizard_DescriptionKeys` | keys in the page's rule description: "sent directly to me" (no value) ticked, its text clicked, Enter (no value to open) and Down (no value after it); then "with specific words" and "from people" ticked, Tab into the description (the first value selected), Right (the next value), Up (back), Left (none before it), and Escape, which cancels the wizard |
| `Description_ReleaseOnValue` | "with specific words in the subject" and "from people or distribution list" ticked, Tab into the rule description; the button pressed on the page above it and the mouse moved onto the words' value (which selects it), Up (which selects the people value), and the button let go without moving: the words dialog opens; then "from people" unticked |
| `CreateRule_InProjects` | "with Budget in the subject, move it to Projects" (client-only), Update server Manually, OK; Budget mail arrives and the rule moves it; Go to Folder (Ctrl+Y) Projects, the message opened and Tools > Create Rule: "with Budget review in the subject" and "move it to the specified folder", which starts with Projects, the message's folder |
| `CreateRule_NoSender` | Create Rule on a message with no sender properties (none of PR_SENDER_ADDRTYPE, _NAME, _EMAIL_ADDRESS, _ENTRYID or _SEARCH_KEY): "from" gets an address of PT_ERROR values; "with No sender in the subject" ticked and "delete it" |
| `R4x_Cancel_Conditions` | Modify, Next, "which has an attachment" ticked on the conditions page, and Cancel: "Any changes made to this rule are not yet saved; do you really wish to discard these changes?" No keeps the wizard open; Cancel again and Yes: the rule is as it was |
| `R4x_Cancel_Page1` | Modify, "When I send a message" on the first page (Yes to "Changing the event type..."), and Cancel: Yes to "...discard these changes?": the rule is as it was |
| `R4x_Finish_EveryMessage_No` | rulewiz.ini with DontResolve=1, nothing ticked on the conditions page, "delete it", and Finish on the last page: No to "This rule will be applied to every message you receive. Is this correct?" keeps the wizard open; Finish again and Yes |
| `R4x_Finish_Page1_No` | New, Next with no condition (Yes to "...every message..."), "delete it", < Back twice and Finish on the first page: No to the question asked again keeps the wizard open; Finish again and Yes |
| `R4x_CreateRule_InProjects_BackNext` | "with Budget in the subject, move it to Projects" (Update server Manually), OK; Budget mail arrives and the rule moves it; Go to Folder (Ctrl+Y) Projects, the message opened and Tools > Create Rule: "with Budget review in the subject" ticked, Next, "move it to the specified folder" (which starts with Projects, the message's folder) ticked, < Back and Next again: the actions page lists Create Rule's move with it already in the rule; Next, Next, Finish |
| `R4x_CreateRule_InProjects_InboxBackNext` | as R4x_CreateRule_InProjects_BackNext, with the move's folder changed from Projects (Create Rule's choice) to the Inbox before < Back and Next: the actions page is built again with the move in the rule but not with the folder Create Rule offered |
| `Y_Description_PageKeys` | fourteen conditions ticked, so the page's rule description holds more lines than it shows; its first line clicked, then Page Down twice, Page Up twice, End, Home and "x" (keys its WM_KEYDOWN handler passes on to the list box), Shift+Tab back to the list of conditions, Tab into the description again and Tab out of it (WM_NEXTDLGCTL), and Escape, which cancels the wizard; then rule A |
| `Assistant_Teaser_Yes` | the teaser's Yes, please provide help; the tip on the next page; the Office Assistant button |
| `Assistant_Button_Twice` | the Office Assistant button twice, then Help with this feature |
| `Assistant_Alerts_On` | a value left unset with Display alerts on: the Assistant's balloon |
| `Assistant_Alerts_Off` | Display alerts turned off in the Office Assistant's Options, then a value left unset |

## Window

The Rules Wizard window's own buttons, and the window opened again or at start-up on rules Outlook already holds. New puts each rule at the top of the list.

| Case | What it covers |
|---|---|
| `Three` | three rules: each new one goes to the top |
| `MoveUp` | the last rule moved up |
| `MoveDown` | the first rule moved down |
| `Copy` | a rule copied: "Copy of" its name, at the end, turned off |
| `Delete` | the middle rule deleted |
| `DeleteAll` | the only rule deleted: Export Rules says "There are no rules defined for export.", so there is only Outlook's own copy |
| `Rename` | a rule renamed |
| `TurnOff` | a rule turned off in the list |
| `TurnOn` | a rule made off, turned on in the list |
| `Many` | twenty rules |
| `Window_Reopen` | two rules, OK, and the window opened again: the rules Outlook holds are listed, and OK saves them again |
| `Window_Reopen_Rename` | two rules, OK, the window opened again and a rule renamed |
| `Move_FolderDeleted` | a rule moving to Customers, OK; Customers deleted, and the window opened again: the rule is listed turned off, its folder unset, and OK says "A value in the Rule Description box has not been set". The folder chosen again (Projects) in the window's description, and the rule turned on |
| `Startup_Load` | Outlook started with a rules file (Window_Three's own copy): it loads the rules as it starts, and the window lists them |
| `Window_F1` | F1 in the Rules Wizard window, after a rule was made: its accelerator asks for Help |
| `Modify_Sent` | Modify on the rule with every element for sent messages, through each page to Finish |
| `Modify_Template` | Modify on a rule made from "Delete a conversation", through each page to Finish |
| `Modify_Exception` | Modify on a rule with an exception, through each page to Finish |
| `Window_Rename_Empty` | a rule renamed to nothing: "The rule must have a name", and then renamed |
| `Window_Rename_Spaces` | a rule renamed to spaces alone: "The rule must have a name", and then renamed |
| `Window_Rename_LeadingSpace` | a rule renamed to a name starting with spaces, kept as typed |
| `Window_Delete_LongName` | a rule with a name of more than 22 characters deleted: the question shortens the name |
| `Window_MoveUp_Fourth` | the fourth of four rules moved up |
| `Window_Rename_Third` | the third rule renamed |
| `Window_Copy_Third` | the third rule copied eight times in a row: the window's list of rules takes more room for its eleventh |
| `Window_EditValue` | a value changed in the window's own rule description: the words of the top rule |
| `Window_TurnOff_Click` | a rule turned off with a mouse click on its check box |
| `Window_AltN` | New... by the window's accelerator, Alt+N |
| `Window_DelKey` | Delete by its key, Del |
| `Startup_FileMissing` | Outlook started in a profile it has saved rules in (Window_Three's), with the rules file gone: the loader falls back to the profile's own copy (0x60030102), which Outlook 97 never writes, so the window opens with no rules (the server is a new one, with no rules to conflict with). OK there, with no rules and nothing changed, writes no file, so a rule is made, which OK saves |
| `Startup_Load_TemplateDirectory` | Outlook started with Template_Reopen's own copy, whose footer has a template folder: the folder is read as Outlook starts, and OK saves it again |
| `Startup_NoArrivalRule` | Outlook started with Rules_Off's own copy, whose only rule is off: no rule runs on arriving mail, so Outlook sets up no new-mail handler |
| `Save_ReadOnly` | a rule, OK; OUTLOOK.RWZ made read-only, the window opened again, the rule renamed and OK: Outlook can neither delete nor make the file, says nothing, and the file keeps the old name (the export has the new one) |
| `Exit` | a rule, OK, and File > Exit: RULESWIZ's extension objects are released as Outlook ends, and the rules file isn't written again |
| `Profile_COM1` | a rule, in a profile named "COM1", a device name: the rules file is COM_.RWZ, the name's last character replaced with _ |
| `Profile_CON` | a rule, in a profile named "CON", a device name: the rules file is CO_.RWZ, the name's last character replaced with _ |
| `Boundary_Footer` | 15 rules whose names put the ends of OK's 0x200-byte write buffer inside chosen fields of Outlook's own copy (Footer) |
| `Startup_Load_Boundary_Footer` | Outlook started with Boundary_Footer's own copy: the ends of the start-up load's 0x200-byte read buffer fall inside the same fields |
| `Boundary_Timestamp` | 14 rules whose names put the ends of OK's 0x200-byte write buffer inside chosen fields of Outlook's own copy (Timestamp) |
| `Startup_Load_Boundary_Timestamp` | Outlook started with Boundary_Timestamp's own copy: the ends of the start-up load's 0x200-byte read buffer fall inside the same fields |
| `Boundary_Addresses` | 14 rules whose names put the ends of OK's 0x200-byte write buffer inside chosen fields of Outlook's own copy (Addresses) |
| `Startup_Load_Boundary_Addresses` | Outlook started with Boundary_Addresses's own copy: the ends of the start-up load's 0x200-byte read buffer fall inside the same fields |
| `Modify_Second` | Modify on the second rule, through each page to Finish |
| `Modify_Off` | Modify on a rule that is turned off, through each page to Finish |
| `Modify_Rename` | Modify, and the name changed on the last page |
| `Window_EditValue_Second` | a value of the second rule changed in the window's description: its words |
| `Window_UnsetValue_UpdateNow` | Update server: Manually; a rule's category emptied in the window's description (";;", which leaves it unset); then Options and Update Now: "A value in the Rule Description box has not been set."; OK, and the category set again |
| `Window_Empty_Tab` | the only rule deleted, and the Rules Wizard window's controls tabbed through: the empty list of rules and the empty description each take the focus |
| `CustomAction_Uninstalled` | a custom action chosen and the rule made; the action's registration then removed, its value opened again in the window, and OK |
| `R3a_Startup_Version960705` | Outlook started with a rules file stamped 960705 (Window_Three's own copy with that stamp): "There was an error reading your rules: your rules contains an incorrect schema.", the file is deleted and the window opens with no rules; a rule made and OK |
| `R3a_Startup_Version980413` | Outlook started with a rules file stamped 980413 (Window_Three's own copy with that stamp): "There was an error reading your rules: your rules contains an incorrect schema.", the file is deleted and the window opens with no rules; a rule made and OK |
| `R3a_Startup_Cut6` | Outlook started with a rules file cut short after 6 bytes, inside the header's first u32 after the version stamp; a rule made and OK |
| `R3a_Startup_EventAllBits` | Outlook started with Window_Three's own copy whose first rule's event Flags are 0x0D (all three bits): the window describes it as "after the message arrives or after I send the message or after the server receives the message", and OK keeps the flags |
| `R3a_Startup_SentRuleReceivedElements` | Outlook started with 0x01F4's own copy whose rule is made a rule for sent messages (event Flags 0x04), though its condition, action and exception (0x00C8, 0x012D, 0x01F4) are offered only for received ones; Modify through each page (each lists the rule's elements beside the ones it offers) to Finish, with Yes to "Changing the event type will remove all conditions, actions and exceptions." |
| `R3a_Startup_DocumentProperty970101` | Outlook started with Property_Author's own copy as the Rules Wizard wrote it at version 970101 (that stamp, and its document properties without MatchIfMissing); the window opened and OK |
| `R3a_Boundary_BlockSize` | 10 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (BlockSize) |
| `R3a_Startup_Load_Boundary_BlockSize` | Outlook started with R3a_Boundary_BlockSize's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_Defer` | 10 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (Defer) |
| `R3a_Startup_Load_Boundary_Defer` | Outlook started with R3a_Boundary_Defer's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_EventFlags` | 10 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (EventFlags) |
| `R3a_Startup_Load_Boundary_EventFlags` | Outlook started with R3a_Boundary_EventFlags's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_FolderEntryID` | 10 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (FolderEntryID) |
| `R3a_Startup_Load_Boundary_FolderEntryID` | Outlook started with R3a_Boundary_FolderEntryID's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_PropertyField1` | 3 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (PropertyField1) |
| `R3a_Startup_Load_Boundary_PropertyField1` | Outlook started with R3a_Boundary_PropertyField1's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_PropertyField2` | 3 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (PropertyField2) |
| `R3a_Startup_Load_Boundary_PropertyField2` | Outlook started with R3a_Boundary_PropertyField2's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `R3a_Boundary_PropertyField3` | 3 rules whose names put the end of OK's 0x200-byte write buffer inside one field of Outlook's own copy (PropertyField3) |
| `R3a_Startup_Load_Boundary_PropertyField3` | Outlook started with R3a_Boundary_PropertyField3's own copy: the end of the start-up load's 0x200-byte read buffer falls inside the same field |
| `Modify_NoCondition_Finish` | Modify on a rule with no condition (NoCondition's) and Finish at on the conditions page: "This rule will be applied to every message. Is this correct?" (Yes) |
| `Modify_NoCondition_Finish_No` | Modify_NoCondition_Finish, answering No: the wizard stays; Finish again and Yes |
| `Modify_Third` | Modify on the third rule, through each page to Finish |
| `Window_EditValue_Third` | a value of the third rule changed in the window's description: its words |
| `Window_Empty_ClickDescription` | the Rules Wizard window with no rules: its empty rule description clicked, then its empty list of rules; then a rule made |
| `Startup_TemplateFolder_CRLF` | Outlook started with Template_Reopen's own copy, its template folder made by hand "C:\TEMPLATES\r\n" (length 14): the string is read up to the line break, which ends it; the rule turned off and on again, and OK saves the folder |
| `Startup_TemplateFolder_LF` | Outlook started with Template_Reopen's own copy, its template folder made by hand "C:\TEMPLATES\n" (length 13): the string is read up to the line break, which ends it; the rule turned off and on again, and OK saves the folder |
| `R4x_Startup_CutInSecondRule` | Outlook started with Window_Three's own copy cut short inside its second rule (after 0xC8 bytes, in its second element), so the first rule is loaded before the read fails: "There was an error reading your rules..."; a rule made and OK |
| `Y_Startup_UnknownElement` | Outlook started with Window_Three's own copy whose rule "First" has the element ID 0x0213 (a later version's) in place of 0x00C8: the start-up load stops with CArchiveException badIndex, which names no file; "There was an error reading your rules:" and its message, the file is deleted and the window opens with no rules; a rule made and OK |
| `Y_Startup_TemplateFolder_CRAtBufferEnd` | Outlook started with Template_Reopen's own copy, its rule renamed with a longer name and its template folder made "C:\TEMPLATES\r\n" (length 14), so that the CR is the last byte of the start-up load's 0x200-byte read buffer: the LF after it is read after a refill, and the string ends at the line break; the rule turned off and on again, and OK saves the folder |
| `Elements_Load_00DA_Address` | Outlook started with SentTo_Several's own copy, its 0x00CC changed to 0x00DA with its AddressParameter left in place: refused with "has a bad format." before anything after the ID is read; a rule is made and OK |
| `Elements_Load_00DA_NoParameter` | Outlook started with SentTo_Several's own copy, its 0x00CC changed to 0x00DA, NumberOfParameters 0 and no parameter: refused with "has a bad format." before anything after the ID is read; a rule is made and OK |
| `Elements_Load_00DB_Address` | Outlook started with SentTo_Several's own copy, its 0x00CC changed to 0x00DB with its AddressParameter left in place: refused with "has a bad format." before anything after the ID is read; a rule is made and OK |
| `Elements_Load_00DB_NoParameter` | Outlook started with SentTo_Several's own copy, its 0x00CC changed to 0x00DB, NumberOfParameters 0 and no parameter: refused with "has a bad format." before anything after the ID is read; a rule is made and OK |
| `R6a_Save_DiskFull_First` | a rule, and OK on a full disk, the first save: Outlook makes the file (CREATE_NEW), its one WriteFile fails with ERROR_DISK_FULL, and nothing is said; a file of 0 bytes is left |
| `R6a_Startup_EmptyFile` | Outlook started with the 0-byte rules file R6a_Save_DiskFull_First left; then a rule and OK |
| `R6a_Save_DiskFull_Rewrite` | a rule, OK; the window opened again, the rule renamed, the disk filled up, and OK: deleting the old file frees the cluster the new one needs, so the save works |
| `R6a_Save_DiskFull_Grows` | a rule of 621 bytes, OK (one cluster); the window opened again, the rule copied 7 times (over 4096 bytes), the disk filled up, and OK: the old file is deleted, the new one made, its write fails, and a file of 0 bytes is left |
| `R6a_Startup_Locked` | Outlook started with Window_Three's rules file open in another program for reading and writing (sharing both): Outlook's open, which shares only reading, fails, and it starts with no rules; the Rules Wizard then finds the server's rules conflict with the profile's (none): Client, and Yes to "There are no rules in your current selection. Do you wish to proceed?"; the program closes the file, and a rule and OK replace the file |
| `R6a_Startup_Locked_Held` | as R6a_Startup_Locked, but Server in the conflict (the two rules for received messages come back from the server, "delete it" as a move to Deleted Items), and the program keeps the file open: OK can't delete it, and the file keeps Window_Three's rules |
| `R6a_Startup_ByteLocked` | Outlook started with the first 16 bytes of Window_Three's rules file locked by another program that has it open for reading (LockFile): the open works, ReadFile fails with ERROR_LOCK_VIOLATION, and Outlook starts with no rules; Client in the conflict with the server; OK can't delete the file, which keeps Window_Three's rules |
| `R6a_Startup_ReadOnly` | Outlook started with Window_Three's rules file read-only: it reads it, and OK can't replace it |

## Options

The Options dialog, Import Rules, and the Exchange server: Inbox Assistant rules converted, the conflict between the profile's rules and the server's, rules uploaded, and deferred action messages. Outlook's own copy keeps the settings; the export doesn't.

| Case | What it covers |
|---|---|
| `Update_Automatically` | Update server: Automatically |
| `Update_Manually` | Update server: Manually |
| `Prompt_Off` | "Prompt to convert Inbox Assistant rules" cleared |
| `Prompt_On` | "Prompt to convert Inbox Assistant rules" ticked |
| `Import_Everything` | every element exported, every rule deleted, and the export imported: the second export is the first, byte for byte |
| `Options_ManualToAuto` | Update server: Manually, OK; then Automatically, which updates the server at once |
| `Options_Reopen` | Update server: Manually, OK; the Options dialog opened again and cancelled |
| `Options_OutOfDate` | Update server: Manually, a rule made and OK (the server's rules out of date); the window opened again, Automatically, OK, and the window opened again |
| `Convert_InboxAssistant_Yes` | an Inbox Assistant rule on the server, converted: Yes to "Would you like to convert these to Rules Wizard rules?" |
| `Convert_InboxAssistant_No` | an Inbox Assistant rule on the server, not converted: No |
| `Convert_InboxAssistant_DontPrompt` | an Inbox Assistant rule on the server, not converted: No and "Do not prompt me again" |
| `Convert_InboxAssistant_Ten` | ten Inbox Assistant rules on the server, converted (Yes), with "Importing Inbox Rules" shown |
| `Server_Conflict_Client` | the profile's rules (Window_Three's, uploaded) and a server that has none: Client, which uploads them |
| `Server_Conflict_Server` | the profile's rules (Window_Three's, uploaded) and a server that has none: Server, and Yes to "There are no rules in your current selection. Do you wish to proceed?": the rules for received messages go, and the one for sent messages, which isn't on the server, stays |
| `Server_Conflict_Cancel` | the profile's rules differ from the server's: Cancel, so the window doesn't open; then the Rules Wizard again, and Client |
| `ExceptSize_AtMostOnly_Upload` | uploaded: except if the size is at most 100 KB (at least left unset) |
| `ExceptSize_AtLeastOnly_Upload` | uploaded: except if the size is at least 10 KB. With At most left at 0, OK says "Please enter an integer between 10 and 999999.", so At most is then 999999 |
| `ExceptDates_BeforeOnly_Upload` | uploaded: except if received before 12/31/97 |
| `ExceptDates_Both_Upload` | uploaded: except if received after 1/1/97 and before 12/31/97 |
| `Dates_Feb29_2000_Upload` | uploaded: received after 2/29/2000 |
| `Dates_Before1900_Upload` | uploaded: received after 1/1/1850. Before 1/1/1851 was refused first ("Please enter a date in the 'Before' box that is after 1/1/50 ."), so Before is then cleared |
| `People_DeletedContact_Upload` | a rule from Alice (a Contacts entry); her contact deleted before OK uploads it |
| `DAM_Waiting` | Outlook started with the 0x0133 case's rule (sent directly to me, assign it to a category), which it uploaded as a client-only server rule; mail delivered while Outlook wasn't running left a deferred action message, which Outlook handles as it starts |
| `DAM_NotDefaultStore` | DAM_Waiting with Personal Folders the default store: the deferred action message isn't handled at start; the transport downloads the mail to Personal Folders and back-patches it, and Outlook then handles it on the downloaded copy |
| `ForwardCategory_Upload` | a client-only rule uploaded: sent directly to me, forward it to Bob and assign it to a category |
| `Forward_ShortSubject` | Outlook started with ForwardCategory_Upload's rule; mail with the subject "Hi" delivered while it wasn't running left a deferred action message, and Outlook forwards it as it starts ("FW: " is longer than the subject) |
| `Upload_ManyAgain` | eleven rules uploaded with OK; the window opened again, a rule renamed and OK: with more than ten rules, the upload shows "Updating the server" and first removes the rules the server has |
| `Profile_PSTOnly` | a profile with no Exchange mailbox (Personal Folders only): OK has no server to update, and the server's rules are left out of date |
| `Export_Cancel` | Export Rules, and Cancel in the Save As dialog: nothing is written; then Export Rules again |
| `Export_Escape` | Export Rules, and Escape in the Save As dialog |
| `Export_ReadOnly` | Export Rules to a read-only file: Yes to replace it, then "Unable to write to C:\LOCKED.RWZ; it is read-only or opened by someone else.", and the file is unchanged |
| `Export_LongName` | Export Rules to a 256-character path: "The filename you entered is too long.", the dialog stays, and a shorter one is typed |
| `Export_Overwrite` | Export Rules to a file that exists: Yes to "already exists. Do you want to replace it?" |
| `Export_Overwrite_No` | Export Rules to a file that exists: No to replacing it, and another name typed |
| `Export_UNC` | Export Rules to a network path (\\SERVER\SHARE) |
| `Run_NoMatch` | "with Budget in the subject, assign it to the Business category" (client-only), OK; mail with another subject arrives while Outlook runs, then mail with Budget in it: the rule is tested on each, and only the second gets the category |
| `Run_Exceptions` | "from Bob Jones, assign it to the Business category, except if the subject contains Lunch", OK; two messages from Bob arrive, one about lunch: only the other gets the category |
| `Run_StopProcessing` | two rules for Budget mail, the first in the list "delete it", the second "assign it to the Business category"; Update server Manually, OK; Budget mail arrives: it goes to Deleted Items, and the second rule doesn't run |
| `Run_FailingAction` | "with Budget in the subject, move it to Projects", Update server Manually, OK; Projects deleted, then Budget mail arrives: the move fails, the Rules in Error window lists the rule with "Cannot move to the 'Projects' folder.", and the rule is off. In the window again its folder is chosen again (Customers) and it is turned on |
| `RulesInError_Deactivate` | Run_FailingAction, then a click in Outlook's main window while the Rules in Error window is active: it is minimised, not hidden |
| `NewMessages_Deactivate` | "with Budget in the subject, notify me using New budget mail", OK; Budget mail arrives and New Messages of Interest lists it; a click in Outlook's main window minimises it |
| `Run_FlagMessage` | "with Budget in the subject, flag message for Follow up in 3 days"; Budget mail arrives and is flagged: the flag's text is a PT_STRING8 change to the message |
| `Categories_TwoRules` | two rules for Budget mail, "assign it to the Personal category" and, first in the list, "... Business ..."; Budget mail arrives: both run, and the message has both categories |
| `Run_CategoriesSeveral` | "with Budget in the subject, assign it to the Business;Personal category" (Categories_Several's value); Budget mail arrives and gets both, Personal first |
| `Run_CategoriesExisting` | "with Budget in the subject, assign it to the Business category"; Budget mail arrives that its sender already gave the category Personal (Keywords): the message keeps it and gets Business |
| `ToMe_FromRecipients` | "sent directly to me, assign it to the Business category"; mail with Kim in its recipient table as To, then mail to Zoë with Kim as Cc, neither with PR_MESSAGE_TO_ME or PR_MESSAGE_CC_ME: Outlook finds Kim among the recipients, and only the first matches |
| `CcMe_FromRecipients` | "where my name is in the Cc box, assign it to the Business category"; the same two messages: only the second matches |
| `ToMe_ExchangeMailbox` | ToMe_FromRecipients's rule and messages, each with PR_RECEIVED_BY_ADDRTYPE EX (the other PidTagReceivedBy* and PidTagReceivedRepresenting* the mailbox owner's) and PR_MESSAGE_TO_ME, PR_MESSAGE_CC_ME and PR_MESSAGE_RECIP_ME as their recipient tables give them |
| `Run_Sent` | a rule for sent messages with no condition ("Is this correct?" Yes): "Cc the message to Alice Example" and "assign it to the Business category"; OK, then a message written in Outlook's form to lee@example.org and sent: it goes out with Alice as Cc, and the copy in Sent Items has the category |
| `Run_ServerRuleSkipped` | "from Bob Jones, move it to Projects", uploaded by OK as a server rule (ServerRule 1); mail from Bob arrives: the server moves it to Projects, and Outlook, told of new mail there, skips the rule |
| `Run_PSTDefault_EX` | Personal Folders the default store: "from Bob Jones, assign it to the Business category" (client-only) and, first in the list, "from Bob Jones, move a copy to Projects" (run by the server); mail from Bob arrives with PR_RECEIVED_BY_ADDRTYPE EX and is downloaded to Personal Folders: the copy there gets the category, and the server's copy rule isn't run again by Outlook |
| `Run_MessageGone` | "with Budget in the subject, assign it to the Business category"; Budget mail arrives and another client of the mailbox deletes it before Outlook takes the new-mail notification: Outlook can't open it, and the Rules in Error window lists, as rule "all", "Could not apply the rules;  the message may have been deleted or moved." |
| `Forward_LongBody` | a message with about 50 KB of RTF (11 KB compressed, so the store gives PR_RTF_COMPRESSED and PR_BODY as NotEnoughMemory and they are read as streams) forwarded: the header is put in, and the rest of the RTF is as it was |
| `Forward_Attachment` | a message with an attachment (\objattph in its RTF, rendering position 9) forwarded: the header is put in before it, and the forward's attachment is moved to 106 |
| `Forward_SubjectSpecials` | a message whose subject and sender start with a small letter and hold \, {, }, é, a tab and CR LF forwarded: the header escapes them (\\, \{, \}, \'e9, \tab, and LF as \par, the CR dropped) |
| `Forward_RichBody` | a message with Rich Edit 3.0's RTF (\*\generator, \info, \'e9, escaped braces and backslash, \~, \fi-360, a group after the text) forwarded: the header goes before the text, with Arial added to the font table as \f2; the RTF is written again as RULESWIZ reads it |
| `Forward_Codepage1251` | a message whose RTF is \ansicpg1251 (a Cyrillic font, \fcharset204) forwarded: the header's font is still Arial, \fcharset0 (RULESWIZ's RTF code takes the system's code page, 1252, as its own) |
| `Forward_Codepage932` | a message whose RTF is \ansicpg932 (a Japanese font, \fcharset128, its name in \'hh) forwarded: the header's font is still Arial, \fcharset0 |
| `Forward_MacCharset` | a message whose RTF is in the Macintosh character set (\mac, é as \'8e) forwarded, its subject "Café": the header's é is still Windows' \'e9 |
| `Forward_PcCharset` | a message whose RTF is in the IBM PC character set (\pc, code page 437, é as \'82) forwarded, its subject "Café": the header's é is still Windows' \'e9 |
| `Forward_NoBody` | a message with neither PR_BODY nor PR_RTF_COMPRESSED forwarded: the forward has neither, so no header |
| `Forward_UncompressedRtf` | a message whose PR_RTF_COMPRESSED is uncompressed ("MELA") forwarded: RULESWIZ's own RTF code doesn't read it, and the forward's PR_RTF_COMPRESSED is left as 16 bytes of 0 (the header it writes first); its PR_BODY is the original's |
| `Forward_RePrefix` | a message with the subject "RE: FW: Hi", to Kim and Cc Zoë, forwarded: the forward's subject is "FW: " (PR_SUBJECT_PREFIX) and "RE: FW: Hi"; the header's To and Cc name them. The store's normalized subject, "FW: Hi", is what RULESWIZ strips its own prefixes from |
| `Forward_Report` | a delivery report, a non-delivery report and the two read reports (REPORT.IPM.Note.DR, .NDR, .IPNRN, .IPNNRN) arrive at the forward rule: none is forwarded, and each is put in the category |
| `CreateRule_ServerFull` | Create Rule ("from Bob Jones", "delete it") while the server refuses the upload: the long "not enough space" message, and the file saved with the rule on, ServerRule 0 and ServerRulesOutOfDate set; then the Rules Wizard and OK, whose upload is refused again: the rule is turned off, and ServerRulesOutOfDate cleared; the window opened again |
| `CreateRule_RefusedThenWindow` | Create Rule while the server refuses the upload, as CreateRule_ServerFull; then space is freed on the server and the Rules Wizard opened: no conflict (no local server rules, an empty server), and the rule is uploaded as the window opens; OK, with nothing changed, writes no file, so the file still has ServerRulesOutOfDate set |
| `Upload_ServerFull` | a rule made and OK while the server refuses the upload: "There is not enough space on the Microsoft Exchange Server to store all of your rules. The rules that failed to upload have been deactivated." The rule is saved turned off, with ServerRulesOutOfDate cleared; the window opened again |
| `Upload_TwoExceptions` | uploaded: sent directly to me, delete it, except if the subject contains "report" or the body contains "draft" |
| `Upload_ServerAndSent` | uploaded: a rule for sent messages made first and a rule for received messages after it, which New puts at the top: the list is a server rule, then a client one |
| `Server_Conflict_Client_NoLocal` | the profile's only rule is for sent messages (not a server rule) and the server has Window_Three's rules: Client, and Yes to "There are no rules in your current selection. Do you wish to proceed?": the upload removes the server's old rules one row at a time and, with rows moving up as each goes, leaves one of the two (Outlook bugs §14) |
| `Server_Conflict_Server_No` | the profile's rules (Window_Three's) and an empty server: Server, then No to "There are no rules in your current selection", which brings the question back; then Client, which uploads them |
| `Server_Conflict_Server_AllServer` | the profile's only rule is a server rule and the server is empty: Server, and Yes, which removes it, so the window opens with no rules |
| `Server_Conflict_Server_ClientTail` | the profile's rules are a server rule and, after it, a rule for sent messages (Upload_ServerAndSent's), and the server is empty: Server, and Yes, which removes the server rule and keeps the other |
| `Server_Conflict_Server_Embedded` | the profile's rule (CreateRule_From's, uploaded) and a server with the 0x0133 case's client-only rule, which Outlook uploaded with the whole rule in its provider data (version 2): Server, which drops the profile's rule and reads that one back from its provider data, with its template's name |
| `ServerReadBack_Importance` | the server has "with high importance", which Outlook uploaded in the 0x00D2 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_FormClass` | the server has "uses the Vacation Request form", which Outlook uploaded in the 0x00E4 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_OutOfOffice` | the server has "which is an Out of Office message" (a test of the message class alone, which isn't read back: no rule is left), which Outlook uploaded in the 0x00DC case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_ToMe` | the server has "sent directly to me", which Outlook uploaded in the 0x00C8 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_Size` | the server has "with a size between 10 and 100 KB", which Outlook uploaded in the 0x00E0 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_Sensitivity` | the server has "with confidential sensitivity", which Outlook uploaded in the 0x00D3 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_SubjectException` | the server has "except if the subject contains report", which Outlook uploaded in the 0x01F9 case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_TwoExceptions` | the server has a rule with two exceptions, which Outlook uploaded in the Upload_TwoExceptions case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_FromPeople` | the server has "from Alice Example" (a Contacts entry, which comes back with her display name only), which Outlook uploaded in the 0x00CB case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `ServerReadBack_SentToPeople` | the server has "sent to Alice Example" (a Contacts entry, which comes back with her display name only), which Outlook uploaded in the 0x00CC case; the profile has CreateRule_From's rule: Server drops that and reads the server's rule back |
| `Convert_Fifty` | 51 Inbox Assistant rules on the server, converted (Yes): more than one batch of the rules table's rows |
| `Convert_LowerCase` | two Inbox Assistant rules, the first under the provider "msft:tdx rules" (in lower case): Yes converts both, and turns off only the one in the right case |
| `Convert_EmptyComment` | three Inbox Assistant rules, the second's condition a RES_COMMENT with no properties: Yes converts the first and stops there, with no message |
| `Convert_NotSupported` | two Inbox Assistant rules, the second with two exceptions (two RES_NOTs): Yes converts the first and reports the second |
| `Convert_TooComplex` | two Inbox Assistant rules, the second with the Advanced dialog's forms (a RES_COMMENT of forms): Yes converts the first and reports the second |
| `Convert_FormConditions` | two Inbox Assistant rules, the second a test of the message class: Yes converts the first and reports the second |
| `Convert_PeopleByName` | two Inbox Assistant rules that test a person by name, as the Inbox Assistant writes them when it can't read the person's search key: RES_CONTENT on PR_SENDER_NAME (From) and on a recipient's PR_DISPLAY_NAME (Sent To): Yes converts them to "from" and "sent to" with that display name |
| `Convert_EmptyName` | an Inbox Assistant rule whose PR_RULE_NAME is empty: Yes converts it, and names it after its place |
| `Convert_FireDam` | two Inbox Assistant rules, the second named __%FIRE%DAM__: Yes converts the first; the second is treated as not converted |
| `Convert_InboxAssistant_AlertSound` | an Inbox Assistant rule with an alert and a sound (one OP_DEFER_ACTION): Yes converts it to "play a sound" and "notify me" |
| `Convert_InboxAssistant_ServerFull` | an Inbox Assistant rule converted (Yes) while the server allows no more rules: the converted rule's upload is refused, and it is saved turned off; the window opened again |
| `Convert_InboxAssistant_NoAgain` | an Inbox Assistant rule on the server: No, and the window's OK with nothing changed; the Rules Wizard again, which asks again with No chosen: OK, and a rule made |
| `Import_LongStrings` | a 255-character name and 300-character words (the words dialog keeps 255) exported, the rule deleted, and the export imported: each string's length is read back from its 0xFF prefix and WORD; the second export is the first, byte for byte |
| `Import_PropertyForms` | Property_TwoForms's rule (two forms chosen) exported, deleted and imported: the form parameter's message classes are read back |
| `Import_Locked` | Import Rules from a file another program has open for writing (sharing only reading): Outlook opens an import for reading and shares reading and writing, so the import works and the rule is added again, with no message |
| `Import_OwnCopy` | a rule, deleted and OK, so that Outlook's own copy (version 970102) has no rules; that copy imported into a window with a rule: "The file you are trying to import has an improper format. No rules were added.", and the rule is kept |
| `Import_FolderDeleted` | a rule moving to Customers exported and deleted; Customers deleted, and the export imported: the rule comes in turned off, its folder unset (the second export shows it); then Projects chosen in the window's description and the rule turned on |
| `Export_ShareViolation` | Export Rules over a .rwz file another program has open, sharing nothing: Yes to replacing it, then the Save As dialog's sharing violation (CDN_SHAREVIOLATION to Outlook's hook, which leaves the dialog's own warning); then another name |
| `DAM_OtherProvider` | DAM_Waiting with the deferred action message's provider the Inbox Assistant's ("MSFT:TDX Rules"): the Rules Wizard leaves it, and the mail gets no category; Exchange's own extension takes it, says " The rule is too complex to be implemented." and deletes it |
| `DAM_OtherProfile` | DAM_Waiting with the deferred action message's provider "RuleOrganizer" and another profile's GUID: Outlook leaves it, and the mail gets no category |
| `DAM_MoveToPersonal` | Outlook started with Move_Personal's rule (sent directly to me, move it to Archive in Personal Folders), uploaded; mail delivered while it wasn't running left a deferred action message with the OP_MOVE, which Outlook does as it starts |
| `DAM_CopyToPersonal` | DAM_MoveToPersonal with Copy_Personal's rule (move a copy to Archive): the OP_COPY |
| `DAM_MoveFolderDeleted` | DAM_MoveToPersonal with Archive deleted from Personal Folders before Outlook starts: the move fails, the mail stays in the Inbox, and Outlook opens Rules in Error with "Server-Requested Client Action", "  MoveCopy, Unable to create dest msg." |
| `DAM_DeferredError` | Outlook started with Move_Customers' rule (sent directly to me, move it to Customers), uploaded; Customers deleted by another client and mail delivered: the server's move fails and it leaves a deferred error message, which Outlook shows in Rules in Error (the rule's name, "Folder to move/copy to doesn't exist") and deletes |
| `DAM_RescanTwice` | Outlook started with 0x0133's rule and Personal Folders the default store; mail arrives twice while it runs, so it looks for deferred action messages again (the transport's flags it read the first time kept); both are downloaded to Personal Folders |
| `DAM_NoTransportFlags` | DAM_NotDefaultStore in a profile without PR_PROFILE_TRANSPORT_FLAGS in its global section: the transport doesn't download the mail to Personal Folders, and Outlook handles the deferred action message in the mailbox as it starts (the mail gets its category there) |
| `R3a_Run_TwoErrors_Close` | two rules for Budget mail, "move it to Customers" and, first in the list, "move it to Projects"; Update server Manually, OK; both folders deleted, then Budget mail arrives: both moves fail, and the Rules in Error window lists both rules; its Close empties the list. In the window again both rules, off, are deleted and another made |
| `R3a_Run_Move` | "with Budget in the subject, move it to Projects", Update server Manually (so the server has no rule and Outlook runs it), OK; Budget mail arrives and Outlook moves it to Projects (a copy there, the Inbox's deleted) |
| `R3a_NewMessages_Exit` | "with Budget in the subject, notify me using New budget mail", OK; Budget mail arrives and New Messages of Interest lists it; then File > Exit with the window and its row still there (minimised by a click in the main window) |
| `R3a_DAM_OwnProfile` | DAM_Waiting with the deferred action message's provider "RuleOrganizer" followed by this profile's own GUID (the rules' profile section's 0x60020048, as 32 hex digits): Outlook takes it as its own, and the mail gets its category |
| `R3a_DAM_OriginalGone` | DAM_MoveToPersonal with the delivered mail deleted from the Inbox by another client before Outlook starts, its deferred action message left: Outlook opens the message with MAPI_DEFERRED_ERRORS, so the open succeeds and the copy to Archive fails; Rules in Error lists "Server-Requested Client Action", "  MoveCopy, Unable to create dest msg.", and the deferred action message is deleted |
| `Convert_Assistant_People` | Inbox Assistant rules with people as the Inbox Assistant writes them (each in its RES_COMMENT, from the server's directory): from Bob, from the Sales Team list (with its membership test), from Bob or Zoë, sent to Bob, sent to Bob or Zoë, and sent to Bob or sent directly to me: Yes converts each; of Sent To's two people only Bob is kept (the second "sent to" element isn't added to a rule that has one) |
| `Convert_Assistant_ToCc` | Inbox Assistant rules "Sent directly to me", "Copied (Cc) to me" and both (one RES_OR, Cc first): Yes converts them to "where my name is in the To box", "... Cc box" and "... To or Cc box" |
| `Convert_Assistant_Advanced` | Inbox Assistant rules with the Advanced dialog's conditions: low and normal importance, personal sensitivity, received 1 to 15 March 1997, with attachments; and the Message body box, and "hello; world" in the Subject box (a RES_OR that is dropped): Yes converts each |
| `Convert_Assistant_NotMatch` | Inbox Assistant rules with "Only items that do not match" (a RES_NOT around the condition): not from Bob, not sent to Bob, not sent directly to me, not Cc to me, not To or Cc, and not the Advanced dialog's high importance, private sensitivity, size, dates or attachments: Yes converts from, To, Cc and To or Cc to their exceptions; Sent To (a RES_SUBRESTRICTION) and each Advanced condition (in its RES_COMMENT) put a second level under the RES_NOT, which Outlook counts as a second negated part: "Inbox Assistant rule #n failed to import; its type is not supported." |
| `Upload_ReadBackSet` | uploaded: a rule for each of "sent only to me", "where my name is not in the To box", "... in the Cc box", "... in the To or Cc box", words in the subject or body, "flagged for Any", words in the sender's address, sent to two people, and the exceptions "except if sent directly to me", "... sent only to me", "... sent to Alice", "... marked as high importance", "... marked as private", "... with a size between 10 and 100 KB", "... where my name is in the Cc box", "... uses the Vacation Request form" and "... with words in the sender's address" |
| `ServerReadBack_Set` | the server has Upload_ReadBackSet's rules; the profile has CreateRule_From's: Server drops that and reads each of the server's rules back from its restriction |
| `Run_FlagTwice` | two rules for Budget mail, "flag message for Follow up in 3 days" and, first in the list, "... for Call"; Budget mail arrives: both run, the second setting the flag's text again |
| `Run_FromOthers` | "from Bob Jones, assign it to the Business category"; mail from Zoë, from Bobby Jones (a DN that differs in its last letter), from the 255-character mailbox, and from Bob: only Bob's matches |
| `Run_EmptySubject` | "with Budget in the subject, assign it to the Business category"; mail with an empty subject arrives, then Budget mail: only the second matches |
| `Run_MovePersonal` | "with Budget in the subject, assign it to the Business category and move it to Archive" (Archive in Personal Folders; client-only); Budget mail arrives: Outlook copies it to Archive (IMessage::CopyTo into a new message there) and deletes it from the Inbox |
| `Run_SentTo_CcMail` | "sent to Bob Jones, assign it to the Business category"; mail to Lee Park (a cc:Mail address, CCMAIL) and Kim arrives: Outlook tests Lee's row a second way, as cc:Mail (the start of his search key against Bob's without its last byte), and the mail doesn't match |
| `Run_AlertTwice` | two rules for Budget mail, "notify me using Budget one" and "... Budget two"; Budget mail arrives: New Messages of Interest lists it twice, a row for each rule; a click in Outlook's main window minimises it |
| `ToMe_SecondRecipient` | "sent directly to me, assign it to the Business category"; mail to Zoë and Kim (both To, Zoë first), without PR_MESSAGE_TO_ME: Outlook looks through the recipient table past Zoë, and finds Kim |
| `Import_NoItemType_Finish` | a rule made by hand with the event and "delete it" only (no item type 0x0064 and no condition), imported after First; Modify on it, Next and Finish on the conditions page: "This rule will be applied to every  you receive. Is this correct?" (Yes; the item type's word is missing); then the rule deleted |
| `Export_ValueUnset` | a rule's category emptied in the window's description (";;", which leaves it unset), then Options and Export Rules: "A value in the Rule Description box has not been set.", and nothing is exported; Options closed, the category set again |
| `Import_EmptyFile` | Import Rules from a file with no rules (G0's two bytes 00 00, which Outlook 97's Export never writes): nothing is added, nothing is said, and the selection is kept |
| `Import_StringForms` | Import Rules from a file made by hand with two rules whose names are CArchive strings in forms Outlook 97 never writes: "Unicode résumé" in the Unicode form (0xFF 0xFFFE, then UTF-16) and "Long length" with a DWORD length (0xFF 0xFFFF); both load, and Export writes them as plain ANSI strings |
| `Import_UnknownElement` | Import Rules from a file made by hand whose rule has an element ID Outlook 97 doesn't know (0x0213, a later version's): the import is refused |
| `Import_NoEvent_Modify` | a rule made by hand with no event element (0x0190): "for each message", "sent directly to me", "delete it"; imported, Modify, Next, then Cancel; the rule deleted |
| `Import_FirstNoParameter_Modify` | a rule made by hand whose first element has no parameter ("sent directly to me" before the event and the item type); imported, Modify and Cancel |
| `Import_EventZero_Modify` | a rule made by hand whose event's flags are 0 (neither received nor sent); imported, Modify, Next and Cancel |
| `Import_EventZero_Modify_No` | Import_EventZero_Modify, answering No to "Changing the event type will remove all conditions, actions and exceptions. Are you sure you wish this to happen?"; Next again, then Cancel |
| `Import_EventNoParameter_Modify` | a rule made by hand whose event element has no parameter (count 0); imported, Modify, Next and Cancel |
| `Import_SentReceivedOnly_Modify` | a rule made by hand for sent messages (event 4) with "sent directly to me", a condition only received messages have; imported, Modify and Next, then Cancel |
| `DAM_DeferredError_RuleReplaced` | DAM_DeferredError, with the server's rule given a new PR_RULE_ID after it wrote the deferred error message (as a client that deletes and adds it again leaves it): Outlook finds no rule with the message's PR_RULE_ID, and Rules in Error names none |
| `Run_AlertThenMove` | "with Alert in the subject, notify me" and "with Budget in the subject, move it to Projects", Update server Manually, OK; Alert mail arrives (New Messages of Interest lists it), then Budget mail, which the client moves: the alert window is told of the move |
| `ExceptSize_Zero_Import` | uploaded: except if the size is at least 0 and at most 0 KB (a SizeParameter of 0 and 0, imported) |
| `ExceptDates_None_Import` | uploaded: except if received in a date span with neither bound (a TimeParameter with HasAfter and HasBefore 0, imported) |
| `Upload_TwoClientOnly` | uploaded: two client-only rules ("assign it to a category"), each whole in its rule's provider data |
| `Server_Conflict_Server_TwoEmbedded` | the profile's rule (CreateRule_From's, uploaded) and a server with Upload_TwoClientOnly's two client-only rules: Server, which drops the profile's rule and reads both back from their provider data |
| `Forward_Word97Rtf` | a message with Word 97's RTF (the font table not in number order, \*\panose in each font entry, \*\pnseclvl1, \par before any text, \'E9) forwarded |
| `Forward_AttachmentFirst` | a message whose attachment comes first (rendering position 0, \objattph before any text) forwarded |
| `Forward_AttachmentNoPlaceholder` | a message with an attachment at rendering position 9 whose RTF has no \objattph for it forwarded |
| `Forward_AttachmentNoPosition` | a message with an attachment that has no PR_RENDERING_POSITION, and \objattph in its RTF, forwarded |
| `Forward_AttachmentNegativePosition` | a message with an attachment at rendering position -5 (0xFFFFFFFB, as only another client stores one) and no \objattph for it forwarded: moved past the header, the position falls inside it |
| `Forward_RtfUnclosed` | two messages whose RTF lacks its last "}" forwarded: one whose compressed stream also lacks the reference that ends the data (the reader runs out of input), one with it |
| `Forward_RtfRefills` | messages forwarded whose RTF has a token cut by the reader's refill of its 4096-byte window of decompressed bytes: after "\*", after "\*\", after the "-" of \li-180, after "\'", between its hex digits; one whose RTF, with no last "}", ends as the window fills; and one whose compressed RTF passes 4096 bytes, the reader's first read ending inside a reference |
| `Forward_ArialFontTable` | a message whose RTF's font table is just {\f0\fswiss\fcharset0 Arial;}, the font the header is written in, forwarded |
| `Forward_RtfMalformed` | five messages with RTF that breaks the syntax ("\*" without "\", "\*\" then a digit or "{", "\'~", \par0) forwarded |
| `R4x_Run_SentTo_Match` | "sent to Bob Jones, assign it to the Business category"; mail to Bob and Kim arrives: Bob's recipient row has his search key, which matches, and the mail gets the category |
| `R4x_Run_SentTo_LongCcMail` | "sent to Bob Jones, assign it to the Business category"; mail to Lee Park (a cc:Mail address longer than Bob's DN) and Kim: Outlook compares the start of Lee's search key with Bob's without its last byte, and the mail doesn't match |
| `R4x_Run_SentTo_Cc` | "sent to Bob Jones, assign it to the Business category"; mail to Kim with Bob as Cc arrives: Outlook tests the To recipients first (no match), then the Cc recipients, where Bob's search key matches |
| `R4x_FromAndTo` | "from Bob Jones and sent to Bob Jones, assign it to the Business category" |
| `R4x_Run_NoSearchKey` | Outlook started with R4x_FromAndTo's own copy, each address's PR_SEARCH_KEY retagged PR_RECORD_KEY; mail from Bob to Bob and Kim arrives: with no search key Outlook compares the sender's and recipients' display names, and the mail gets the category |
| `R4x_Run_NoRecipientType` | Outlook started with R4x_FromAndTo's own copy, each address's PR_RECIPIENT_TYPE retagged PR_ROWID; mail from Bob to Bob and Kim arrives: Outlook compares an address only when it has a recipient type, so neither "from" nor "sent to" matches, and the mail gets no category |
| `R4x_AlertTwice_Exit` | two rules for Budget mail, "notify me using Budget one" and "... Budget two"; Budget mail arrives and New Messages of Interest lists it twice; then File > Exit with both rows still there |
| `R4x_Run_MoveNoSenderName` | "with Budget in the subject, move it to Archive" (in Personal Folders), Update server Manually (so Outlook runs it); Budget mail arrives with no PR_SENDER_NAME, then Budget mail whose PR_SENDER_NAME is empty: Outlook copies each to Archive (a new message there, IMessage::CopyTo) and, as the copy's sender name is missing or empty, sets the copy's sender properties itself |
| `R4x_Forward_DelayedReport` | a delay notification (REPORT.IPM.Note.Delayed) arrives at the forward rule: Outlook passes over only the four report classes it knows (.DR, .NDR, .IPNRN, .IPNNRN), so this one is forwarded like any message |
| `R4x_Upload_ReadBack` | uploaded: "flagged for Call", "except if flagged for Any", "... for Call", "flagged for Call except if flagged for Reply", "except if it has an attachment", "except where my name is not in the To box", "except where my name is in the To or Cc box", "except if received after 3/15/97", "except if report in the subject or body", and 300 characters of words in the sender's address |
| `R4x_ServerReadBack` | the server has R4x_Upload_ReadBack's rules; the profile has CreateRule_From's: Server drops that and reads each of the server's rules back from its restriction |
| `R4x_Convert_BareKeys` | Inbox Assistant rows testing a search key with RES_PROPERTY RELOP_EQ outside a person's RES_COMMENT, the sender's (PR_SENDER_SEARCH_KEY) and PR_SEARCH_KEY: Yes converts them to rules with no people, which are deleted in the window before Export and OK (saving them ends Outlook with an access violation); both rows are turned off |
| `R4x_Convert_Unusual` | Inbox Assistant rows, each with one test of a kind the Inbox Assistant's dialogs don't write: RES_CONTENT FL_SUBSTRING on PR_SENDER_SEARCH_KEY with 300 bytes, RES_PROPERTY on PR_SENDER_NAME, RES_BITMASK BMR_EQZ on PR_MESSAGE_FLAGS with MSGFLAG_HASATTACH, and a RES_OR of people's RES_COMMENTs around tests of PR_SENDER_NAME, and a RES_AND of two tests of PR_FLAG_STATUS: Yes converts them. The words become 254 bytes, lower-cased; the test of PR_SENDER_NAME is dropped, leaving the rule with no condition; BMR_EQZ of MSGFLAG_HASATTACH becomes the exception "except if it has an attachment"; the two flag tests become one "flagged for Any"; and the people tested by name give "Inbox Assistant rule #4 failed to import due to a limitation of the import process." |
| `R4x_Convert_ByName_Several` | Inbox Assistant rows with two people each, tested by name: From (RES_OR of RES_CONTENT on PR_SENDER_NAME) and Sent To (a RES_OR of a RES_SUBRESTRICTION on the recipients around RES_CONTENT on PR_DISPLAY_NAME for each): Yes converts them, Sent To with only its first person; and a row with the Advanced dialog's document property Author "Apollo", a test of a named property the converter doesn't know: "Inbox Assistant rule #3 failed to import; its type is not supported." |
| `Y_Run_AlertThenMove_SameMessage` | "with Alert in the subject, notify me using New alert" and, after it in the list, "with Alert in the subject, move it to Projects"; Update server Manually, OK; Alert mail arrives: the first rule lists it in New Messages of Interest, the second moves it, and the alert window is told of the move of a message it lists |
| `Y_Run_AlertAndMove_Upload` | one rule, "with Alert in the subject, notify me using New alert and move it to Projects" (client-only, for the notice), OK uploads it: the server's rule only leaves a deferred action message (OP_DEFER_ACTION) |
| `Y_DAM_AlertAndMove` | Y_Run_AlertAndMove_Upload's world; two Alert mails delivered while Outlook isn't running leave a deferred action message each, which Outlook takes as it starts (its rule's actions on the message in the Inbox, the store's receive folder): it moves each to Projects and lists it in New Messages of Interest; the second move is told to the window, which already lists the first mail |
| `Y_Run_ReplyTemplate_SameSubject` | "with Hello in the subject, reply using C:\TEMPLATES\Reply.oft" (client-only), Update server Manually, OK; the template saved from Outlook's own message (its object model's SaveAs, Outlook Template); Internet mail from Lee Park (SMTP) "Hello", then "RE: Hello", then "Hello again" arrives: Outlook replies to the first and the third, and not to the second, whose subject without its prefix it has already replied to with this template |
| `Y_Import_NoEventFirstNoParameter_Modify` | Import Rules from a file made by hand whose rule has no event (0x0190) and no item type (0x0064): "sent directly to me" (no parameter), "with report in the subject" and "delete it"; Modify, then Cancel; the rule deleted |
| `Y_Import_StringDwordLength_AtBufferEnd` | Import Rules from a file made by hand of rules "sent directly to me, delete it", the last named with a CArchive string placed so that its length is read across the end of Import's 0x1000-byte read buffer (DwordLength): it loads, and Export writes every rule back |
| `Y_Import_StringWordLength_AtBufferEnd` | Import Rules from a file made by hand of rules "sent directly to me, delete it", the last named with a CArchive string placed so that its length is read across the end of Import's 0x1000-byte read buffer (WordLength): it loads, and Export writes every rule back |
| `Y_Forward_ManyAttachments` | ForwardCategory_Upload's world; a message with 300 attachments (none placed in its RTF) delivered while Outlook isn't running, and forwarded as Outlook starts: the attachment table, read for the attachments' rendering positions, comes back in more than one batch |
| `Y_Run_ReplyTemplate_ManySubjects` | Y_Run_ReplyTemplate_SameSubject's rule; 1,002 Internet mails from Lee Park with different subjects, "Hello 0000" to "Hello 1001", arrive at once, then four of them again: Outlook keeps the keys it has replied to in two sets, starting the second past 800 and dropping the first past 1000, so it replies again to Hello 0000, 0799 and 0800 but not 1001 |
| `Convert_Assistant_SentToAsCc` | Inbox Assistant rules testing a recipient's type with Sent To: PR_RECIPIENT_TYPE = MAPI_CC and Bob's search key in one RES_AND inside the RES_SUBRESTRICTION on PR_MESSAGE_RECIPIENTS (type first, and type second), PR_RECIPIENT_TYPE = MAPI_TO with Bob, and PR_RECIPIENT_TYPE = MAPI_CC alone: Yes converts them; the type test makes no element, so the first three become "sent to Bob Jones" (0x00CC), never 0x00DA or 0x00DB, and the last has no condition |
| `R4F_Dates_FlagsOnly` | "sent directly to me, delete it, except if received between 1/1/97 and 12/31/97" exported, deleted, and the export imported with only HasAfter and HasBefore set to 0 (the dates kept); OK uploads |
| `R4F_Dates_Moved` | as R4F_Dates_FlagsOnly, with the dates moved too (2/1/97 and 11/30/97) |
| `R4F_Dates_Same` | as R4F_Dates_FlagsOnly, with nothing changed: the export imported as it is |
| `R4F_Dates_FlagsOnly_Uploaded` | "sent directly to me, delete it, except if received between 1/1/97 and 12/31/97", OK (uploaded with both dates), the Rules Wizard again: the rule exported, deleted, and the export imported with only HasAfter and HasBefore set to 0; OK uploads it again, with no date test |
| `R4F_Dates_Moved_Uploaded` | "sent directly to me, delete it, except if received between 1/1/97 and 12/31/97", OK (uploaded with both dates), the Rules Wizard again: the rule exported, deleted, and the export imported with HasAfter and HasBefore 0 and the dates moved; OK uploads it again, with no date test |
| `R4F_Dates_Same_Uploaded` | "sent directly to me, delete it, except if received between 1/1/97 and 12/31/97", OK (uploaded with both dates), the Rules Wizard again: the rule exported, deleted, and the export imported as it is; OK uploads it again, with the dates |
| `R4F_Dates_FlagsOnly_Added` | "sent directly to me, delete it, except if received between 1/1/97 and 12/31/97", OK (uploaded with both dates), the Rules Wizard again: the rule exported, deleted, and the export imported with only HasAfter and HasBefore set to 0, without deleting the rule first: both rules are kept and uploaded |
| `R4F_Alice_Upload` | uploaded: Alice Example (a Contacts entry, picked in the address book) in "sent to" (0x00CC), "except if sent to" (0x01F8) and "forward it to" (0x012E) |
| `R4F_Alice_ReadBack` | the server has R4F_Alice_Upload's rules; the profile has CreateRule_From's: Server drops that and reads each of the server's rules back from its restriction and actions |
| `R4F_Errors_ClientThenServer` | Outlook started with Move_Customers' rule (sent directly to me, move it to Customers; uploaded). Three rules for Budget mail made (Mike to the 255-Q folder, Alpha to Projets été 1997, Zulu to Projects; the window lists Zulu, Alpha, Mike), Update server Manually, OK; the three folders deleted, Budget mail arrives (Kim in Cc) and the client's three moves fail; then Customers deleted and mail sent directly to Kim arrives: the server's move fails and leaves a deferred error message. Rules in Error's rows each time |
| `R4F_Errors_DamThenClient` | Outlook started with Move_Personal's rule (sent directly to me, move it to Archive in Personal Folders; uploaded, handed back to Outlook), mail delivered while it wasn't running and then deleted by another client, its deferred action message left: Rules in Error opens as Outlook starts with "Server-Requested Client Action". Left open, the Rules Wizard: three rules for Budget mail as R4F_Errors_ClientThenServer's, Update server Manually, OK; the folders deleted and Budget mail arrives (Kim in Cc): the three client moves fail |
| `R4F_Sequence_ThreeUploads` | PR_RULE_SEQUENCE across uploads in one Outlook session: "A" made and Options > Update Now (A uploaded); "B" made and OK (B and A uploaded again from the same window); the Rules Wizard again, "C" made and OK (C, B, A uploaded). RULESWIZ numbers the rows from a static counter (0x10084D64) that nothing resets, so the sequences go on 0; 1, 2; 3, 4, 5 |
| `R5B_DAM_OtherProvider_StoreRestart` | Y_Run_AlertAndMove_Upload's world; Alert mail delivered 61 and 59 days before Outlook starts, while it isn't running, each leaving a deferred action message that names another client's rule provider, RuleOrganizer2. Outlook leaves both as it starts. Then Exchange's information store restarts, and Tools > Rules Wizard: EMSMDB32 connects again, opens the deferred action table again and tells it TABLE_RELOAD; the Rules Wizard reads the table again and deletes the deferred action message that is more than 1440 hours old |
| `R5B_DAM_OtherProvider_NoRestart` | As R5B_DAM_OtherProvider_StoreRestart, with no restart: Tools > Rules Wizard; both deferred action messages are left, and from start-up on the table is never read again |
| `R5B_Run_AlertFirst_Upload` | two client-only rules, "with Alert in the subject, notify me using New alert" and, after it in the list, "with Alert in the subject, move it to Projects and notify me using New alert"; OK uploads them: each server rule only leaves a deferred action message |
| `R5B_DAM_AlertFirst` | R5B_Run_AlertFirst_Upload's world; Alert mail delivered while Outlook isn't running leaves a deferred action message for each rule, which Outlook takes as it starts: the first rule lists the message in New Messages of Interest, then the second moves it to Projects and the window, told of the move, finds the row of the message and takes its new EntryIDs |
| `R5C_Convert_UnreadOnly_Ends` | an Inbox Assistant row as another client writes it: the Advanced dialog's "Only unread items" (its RES_COMMENT around RES_BITMASK BMR_EQZ of MSGFLAG_READ on PR_MESSAGE_FLAGS, as EMSUIX32's own builder makes it, tests/test_emsuix.py) and Delete, made as round 3's rows are; with the Rules Wizard, No to converting it and rule A made and saved; then the Rules Wizard again and Yes: the RES_BITMASK of MSGFLAG_READ becomes 0x00DD, which isn't in Outlook 97's table, and Outlook ends with an access violation; nothing is saved, and the rule stays on |
| `R5C_Convert_MarkAsRead_Ends` | two Inbox Assistant rows on the server as another client writes them: "with alpha in the subject, delete it", then "with beta in the subject" and OP_MARK_AS_READ; No to converting them, rule A made and saved; then the Rules Wizard again and Yes: the second rule's action becomes 0x013D and Outlook ends with an access violation before saving; the first rule has been turned off |
| `R5C_Import_NoParameters_Modify_Ends` | rule A made and saved; the Rules Wizard again, Import Rules from a file made by hand whose rule is "sent directly to me" and "delete it" alone (no event 0x0190 or item type 0x0064, so no element has a parameter), and Modify on it: the wizard starts at its last page, whose PSN_SETACTIVE asks the sheet for its Finish button (0x4000) before the sheet's OnInitDialog has made it, and Outlook ends with an access violation. As Windows unwinds the stack before ending Outlook, the wizard's destructor (0x10038ED6) calls the virtual destructor of the object at its +0x9F4, whose vtable slot +4 here holds 0; the second access violation, at address 0, goes to Windows' filter again. Whether +0x9F4 holds the same value on Windows has not been checked |
| `R5C_Upload_EmptyFirstEntry` | "from Bob Jones and sent to Bob Jones, assign it to the Business category" made and saved; the Rules Wizard again, Import Rules from Outlook's own export with an address entry that has no properties (cValues 0) put before Bob in "sent to", and the window's OK: both rules are uploaded with the same restriction, built from Bob's entry alone, and Outlook's own copy keeps the empty entry |
| `R5C_Upload_RefusedEntry_Ends` | rule A made and saved; the Rules Wizard again, Import Rules from a file made by hand whose first rule is plain (so Import doesn't describe the second) and whose second is "sent to" an address list with one entry, whose only property has a type MAPI's helpers refuse (OutlookBugs §17), and "delete it"; the window's OK: the first two rules are uploaded, the third doesn't fit on the server and is turned off, then the save copies 256 MB from the stack for the entry and Outlook ends with an access violation; the rules file is left as it was |
| `R5C_Import_RefusedEntry_Describe_Ends` | rule A made and saved; the Rules Wizard again, Import Rules from the same file, and its rule clicked in the window's list: describing "sent to" reads the entry's display name from its missing property array, and Outlook ends with an access violation |
| `R5C_Import_LongNames` | Import Rules from a file made by hand of three rules "sent directly to me, delete it" whose names (with the tab and template) are 65,533, 65,534 and 65,535 characters, each written with a DWORD length (0xFF, 0xFFFF, then the DWORD): Export and OK write the first with 0xFF and a WORD, and the other two with the DWORD form, which the CString writer (0x1006349F) uses from 0xFFFE. Update server is set to Manually before OK: names this long don't fit in the server's space for rules |
| `R5C_Import_WideCounts` | Import Rules from a file made by hand of two rules "sent directly to me, delete it" whose rule count and element counts are all written in WriteCount's 6-byte form (0xFFFF, then a DWORD), though they are small: ReadCount (0x10063C97) takes them, and Export and OK write them back as WORDs |
| `R6a_Export_DiskFull` | Export Rules on a full disk: CFile::Write's WriteFile fails with ERROR_DISK_FULL, MFC's file exception, and its message; then room is made and the rules exported again |
| `R6a_Export_DiskFull_CutShort` | a rule and 7 copies (an export over 4096 bytes) exported with room for one cluster: the archive's first 4096 bytes are written, the rest isn't |
| `R6a_Export_HeldOpen` | Export Rules over a file another program has open for reading, sharing only reading: the Save As dialog's own test passes, Yes to replacing it, and Outlook's CFile::Open for writing fails with a sharing violation |
| `R6a_Import_ByteLocked` | a rule exported; another program locks the export's first 16 bytes (LockFile), and Import Rules reads it: CFile::Read's ReadFile fails with ERROR_LOCK_VIOLATION, and the rules are unchanged |
| `R6a_Import_HeldOpen` | Import Rules from a file another program has open, sharing nothing: the Open dialog's sharing violation; then Cancel |
| `R6a_Run_MovePersonal_DiskFull` | "with Budget in the subject, move it to Archive" (Archive in Personal Folders; client-only); the disk fills up, and Budget mail with a 520,000-character body arrives: Personal Folders can't make the copy, the Rules in Error window lists "MoveCopy, Unable to create dest msg.", and the mail stays in the Inbox; then room is made, Close, and the window opened again |
| `R6a_Run_MovePersonal_BigBody` | R6a_Run_MovePersonal_DiskFull with room on the disk: the 520,000-character mail is moved to Archive |
| `R6B_Start_WorkOffline` | Upload_TwoExceptions' world (its rule uploaded), with the Exchange server down when Outlook starts: EMSMDB32 says "Your Microsoft Exchange Server is unavailable..." and the user clicks Work Offline. Outlook opens on Personal Folders. The Rules Wizard finds no mailbox (it opens each store in the stores table and none answers), so it sets up no deferred action handling and reads nothing from the server; the window opens with no question and no message |
| `R6B_Start_WorkOffline_ServerBack` | As R6B_Start_WorkOffline; then the server comes back, and a new rule is made and OK clicked: the Rules Wizard still finds no mailbox (it keeps the answer from start-up), so nothing is uploaded and no message is shown; opening the window again doesn't upload either. Only starting Outlook again reaches the server |
| `R6B_Start_Retry` | Upload_TwoExceptions' world, with the server down when Outlook starts: Retry while it is still down shows the dialog again; the server comes back and Retry connects, and Outlook starts as usual (the deferred action folder is set up, the window opens with nothing to ask) |
| `R6B_Start_DownAtDeferredSetUp` | Upload_TwoExceptions' world; Outlook logs on, and the server goes down as the Rules Wizard sets up its deferred action handling: EMSMDB32 defers its errors, so GetProps(PR_IPM_DAF_ENTRYID), OpenEntry, GetContentsTable and SetColumns all succeed and the set-up succeeds. The server comes back, EMSMDB32 connects again, and the window opens as usual |
| `R6B_Ok_ServerDown` | "sent directly to me, delete it" made; the server goes down; OK saves the rules, and the upload's open of the mailbox fails without a message: the file has ServerRulesOutOfDate 1 and the rule ServerRule 0. The server comes back, and Tools > Rules Wizard uploads the rule as the window opens |
| `R6B_Upload_ServerGoesDown` | "sent directly to me, delete it" and the client-only "with Alert in the subject, notify me" made; OK uploads, and the server goes down as the first rule is uploaded: each ModifyTable fails, Outlook says the server has no space for the rules, turns off the rule the server would have run by itself, keeps the client-only one, and clears ServerRulesOutOfDate. The server comes back; the window opened again uploads nothing |
| `R6B_Upload_DownAtNamedProperty` | "flagged for Follow up, delete it" made; OK uploads, and the server goes down as the flag's named property (PidLidFlagRequest) is looked up: GetIDsFromNames fails with MAPI_E_NETWORK_ERROR and no tag array, so the lookup gives its fallback; the rule's ModifyTable fails, Outlook says the server has no space, and the rule is off |
| `R6B_DAM_LostInOutage` | the client-only "with Alert in the subject, notify me using New alert" uploaded with OK; Alert mail arrives and the server leaves a deferred action message, then goes down before Outlook has fetched the notification. The server comes back; EMSMDB32 connects again and reloads the deferred action table (TABLE_RELOAD), and the Rules Wizard reads it again and deletes its own deferred action message without running the rule: no New Messages of Interest |
| `R6B_Alert_OpenWhileDown` | "with Budget in the subject, notify me using New budget mail", Update server Manually, OK; Budget mail arrives and New Messages of Interest lists it; the server goes down, and the row is opened: "That message is no longer available; it may have been deleted." |
| `R6B_Move_DownAtAction` | "with Budget in the subject, move it to Projects", Update server Manually, OK; Budget mail arrives, and the server goes down as the rule's actions start: the move fails and Rules in Error lists the rule |
| `R6B_DAM_DownAtRow` | Y_Run_AlertAndMove_Upload's world ("with Alert in the subject, notify me using New alert and move it to Projects", uploaded as OP_DEFER_ACTION) with an Alert mail delivered while Outlook isn't running; Outlook logs on, and the server goes down as the Rules Wizard starts on the deferred action message: opening its PR_CLIENT_ACTIONS fails and the message is left on the server. With the server still down, the Rules Wizard window can't find the Projects folder, and OK says "A value in the Rule Description box has not been set..." and stays open |
| `R6B_Run_FromName_NoMatch` | Outlook started with R4x_FromAndTo's own copy, each address's PR_SEARCH_KEY retagged PR_RECORD_KEY; mail from Zoë to Bob and Kim arrives: "from" compares PR_SENDER_NAME with Bob's display name (FL_SUBSTRING | FL_IGNORECASE | FL_LOOSE), which isn't in it, so the mail gets no category |
| `R6B_Run_FromName_NoSenderName` | As R6B_Run_FromName_NoMatch, with mail from Bob whose PR_SENDER_NAME is missing: "from" finds no sender name and doesn't match, so the mail gets no category |
| `R6c_Convert_EmptyOr` | three Inbox Assistant rules another client wrote, the second with a condition of an OrRestriction with no restrictions (RestrictCount 0): Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_AndEmptyOr` | three Inbox Assistant rules another client wrote, the second with an AndRestriction of the subject test and an empty OrRestriction: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_OrEmptyOr` | three Inbox Assistant rules another client wrote, the second with an OrRestriction of the subject test and an empty OrRestriction: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_NotEmptyOr` | three Inbox Assistant rules another client wrote, the second with a NotRestriction of an empty OrRestriction: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_CommentNoRestriction` | three Inbox Assistant rules another client wrote, the second with a CommentRestriction holding the subject as a value and no restriction (RestrictionPresent FALSE, which matches every message): Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_Count` | three Inbox Assistant rules another client wrote, the second with a CountRestriction (RES_COUNT, 0x0B, Count 1) of the subject test: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_DeferNoData` | three Inbox Assistant rules another client wrote, the second with the subject test and an OP_DEFER_ACTION with no data: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_MoveNoFolder` | three Inbox Assistant rules another client wrote, the second with the subject test and an OP_MOVE to a folder outside the mailbox (FolderInThisStore 0) whose FolderEID is empty: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_ServerIdValue` | three Inbox Assistant rules another client wrote, the second with a PropertyRestriction (RELOP_EQ) on PidTagSentMailSvrEid, a PtypServerId property, and a ServerId value: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_ServerIdContent` | three Inbox Assistant rules another client wrote, the second with a ContentRestriction (FL_PREFIX) on PidTagSentMailSvrEid and a ServerId value: Yes converts the first and turns it off, then stops at the second with no message, leaving it and the third on the server, turned on |
| `R6c_Convert_NoCondition` | three Inbox Assistant rules another client wrote, the second with no condition (a NULL PR_RULE_CONDITION, which EMSMDB32 sends as the byte 0xFF) and "delete it": Yes |
| `R6c_ReadBack_EmptyOr` | the profile's rule (CreateRule_From's, uploaded) and, on the server, two rules under Outlook 97's provider that another client wrote with a later provider-data timestamp: the first with an empty OrRestriction as its condition, the second with the subject test; Server, which drops the profile's rule and reads the server's rules back in the table's order: the profile's own uploaded rule comes back, and reading stops at "Empty or", whose copy fails, with no message. OK's upload then removes the old rows one at a time (Outlook bugs §14), which takes away the uploaded rule and "Beta" and leaves "Empty or", and adds the read-back rule again |
| `R6c_DAM_NoRuleIds` | DAM_Waiting (the 0x0133 case's rule, uploaded as a client-only server rule, and mail delivered while Outlook wasn't running) with no PR_RULE_IDS on the deferred action message (a server that doesn't set it, or another client that deleted it): Outlook deletes it without running the rule, so the mail gets no category |
| `R6c_DAM_NoClientActions` | DAM_Waiting (the 0x0133 case's rule, uploaded as a client-only server rule, and mail delivered while Outlook wasn't running) with the deferred action message's PR_CLIENT_ACTIONS deleted by another client: opening it fails, and Outlook deletes the message without running the rule |
| `R6c_DAM_DeletedFirst` | Outlook started with the 0x0133 case's rule; mail sent directly to Kim arrives while it runs, and another client deletes the deferred action message before Outlook handles the server's notifications: the row Outlook is told of names a message that is gone, whose PR_CLIENT_ACTIONS can't be opened. The rule has run on the mail as new mail (its category set) |
| `R6c_DAM_OriginalMoved` | DAM_MoveToPersonal (Move_Personal's rule: sent directly to me, move it to Archive in Personal Folders) with the delivered mail moved from the Inbox to Deleted Items by another client before Outlook starts, its deferred action message left: as for a deleted original (R3a_DAM_OriginalGone), the open with MAPI_DEFERRED_ERRORS succeeds and the copy to Archive fails; Rules in Error lists "Server-Requested Client Action", "  MoveCopy, Unable to create dest msg.", the mail stays in Deleted Items, and the deferred action message is deleted |
| `R6D_Oof_OutOfOffice_Reply` | the Out of Office Assistant: "I am currently Out of the Office" and the AutoReply text; OK sets PR_OOF_STATE and saves the AutoReply rule (sequence 50, state 0xD, user flags 2, no condition, OP_OOF_REPLY naming an IPM.Note.Rules.OofTemplate.Microsoft template whose PR_BODY is the text: Exchange assistants §7) |
| `R6D_Oof_Subject` | Subject "hello" and Delete: RES_CONTENT 0x50001 on PR_SUBJECT (§4); Delete is OP_MOVE to Deleted Items with flags 1, and the state ST_ENABLED, ST_ONLY_WHEN_OOF and ST_EXIT_LEVEL (§3, §7) |
| `R6D_Oof_Subject_Words` | Subject "hello; world": a RES_OR of one RES_CONTENT for each word, as typed |
| `R6D_Oof_Body` | Message body "text": RES_CONTENT 0x50001 on PR_BODY |
| `R6D_Oof_ToMe` | Sent directly to me: PR_MESSAGE_TO_ME RELOP_NE false |
| `R6D_Oof_CcMe` | Copied (Cc) to me: PR_MESSAGE_CC_ME RELOP_NE false |
| `R6D_Oof_ToAndCcMe` | both: a RES_OR of the Cc test and then the To test |
| `R6D_Oof_From` | From Bob (Check Names): the person comment (kind 1) around PR_SENDER_SEARCH_KEY RELOP_EQ his search key |
| `R6D_Oof_From_List` | From the Sales Team, an Exchange distribution list: the comment around a RES_OR of PR_SENDER_ENTRYID RELOP_MEMBER_OF_DL the list and the search key test |
| `R6D_Oof_From_Two` | From Bob and the Sales Team: a RES_OR of the two people's comments |
| `R6D_Oof_SentTo` | Sent To Bob: RES_SUB on PR_MESSAGE_RECIPIENTS around his comment and PR_SEARCH_KEY |
| `R6D_Oof_SentTo_List` | Sent To the Sales Team: the list's search key, with no membership test |
| `R6D_Oof_SentTo_Or_ToMe` | Sent To Bob or Sent directly to me: a RES_OR of the To test and then the recipient test |
| `R6D_Oof_Anded` | Subject, From and Sent directly to me: a RES_AND in that order |
| `R6D_Oof_Move_Projects` | Move to Projects in the mailbox: OP_MOVE with the mailbox's store entry ID and the folder's ServerEid, flags 0; a move doesn't end the rules (no ST_EXIT_LEVEL) |
| `R6D_Oof_Copy_Projects` | Copy to Projects: OP_COPY, flags 0 |
| `R6D_Oof_Move_Personal` | Move to Personal Folders' Archive: OP_MOVE outside the store, with MSPST's store and folder entry IDs; the rule needs this computer, so the provider has the profile's GUID |
| `R6D_Oof_Forward_Standard` | Forward to Bob, Method Standard: OP_FORWARD flavor 0 with Bob's recipient block |
| `R6D_Oof_Forward_Intact` | Method Leave message intact: OP_FORWARD flavor 3 (FWD_PRESERVE_SENDER | FWD_DO_NOT_MUNGE_MSG) |
| `R6D_Oof_Forward_Attachment` | Method Insert message as an attachment: OP_FORWARD flavor 4 (FWD_AS_ATTACHMENT) |
| `R6D_Oof_Forward_Exit` | Forward and "Do not process subsequent rules": ST_EXIT_LEVEL added |
| `R6D_Oof_Alert_Text` | Alert with, Action..., text "Hello": OP_DEFER_ACTION nT=, a sound of length 0, and the text; the provider has the profile's GUID |
| `R6D_Oof_Alert_Sound` | Alert with a sound and no notification: nF=, the sound's path, and no text |
| `R6D_Oof_Custom` | Custom, AdContac's action: OP_DEFER_ACTION p=, the length in 8 characters of its name under the Custom Actions key (AddSenderToContacts), the name and ; |
| `R6D_Oof_Reply_Template` | Reply with, Template...: an IPM.Note.Rules.ReplyTemplate.Microsoft message in the Inbox, written in Outlook's message window and saved, and OP_REPLY naming it |
| `R6D_Oof_Two_Rules` | two rules added, alpha then beta: a new rule goes at the top of the list, and OK numbers the list from the top, 100 and then 105 |
| `R6D_Oof_Move_Down` | Move Down on the top rule (beta): alpha 100, beta 105 |
| `R6D_Oof_Move_Up` | Move Up on the second rule (alpha): alpha 100, beta 105 |
| `R6D_Oof_Space_Off` | Space on a rule turns it off: ST_ENABLED cleared |
| `R6D_Oof_Space_Twice` | Space twice turns it back on |
| `R6D_Oof_Delete_Key` | the Delete key on the top rule: "Are you sure you wish to delete the rule?" Yes; alpha is left with the sequence it had, 105 (a delete doesn't number the list again) |
| `R6D_Oof_Delete_Rule` | Delete Rule on the second rule, Yes: beta is left |
| `R6D_Oof_Delete_Rule_No` | Delete Rule, No: both rules saved |
| `R6D_Oof_Edit_Rule` | Edit Rule... on a rule just added, its subject changed to gamma |
| `R6D_Oof_No_Condition` | a rule with Delete and no condition: "This rule will fire for all incoming messages.  Is this what you want?" Yes |
| `R6D_Oof_Cancel` | a rule added and the Out of Office Assistant's Cancel: "Some rules have been modified, but have not yet been saved, do you really wish to discard your changes?" Yes; the server has no rules |
| `R6D_Oof_Saved_Then_Edited` | a rule saved with OK; the assistant opened again, the rule edited (subject gamma) and turned off with Space, OK: the row is changed in place, keeping its sequence |
| `R6D_Oof_Saved_Then_Deleted` | two rules saved; the assistant opened again and the top one deleted: alpha is left with sequence 105 |
| `R6D_Oof_Advanced_AtLeast` | Advanced, Size At least 5 K: PR_MESSAGE_SIZE RELOP_GE 5 * 1024 - 1023, in the Advanced comment (kind 2) with "Show properties of" Selected forms (1) |
| `R6D_Oof_Advanced_AtMost` | Size At most 5 K: RELOP_LE 5 * 1024 |
| `R6D_Oof_Advanced_Attachments` | Only items with attachments: RES_BITMASK BMR_NEZ MSGFLAG_HASATTACH on PR_MESSAGE_FLAGS |
| `R6D_Oof_Advanced_Range` | both sizes and attachments: a RES_AND in that order |
| `R6D_Oof_Advanced_Importance_High` | Importance, High (the list's first choice): PR_IMPORTANCE RELOP_EQ 2 |
| `R6D_Oof_Advanced_Importance_Low` | Importance, Low: RELOP_EQ 0 |
| `R6D_Oof_Advanced_Importance_Normal` | Importance, Normal: RELOP_EQ 1 |
| `R6D_Oof_Advanced_Sensitivity` | Sensitivity, Confidential (the fourth choice): PR_SENSITIVITY RELOP_EQ 3 |
| `R6D_Oof_Advanced_Sensitivity_Personal` | Sensitivity, Personal: RELOP_EQ 1 |
| `R6D_Oof_Advanced_Not_Match` | Subject hello and, in the Advanced dialog, attachments and "Only items that do not match these conditions": RES_NOT around the RES_AND of the subject and the Advanced comment |
| `R6D_Oof_Advanced_Document` | "Show properties of" Document: the extension's own forms, Document and Post, in the selected forms' comment, and 3 |
| `R6D_Oof_Advanced_Form` | Forms..., Application Forms, its first form, Add, Close: the selected forms' comment around a prefix test of its class. The local forms registry also holds Outlook's own forms, and the first by name is Accept Meeting Response (IPM.Schedule.Meeting.Resp.Pos) |
| `R6D_Oof_Back_In_Office` | Out of the Office with a text, OK; opened again, "I am currently In the Office", OK: PR_OOF_STATE false, and the AutoReply rule and its template left as they were |
| `R6D_Oof_Text_Changed` | the AutoReply text changed on a second visit: the same template, its PR_BODY the new text, and the rule unchanged |
| `R6D_Oof_No_Text` | Out of the Office with no AutoReply text: PR_OOF_STATE true, and the AutoReply rule still saved, its template's PR_BODY empty |
| `R6D_Oof_In_Office_Text` | a text typed but "In the Office" left: PR_OOF_STATE stays false and the AutoReply rule is saved |
| `R6D_Oof_Rule_And_Reply` | a rule and the AutoReply text: the AutoReply rule (50) before the rule (100) |
| `R6D_Oof_On_At_Start_Yes` | Outlook started with the mailbox Out of the Office: "Out of Office is currently on.  Would you like to turn it off?" Yes clears PR_OOF_STATE |
| `R6D_Oof_On_At_Start_No` | the same, No: PR_OOF_STATE stays true |
| `R6D_Oof_Other_Kept` | another client's rule with PR_RULE_NAME and PR_RULE_PROVIDER_DATA, the assistant opened and OK with nothing changed: the row is left as it was |
| `R6D_Oof_Other_Edited` | the same rule edited (subject gamma): what is sent for it, and whether its name and provider data stay |
| `R6D_Oof_Other_Off_On` | another client's rule that is off (state 0x14): Space turns it on |
| `R6D_Oof_Other_Error` | a rule in error (ST_ERROR): Space doesn't turn it off, and OK leaves it |
| `R6D_Oof_Other_Op_Delete` | a rule whose action is OP_DELETE, which the assistant doesn't offer: listed, and left as it was when the assistant's OK saves nothing new |
| `R6D_Oof_Other_Op_Delete_Edit` | the same rule opened with Edit Rule...: "This rule contains invalid actions. Do you wish to clear the actions?" Yes; the dialog has no action ticked, so Delete is ticked and OK: the row's actions are the Delete move |
| `R6D_Oof_Other_Op_Delete_Edit_No` | the same, No: the Edit Rule dialog isn't opened, and the rule is left |
| `R6D_Oof_Other_Exist` | a rule whose condition is RES_EXIST on PR_SUBJECT, which the Edit Rule dialog has no box for: opened and OK |
| `R6D_Oof_Other_Size` | a rule whose condition is RES_SIZE on PR_SUBJECT, which the Edit Rule dialog has no box for: opened and OK |
| `R6D_Oof_Other_CompareProps` | a rule whose condition is RES_COMPAREPROPS (PR_SENDER_NAME RELOP_EQ PR_DISPLAY_NAME): opened and OK |
| `R6D_Oof_Other_Exist_Edited` | the RES_EXIST rule opened with Edit Rule... and OK: the dialog has no box for the condition and shows none, so OK asks "This rule will fire for all incoming messages.  Is this what you want?" and, Yes, saves the rule with no restriction (0xFF) |
| `R6D_Oof_Other_Profile` | an Out of Office rule whose provider has another profile's GUID (it needs that computer): listed, as "Show rules for all profiles" is on when the assistant opens; opened with Edit Rule... and OK: it stays the other profile's |
| `R6D_Oof_Other_Profile_Hidden` | the same rule, and "Show rules for all profiles" clicked (off): the rule leaves the list, and OK leaves it on the server |
| `R6D_Oof_Other_Order` | two rules with sequences 7 and 3: listed by sequence (three, seven); Move Down on the first swaps the two rules' sequences: seven 3, three 7 |
| `R6D_Oof_Other_Inbox_Rule` | an Inbox Assistant rule (MSFT:TDX Rules) is not the Out of Office Assistant's: not listed, and left |
| `R6D_Oof_Insert_Between` | alpha and beta added (beta 100 at the top, alpha 105), alpha selected and a rule added: it goes above the selected rule, numbered halfway between its neighbours, 105 - (105 - 100) / 2 = 103 |
| `R6D_Oof_Insert_Renumber` | another client's rules numbered 3 and 4; the second selected and a rule added above it: with no room between 3 and 4, the new rule takes 4 and the rules below it are numbered on from it in fives (four 9) |
| `R6D_Oof_Add_Unselected` | another client's rule numbered 7, nothing selected, and a rule added |
| `R6D_Oof_Every_Box_Read_Back` | a rule with every box of the Edit Rule dialog (Subject, Message body, From Bob, Sent To Zoe, to me, cc me) and Delete, saved; the assistant opened again and the rule opened with Edit Rule... and OK: the condition the dialog reads back is saved with the same bytes |
| `R6D_Oof_Other_ToMe_True` | another client's rule testing PR_MESSAGE_TO_ME RELOP_EQ true (not the dialog's RELOP_NE false): opening the assistant says it can't show the rule; the rule is then selected and Edit Rule... clicked, and the server's rule is left |
| `R6D_Oof_Other_ToMe_True_Listed` | the same rule, the assistant only opened and OK: the same message as it opens, and the rule left |
| `R6D_Oof_Other_Sender_Name` | another client's rule with RES_CONTENT on PR_SENDER_NAME (the form the dialog reads into From as text), opened with Edit Rule... and OK |
| `R6D_Oof_Other_Op_Tag` | another client's rule whose action is OP_TAG (PR_IMPORTANCE 2), opened with Edit Rule...: the same question as for OP_DELETE, Yes; Delete ticked and OK |
| `R6D_Oof_Several_Actions` | Copy to Projects, Forward to Bob and Alert with a text ticked together: the actions in the order the dialog writes them |
| `R6D_Oof_Click_Box_Off` | a click on the box at the left of a rule (x 10) turns it off, as Space does |
| `R6D_Oof_Move_To_Profile` | another profile's rule, listed with "Show rules for all profiles" (on when the assistant opens), right-clicked: a popup menu with "Move Rule to this profile", chosen; the rule's provider then has this profile's GUID |
| `R6D_Oof_Right_Click_Own` | a right-click on a rule of this profile's: no popup menu |
| `R6D_Oof_Reply_Reopened` | a Reply with rule saved; the assistant opened again, the rule opened with Edit Rule... and OK: the reply template read back from the server and written again |
| `R6D_Oof_Alert_No_Action` | Alert with, Action..., "Notify with the text" unticked and no sound: OK says "You must take an alert action or press cancel"; Cancel, then Delete in place of the alert |
| `R6D_Oof_From_Unresolved` | From "Nobody", a name the address book doesn't have, and OK without Check Names: kept as text, RES_CONTENT 0x50001 on PR_SENDER_NAME, with no person comment |
| `R6D_Oof_SentTo_Unresolved` | Sent To "Nobody" and OK without Check Names |
| `R6D_Inbox_Subject_Delete` | the Inbox Assistant: Subject hello and Delete, saved under MSFT:TDX Rules with no ST_ONLY_WHEN_OOF |
| `R6D_Inbox_Two_Ordered` | two rules and Move Down: the same numbering as the Out of Office Assistant |
| `R6D_Inbox_Off` | a rule turned off with Space; the Rules Wizard doesn't offer to convert it |
| `R6D_Inbox_Advanced_Size` | Advanced, At least 5 K, with Delete |
| `R6D_Inbox_Alert` | Alert with a text: OP_DEFER_ACTION, and the provider has the second computer's profile GUID; the Rules Wizard here still offers to convert it |
| `R6D_Inbox_Other_Kept` | another client's Inbox Assistant rule with PR_RULE_NAME and PR_RULE_PROVIDER_DATA: read by the Inbox Assistant, OK with nothing changed, and left |
| `R6D_Inbox_Other_Edited` | the same rule edited in the Inbox Assistant (subject gamma) |
| `R6D_Inbox_Move_To_Profile` | another profile's Inbox Assistant rule, listed with "Show rules for all profiles" (on when the assistant opens) and right-clicked: "Move Rule to this profile" chosen; the provider then has this profile's GUID |
| `R6D_Inbox_Leaves_Oof` | an Out of Office rule on the server is not the Inbox Assistant's: a rule added in the Inbox Assistant is numbered 100 beside it, and the Out of Office rule is left |
