# Outlook 98 corpus

Rules files made by Outlook 98's own Rules Wizard (in `OUTLLIB.DLL` 8.5), run in the emulator harness (`windowsharness/o98corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook98_<section>_<case>.rwz` is what Export Rules wrote, and `_Own.rwz` is Outlook 98's own copy, which OK writes, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. When OK uploads the rules to the Exchange server, Outlook 98's own copy starts with a rule of its own, `#NET FOLDERS#` (`0x00E7` and `0x0141`, turned off), which Export Rules leaves out. A copy saved with "Update Exchange server" set to Manually has no such rule. `Outlook98Corpus.json` says what was typed in for each case; its `rules` are the export's.

Outlook 98 ran on the MAPI its setup installs: MAPI32, Personal Folders, the Outlook Address Book and the Exchange 5.5 client, and `AdContac.dll` as the custom action. Only the Exchange server is the harness's model, built from the Exchange protocol documents.

The second round runs Outlook 98's rules on mail that arrives and mail it sends, and looks at what Outlook 98 puts on the Exchange server. Its cases in Conditions, Actions and Exceptions have names starting with `Run_`. In the plain ones, Personal Folders is the profile's default store and "Update Exchange server" is Manually, and in the `_Server` ones the mailbox is the default store and the rules are uploaded. Running, SentRules, RulesInError and Server hold only second-round cases. `covers` says what each case did. A case that starts from an earlier session's rules (the Server cases that start Outlook again, the SentRules cases and `Actions_Run_0x012F_FromPostmaster_Server`, which run in Outlook's second session after `Running_Run_Category`) lists only the rules it made itself, and its files also hold the earlier session's.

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
| `0x00E8` | `0x00E8` alone on its page, in a rule for received messages |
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
| `0x00EB` | `0x00EB` alone on its page, in a rule for received messages |
| `0x00EC` | `0x00EC` alone on its page, in a rule for received messages |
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

The `Run_` cases put each received condition in a rule that moves the message. In the plain `Run_` cases Personal Folders is the default store, so mail is downloaded to it and Outlook 98 runs the rule there; Update server is Manually, and a message that matches goes to Archive. In the `Run_..._Server` cases the mailbox is the default store and the rule is uploaded: the server runs it, or sends a deferred action message that Outlook 98 runs, and a message that matches goes to Projects.

| Case | What it covers |
|---|---|
| `Run_0x00C8` | Personal Folders the default store, Update server Manually: `0x00C8` in a rule that moves messages to Archive; "To me" (which the condition matches) and "Cc me" arrive |
| `Run_0x00C9` | Personal Folders the default store, Update server Manually: `0x00C9` in a rule that moves messages to Archive; "Only me" (which the condition matches) and "Me and Bob" arrive |
| `Run_0x00E2` | Personal Folders the default store, Update server Manually: `0x00E2` in a rule that moves messages to Archive; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00E3` | Personal Folders the default store, Update server Manually: `0x00E3` in a rule that moves messages to Archive; "To me" (which the condition matches) and "Bcc me" arrive |
| `Run_0x00CA` | Personal Folders the default store, Update server Manually: `0x00CA` in a rule that moves messages to Archive; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00CB` | Personal Folders the default store, Update server Manually: `0x00CB` in a rule that moves messages to Archive; "From Bob" (which the condition matches) and "From Zoe" arrive; the value is Bob Jones |
| `Run_0x00CC` | Personal Folders the default store, Update server Manually: `0x00CC` in a rule that moves messages to Archive; "To Bob" (which the condition matches) and "To Kim" arrive; the value is Bob Jones |
| `Run_0x00E5` | Personal Folders the default store, Update server Manually: `0x00E5` in a rule that moves messages to Archive; "To Lee" (which the condition matches) and "To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x00E6` | Personal Folders the default store, Update server Manually: `0x00E6` in a rule that moves messages to Archive; "From Lee" (which the condition matches) and "From Bob" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE |
| `Run_0x00CD` | Personal Folders the default store, Update server Manually: `0x00CD` in a rule that moves messages to Archive; "Monthly report" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00CE` | Personal Folders the default store, Update server Manually: `0x00CE` in a rule that moves messages to Archive; "Numbers" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00CF` | Personal Folders the default store, Update server Manually: `0x00CF` in a rule that moves messages to Archive; "Numbers" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00E8` | Personal Folders the default store, Update server Manually: `0x00E8` in a rule that moves messages to Archive; "With header" (which the condition matches) and "Other header" arrive |
| `Run_0x00D0` | Personal Folders the default store, Update server Manually: `0x00D0` in a rule that moves messages to Archive; "Flagged" (which the condition matches) and "Not flagged" arrive |
| `Run_0x00D2` | Personal Folders the default store, Update server Manually: `0x00D2` in a rule that moves messages to Archive; "High" (which the condition matches) and "Normal" arrive |
| `Run_0x00D3` | Personal Folders the default store, Update server Manually: `0x00D3` in a rule that moves messages to Archive; "Confidential" (which the condition matches) and "Normal" arrive |
| `Run_0x00D7` | Personal Folders the default store, Update server Manually: `0x00D7` in a rule that moves messages to Archive; "Business" (which the condition matches) and "Personal" arrive |
| `Run_0x00DC` | Personal Folders the default store, Update server Manually: `0x00DC` in a rule that moves messages to Archive; "Out of office" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00DE` | Personal Folders the default store, Update server Manually: `0x00DE` in a rule that moves messages to Archive; "Attached" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00DF` | Personal Folders the default store, Update server Manually: `0x00DF` in a rule that moves messages to Archive; "By Kim" (which the condition matches) and "By Bob" arrive; Author (PS_PUBLIC_STRINGS) is Kim Ellis and Bob Jones |
| `Run_0x00E0` | Personal Folders the default store, Update server Manually: `0x00E0` in a rule that moves messages to Archive; "Long" (which the condition matches) and "Short" arrive; the long body is about 20 KB |
| `Run_0x00E1` | Personal Folders the default store, Update server Manually: `0x00E1` in a rule that moves messages to Archive; "New" (which the condition matches) and "Old" arrive; PR_MESSAGE_DELIVERY_TIME is 1 June 1998 and 2 January 1997 (the machine's clock is in 1996) |
| `Run_0x00E4` | Personal Folders the default store, Update server Manually: `0x00E4` in a rule that moves messages to Archive; "Vacation" (which the condition matches) and "Lunch plans" arrive; "Hello" arrives first: Outlook registers for Personal Folders' new-mail notifications in a task its idle scheduler runs about 6 seconds after Outlook starts, and runs no rule on mail delivered before then; here the first message came that early |
| `Run_0x00EB` | Personal Folders the default store, Update server Manually: `0x00EB` in a rule that moves messages to Archive; "Junk" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 1 on the first |
| `Run_0x00EC` | Personal Folders the default store, Update server Manually: `0x00EC` in a rule that moves messages to Archive; "Adult" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 2 on the first |
| `Run_0x00C8_Server` | the mailbox the default store, the rules uploaded: `0x00C8` in a rule that moves messages to Projects; "To me" (which the condition matches) and "Cc me" arrive |
| `Run_0x00C9_Server` | the mailbox the default store, the rules uploaded: `0x00C9` in a rule that moves messages to Projects; "Only me" (which the condition matches) and "Me and Bob" arrive |
| `Run_0x00E2_Server` | the mailbox the default store, the rules uploaded: `0x00E2` in a rule that moves messages to Projects; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00E3_Server` | the mailbox the default store, the rules uploaded: `0x00E3` in a rule that moves messages to Projects; "To me" (which the condition matches) and "Bcc me" arrive; its server form tests PR_MESSAGE_RECIP_ME, which MS-OXOMSG 2.2.1.19 makes true only for a To or Cc recipient, so on the server only the first matches |
| `Run_0x00CA_Server` | the mailbox the default store, the rules uploaded: `0x00CA` in a rule that moves messages to Projects; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00CB_Server` | the mailbox the default store, the rules uploaded: `0x00CB` in a rule that moves messages to Projects; "From Bob" (which the condition matches) and "From Zoe" arrive; the value is Bob Jones |
| `Run_0x00CC_Server` | the mailbox the default store, the rules uploaded: `0x00CC` in a rule that moves messages to Projects; "To Bob" (which the condition matches) and "To Kim" arrive; the value is Bob Jones |
| `Run_0x00E5_Server` | the mailbox the default store, the rules uploaded: `0x00E5` in a rule that moves messages to Projects; "To Lee" (which the condition matches) and "To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x00E6_Server` | the mailbox the default store, the rules uploaded: `0x00E6` in a rule that moves messages to Projects; "From Lee" (which the condition matches) and "From Bob" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE |
| `Run_0x00CD_Server` | the mailbox the default store, the rules uploaded: `0x00CD` in a rule that moves messages to Projects; "Monthly report" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00CE_Server` | the mailbox the default store, the rules uploaded: `0x00CE` in a rule that moves messages to Projects; "Numbers" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00CF_Server` | the mailbox the default store, the rules uploaded: `0x00CF` in a rule that moves messages to Projects; "Numbers" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00E8_Server` | the mailbox the default store, the rules uploaded: `0x00E8` in a rule that moves messages to Projects; "With header" (which the condition matches) and "Other header" arrive |
| `Run_0x00D0_Server` | the mailbox the default store, the rules uploaded: `0x00D0` in a rule that moves messages to Projects; "Flagged" (which the condition matches) and "Not flagged" arrive |
| `Run_0x00D2_Server` | the mailbox the default store, the rules uploaded: `0x00D2` in a rule that moves messages to Projects; "High" (which the condition matches) and "Normal" arrive |
| `Run_0x00D3_Server` | the mailbox the default store, the rules uploaded: `0x00D3` in a rule that moves messages to Projects; "Confidential" (which the condition matches) and "Normal" arrive |
| `Run_0x00D7_Server` | the mailbox the default store, the rules uploaded: `0x00D7` in a rule that moves messages to Projects; "Business" (which the condition matches) and "Personal" arrive |
| `Run_0x00DC_Server` | the mailbox the default store, the rules uploaded: `0x00DC` in a rule that moves messages to Projects; "Out of office" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00DE_Server` | the mailbox the default store, the rules uploaded: `0x00DE` in a rule that moves messages to Projects; "Attached" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00DF_Server` | the mailbox the default store, the rules uploaded: `0x00DF` in a rule that moves messages to Projects; "By Kim" (which the condition matches) and "By Bob" arrive; Author (PS_PUBLIC_STRINGS) is Kim Ellis and Bob Jones |
| `Run_0x00E0_Server` | the mailbox the default store, the rules uploaded: `0x00E0` in a rule that moves messages to Projects; "Long" (which the condition matches) and "Short" arrive; the long body is about 20 KB; its server form tests PR_MESSAGE_SIZE, which the server model doesn't keep (MS-OXCMSG 2.2.1.7 doesn't say how the server counts it), so only what Outlook uploads is recorded |
| `Run_0x00E1_Server` | the mailbox the default store, the rules uploaded: `0x00E1` in a rule that moves messages to Projects; "New" (which the condition matches) and "Old" arrive; PR_MESSAGE_DELIVERY_TIME is 1 June 1998 and 2 January 1997 (the machine's clock is in 1996) |
| `Run_0x00E4_Server` | the mailbox the default store, the rules uploaded: `0x00E4` in a rule that moves messages to Projects; "Vacation" (which the condition matches) and "Lunch plans" arrive; "Hello" arrives first: Outlook registers for Personal Folders' new-mail notifications in a task its idle scheduler runs about 6 seconds after Outlook starts, and runs no rule on mail delivered before then; here the first message came that early |
| `Run_0x00EB_Server` | the mailbox the default store, the rules uploaded: `0x00EB` in a rule that moves messages to Projects; "Junk" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 1 on the first |
| `Run_0x00EC_Server` | the mailbox the default store, the rules uploaded: `0x00EC` in a rule that moves messages to Projects; "Adult" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 2 on the first |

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
| `0x0142` | `0x0142` alone on its page, in a rule for received messages |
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
| `0x0142_Sent` | `0x0142` alone on its page, in a rule for sent messages |

The `Run_` cases put each received action in a rule "with Budget in the subject", in Personal Folders (run by Outlook 98) and, in the `Run_..._Server` cases, in the mailbox with the rules uploaded; "Budget review" and "Lunch plans" arrive.

| Case | What it covers |
|---|---|
| `Run_0x012C` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0139` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012D` | Personal Folders the default store, Update server Manually: "with Budget in the subject, delete it"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012E` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Alice Example (an SMTP contact)"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT, an Outlook template saved by Outlook's object model before the mail; the mail from lee@example.com, an Internet sender"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0130` | Personal Folders the default store, Update server Manually: "with Budget in the subject, notify me using "New mail from the boss""; "Budget review" and "Lunch plans" arrive |
| `Run_0x0131` | Personal Folders the default store, Update server Manually: "with Budget in the subject, flag it for Follow up in 3 days"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0132` | Personal Folders the default store, Update server Manually: "with Budget in the subject, clear the Message flag, on Budget mail that arrives flagged (PR_FLAG_STATUS 2, PidLidFlagRequest "Follow up")"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0133` | Personal Folders the default store, Update server Manually: "with Budget in the subject, assign it to the Business category"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0136` | Personal Folders the default store, Update server Manually: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0137` | Personal Folders the default store, Update server Manually: "with Budget in the subject, mark it as High importance"; "Budget review" and "Lunch plans" arrive |
| `Run_0x013F` | Personal Folders the default store, Update server Manually: "with Budget in the subject, perform the custom action Add Sender to Contacts (Microsoft's AdContac)"; "Budget review" and "Lunch plans" arrive; the sample ends Outlook: Windows reports the unhandled exception, and Outlook exits with code 0xE06D7363 |
| `Run_0x0142` | Personal Folders the default store, Update server Manually: "with Budget in the subject, stop processing more rules, alone"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F_FromExchange` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT; the mail from Bob Jones's mailbox (an Exchange address)"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F_FromPostmaster` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT; the mail from Postmaster@example.com"; "Budget review" and "Lunch plans" arrive |
| `Run_Stop_TwoRules` | two rules for Budget mail, the first in the list "assign it to the Business category" and "stop processing more rules", the second "mark it as High importance"; Budget mail arrives: the second doesn't run (Personal Folders) |
| `Run_0x012C_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0139_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move a copy to Projects"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012D_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, delete it"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012E_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, forward it to Alice Example (an SMTP contact)"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT, an Outlook template saved by Outlook's object model before the mail; the mail from lee@example.com, an Internet sender"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0130_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, notify me using "New mail from the boss""; "Budget review" and "Lunch plans" arrive |
| `Run_0x0131_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, flag it for Follow up in 3 days"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0132_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, clear the Message flag, on Budget mail that arrives flagged (PR_FLAG_STATUS 2, PidLidFlagRequest "Follow up")"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0133_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, assign it to the Business category"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0136_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV"; "Budget review" and "Lunch plans" arrive |
| `Run_0x0137_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, mark it as High importance"; "Budget review" and "Lunch plans" arrive |
| `Run_0x013F_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, perform the custom action Add Sender to Contacts (Microsoft's AdContac)"; "Budget review" and "Lunch plans" arrive; the sample ends Outlook: Windows reports the unhandled exception, and Outlook exits with code 0xE06D7363 |
| `Run_0x0142_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, stop processing more rules, alone"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F_FromExchange_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT; the mail from Bob Jones's mailbox (an Exchange address)"; "Budget review" and "Lunch plans" arrive |
| `Run_0x012F_FromPostmaster_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT; the mail from Postmaster@example.com"; "Budget review" and "Lunch plans" arrive; in Outlook's second session, after Run_Category's |
| `Run_Stop_TwoRules_Server` | two rules for Budget mail, the first in the list "assign it to the Business category" and "stop processing more rules", the second "mark it as High importance"; Budget mail arrives: the second doesn't run (the mailbox) |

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
| `0x0213` | `0x0213` alone on its page, in a rule for received messages |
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

The `Run_` cases run each received exception as the conditions are, in a rule "with Budget in the subject": the message the exception matches stays in the Inbox, and the other is moved.

| Case | What it covers |
|---|---|
| `Run_0x01F4` | Personal Folders the default store, Update server Manually: `0x01F4` in a rule that moves messages to Archive; "Budget To me" (which the exception matches) and "Budget Cc me" arrive |
| `Run_0x01F5` | Personal Folders the default store, Update server Manually: `0x01F5` in a rule that moves messages to Archive; "Budget Only me" (which the exception matches) and "Budget Me and Bob" arrive |
| `Run_0x020E` | Personal Folders the default store, Update server Manually: `0x020E` in a rule that moves messages to Archive; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x020F` | Personal Folders the default store, Update server Manually: `0x020F` in a rule that moves messages to Archive; "Budget To me" (which the exception matches) and "Budget Bcc me" arrive |
| `Run_0x01F6` | Personal Folders the default store, Update server Manually: `0x01F6` in a rule that moves messages to Archive; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x01F7` | Personal Folders the default store, Update server Manually: `0x01F7` in a rule that moves messages to Archive; "Budget From Bob" (which the exception matches) and "Budget From Zoe" arrive; the value is Bob Jones |
| `Run_0x01F8` | Personal Folders the default store, Update server Manually: `0x01F8` in a rule that moves messages to Archive; "Budget To Bob" (which the exception matches) and "Budget To Kim" arrive; the value is Bob Jones |
| `Run_0x0211` | Personal Folders the default store, Update server Manually: `0x0211` in a rule that moves messages to Archive; "Budget To Lee" (which the exception matches) and "Budget To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x0212` | Personal Folders the default store, Update server Manually: `0x0212` in a rule that moves messages to Archive; "Budget From Lee" (which the exception matches) and "Budget From Bob" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE |
| `Run_0x01F9` | Personal Folders the default store, Update server Manually: `0x01F9` in a rule that moves messages to Archive; "Budget Monthly report" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x01FA` | Personal Folders the default store, Update server Manually: `0x01FA` in a rule that moves messages to Archive; "Budget Numbers" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x01FB` | Personal Folders the default store, Update server Manually: `0x01FB` in a rule that moves messages to Archive; "Budget Numbers" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x0213` | Personal Folders the default store, Update server Manually: `0x0213` in a rule that moves messages to Archive; "Budget With header" (which the exception matches) and "Budget Other header" arrive |
| `Run_0x01FC` | Personal Folders the default store, Update server Manually: `0x01FC` in a rule that moves messages to Archive; "Budget Flagged" (which the exception matches) and "Budget Not flagged" arrive |
| `Run_0x01FE` | Personal Folders the default store, Update server Manually: `0x01FE` in a rule that moves messages to Archive; "Budget High" (which the exception matches) and "Budget Normal" arrive |
| `Run_0x01FF` | Personal Folders the default store, Update server Manually: `0x01FF` in a rule that moves messages to Archive; "Budget Confidential" (which the exception matches) and "Budget Normal" arrive |
| `Run_0x0203` | Personal Folders the default store, Update server Manually: `0x0203` in a rule that moves messages to Archive; "Budget Business" (which the exception matches) and "Budget Personal" arrive |
| `Run_0x0208` | Personal Folders the default store, Update server Manually: `0x0208` in a rule that moves messages to Archive; "Budget Out of office" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x020A` | Personal Folders the default store, Update server Manually: `0x020A` in a rule that moves messages to Archive; "Budget Attached" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x020B` | Personal Folders the default store, Update server Manually: `0x020B` in a rule that moves messages to Archive; "Budget By Kim" (which the exception matches) and "Budget By Bob" arrive; Author (PS_PUBLIC_STRINGS) is Kim Ellis and Bob Jones |
| `Run_0x020C` | Personal Folders the default store, Update server Manually: `0x020C` in a rule that moves messages to Archive; "Budget Long" (which the exception matches) and "Budget Short" arrive; the long body is about 20 KB |
| `Run_0x020D` | Personal Folders the default store, Update server Manually: `0x020D` in a rule that moves messages to Archive; "Budget New" (which the exception matches) and "Budget Old" arrive; PR_MESSAGE_DELIVERY_TIME is 1 June 1998 and 2 January 1997 (the machine's clock is in 1996) |
| `Run_0x0210` | Personal Folders the default store, Update server Manually: `0x0210` in a rule that moves messages to Archive; "Budget Vacation" (which the exception matches) and "Budget Lunch plans" arrive; "Hello" arrives first: Outlook registers for Personal Folders' new-mail notifications in a task its idle scheduler runs about 6 seconds after Outlook starts, and runs no rule on mail delivered before then; here the first message came that early |
| `Run_0x01F4_Server` | the mailbox the default store, the rules uploaded: `0x01F4` in a rule that moves messages to Projects; "Budget To me" (which the exception matches) and "Budget Cc me" arrive |
| `Run_0x01F5_Server` | the mailbox the default store, the rules uploaded: `0x01F5` in a rule that moves messages to Projects; "Budget Only me" (which the exception matches) and "Budget Me and Bob" arrive |
| `Run_0x020E_Server` | the mailbox the default store, the rules uploaded: `0x020E` in a rule that moves messages to Projects; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x020F_Server` | the mailbox the default store, the rules uploaded: `0x020F` in a rule that moves messages to Projects; "Budget To me" (which the exception matches) and "Budget Bcc me" arrive; its server form tests PR_MESSAGE_RECIP_ME, which MS-OXOMSG 2.2.1.19 makes true only for a To or Cc recipient, so on the server only the first matches |
| `Run_0x01F6_Server` | the mailbox the default store, the rules uploaded: `0x01F6` in a rule that moves messages to Projects; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x01F7_Server` | the mailbox the default store, the rules uploaded: `0x01F7` in a rule that moves messages to Projects; "Budget From Bob" (which the exception matches) and "Budget From Zoe" arrive; the value is Bob Jones |
| `Run_0x01F8_Server` | the mailbox the default store, the rules uploaded: `0x01F8` in a rule that moves messages to Projects; "Budget To Bob" (which the exception matches) and "Budget To Kim" arrive; the value is Bob Jones |
| `Run_0x0211_Server` | the mailbox the default store, the rules uploaded: `0x0211` in a rule that moves messages to Projects; "Budget To Lee" (which the exception matches) and "Budget To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x0212_Server` | the mailbox the default store, the rules uploaded: `0x0212` in a rule that moves messages to Projects; "Budget From Lee" (which the exception matches) and "Budget From Bob" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE |
| `Run_0x01F9_Server` | the mailbox the default store, the rules uploaded: `0x01F9` in a rule that moves messages to Projects; "Budget Monthly report" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x01FA_Server` | the mailbox the default store, the rules uploaded: `0x01FA` in a rule that moves messages to Projects; "Budget Numbers" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x01FB_Server` | the mailbox the default store, the rules uploaded: `0x01FB` in a rule that moves messages to Projects; "Budget Numbers" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x0213_Server` | the mailbox the default store, the rules uploaded: `0x0213` in a rule that moves messages to Projects; "Budget With header" (which the exception matches) and "Budget Other header" arrive |
| `Run_0x01FC_Server` | the mailbox the default store, the rules uploaded: `0x01FC` in a rule that moves messages to Projects; "Budget Flagged" (which the exception matches) and "Budget Not flagged" arrive |
| `Run_0x01FE_Server` | the mailbox the default store, the rules uploaded: `0x01FE` in a rule that moves messages to Projects; "Budget High" (which the exception matches) and "Budget Normal" arrive |
| `Run_0x01FF_Server` | the mailbox the default store, the rules uploaded: `0x01FF` in a rule that moves messages to Projects; "Budget Confidential" (which the exception matches) and "Budget Normal" arrive |
| `Run_0x0203_Server` | the mailbox the default store, the rules uploaded: `0x0203` in a rule that moves messages to Projects; "Budget Business" (which the exception matches) and "Budget Personal" arrive |
| `Run_0x0208_Server` | the mailbox the default store, the rules uploaded: `0x0208` in a rule that moves messages to Projects; "Budget Out of office" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x020A_Server` | the mailbox the default store, the rules uploaded: `0x020A` in a rule that moves messages to Projects; "Budget Attached" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x020B_Server` | the mailbox the default store, the rules uploaded: `0x020B` in a rule that moves messages to Projects; "Budget By Kim" (which the exception matches) and "Budget By Bob" arrive; Author (PS_PUBLIC_STRINGS) is Kim Ellis and Bob Jones |
| `Run_0x020C_Server` | the mailbox the default store, the rules uploaded: `0x020C` in a rule that moves messages to Projects; "Budget Long" (which the exception matches) and "Budget Short" arrive; the long body is about 20 KB; its server form tests PR_MESSAGE_SIZE, which the server model doesn't keep (MS-OXCMSG 2.2.1.7 doesn't say how the server counts it), so only what Outlook uploads is recorded |
| `Run_0x020D_Server` | the mailbox the default store, the rules uploaded: `0x020D` in a rule that moves messages to Projects; "Budget New" (which the exception matches) and "Budget Old" arrive; PR_MESSAGE_DELIVERY_TIME is 1 June 1998 and 2 January 1997 (the machine's clock is in 1996) |
| `Run_0x0210_Server` | the mailbox the default store, the rules uploaded: `0x0210` in a rule that moves messages to Projects; "Budget Vacation" (which the exception matches) and "Budget Lunch plans" arrive; "Hello" arrives first: Outlook registers for Personal Folders' new-mail notifications in a task its idle scheduler runs about 6 seconds after Outlook starts, and runs no rule on mail delivered before then; here the first message came that early |

## Rules

A rule with no conditions, and "stop processing more rules".

| Case | What it covers |
|---|---|
| `NoConditions` | a rule for received messages with no conditions: "This rule will be applied to every message you receive. Is this correct?" answered Yes |
| `NoConditions_Sent` | a rule for sent messages with no conditions, answered Yes |
| `StopProcessing` | "stop processing more rules" after a move, in a rule with a condition |

## Options

Export then Import, the rules file Outlook keeps itself, and an Outlook 97 file imported.

| Case | What it covers |
|---|---|
| `Export_Import` | two rules exported, both deleted, and the export imported: the second export is the first, byte for byte |
| `Own_Read_At_Start` | Outlook started with Export_Import's own copy as its rules file: the rules it read are exported |
| `Import_Outlook97` | Outlook 97's export of every element (Options/Outlook97_Options_Import_Everything.rwz of its corpus) imported, then exported: the rules are Outlook 97's |

## Running

Rules made in the Rules Wizard and saved with OK, then mail arriving at the Exchange server while Outlook 98 runs: what the rule did to each message.

| Case | What it covers |
|---|---|
| `Run_Category` | "with Budget in the subject, assign it to the Business category" (client-only), OK; mail with another subject arrives while Outlook runs, then mail with Budget in it |

## SentRules

Rules for sent messages: messages written in Outlook 98's own form and sent through the Exchange server, and what went out by the server's SMTP connector.

| Case | What it covers |
|---|---|
| `0x0139_Sent` | a rule for sent messages, "with Budget in the subject, move a copy to Projects"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x0131_Sent` | a rule for sent messages, "with Budget in the subject, flag it for Follow up in 3 days"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x0133_Sent` | a rule for sent messages, "with Budget in the subject, assign it to the Business category"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x0137_Sent` | a rule for sent messages, "with Budget in the subject, mark it as High importance"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x0138_Sent` | a rule for sent messages, "with Budget in the subject, mark it as Confidential"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x013A_Sent` | a rule for sent messages, "with Budget in the subject, notify me when it is read"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x013B_Sent` | a rule for sent messages, "with Budget in the subject, notify me when it is delivered"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x013C_Sent` | a rule for sent messages, "with Budget in the subject, Cc the message to Bob Jones"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x013E_Sent` | a rule for sent messages, "with Budget in the subject, defer delivery by 30 minutes"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x013F_Sent` | a rule for sent messages, "with Budget in the subject, perform the custom action Add Sender to Contacts"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent; the sample ends Outlook: Windows reports the unhandled exception, and Outlook exits with code 0xE06D7363 |
| `0x0142_Sent` | a rule for sent messages, "with Budget in the subject, stop processing more rules, alone"; "Budget numbers" and "Lunch plans" written in Outlook's form to lee@example.com and sent |
| `0x00CC_Sent` | a rule for sent messages, `0x00CC` (condition) and "mark it as High importance"; "To Bob" sent to bob (which it matches) and "To Lee" to lee@example.com |
| `0x01F8_Sent` | a rule for sent messages, `0x01F8` (exception) and "mark it as High importance"; "To Bob" sent to bob (which it matches) and "To Lee" to lee@example.com |
| `0x00E5_Sent` | a rule for sent messages, `0x00E5` (condition) and "mark it as High importance"; "To Lee org" sent to lee@example.org (which it matches) and "To Lee com" to lee@example.com |
| `0x0211_Sent` | a rule for sent messages, `0x0211` (exception) and "mark it as High importance"; "To Lee org" sent to lee@example.org (which it matches) and "To Lee com" to lee@example.com |
| `0x00CD_Sent` | a rule for sent messages, `0x00CD` (condition) and "mark it as High importance"; "Monthly report" sent to lee@example.com (which it matches) and "Lunch plans" to lee@example.com |
| `0x01F9_Sent` | a rule for sent messages, `0x01F9` (exception) and "mark it as High importance"; "Monthly report" sent to lee@example.com (which it matches) and "Lunch plans" to lee@example.com |
| `0x00CF_Sent` | a rule for sent messages, `0x00CF` (condition) and "mark it as High importance"; "Monthly report" sent to lee@example.com (which it matches) and "Lunch plans" to lee@example.com |
| `0x01FB_Sent` | a rule for sent messages, `0x01FB` (exception) and "mark it as High importance"; "Monthly report" sent to lee@example.com (which it matches) and "Lunch plans" to lee@example.com |

## RulesInError

Rules whose action fails as Outlook 98 or the server runs it: what Outlook shows, and the rule's Enabled and RunError in the rules file it saves next (the _Own copy).

| Case | What it covers |
|---|---|
| `Error_MissingFolder` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive", OK; Archive deleted, then Budget mail arrives |
| `Error_MissingTemplate` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT", OK; the template saved and then deleted, then Budget mail arrives |
| `Error_MissingFolder_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects", OK; Projects deleted, then Budget mail arrives |
| `Error_MissingTemplate_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT", OK; the template saved and then deleted, then Budget mail arrives |

## Server

The rules on the Exchange server: what each "Update server" setting uploads, Outlook started again with the server's rules or with none there, and deferred action messages left while it wasn't running.

| Case | What it covers |
|---|---|
| `Update_Manually` | the mailbox the default store: "with Budget in the subject, move it to Projects"; Options, Update server Manually, OK; OK: what reaches the server |
| `Update_Now` | the mailbox the default store: "with Budget in the subject, move it to Projects"; Options, Update server Manually, Update Now, OK; OK: what reaches the server |
| `Update_BackToAutomatically` | the mailbox the default store: "with Budget in the subject, move it to Projects"; Options, Update server Manually, OK; Options, Automatically, OK; OK: what reaches the server |
| `Start_ReadBack` | Outlook started again after Actions_Run_0x012C_Server (a move to Projects, uploaded): it reads the server's rules as it starts; then Budget mail arrives |
| `Start_Conflict_Client` | Outlook started again after Actions_Run_0x012C_Server, with no rules on the server (a new server): the client's and the server's rules differ when the Rules Wizard opens; Client |
| `Start_Conflict_Server` | Outlook started again with Actions_Run_0x012C_Server's rules (a move to Projects, uploaded) and Actions_Run_0x0139_Server's server (a copy to Projects, uploaded from another session): the client's and the server's rules differ when the Rules Wizard opens; Server, which reads the server's rules back |
| `Deferred_WhileClosed` | Outlook started again after Actions_Run_0x0133_Server ("assign it to the Business category", client-only, so the server leaves a deferred action message); Budget mail was delivered while Outlook wasn't running |
| `Deferred_MoveWhileClosed` | Outlook started again after Actions_Run_0x0139_Server ("move a copy to Projects", which the server runs); Budget mail was delivered while Outlook wasn't running |
