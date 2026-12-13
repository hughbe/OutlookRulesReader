# Outlook 97 corpus

Rules files made by Outlook 97's own Rules Wizard (`RULESWIZ.DLL` 97.04.30), run in the emulator harness (`orgharness/o97corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook97_<section>_<case>.rwz` is what Export Rules wrote, and `_Own.rwz` is Outlook 97's own copy, which OK writes. `Outlook97Corpus.json` says what was typed in for each case.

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

## Window

The Rules Wizard window's own buttons. New puts each rule at the top of the list.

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

## Options

The Options dialog. Outlook's own copy keeps its settings; the export doesn't.

| Case | What it covers |
|---|---|
| `Update_Automatically` | Update server: Automatically |
| `Update_Manually` | Update server: Manually |
| `Prompt_Off` | "Prompt to convert Inbox Assistant rules" cleared |
| `Prompt_On` | "Prompt to convert Inbox Assistant rules" ticked |
