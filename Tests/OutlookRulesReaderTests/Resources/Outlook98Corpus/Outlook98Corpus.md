# Outlook 98 corpus

Rules files made by Outlook 98's own Rules Wizard (in `OUTLLIB.DLL` 8.5), run in the emulator harness (`windowsharness/o98corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook98_<section>_<case>.rwz` is what Export Rules wrote, and `_Own.rwz` is Outlook 98's own copy, which OK writes, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. When OK uploads the rules to the Exchange server, Outlook 98's own copy starts with a rule of its own, `#NET FOLDERS#` (`0x00E7` and `0x0141`, turned off), which Export Rules leaves out. A copy saved with "Update Exchange server" set to Manually has no such rule. `Outlook98Corpus.json` says what was typed in for each case; its `rules` are the export's.

Outlook 98 ran on the MAPI its setup installs: MAPI32, Personal Folders, the Outlook Address Book and the Exchange 5.5 client, and `AdContac.dll` as the custom action. Only the Exchange server is the harness's model, built from the Exchange protocol documents.

The second round runs Outlook 98's rules on mail that arrives and mail it sends, and looks at what Outlook 98 puts on the Exchange server. Its cases in Conditions, Actions and Exceptions have names starting with `Run_`. In the plain ones, Personal Folders is the profile's default store and "Update Exchange server" is Manually, and in the `_Server` ones the mailbox is the default store and the rules are uploaded. Running, SentRules, RulesInError and Server hold only second-round cases. `covers` says what each case did. A case that starts from an earlier session's rules (the Server cases that start Outlook again, the SentRules cases and `Actions_Run_0x012F_FromPostmaster_Server`, which run in Outlook's second session after `Running_Run_Category`) lists only the rules it made itself, and its files also hold the earlier session's.

The third round makes and edits rules, presses the Rules Wizard window's buttons, exports and imports rules files, starts Outlook 98 with files that are missing, damaged or locked, makes saves fail, takes the Exchange server away, reads back other clients' rules, converts Inbox Assistant rules, runs actions that fail, loads elements the wizard doesn't offer, and repeats what makes Outlook 97's bugs appear ([OutlookBugs.md](../../../../spec/OutlookBugs.md)). It fills Window, Files, Unavailable, OtherClients, Conversion, Loaded and OldBugs, all of Rules but the first three cases, and all of Running but `Run_Category`. When Outlook's own copy holds other rules than the export, `ownRules` in `Outlook98Corpus.json` lists them. Five cases have only an own copy, because no rules were left and Export Rules says "There are no rules defined for export.". A case whose name ends in `_Ends` ended Outlook 98, and its files are those of the session before. `Damaged` holds the 34 files the round damaged, or that a failed save left, named `<case>_Damaged.rwz`. In Conversion, a case described as "each followed by one more rule" has an extra Inbox Assistant rule after each rule, because Outlook 98 passed over the rule after each one it converted ([ServerRules.md §7](../../../../spec/ServerRules.md#7-inbox-assistant-and-out-of-office-rules)).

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

Rules made in the new-rule wizard: each type of rule on its first page with the elements it starts with, Back, Cancel and Finish on each page, values not set, and the rule's name; and Create Rule... in the Actions menu of a received message's window.

| Case | What it covers |
|---|---|
| `Type_MoveFromSomeone` | a rule of the first page's type #2, the values it leaves unset filled in |
| `Type_NotifyImportant` | a rule of the first page's type #3, the values it leaves unset filled in |
| `Type_MoveContent` | a rule of the first page's type #4, the values it leaves unset filled in |
| `Type_DeleteConversation` | a rule of the first page's type #5, the values it leaves unset filled in |
| `Type_FlagFromSomeone` | a rule of the first page's type #6, the values it leaves unset filled in |
| `Type_AssignSent` | a rule of the first page's type #7, the values it leaves unset filled in |
| `Type_AssignContent` | a rule of the first page's type #8, the values it leaves unset filled in |
| `Type_MoveSent` | a rule of the first page's type #9, the values it leaves unset filled in |
| `Type_StopAll` | a rule of the first page's type #10, the values it leaves unset filled in |
| `Back_Conditions` | a condition ticked, Next, < Back, Next, and an action ticked |
| `Back_Exception` | an exception ticked, Next, < Back to the exceptions, and Finish there |
| `Untick` | two conditions ticked, and the first unticked |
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
| `Type_ToSent` | a condition, an action and an exception with no values ticked, < Back to the first page and "Check messages after sending" picked: the rule is emptied without a question, and made again for sent messages |
| `Type_ToAnother` | a condition ticked, < Back and "Delete a conversation" picked: the type's elements take the condition's place without a question |
| `Type_ToSent_Yes` | "with budget in the subject" and an action ticked, < Back and "Check messages after sending" picked: Yes to "Changing the template will discard previously specified information..." |
| `Type_ToSent_No` | "with budget in the subject" and an action ticked, < Back and "Check messages after sending" picked: No, and the rule is kept |
| `Type_Same` | "with budget in the subject" ticked, < Back and the type already picked clicked again: the rule is kept |
| `Finish_Page1_Empty` | New and Finish at once: only "This rule does not specify an action..." (Yes) |
| `Finish_Conditions_Empty` | New, Next and Finish with nothing ticked: only "This rule does not specify an action..." (Yes) |
| `Finish_Sent_Empty` | "Check messages after sending" and Finish at once |
| `Finish_Unset_Off` | the first type with values ("Move new messages from someone"), "Turn on this rule" can't be reached with a value unset: Finish on the first page refused, Cancel |
| `Next_Unset_Exception` | "except if from people" ticked on the exceptions page and Next before it is set: refused, then set |
| `Finish_LaterUnset` | "Move new messages from someone" with its person set, then Finish on the conditions page while the folder isn't: refused, then the folder set |
| `Stop_ClientCondition_Yes` | "assigned to Business", which the server's rule can't test, with "stop processing more rules": the window's OK asks about the server's rules, and Yes |
| `Stop_ClientCondition_No` | "assigned to Business", which the server's rule can't test, with "stop processing more rules": the window's OK asks about the server's rules, and No, which goes back to the window; then the action unticked and OK |
| `Stop_ClientAction` | a client-only rule for every message with "stop processing more rules": only the question about every message is asked |
| `Cancel_Types` | Cancel on the wizard's page 1, after the pages before it were filled in: nothing is asked and no rule is added |
| `Cancel_Conditions` | Cancel on the wizard's page 2, after the pages before it were filled in: nothing is asked and no rule is added |
| `Cancel_Actions` | Cancel on the wizard's page 3, after the pages before it were filled in: nothing is asked and no rule is added |
| `Cancel_Exceptions` | Cancel on the wizard's page 4, after the pages before it were filled in: nothing is asked and no rule is added |
| `Cancel_Last` | Cancel on the wizard's page 5, after the pages before it were filled in: nothing is asked and no rule is added |
| `Back_ToFirst_Off` | "Turn on this rule" cleared and a name typed, < Back to the first page, Next to the last again and Finish: the elements and the name are kept, and the box is ticked again |
| `Name_Default_Plain` | the name Outlook gives a rule |
| `Name_Default_Words` | the name Outlook gives a rule |
| `Name_Default_Person` | the name Outlook gives a rule |
| `Name_Default_People` | the name Outlook gives a rule |
| `Name_Default_Category` | the name Outlook gives a rule |
| `Name_Default_LongWords` | the name Outlook gives a rule |
| `Name_Default_Action` | the name Outlook gives a rule |
| `Name_Default_Folder` | the name Outlook gives a rule |
| `Name_Default_Exception` | the name Outlook gives a rule |
| `Name_Default_Sent` | the name Outlook gives a rule |
| `Name_Duplicate` | two rules with one name: both are kept, and nothing is asked |
| `Name_300` | a name of 300 characters typed: the first 256 are kept |
| `Name_AccentsEuro` | a name outside ASCII |
| `Name_Reserved` | a rule named #NET FOLDERS#, the name of Outlook's own rule: Outlook takes it for its own rule, and turns it off in its own copy |
| `Off` | a rule with "Turn on this rule" cleared |
| `CreateRule_From` | Create Rule on a received message: "from Bob Jones" and "delete it" |
| `CreateRule_SentTo` | Create Rule on a received message: "sent to Kim Ellis" |
| `CreateRule_SentTo_Several` | Create Rule on a received message: "sent to" on a message to Kim and Bob, with Zoe on Cc |
| `CreateRule_Subject` | Create Rule on a received message: "with Budget review in the subject" |
| `CreateRule_SubjectOrBody` | Create Rule on a received message: "with Budget review in the subject or body" |
| `CreateRule_Reply` | Create Rule on a received message: "with ... in the subject" on a message whose subject starts with RE: |
| `CreateRule_NoSubject` | Create Rule on a received message: a message with no subject |
| `CreateRule_Importance` | Create Rule on a received message: "marked as high importance" on a message of high importance |
| `CreateRule_Sensitivity` | Create Rule on a received message: "marked as private" on a private message |
| `CreateRule_Flagged` | Create Rule on a received message: "flagged for Call" on a message flagged Call |
| `CreateRule_Categories` | Create Rule on a received message: "assigned to" on a message with the categories Business and Personal |
| `CreateRule_ClientOnly` | Create Rule on a received message: "from Bob Jones" and "assign it to the Business category" |
| `CreateRule_Nothing` | Create Rule on a received message: no condition ticked, Yes to "...every message...", and "delete it" |
| `CreateRule_ToTypes` | Create Rule on a received message: < Back to the types of rule, "Delete a conversation" picked: its subject is not the message's |
| `CreateRule_Cancel` | Create Rule on a received message, "from Bob Jones" ticked, and Cancel: nothing is asked, no rule is made and Outlook's own rules file isn't written |
| `CreateRule_OnTop` | a rule saved with OK, then Create Rule on a received message: the new rule is first |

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

Rules as mail arrives: the date span with messages at its edges, and actions that fail.

| Case | What it covers |
|---|---|
| `Dates_After` | Personal Folders the default store, Update server Manually: "received after 3/15/97, move it to Archive"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Dates_After_Server` | the mailbox the default store, the rules uploaded: "received after 3/15/97, move it to Projects"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Dates_Before` | Personal Folders the default store, Update server Manually: "received before 3/20/97, move it to Archive"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Dates_Before_Server` | the mailbox the default store, the rules uploaded: "received before 3/20/97, move it to Projects"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Dates_Both` | Personal Folders the default store, Update server Manually: "received between 3/15/97 and 3/20/97, move it to Archive"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Dates_Both_Server` | the mailbox the default store, the rules uploaded: "received between 3/15/97 and 3/20/97, move it to Projects"; 12 messages with a PR_MESSAGE_DELIVERY_TIME of March 1997, their subjects the day and the time (UTC, the machine's zone) |
| `Fails_CopyMissingFolder` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive", OK; Archive deleted, then Budget mail arrives |
| `Fails_MissingSound` | Personal Folders the default store, Update server Manually: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV", OK; the file deleted, then Budget mail arrives |
| `Fails_MissingFolder_AndCategory` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive and assign it to the Business category", OK; Archive deleted, then Budget mail arrives |
| `Custom_Made` | Personal Folders the default store, Update server Manually: "with Budget in the subject, perform the custom action Add Sender to Contacts", OK, for the case that starts with it |
| `Fails_MissingCustomAction` | Personal Folders the default store, Update server Manually: Outlook started with Custom_Made's rule and AdContac.dll deleted from the system folder; Budget mail arrives |
| `Fails_CopyMissingFolder_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move a copy to Projects", OK; Projects deleted, then Budget mail arrives |
| `Fails_MissingSound_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV", OK; the file deleted, then Budget mail arrives |
| `Fails_MissingFolder_AndCategory_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects and assign it to the Business category", OK; Projects deleted, then Budget mail arrives |
| `Custom_Made_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, perform the custom action Add Sender to Contacts", OK, for the case that starts with it |
| `Fails_MissingCustomAction_Server` | the mailbox the default store, the rules uploaded: Outlook started with Custom_Made_Server's rule and AdContac.dll deleted from the system folder; Budget mail arrives |
| `Fails_Copy_ThenDelete` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive and delete it", OK; Archive deleted, then two Budget messages arrive |
| `Fails_Copy_Twice` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive", OK; Archive deleted, then two Budget messages arrive |
| `CategoryCopy_Made` | Personal Folders the default store, Update server Manually: "with Budget in the subject, assign it to the Business category and move a copy to Archive", OK, for the case that starts with it |
| `ActionOrder` | Personal Folders the default store, Update server Manually: Outlook started with CategoryCopy_Made's rules file, its two actions the other way round: Export Rules writes them in Outlook's own order |
| `Forward_DeletedContact` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Alice Example", OK; Alice's contact deleted, then Budget mail arrives |
| `Forward_Mailbox_Made` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Bob Jones", OK, for the case that starts with it |
| `Fails_Forward_Mailbox` | Personal Folders the default store, Update server Manually: Outlook started with Forward_Mailbox_Made's rules file, Bob's X.500 name changed to one the Exchange server doesn't have; Budget mail arrives |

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

## Window

The Rules Wizard window's buttons: Copy, Modify, Rename, Delete, Move Up, Move Down, a rule turned on or off in the list, and Cancel.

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
| `Rename_Empty` | a rule renamed to nothing: "The rule must have a name", and then renamed |
| `Rename_Spaces` | a rule renamed to spaces alone: "The rule must have a name", and then renamed |
| `Rename_LeadingSpace` | a rule renamed to a name starting with spaces, kept as typed |
| `Delete_LongName` | a rule with a name of more than 22 characters deleted: the question shortens the name |
| `MoveUp_Fourth` | the fourth of four rules moved up |
| `Rename_Third` | the third rule renamed |
| `Copy_Third` | the third rule copied eight times in a row: the window's list of rules takes more room for its eleventh |
| `EditValue` | a value changed in the window's own rule description: the words of the top rule |
| `TurnOff_Click` | a rule turned off with a mouse click on its check box |
| `AltN` | New... by the window's accelerator, Alt+N |
| `DelKey` | Delete by its key, Del |
| `Cancel_New` | a rule made and the window's Cancel: nothing is asked, the rule is gone when the window opens again, and the rules file isn't written |
| `Cancel_Edits` | two rules saved with OK; the window opened again, one renamed, one deleted and Cancel: both are back when the window opens again |
| `Delete_No` | Delete and No to its question: the rule stays |
| `Copy_OfCopy` | a rule copied, and its copy copied |
| `Rename_Same` | a rule renamed to another rule's name: nothing is asked |
| `Rename_Cancel` | Rename, a name typed and Cancel |
| `Modify_Walk` | Modify on a rule with values, through each page to Finish |
| `Modify_Order` | Modify on a rule with two conditions and two actions: each page lists the rule's own elements first |
| `Modify_Second` | Modify on the second rule, through each page to Finish: it stays second |
| `Modify_Off` | Modify on a rule that is turned off, through each page to Finish |
| `Modify_Exception` | Modify on a rule with an exception, through each page to Finish |
| `Modify_Finish` | Modify, and Finish at once on the first page |
| `Modify_Rename` | Modify, and the name changed on the last page |
| `Modify_Elements` | Modify: the condition unticked and another ticked, an action added |
| `Modify_Type` | Modify, and "Check messages after sending" picked on the first page: the rule is emptied without a question, and so is its name, so that Finish is off on the last page until a name is typed |
| `Modify_Cancel_Yes` | Modify, the condition unticked, another ticked, and Cancel: "Any changes made to this rule are not yet saved; do you really wish to discard these changes?", Yes |
| `Modify_Cancel_No` | Modify, the condition unticked, another ticked, and Cancel: "Any changes made to this rule are not yet saved; do you really wish to discard these changes?", No, and the wizard goes on to Finish |
| `Modify_Cancel_Unchanged` | Modify and Cancel at once, with nothing changed: nothing is asked |
| `EditValue_Second` | a value of the second rule changed in the window's description: its words |
| `Unset_OK` | a rule's category emptied in the window's description (";;", which leaves it unset), and OK: refused, and the category set again |

## Files

Rules files: Export Rules and Import Rules with their file dialogs, damaged files and Outlook 97's, saves that fail, and the name of Outlook's own file for each profile.

| Case | What it covers |
|---|---|
| `Export_Cancel` | Export Rules and Cancel in its file dialog: nothing is written |
| `Export_NoExtension` | Export Rules to a name without an extension: .rwz is added |
| `Export_OtherExtension` | Export Rules to a name with the extension .txt: .rwz is added |
| `Export_Overwrite_Yes` | Export Rules over a file that is there: asks, Yes |
| `Export_Overwrite_No` | Export Rules over a file that is there: asks, No, which goes back to the file dialog, and Cancel |
| `Export_ReadOnly` | Export Rules over a read-only file |
| `Export_HeldOpen` | Export Rules over a file another program has open for reading, sharing only reading |
| `Export_MissingFolder` | Export Rules to a folder that isn't there |
| `Export_DiskFull` | Export Rules on a full disk; then room is made |
| `Export_DiskFull_CutShort` | a rule and 7 copies (over 4096 bytes) exported with room for one cluster: the file ends with the last field that fits |
| `Import_Cancel` | Import Rules and Cancel in its file dialog |
| `Import_Missing` | Import Rules from a name that isn't there |
| `Import_MissingFolder` | Import Rules from a folder that isn't there |
| `Import_ReadOnly` | Import Rules from a read-only file |
| `Import_HeldOpen` | Import Rules from a file another program has open for writing, sharing only reading |
| `Import_HeldOpen_Alone` | Import Rules from a file another program has open, sharing nothing |
| `Import_ByteLocked` | Import Rules from a file whose first 16 bytes another program has locked |
| `Import_OwnCopy` | Import Rules from Outlook's own copy of the rules, saved with OK: the export made afterwards has the two rules twice |
| `Import_Outlook97` | Import Rules from a file Outlook 97's Export Rules wrote (Outlook 97's corpus's Back_Conditions) |
| `Import_Outlook97Own` | Import Rules from a file Outlook 97 saved as its own rules file |
| `Import_Empty` | two rules exported, and Import Rules from the file of 0 bytes |
| `Import_Text` | two rules exported, and Import Rules from the file that holds text |
| `Import_CutHeader` | two rules exported, and Import Rules from the file cut after 20 bytes, in the header |
| `Import_CutNoRules` | two rules exported, and Import Rules from the file cut after the count of rules |
| `Import_CutRule` | two rules exported, and Import Rules from the file cut in the last rule's elements |
| `Import_CutName` | two rules exported, and Import Rules from the file cut in the last rule's name |
| `Import_CutFooter` | two rules exported, and Import Rules from the file without its last 20 bytes, the whole footer |
| `Import_CutLast4` | two rules exported, and Import Rules from the file without its last 4 bytes |
| `Import_Trailing` | two rules exported, and Import Rules from the file with 11 more bytes after its end |
| `Import_CountOver` | two rules exported, and Import Rules from the file whose count of rules is one too many |
| `Import_CountUnder` | two rules exported, and Import Rules from the file whose count of rules is one too few |
| `Import_Stamp0` | two rules exported, and Import Rules from the file with the version stamp 0 |
| `Import_Stamp960705` | two rules exported, and Import Rules from the file with the version stamp 960705, one below the first Outlook 98 takes |
| `Import_Stamp970813` | two rules exported, and Import Rules from the file with the version stamp 970813, one above Outlook 98's own |
| `Import_Stamp1000000` | two rules exported, and Import Rules from the file with the version stamp 1000000, Outlook 2002's |
| `Import_Stamp970102` | two rules exported, and Import Rules from the file with the version stamp changed to 970102, Outlook 97's, and the rest as Outlook 98 wrote it |
| `Save_ReadOnly` | a rule, OK; Outlook's rules file made read-only, the window opened again, the rule renamed, and OK |
| `Save_HeldOpen` | as Save_ReadOnly, with the file open for reading, sharing only reading in another program |
| `Save_HeldOpen_Alone` | as Save_ReadOnly, with the file open, sharing nothing in another program |
| `Save_HeldOpen_Shared` | as Save_ReadOnly, with the file open for reading, sharing reading and writing in another program |
| `Save_DiskFull_First` | a rule, and the first OK on a full disk: the file Outlook made when the Rules Wizard window opened, with only `#NET FOLDERS#`, already has the one cluster the rule needs |
| `Save_DiskFull_Rewrite` | a rule, OK; the rule renamed on a full disk, and OK: the new copy needs no more clusters than the old one |
| `Save_DiskFull_Grows` | a rule, OK; copied 7 times (over 4096 bytes), the disk filled up, and OK: the file is cut short and the window stays open; room made, and the rules exported |
| `Save_ReadOnly_Again` | two rules, the second turned off, OK; Outlook's rules file made read-only, the window opened again, the first rule renamed and OK, which can't save; the file made writable and the rules exported and saved |
| `Two` | two rules saved with OK, for the cases Outlook starts with them in |
| `Startup_Missing` | Outlook started with the rules file of Two gone; then a rule and OK |
| `Startup_Missing_NoServerRules` | Outlook started with the rules file of Two gone, and no rules on the server; then a rule and OK |
| `Startup_ReadOnly` | Outlook started with the rules file of Two read-only; then a rule and OK |
| `Startup_HeldOpen` | Outlook started with the rules file of Two open for reading and writing in another program, which shares both; then a rule and OK |
| `Startup_HeldOpen_Alone` | Outlook started with the rules file of Two open in another program that shares nothing; then a rule and OK |
| `Startup_Empty` | Outlook started with the rules file of Two of 0 bytes; then a rule and OK |
| `Startup_Text` | Outlook started with the rules file of Two that holds text; then a rule and OK |
| `Startup_CutHeader` | Outlook started with the rules file of Two cut after 20 bytes, in the header; then a rule and OK |
| `Startup_CutNoRules` | Outlook started with the rules file of Two cut after the count of rules; then a rule and OK |
| `Startup_CutRule` | Outlook started with the rules file of Two cut in the last rule's elements; then a rule and OK |
| `Startup_CutName` | Outlook started with the rules file of Two cut in the last rule's name; then a rule and OK |
| `Startup_CutFooter` | Outlook started with the rules file of Two without its last 20 bytes, the whole footer; then a rule and OK |
| `Startup_CutLast4` | Outlook started with the rules file of Two without its last 4 bytes; then a rule and OK |
| `Startup_Trailing` | Outlook started with the rules file of Two with 11 more bytes after its end; then a rule and OK |
| `Startup_CountOver` | Outlook started with the rules file of Two whose count of rules is one too many; then a rule and OK |
| `Startup_CountUnder` | Outlook started with the rules file of Two whose count of rules is one too few; then a rule and OK |
| `Startup_Stamp0` | Outlook started with the rules file of Two with the version stamp 0; then a rule and OK |
| `Startup_Stamp960705` | Outlook started with the rules file of Two with the version stamp 960705, one below the first Outlook 98 takes; then a rule and OK |
| `Startup_Stamp970813` | Outlook started with the rules file of Two with the version stamp 970813, one above Outlook 98's own; then a rule and OK |
| `Startup_Stamp1000000` | Outlook started with the rules file of Two with the version stamp 1000000, Outlook 2002's; then a rule and OK |
| `Startup_Stamp970102` | Outlook started with the rules file of Two with the version stamp changed to 970102, Outlook 97's, and the rest as Outlook 98 wrote it; then a rule and OK |
| `Startup_Text_Mail` | Outlook started with text in place of its rules file, and mail arriving before the Rules Wizard opens: when Outlook says it can't read the rules |
| `Startup_Outlook97File` | Outlook started with no rules file of its own and Outlook 97's rules file in the Windows folder: Outlook 98 copies it to its own folder and reads it; then a rule and OK |
| `Startup_Outlook97File_BesideOwn` | the same with its own rules file there too: Outlook 97's isn't used |
| `Profile_Punctuation` | a rule, in a profile named "Mr. Smith, Jr.": the rules file is Mr  Smith  Jr .RWZ (each . and , replaced with a space) |
| `Profile_Forbidden` | a rule, in a profile named "A"B*C/D:E<F>G?H|I+J-K": the rules file is A B C D E F G H I+J-K.RWZ (each character a file name can't hold replaced with a space, and + and - kept) |
| `Profile_COM1` | a rule, in a profile named "COM1": the rules file is COM_.RWZ (a device name's last character replaced with _) |
| `Profile_NUL` | a rule, in a profile named "NUL": the rules file is NU_.RWZ (a device name's last character replaced with _) |
| `Profile_LPT1Colon` | a rule, in a profile named "LPT1:": the rules file is LPT1_.RWZ (a device name's last character, a colon, replaced with _) |
| `Profile_CON` | a rule, in a profile named "CON": the rules file is CO_.RWZ (a device name's last character replaced with _) |
| `Profile_SmallNul` | a rule, in a profile named "nul": the rules file is nul.RWZ (the device names are tested in capitals) |
| `Profile_Long` | a rule, in a profile named "PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP": the rules file is PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP.RWZ (64 characters, the longest MAPI takes) |
| `Profile_Two` | Outlook started in a second profile of a user whose first profile has rules: the second has none, and its rules are saved in a file of its own |

## Unavailable

The Exchange server unavailable when Outlook starts, when the Rules Wizard opens, at OK, during the upload and when a rule runs.

| Case | What it covers |
|---|---|
| `Uploaded` | a rule saved with OK and uploaded, for the cases Outlook starts with it in |
| `Start_Offline` | the server down when Outlook starts; a rule made and OK: nothing is said |
| `Start_ServerBack` | the same, with the server back before the Rules Wizard opens: Outlook stays offline, and the new rule isn't uploaded |
| `Open_Window` | the server goes down while Outlook runs, before the Rules Wizard opens; a rule made and OK; the server back, and the window again |
| `OK` | the server goes down while the window is open; OK; the server back, and the window again |
| `Upload` | the server goes down as OK uploads the first rule; then it is back, and the window again |
| `ClientRule` | the client-only "with Budget in the subject, assign it to the Business category"; Budget mail arrives, and the server goes down as Outlook starts on the rule's actions: "The operation failed."; then it is back, and the mail gets its category |
| `DeferredAction` | the same rule; Budget mail arrives and the server goes down before Outlook has had the notification; then it is back, and the mail gets its category |

## OtherClients

Rules other clients wrote on the server: read back under Outlook's own provider, and left alone under others.

| Case | What it covers |
|---|---|
| `ReadBack_EmptyOr` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with an OrRestriction with no restrictions, and one with the subject test: Server, which reads the server's rules back: the rules before it are kept, and it and the rules after it aren't read |
| `ReadBack_EmptyAnd` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with an AndRestriction with no restrictions, and one with the subject test: Server, which reads the server's rules back: the rules before it are kept, and it and the rules after it aren't read |
| `ReadBack_AndEmptyOr` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with an AndRestriction of the subject test and an empty OrRestriction, and one with the subject test: Server, which reads the server's rules back: the rules before it are kept, and it and the rules after it aren't read |
| `ReadBack_Exist` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with an ExistRestriction (PR_BODY), and one with the subject test: Server, which reads the server's rules back: the rules before it are kept, and it and the rules after it aren't read |
| `ReadBack_Count` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with a CountRestriction of the subject test, and one with the subject test: Server, which reads the server's rules back: the rules before it are kept, and it and the rules after it aren't read |
| `ReadBack_OtherProperty` | the server has, beside Outlook's rule, a rule under its provider that another client wrote later with a test of PR_CONVERSATION_TOPIC, which Outlook 98 has no element for, and one with the subject test: Server, which reads the server's rules back: that rule is left out |
| `ReadBack_LowerCase` | the server has, beside Outlook's rule, another client's under the provider "ruleorganizer": Server reads it back too |
| `ReadBack_Unread_Ends` | a rule made and saved; another client adds a rule under Outlook's provider with a BitMaskRestriction of MSGFLAG_READ on PR_MESSAGE_FLAGS, which becomes an element that isn't in Outlook 98's tables; the window again and Server: Outlook ends with an access violation |
| `ReadBack_MarkAsRead_Ends` | a rule made and saved; another client adds a rule under Outlook's provider with OP_MARK_AS_READ, which becomes an element that isn't in Outlook 98's tables; the window again and Server: Outlook ends with an access violation |
| `OtherProvider` | the server has rules of the providers "Example Client" and "MSFT:TDX OOF Rules" beside Outlook's rule; a rule made and OK, which uploads the rules: the other two stay |

## Conversion

The Inbox Assistant's rules on the server when the Rules Wizard opens: its question, and what each rule becomes.

| Case | What it covers |
|---|---|
| `Yes` | an Inbox Assistant rule on the server, converted: Yes to "Would you like to convert these to Rules Wizard rules?" |
| `No` | an Inbox Assistant rule on the server, not converted: No |
| `DontPrompt` | an Inbox Assistant rule on the server, not converted: No and "Do not prompt me again" |
| `Ten` | ten Inbox Assistant rules on the server, converted (Yes), with "Importing Inbox Rules" shown |
| `Fifty` | 51 Inbox Assistant rules on the server, converted (Yes): more than one batch of the rules table's rows |
| `LowerCase` | two Inbox Assistant rules, the first under the provider "msft:tdx rules" (in lower case): Yes converts both (each followed by one more rule, which Outlook 98 passes over) |
| `EmptyComment` | three Inbox Assistant rules, the second's condition a RES_COMMENT with no properties: Yes converts the first and stops there, with no message (each followed by one more rule, which Outlook 98 passes over) |
| `NotSupported` | two Inbox Assistant rules, the second with two exceptions (two RES_NOTs): Yes converts the first and reports the second (each followed by one more rule, which Outlook 98 passes over) |
| `TooComplex` | two Inbox Assistant rules, the second with the Advanced dialog's forms (a RES_COMMENT of forms): Yes converts the first and reports the second (each followed by one more rule, which Outlook 98 passes over) |
| `FormConditions` | two Inbox Assistant rules, the second a test of the message class: Yes converts the first and reports the second (each followed by one more rule, which Outlook 98 passes over) |
| `PeopleByName` | two Inbox Assistant rules that test a person by name, as the Inbox Assistant writes them when it can't read the person's search key: RES_CONTENT on PR_SENDER_NAME (From) and on a recipient's PR_DISPLAY_NAME (Sent To): Yes converts them to "from" and "sent to" with that display name (each followed by one more rule, which Outlook 98 passes over) |
| `EmptyName` | an Inbox Assistant rule whose PR_RULE_NAME is empty: Yes converts it, and names it after its place (each followed by one more rule, which Outlook 98 passes over) |
| `FireDam` | two Inbox Assistant rules, the second with the name Outlook 97 hides: Outlook 98 converts and lists it as any other (each followed by one more rule, which Outlook 98 passes over) |
| `AlertSound` | an Inbox Assistant rule with an alert and a sound (one OP_DEFER_ACTION): Yes converts it to "play a sound" and "notify me" (each followed by one more rule, which Outlook 98 passes over) |
| `ServerFull` | an Inbox Assistant rule converted (Yes) while the server allows no more rules: the converted rule's upload is refused, and it is saved turned off; the window opened again (each followed by one more rule, which Outlook 98 passes over) |
| `People` | Inbox Assistant rules with people as the Inbox Assistant writes them (each in its RES_COMMENT, from the server's directory): from Bob, from the Sales Team list (with its membership test), from Bob or Zoë, sent to Bob, sent to Bob or Zoë, and sent to Bob or sent directly to me: Yes converts each; of Sent To's two people only Bob is kept (the second "sent to" element isn't added to a rule that has one) (each followed by one more rule, which Outlook 98 passes over) |
| `ToCc` | Inbox Assistant rules "Sent directly to me", "Copied (Cc) to me" and both (one RES_OR, Cc first): Yes converts them to "where my name is in the To box", "... Cc box" and "... To or Cc box" (each followed by one more rule, which Outlook 98 passes over) |
| `Advanced` | Inbox Assistant rules with the Advanced dialog's conditions: low and normal importance, personal sensitivity, received 1 to 15 March 1997, with attachments; and the Message body box, and "hello; world" in the Subject box (a RES_OR that is dropped): Yes converts each (each followed by one more rule, which Outlook 98 passes over) |
| `NotMatch` | Inbox Assistant rules with "Only items that do not match" (a RES_NOT around the condition): not from Bob, not sent to Bob, not sent directly to me, not Cc to me, not To or Cc, and not the Advanced dialog's high importance, private sensitivity, size, dates or attachments: Yes converts from, To, Cc and To or Cc to their exceptions; Sent To (a RES_SUBRESTRICTION) and each Advanced condition (in its RES_COMMENT) put a second level under the RES_NOT, which Outlook counts as a second negated part: "Inbox Assistant rule #n failed to import; its type is not supported." (each followed by one more rule, which Outlook 98 passes over) |
| `SentToAsCc` | Inbox Assistant rules testing a recipient's type with Sent To: PR_RECIPIENT_TYPE = MAPI_CC and Bob's search key in one RES_AND inside the RES_SUBRESTRICTION on PR_MESSAGE_RECIPIENTS (type first, and type second), PR_RECIPIENT_TYPE = MAPI_TO with Bob, and PR_RECIPIENT_TYPE = MAPI_CC alone: Yes converts them; the type test makes no element, so the first three become "sent to Bob Jones" (0x00CC), never 0x00DA or 0x00DB, and the last has no condition (each followed by one more rule, which Outlook 98 passes over) |
| `BareKeys` | Inbox Assistant rows testing a search key with RES_PROPERTY RELOP_EQ outside a person's RES_COMMENT, the sender's (PR_SENDER_SEARCH_KEY) and PR_SEARCH_KEY: Yes converts them to rules with no people, which are deleted in the window before Export and OK (saving them ends Outlook with an access violation) (each followed by one more rule, which Outlook 98 passes over) |
| `Unusual` | Inbox Assistant rows, each with one test of a kind the Inbox Assistant's dialogs don't write: RES_CONTENT FL_SUBSTRING on PR_SENDER_SEARCH_KEY with 300 bytes, RES_PROPERTY on PR_SENDER_NAME, RES_BITMASK BMR_EQZ on PR_MESSAGE_FLAGS with MSGFLAG_HASATTACH, and a RES_OR of people's RES_COMMENTs around tests of PR_SENDER_NAME, and a RES_AND of two tests of PR_FLAG_STATUS: Yes converts them. The words become 254 bytes, lower-cased; the test of PR_SENDER_NAME is dropped, leaving the rule with no condition; BMR_EQZ of MSGFLAG_HASATTACH becomes the exception "except if it has an attachment"; the two flag tests become one "flagged for Any"; and the people tested by name give "Inbox Assistant rule #4 failed to import due to a limitation of the import process." (each followed by one more rule, which Outlook 98 passes over) |
| `ByName_Several` | Inbox Assistant rows with two people each, tested by name: From (RES_OR of RES_CONTENT on PR_SENDER_NAME) and Sent To (a RES_OR of a RES_SUBRESTRICTION on the recipients around RES_CONTENT on PR_DISPLAY_NAME for each): Yes converts them, Sent To with only its first person; and a row with the Advanced dialog's document property Author "Apollo", a test of a named property the converter doesn't know: "Inbox Assistant rule #3 failed to import; its type is not supported." (each followed by one more rule, which Outlook 98 passes over) |
| `EmptyOr` | three Inbox Assistant rules another client wrote, the second with a condition of an OrRestriction with no restrictions (RestrictCount 0): Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `AndEmptyOr` | three Inbox Assistant rules another client wrote, the second with an AndRestriction of the subject test and an empty OrRestriction: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `OrEmptyOr` | three Inbox Assistant rules another client wrote, the second with an OrRestriction of the subject test and an empty OrRestriction: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `NotEmptyOr` | three Inbox Assistant rules another client wrote, the second with a NotRestriction of an empty OrRestriction: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `CommentNoRestriction` | three Inbox Assistant rules another client wrote, the second with a CommentRestriction holding the subject as a value and no restriction (RestrictionPresent FALSE, which matches every message): Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `Count` | three Inbox Assistant rules another client wrote, the second with a CountRestriction (RES_COUNT, 0x0B, Count 1) of the subject test: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns off neither (each followed by one more rule, which Outlook 98 passes over) |
| `DeferNoData` | three Inbox Assistant rules another client wrote, the second with the subject test and an OP_DEFER_ACTION with no data: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `MoveNoFolder` | three Inbox Assistant rules another client wrote, the second with the subject test and an OP_MOVE to a folder outside the mailbox (FolderInThisStore 0) whose FolderEID is empty: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns off neither (each followed by one more rule, which Outlook 98 passes over) |
| `ServerIdValue` | three Inbox Assistant rules another client wrote, the second with a PropertyRestriction (RELOP_EQ) on PidTagSentMailSvrEid, a PtypServerId property, and a ServerId value: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `ServerIdContent` | three Inbox Assistant rules another client wrote, the second with a ContentRestriction (FL_PREFIX) on PidTagSentMailSvrEid and a ServerId value: Yes converts the first and deletes it from the server, then stops at the second with no message, leaving it and the third on the server, where OK turns both off (each followed by one more rule, which Outlook 98 passes over) |
| `NoCondition` | three Inbox Assistant rules another client wrote, the second with no condition (a NULL PR_RULE_CONDITION, which EMSMDB32 sends as the byte 0xFF) and "delete it": Yes (each followed by one more rule, which Outlook 98 passes over) |
| `GuidValue` | three Inbox Assistant rules another client wrote, the second with a PropertyRestriction on a PtypGuid named property (PidLidContactLinkGlobalAddressListLinkId): Yes converts the first and third, says the second's type is not supported, and OK turns that one off (each followed by one more rule, which Outlook 98 passes over) |
| `UnreadOnly_Ends` | an Inbox Assistant row as another client writes it: the Advanced dialog's "Only unread items" (its RES_COMMENT around RES_BITMASK BMR_EQZ of MSGFLAG_READ on PR_MESSAGE_FLAGS) and Delete: with the Rules Wizard, No to converting it and rule A made and saved; then the Rules Wizard again and Yes: the RES_BITMASK of MSGFLAG_READ becomes 0x00DD, which isn't in Outlook 98's tables, and Outlook ends with an access violation; nothing is saved, and the rule stays on (each followed by one more rule, which Outlook 98 passes over) |
| `MarkAsRead_Ends` | two Inbox Assistant rows on the server as another client writes them: "with alpha in the subject, delete it", then "with beta in the subject" and OP_MARK_AS_READ; No to converting them, rule A made and saved; then the Rules Wizard again and Yes: the second rule's action becomes 0x013D and Outlook ends with an access violation before saving; the first rule has been deleted from the server (each followed by one more rule, which Outlook 98 passes over) |
| `Yes_Cancel_Yes` | two Inbox Assistant rules converted, then the Rules Wizard window's Cancel, and Yes to its question: the converted rules are gone from Outlook; then the window again |
| `Yes_Cancel_No` | the same with No to the question: the window stays open, and OK keeps the rules |
| `Yes_OK` | two Inbox Assistant rules converted and OK; the window again |
| `UseAssistant` | No and "I want to use the Inbox Assistant instead", and OK; the Rules Wizard window opens all the same, a rule is made and OK: the Tools menu then has Inbox Assistant... in place of Rules Wizard... |
| `No_Prompt` | No and "Do not prompt me again"; a rule, OK and the window again: nothing is asked, and the header says so |
| `Yes_Prompt` | Yes, with which "Do not prompt me again" and the Inbox Assistant's box are greyed: a click on the first does nothing |
| `Yes_Beside` | a rule made and saved with No to the conversion; the window again and Yes: the converted rules beside it |

## Loaded

Rules files with elements the Rules Wizard can't make: those Outlook 98 defines but doesn't offer, and those it doesn't define.

| Case | What it covers |
|---|---|
| `Import_UnknownIDs` | a rule exported, and copies of the export with one element's ID changed to one Outlook 98 doesn't define, each imported: `0x00D4`, `0x00D5`, `0x00DA`, `0x00DB`, `0x00DD`, `0x0200`, `0x0201`, `0x0206`, `0x0207`, `0x0209`, `0x013D` |
| `Import_Hidden` | a rule exported, and copies of the export with one element made one that Outlook 98 defines but its Rules Wizard doesn't offer (`0x00E7`, `0x00E9`, `0x0140`, `0x0141`, `0x0143`), each imported; OK, which uploads them, but for the one with `0x0140` |
| `Import_0x00EA` | a rule exported, and two copies of the export with "sent directly to me" made `0x00EA`, one with a SendersListParameter (Junk Senders) and one with no parameter, imported: both become `0x00EB` |
| `Startup_UnknownID` | Outlook started with the rules file of Two, the `0x00C8` in it made `0x00D4`; the window opened (Client in the conflict), and OK with a rule made |
| `Run_0x00E7` | Personal Folders the default store, Update server Manually: "sent directly to me, delete it" with its condition made `0x00E7` by Import Rules, the rule it was made from deleted, and OK; messages with the subjects #NET FOLDERS# one, Re: #NET FOLDERS# and #net folders#, and with each value of the junk-mail property (0x1083) arrive |
| `Run_0x00E9` | Personal Folders the default store, Update server Manually: "sent directly to me, delete it" with its condition made `0x00E9` by Import Rules, the rule it was made from deleted, and OK; messages with the subjects #NET FOLDERS# one, Re: #NET FOLDERS# and #net folders#, and with each value of the junk-mail property (0x1083) arrive |
| `Run_0x0140` | Personal Folders the default store, Update server Manually: "sent directly to me, delete it" with its action made `0x0140` by Import Rules, the rule it was made from deleted, and OK; messages with the subjects #NET FOLDERS# one, Re: #NET FOLDERS# and #net folders#, and with each value of the junk-mail property (0x1083) arrive |
| `Run_0x0141` | Personal Folders the default store, Update server Manually: "sent directly to me, delete it" with its action made `0x0141` by Import Rules, the rule it was made from deleted, and OK; messages with the subjects #NET FOLDERS# one, Re: #NET FOLDERS# and #net folders#, and with each value of the junk-mail property (0x1083) arrive |
| `Run_0x0143` | Personal Folders the default store, Update server Manually: "sent directly to me, delete it" with its action made `0x0143` by Import Rules, the rule it was made from deleted, and OK; messages with the subjects #NET FOLDERS# one, Re: #NET FOLDERS# and #net folders#, and with each value of the junk-mail property (0x1083) arrive |

## OldBugs

What makes Outlook 97's bugs appear (OutlookBugs.md), done in Outlook 98.

| Case | What it covers |
|---|---|
| `Property_NotAdded_No` | Document properties: one criterion added, a second not, and No to "You have a partially-specified criterion...": the dialog closes with the first |
| `Property_Number_0` | Document properties: Pages "0" refused, then 7 |
| `Property_Number_Decimal` | Document properties: Pages "1.1", saved as 1 |
| `Property_Number_1e3` | Document properties: Pages "1e3", saved as 1 |
| `Property_Number_AlmostOne` | Document properties: Pages "0.99999999999999999999", saved as 0 |
| `Property_NotAdded_Yes` | Document properties: OK with "Author contains Kim" not added to the list, and Yes to "You have a partially-specified criterion..."; the boxes as Outlook leaves them; Add to List and OK |
| `Property_FormTypes` | a form's Unicode text field Notes, whose value "draft" is typed, its multi-valued text field Tags and its multi-valued number field Counts, whose Condition list is empty and which shows no value box, each added to the list |
| `Property_Pair_Tags` | Document properties Bytes, Author, Words and Creation Time: the tag of each one's second record |
| `Import_Event0_Modify` | Import Rules from a file whose rule's event has the flags 0, with neither 0x1 (received) nor 0x4 (sent); Modify through each page to Finish, with Yes to "Changing the event type will remove all conditions, actions and exceptions." The choice Outlook 98 never set is 1, left on the stack by earlier code: the rule keeps its elements and becomes one for sent messages |
| `Import_Event8_Modify` | Import Rules from a file whose rule's event has the flags 8, with neither 0x1 (received) nor 0x4 (sent); Modify through each page to Finish, with Yes to "Changing the event type will remove all conditions, actions and exceptions." The choice Outlook 98 never set is 1, left on the stack by earlier code: the rule keeps its elements and becomes one for sent messages |
| `Import_NoEvent_Modify_Ends` | a rule made and saved; Import Rules from a file made by hand whose rule is "sent directly to me" and "delete it" alone, so no element has a parameter, and Modify on it: the wizard starts at its last page and Outlook ends with an access violation |
| `Import_RefusedType_Ends` | a rule made and saved; Import Rules from a file whose last rule's address has a property of a type MAPI refuses (PR_RECIPIENT_TYPE made PT_UNSPECIFIED): the window describes the rule it imported last, and Outlook ends with an access violation |
| `Import_RefusedType_Save` | a rule made and saved; Import Rules from a file with a plain rule, then the rule whose address MAPI refuses; OK: the rule isn't uploaded, the save fails, and Outlook goes on with its rules file cut short in that rule |
| `Address_Made` | a rule "from Bob Jones, delete it", for the cases that start with it |
| `Address_PastBlock` | Address_Made's rules file with the offset of the address's PR_SEARCH_KEY (0x300B0102) made 0xE0, so that its 43 bytes run past the end of the entry's block of 0xEC bytes: loaded with no message; the rule renamed, and Export and OK, which write memory in the key's place |
| `Address_FarBlock` | Address_Made's rules file with the offset of the address's PR_SEARCH_KEY (0x300B0102) made 0x1000000, so that its 43 bytes are far from the block: loaded with no message; the rule renamed, and Export and OK, which write memory in the key's place |
| `Startup_970101` | Outlook started with Outlook 97's own rules file at version 970101, whose document property has no MatchIfMissing; the rule exported, and imported from the export |
| `Convert_NoProviderData` | Yes to converting an Inbox Assistant rule with no PR_RULE_PROVIDER_DATA (0x66840102), which the server gives an error for: nothing is converted, nothing is said, and the rule stays on the server |
| `Client_Again` | the rules file of a profile whose rules were uploaded, and a server that has none of them; Client, which uploads the rules; OK with nothing changed; the window again, with no question |
| `Forward_Once` | "with Budget in the subject, forward it to Bob Jones" and a client-only rule for the same mail, both uploaded; Budget mail arrives while Outlook runs: the server forwards it, and Outlook doesn't again |
| `Forward_ServerRule0` | the same rules, in a second session whose rules file has the forward rule's ServerRule made 0 |
| `Convert_SenderKey_Ends` | a rule made and saved; an Inbox Assistant row added that tests PR_SENDER_SEARCH_KEY with no person around the test; Yes, which converts it to a rule with no address list, and OK, which ends Outlook with an access violation as it uploads the rule |
| `Convert_SearchKey_Ends` | a rule made and saved; an Inbox Assistant row added that tests PR_SEARCH_KEY with no person around the test; Yes, which converts it to a rule with no address list, and OK, which ends Outlook with an access violation as it uploads the rule |
| `Custom_Number` | a custom action registered as its .reg file does, "4.0;<path>;1", chosen and changed in the Rules Wizard: the rule is saved without the export's number |
| `Custom_Export2` | Custom_Number's rules file with the Location's number made 2, an export the DLL doesn't have; Budget mail arrives: the action is skipped with no message, and the number is gone from the rule Export writes |
| `Custom_Export2_Lost` | the same with a NUL before the 2, as Outlook 97 saves it: Outlook looks for export 1, and the action runs (the sample then ends Outlook) |
| `Recipient_Control` | Personal Folders the default store: "sent to Bob Jones, assign it to the Business category"; mail to Bob arrives |
| `Recipient_NoAddressType` | Personal Folders the default store: "sent to Bob Jones, assign it to the Business category"; mail to Bob arrives, with one more recipient that has only a display name and PR_RECIPIENT_TYPE |
| `Profile_NoDefaultStore` | Two's profile with its Exchange service removed, which leaves Personal Folders, not the default store; "with selected properties of documents or forms" ticked for a new rule and its underlined value clicked |
| `Profile_SectionReadOnly_Client` | Two's profile, its Rules Wizard section (f86ed2903a4a11cfb57e524153480001) readable but not writable by the user: the window asks which rules to keep; Client; a rule and OK, which leaves the rules file as it was |
| `Profile_SectionReadOnly_Server` | Two's profile, its Rules Wizard section (f86ed2903a4a11cfb57e524153480001) readable but not writable by the user: the window asks which rules to keep; Server; a rule and OK, which leaves the rules file as it was |
| `Profile_Japanese` | a rule in a profile named 漾烟 (E0 40 E0 7C) on Japanese Windows NT 4.0 (ANSI code page 932): the trail byte 7C, the code of |, is replaced with a space in the rules file's name |
