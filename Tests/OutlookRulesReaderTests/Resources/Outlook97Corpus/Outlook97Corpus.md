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
