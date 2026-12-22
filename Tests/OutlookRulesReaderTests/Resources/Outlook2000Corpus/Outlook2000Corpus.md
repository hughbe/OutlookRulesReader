# Outlook 2000 corpus

Rules files made by Outlook 2000's own Rules Wizard (in `OUTLLIB.DLL` 9.0.0.2711), run in the emulator harness (`windowsharness/o2000corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook2000_<section>_<case>.rwz` is what Export Rules wrote, before OK, and `_Own.rwz` is Outlook 2000's own copy, which OK writes, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. Its own copy starts with a rule of its own, `#NET FOLDERS#` (`0x00E7` and `0x0141`, turned off), which Export Rules leaves out. `Outlook2000Corpus.json` says what was typed in for each case; its `rules` are the export's, and its `ownRules` the own copy's when they differ.

Outlook 2000 was installed as its Windows Installer package says for Corporate or Workgroup mail support on Windows NT 4.0, with its own MAPI and Exchange client, and `AdContac.dll` as the custom action. The Office Assistant was shown in every case. Only the Exchange server is the harness's model, built from the Exchange protocol documents. No product key was used, so Office's licence verification shows "Required registry information is missing and this application cannot run." as Outlook starts, in every case.

The `Run_` cases and the sections SentRules, RulesInError, Server and OldBugs are the second round: Outlook 2000's rules run on mail that arrives and mail it sends, and what it puts on the Exchange server.

There is no product key, so Office's licence verification ends Outlook 2000 (MSO9.DLL's TerminateProcess) a few seconds of the machine's time after it starts to work, and the harness doesn't change that. The rules of a case are made and saved in one session of Outlook, and the mail arrives in later ones, each started on a new machine with the rules file, profile, Personal Folders file and server the first left. `endedItself` lists the sessions the verification ended. The files are the first session's, or a later one's when Outlook lived long enough to export the rules and save them again after the mail.

## Conditions

Every condition the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

Each received condition in a rule that moves the message. In the plain cases Personal Folders is the default store, so Outlook 2000 downloads the mail and runs the rule there; Update server is Manually, and a message that matches goes to Archive. In the `_Server` cases the mailbox is the default store and the rule is uploaded: the server runs it, or sends a deferred action message that Outlook runs, and a message that matches goes to Projects. The `Run_Words` cases have a condition with two words.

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
| `Run_0x00C8` | Personal Folders the default store, Update server Manually: `0x00C8` in a rule that moves messages to Archive; "To me" (which the condition matches) and "Cc me" arrive |
| `Run_0x00C9` | Personal Folders the default store, Update server Manually: `0x00C9` in a rule that moves messages to Archive; "Only me" (which the condition matches) and "Me and Bob" arrive |
| `Run_0x00E2` | Personal Folders the default store, Update server Manually: `0x00E2` in a rule that moves messages to Archive; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00E3` | Personal Folders the default store, Update server Manually: `0x00E3` in a rule that moves messages to Archive; "To me" (which the condition matches) and "Bcc me" arrive |
| `Run_0x00CA` | Personal Folders the default store, Update server Manually: `0x00CA` in a rule that moves messages to Archive; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00CB` | Personal Folders the default store, Update server Manually: `0x00CB` in a rule that moves messages to Archive; "From Bob" (which the condition matches) and "From Zoe" arrive; the value is Bob Jones |
| `Run_0x00CC` | Personal Folders the default store, Update server Manually: `0x00CC` in a rule that moves messages to Archive; "To Bob" (which the condition matches) and "To Kim" arrive; the value is Bob Jones |
| `Run_0x00E5` | Personal Folders the default store, Update server Manually: `0x00E5` in a rule that moves messages to Archive; "To Lee" (which the condition matches) and "To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x00E6` | Personal Folders the default store, Update server Manually: `0x00E6` in a rule that moves messages to Archive; "From Lee" (which the condition matches) and "From elsewhere" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE; "From Bob", from Bob Jones's mailbox, arrives in another session |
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
| `Run_0x00E4` | Personal Folders the default store, Update server Manually: `0x00E4` in a rule that moves messages to Archive; "Vacation" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00EB` | Personal Folders the default store, Update server Manually: `0x00EB` in a rule that moves messages to Archive; "Junk" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 1 on the first |
| `Run_0x00EC` | Personal Folders the default store, Update server Manually: `0x00EC` in a rule that moves messages to Archive; "Adult" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 2 on the first |
| `Run_0x00C8_Server` | the mailbox the default store, the rules uploaded: `0x00C8` in a rule that moves messages to Projects; "To me" (which the condition matches) and "Cc me" arrive |
| `Run_0x00C9_Server` | the mailbox the default store, the rules uploaded: `0x00C9` in a rule that moves messages to Projects; "Only me" (which the condition matches) and "Me and Bob" arrive |
| `Run_0x00E2_Server` | the mailbox the default store, the rules uploaded: `0x00E2` in a rule that moves messages to Projects; "Cc me" (which the condition matches) and "To me" arrive |
| `Run_0x00E3_Server` | the mailbox the default store, the rules uploaded: `0x00E3` in a rule that moves messages to Projects; "To me" (which the condition matches) and "Bcc me" arrive |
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
| `Run_0x00E4_Server` | the mailbox the default store, the rules uploaded: `0x00E4` in a rule that moves messages to Projects; "Vacation" (which the condition matches) and "Lunch plans" arrive |
| `Run_0x00EB_Server` | the mailbox the default store, the rules uploaded: `0x00EB` in a rule that moves messages to Projects; "Junk" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 1 on the first |
| `Run_0x00EC_Server` | the mailbox the default store, the rules uploaded: `0x00EC` in a rule that moves messages to Projects; "Adult" (which the condition matches) and "Lunch plans" arrive; the junk-mail property 0x1083 is 2 on the first |
| `Run_Words_0x00CD` | Personal Folders the default store, Update server Manually: `0x00CD` with two words, alpha and beta, in a rule that moves messages to Archive; "alpha one", "beta two", "gamma three" arrive |
| `Run_Words_0x00CF` | Personal Folders the default store, Update server Manually: `0x00CF` with two words, alpha and beta, in a rule that moves messages to Archive; "alpha one", "body", "gamma three" arrive (the second has beta in its body) |
| `Run_Words_0x00CD_Server` | the mailbox the default store, the rules uploaded: `0x00CD` with two words, alpha and beta, in a rule that moves messages to Projects; "alpha one", "beta two", "gamma three" arrive |
| `Run_Words_0x00CF_Server` | the mailbox the default store, the rules uploaded: `0x00CF` with two words, alpha and beta, in a rule that moves messages to Projects; "alpha one", "body", "gamma three" arrive (the second has beta in its body) |
| `Run_0x00E9` | Personal Folders the default store, Update server Manually: "sent directly to me, move it to Archive" exported, its `0x00C8` made `0x00E9` ("from senders on my Exception List") in the file, and imported; an ordinary message, one from someone else with Kim in Cc, and one whose junk-mail property 0x1083 is 3 arrive |

## Actions

Every action the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

Each received action in a rule "with Budget in the subject", in Personal Folders (run by Outlook 2000) and, in the `_Server` cases, in the mailbox with the rules uploaded; "Budget review" arrives.

| Case | What it covers |
|---|---|
| `0x012C` | `0x012C` alone on its page, in a rule for received messages |
| `0x0139` | `0x0139` alone on its page, in a rule for received messages |
| `0x012D` | `0x012D` alone on its page, in a rule for received messages |
| `0x014A` | `0x014A` alone on its page, in a rule for received messages |
| `0x012E` | `0x012E` alone on its page, in a rule for received messages |
| `0x0147` | `0x0147` alone on its page, in a rule for received messages |
| `0x0148` | `0x0148` alone on its page, in a rule for received messages |
| `0x0144` | `0x0144` alone on its page, in a rule for received messages |
| `0x012F` | `0x012F` alone on its page, in a rule for received messages |
| `0x0130` | `0x0130` alone on its page, in a rule for received messages |
| `0x0131` | `0x0131` alone on its page, in a rule for received messages |
| `0x0132` | `0x0132` alone on its page, in a rule for received messages |
| `0x0133` | `0x0133` alone on its page, in a rule for received messages |
| `0x0136` | `0x0136` alone on its page, in a rule for received messages |
| `0x0149` | `0x0149` alone on its page, in a rule for received messages |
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
| `Run_0x012C` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive"; "Budget review" arrives |
| `Run_0x0139` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive"; "Budget review" arrives |
| `Run_0x012D` | Personal Folders the default store, Update server Manually: "with Budget in the subject, delete it"; "Budget review" arrives |
| `Run_0x014A` | Personal Folders the default store, Update server Manually: "with Budget in the subject, permanently delete it"; "Budget review" arrives |
| `Run_0x012E` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Bob Jones"; "Budget review" arrives |
| `Run_0x0147` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Bob Jones as an attachment"; "Budget review" arrives |
| `Run_0x0148` | Personal Folders the default store, Update server Manually: "with Budget in the subject, print it, with no printer on the machine"; "Budget review" arrives |
| `Run_0x0144` | Personal Folders the default store, Update server Manually: "with Budget in the subject, redirect it to Bob Jones"; "Budget review" arrives; the rule is imported from a file, made from an export with `0x0147`, because the Rules Wizard doesn't offer `0x0144` with Personal Folders the default store |
| `Run_0x012F` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT, an Outlook template saved by Outlook's object model before the mail, which comes from lee@example.com, an Internet sender"; "Budget review" arrives |
| `Run_0x0130` | Personal Folders the default store, Update server Manually: "with Budget in the subject, notify me using "New mail from the boss""; "Budget review" arrives |
| `Run_0x0131` | Personal Folders the default store, Update server Manually: "with Budget in the subject, flag it for Follow up in 3 days"; "Budget review" arrives |
| `Run_0x0132` | Personal Folders the default store, Update server Manually: "with Budget in the subject, clear the Message flag, on Budget mail that arrives flagged (PR_FLAG_STATUS 2, PidLidFlagRequest "Follow up")"; "Budget review" arrives |
| `Run_0x0133` | Personal Folders the default store, Update server Manually: "with Budget in the subject, assign it to the Business category"; "Budget review" arrives |
| `Run_0x0136` | Personal Folders the default store, Update server Manually: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV"; "Budget review" arrives |
| `Run_0x0149` | Personal Folders the default store, Update server Manually: "with Budget in the subject, start C:\WINDOWS\NOTEPAD.EXE, a file of one byte, which the harness doesn't let run"; "Budget review" arrives |
| `Run_0x0137` | Personal Folders the default store, Update server Manually: "with Budget in the subject, mark it as High importance"; "Budget review" arrives |
| `Run_0x013F` | Personal Folders the default store, Update server Manually: "with Budget in the subject, perform the custom action Add Sender to Contacts (Microsoft's AdContac)"; "Budget review" arrives |
| `Run_0x0142` | Personal Folders the default store, Update server Manually: "with Budget in the subject, stop processing more rules, alone"; "Budget review" arrives |
| `Run_Stop_TwoRules` | Personal Folders the default store, Update server Manually: two rules for Budget mail, the first in the list "assign it to the Business category" and "stop processing more rules", the second "mark it as High importance"; Budget mail arrives: the second doesn't run |
| `Run_0x012C_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects"; "Budget review" arrives |
| `Run_0x0139_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move a copy to Projects"; "Budget review" arrives |
| `Run_0x012D_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, delete it"; "Budget review" arrives |
| `Run_0x014A_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, permanently delete it"; "Budget review" arrives |
| `Run_0x012E_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, forward it to Alice Example (an SMTP contact)"; "Budget review" arrives |
| `Run_0x0147_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, forward it to Bob Jones as an attachment"; "Budget review" arrives |
| `Run_0x0148_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, print it, with no printer on the machine"; "Budget review" arrives |
| `Run_0x0144_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, redirect it to Bob Jones"; "Budget review" arrives |
| `Run_0x012F_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT, an Outlook template saved by Outlook's object model before the mail, which comes from lee@example.com, an Internet sender"; "Budget review" arrives |
| `Run_0x0130_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, notify me using "New mail from the boss""; "Budget review" arrives |
| `Run_0x0131_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, flag it for Follow up in 3 days"; "Budget review" arrives |
| `Run_0x0132_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, clear the Message flag, on Budget mail that arrives flagged (PR_FLAG_STATUS 2, PidLidFlagRequest "Follow up")"; "Budget review" arrives |
| `Run_0x0133_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, assign it to the Business category"; "Budget review" arrives |
| `Run_0x0136_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV"; "Budget review" arrives |
| `Run_0x0149_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, start C:\WINDOWS\NOTEPAD.EXE, a file of one byte, which the harness doesn't let run"; "Budget review" arrives |
| `Run_0x0137_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, mark it as High importance"; "Budget review" arrives |
| `Run_0x013F_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, perform the custom action Add Sender to Contacts (Microsoft's AdContac)"; "Budget review" arrives |
| `Run_0x0142_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, stop processing more rules, alone"; "Budget review" arrives |
| `Run_0x0146_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, have server reply using a message with the subject "Away"; the mail comes from lee@example.com, an Internet sender"; "Budget review" arrives |
| `Run_Stop_TwoRules_Server` | the mailbox the default store, the rules uploaded: two rules for Budget mail, the first in the list "assign it to the Business category" and "stop processing more rules", the second "mark it as High importance"; Budget mail arrives: the second doesn't run |

## Exceptions

Every exception the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

Each received exception, run as the conditions are, in a rule "with Budget in the subject": the message the exception matches stays in the Inbox, and the other is moved.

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
| `Run_0x01F4` | Personal Folders the default store, Update server Manually: `0x01F4` in a rule that moves messages to Archive; "Budget To me" (which the exception matches) and "Budget Cc me" arrive |
| `Run_0x01F5` | Personal Folders the default store, Update server Manually: `0x01F5` in a rule that moves messages to Archive; "Budget Only me" (which the exception matches) and "Budget Me and Bob" arrive |
| `Run_0x020E` | Personal Folders the default store, Update server Manually: `0x020E` in a rule that moves messages to Archive; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x020F` | Personal Folders the default store, Update server Manually: `0x020F` in a rule that moves messages to Archive; "Budget To me" (which the exception matches) and "Budget Bcc me" arrive |
| `Run_0x01F6` | Personal Folders the default store, Update server Manually: `0x01F6` in a rule that moves messages to Archive; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x01F7` | Personal Folders the default store, Update server Manually: `0x01F7` in a rule that moves messages to Archive; "Budget From Bob" (which the exception matches) and "Budget From Zoe" arrive; the value is Bob Jones |
| `Run_0x01F8` | Personal Folders the default store, Update server Manually: `0x01F8` in a rule that moves messages to Archive; "Budget To Bob" (which the exception matches) and "Budget To Kim" arrive; the value is Bob Jones |
| `Run_0x0211` | Personal Folders the default store, Update server Manually: `0x0211` in a rule that moves messages to Archive; "Budget To Lee" (which the exception matches) and "Budget To Bob" arrive; the value is example; Lee is an SMTP recipient, and Bob's EX search key also holds EXAMPLE |
| `Run_0x0212` | Personal Folders the default store, Update server Manually: `0x0212` in a rule that moves messages to Archive; "Budget From Lee" (which the exception matches) and "Budget From elsewhere" arrive; the value is example; Lee is an SMTP sender, and Bob's EX search key also holds EXAMPLE; "Budget From Bob", from Bob Jones's mailbox, arrives in another session |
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
| `Run_0x0210` | Personal Folders the default store, Update server Manually: `0x0210` in a rule that moves messages to Archive; "Budget Vacation" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_0x01F4_Server` | the mailbox the default store, the rules uploaded: `0x01F4` in a rule that moves messages to Projects; "Budget To me" (which the exception matches) and "Budget Cc me" arrive |
| `Run_0x01F5_Server` | the mailbox the default store, the rules uploaded: `0x01F5` in a rule that moves messages to Projects; "Budget Only me" (which the exception matches) and "Budget Me and Bob" arrive |
| `Run_0x020E_Server` | the mailbox the default store, the rules uploaded: `0x020E` in a rule that moves messages to Projects; "Budget Cc me" (which the exception matches) and "Budget To me" arrive |
| `Run_0x020F_Server` | the mailbox the default store, the rules uploaded: `0x020F` in a rule that moves messages to Projects; "Budget To me" (which the exception matches) and "Budget Bcc me" arrive |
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
| `Run_0x0210_Server` | the mailbox the default store, the rules uploaded: `0x0210` in a rule that moves messages to Projects; "Budget Vacation" (which the exception matches) and "Budget Lunch plans" arrive |
| `Run_Words_0x01F9` | Personal Folders the default store, Update server Manually: `0x01F9` with two words, alpha and beta, in a rule that moves messages to Archive; "Budget alpha one", "Budget beta two", "Budget gamma three" arrive |
| `Run_Words_0x01F9_Server` | the mailbox the default store, the rules uploaded: `0x01F9` with two words, alpha and beta, in a rule that moves messages to Projects; "Budget alpha one", "Budget beta two", "Budget gamma three" arrive |

## Rules

The other types of rule on the wizard's first page, a rule with no conditions, and "stop processing more rules".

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

## Versions

The version stamp: several words in one element, a file for Outlook 98, files of Outlook 98 and of other stamps imported, and files with elements only Outlook 2000 and later have.

`Outlook2000_Versions_Export_For98_File98.rwz` and `Outlook2000_Versions_Export_For98_None_File98.rwz` are what those two cases exported as "Outlook 98 Compatible Rules Wizard rules (\*.rwz)". Their other files hold the same rules in Outlook 2000's own version. `Outlook2000Corpus.json` doesn't list the two.

Outlook 2000's own rules file with another version stamp, read as it starts.

| Case | What it covers |
|---|---|
| `Words_0x00CD` | two words in one element, and Yes to the question about earlier versions |
| `Words_0x00CE` | two words in one element, and Yes to the question about earlier versions |
| `Words_0x00CF` | two words in one element, and Yes to the question about earlier versions |
| `Words_0x01F9` | two words in one element, and Yes to the question about earlier versions |
| `Words_0x01FA` | two words in one element, and Yes to the question about earlier versions |
| `Words_0x01FB` | two words in one element, and Yes to the question about earlier versions |
| `Words_No` | two words given for one condition, and No to the question about earlier versions; then Cancel |
| `Kept_After_Delete` | a rule only Outlook 2000 has made and deleted: the stamp stays 980413 |
| `Export_For98` | three rules exported as "Outlook 98 Compatible Rules Wizard rules (*.rwz)": "print it" is left out, and the first of two words is kept |
| `Export_For98_None` | a rule only Outlook 2000 has exported for Outlook 98: the file has no rules |
| `Import_Outlook98` | five of Outlook 98's exports imported: Conditions/Outlook98_Conditions_0x00E8.rwz, Conditions/Outlook98_Conditions_0x00EB.rwz, Conditions/Outlook98_Conditions_0x00EC.rwz, Exceptions/Outlook98_Exceptions_0x0213.rwz, Rules/Outlook98_Rules_StopProcessing.rwz |
| `Repeated_0x00EB` | `0x00EB` and "print it", which needs the stamp 980413: the element holds the name "Junk Senders" several times |
| `Repeated_0x00EC` | `0x00EC` and "print it", which needs the stamp 980413: the element holds the name "Adult Content Senders" several times |
| `Import_2000_Yes` | a file with "print it", stamped 980413, imported where the stamp is 970812: Yes. The export, made before OK, is stamped 970812 and has no rules, and Outlook's own copy, saved by OK, has the rule |
| `Import_2000_No` | the same file imported, and No: nothing is imported |
| `Import_98_After_2000` | a file stamped 970812 imported where a rule only Outlook 2000 has is held |
| `Import_Stamp980412` | a rule's file with its version stamp changed to 980412, imported |
| `Import_Stamp980413` | a rule's file with its version stamp changed to 980413, imported |
| `Import_Stamp980414` | a rule's file with its version stamp changed to 980414, imported |
| `Import_Stamp1000000` | a rule's file with its version stamp changed to 1000000, imported |
| `Import_0x00EE` | a file with 0x00EE ("through the specified account"), an account parameter of two strings, stamped 980413, imported: Yes. The account's value isn't set, OK refuses the rule, and it is deleted |
| `Import_0x0214` | a file with 0x0214 ("through the specified account"), an account parameter of two strings, stamped 980413, imported: Yes. The account's value isn't set, OK refuses the rule, and it is deleted |
| `Own_Stamp980412` | Outlook started again after Update_Automatically, with the version stamp of its own rules file changed to 980412 on the disk |
| `Own_Stamp980414` | Outlook started again after Update_Automatically, with the version stamp of its own rules file changed to 980414 on the disk |

## SentRules

Rules for sent messages: messages a program sends through Outlook 2000's object model and the Exchange server. Outlook 2000 is ended when its own message window opens.

| Case | What it covers |
|---|---|
| `Run_0x0139_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, move a copy to Projects"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0131_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, flag it for Follow up in 3 days"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0133_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, assign it to the Business category"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0137_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, mark it as High importance"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0138_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, mark it as Confidential"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x013A_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, notify me when it is read"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x013B_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, notify me when it is delivered"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x013C_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, Cc the message to Bob Jones"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x013E_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, defer delivery by 30 minutes"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x013F_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, perform the custom action Add Sender to Contacts"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0142_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, "with Budget in the subject, stop processing more rules, alone"; "Budget numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00CC_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00CC` and "mark it as High importance"; "To Bob" to bob and "To Lee" to lee@example.com sent through Outlook's object model |
| `Run_0x01F8_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01F8` and "mark it as High importance"; "To Bob" to bob and "To Lee" to lee@example.com sent through Outlook's object model |
| `Run_0x00E5_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00E5` and "mark it as High importance"; "To Lee org" to lee@example.org and "To Lee com" to lee@example.com sent through Outlook's object model |
| `Run_0x0211_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x0211` and "mark it as High importance"; "To Lee org" to lee@example.org and "To Lee com" to lee@example.com sent through Outlook's object model |
| `Run_0x00CD_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00CD` and "mark it as High importance"; "Monthly report" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x01F9_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01F9` and "mark it as High importance"; "Monthly report" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00CF_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00CF` and "mark it as High importance"; "Monthly report" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x01FB_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01FB` and "mark it as High importance"; "Monthly report" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00CE_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00CE` and "mark it as High importance"; "Numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x01FA_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01FA` and "mark it as High importance"; "Numbers" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00D2_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00D2` and "mark it as Confidential"; "High" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x01FE_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01FE` and "mark it as Confidential"; "High" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00D3_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00D3` and "mark it as High importance"; "Confidential" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x01FF_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x01FF` and "mark it as High importance"; "Confidential" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00D7_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00D7` and "mark it as High importance"; "Business" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0203_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x0203` and "mark it as High importance"; "Business" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00DE_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00DE` and "mark it as High importance"; "Attached" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x020A_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x020A` and "mark it as High importance"; "Attached" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x00DF_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00DF` and "mark it as High importance"; "By Kim" to lee@example.com and "By Bob" to lee@example.com sent through Outlook's object model |
| `Run_0x020B_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x020B` and "mark it as High importance"; "By Kim" to lee@example.com and "By Bob" to lee@example.com sent through Outlook's object model |
| `Run_0x00E0_Sent` | Personal Folders the default store, Update server Manually: a rule for sent messages, `0x00E0` and "mark it as High importance"; "Long", with a body of about 20 KB, and "Lunch plans" sent through Outlook's object model, in a session each |
| `Run_0x020C_Sent` | Personal Folders the default store, Update server Manually: a rule for sent messages, `0x020C` and "mark it as High importance"; "Long", with a body of about 20 KB, and "Lunch plans" sent through Outlook's object model, in a session each |
| `Run_0x00E4_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x00E4` and "mark it as High importance"; "Vacation" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |
| `Run_0x0210_Sent` | the mailbox the default store, the rules uploaded: a rule for sent messages, `0x0210` and "mark it as High importance"; "Vacation" to lee@example.com and "Lunch plans" to lee@example.com sent through Outlook's object model |

## RulesInError

Rules whose action fails as Outlook 2000 or the server runs it: what Outlook shows. The files were saved before the mail came, because Outlook was ended before it could save them again.

| Case | What it covers |
|---|---|
| `Error_MissingFolder` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive"; Archive deleted, then Budget mail arrives |
| `Error_MissingFolder_AndCategory` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move it to Archive and assign it to the Business category"; Archive deleted, then Budget mail arrives |
| `Error_CopyMissingFolder` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive"; Archive deleted, then Budget mail arrives |
| `Error_MissingTemplate` | Personal Folders the default store, Update server Manually: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT"; there is no such file, then Budget mail arrives |
| `Error_Several` | Personal Folders the default store, Update server Manually: "with Budget in the subject, move a copy to Archive, print it and notify me"; Archive deleted, and there is no printer, then Budget mail arrives |
| `Error_MissingFolder_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects"; Projects deleted, then Budget mail arrives |
| `Error_MissingFolder_AndCategory_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move it to Projects and assign it to the Business category"; Projects deleted, then Budget mail arrives |
| `Error_CopyMissingFolder_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move a copy to Projects"; Projects deleted, then Budget mail arrives |
| `Error_MissingTemplate_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, reply using C:\TEMPLATES\REPLY.OFT"; there is no such file, then Budget mail arrives |
| `Error_Several_Server` | the mailbox the default store, the rules uploaded: "with Budget in the subject, move a copy to Projects, print it and notify me"; Projects deleted, and there is no printer, then Budget mail arrives |

## Server

The rules on the Exchange server: what each "Update server" setting uploads, Outlook started again with the server's rules, with none or with others there, and a deferred action message left while it wasn't running.

| Case | What it covers |
|---|---|
| `Update_Automatically` | the mailbox the default store: "with Budget in the subject, move it to Projects", and OK, with Update server Automatically, its default |
| `Update_Manually` | the mailbox the default store: the same rule; Options, Update server Manually, OK; OK: what reaches the server; then, in another session, Budget mail arrives |
| `Update_Now` | the mailbox the default store: the same rule; Options, Update server Manually, Update Now, OK; OK: what reaches the server |
| `Update_BackToAutomatically` | the mailbox the default store: the same rule; Options, Update server Manually, OK; Options, Automatically, OK; OK: what reaches the server |
| `Upload_Copy` | the mailbox the default store: "with Budget in the subject, move a copy to Projects", and OK |
| `Upload_Category` | the mailbox the default store: "with Budget in the subject, assign it to the Business category" (client-only), and OK; then, in another session, the category is run on Budget mail delivered while Outlook wasn't running |
| `Start_ReadBack` | Outlook started again after Update_Automatically, with the rules it uploaded on the server: whether the Rules Wizard opens with no question |
| `Start_Conflict_Client` | Outlook started again after Update_Automatically, with no rules on the server (a new server): the client's and the server's rules differ when the Rules Wizard opens; Client |
| `Start_Conflict_Server` | Outlook started again after Update_Automatically, with Upload_Copy's server ("move a copy to Projects", uploaded in another session): the client's and the server's rules differ when the Rules Wizard opens; Server |
| `Start_After_Client` | Outlook started again after Start_Conflict_Client, with the rules it uploaded for Client on the server: whether the Rules Wizard opens with no question |
| `Start_After_Server` | Outlook started again after Start_Conflict_Server, with the rules it uploaded for Server on the server: whether the Rules Wizard opens with no question |

## OldBugs

What makes some of Outlook 97's and 98's bugs appear when rules run, and rules that name a contact or a sound that isn't there.

| Case | What it covers |
|---|---|
| `Run_Forward_Once` | the mailbox the default store, the rules uploaded: "with Budget in the subject, forward it to Bob Jones", which the server runs, and a rule for the same mail that Outlook runs, "assign it to the Business category"; Budget mail arrives and is forwarded once |
| `Run_Recipient_NoAddressType` | Personal Folders the default store, Update server Manually: "sent to Bob Jones, assign it to the Business category"; mail to Bob arrives, with one more recipient that has only a display name and PR_RECIPIENT_TYPE |
| `Run_Forward_NoContact` | Personal Folders the default store, Update server Manually: "with Budget in the subject, forward it to Alice Example", a contact in Personal Folders that isn't there when Budget mail arrives (Outlook was ended before MSPST32.DLL wrote it to the file): Outlook ends with an access violation |
| `Run_Sound_Missing` | Personal Folders the default store, Update server Manually: "with Budget in the subject, play C:\WINDOWS\MEDIA\DING.WAV"; there is no such file when Budget mail arrives: nothing is played or shown |
