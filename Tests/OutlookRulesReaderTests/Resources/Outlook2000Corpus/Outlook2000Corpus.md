# Outlook 2000 corpus

Rules files made by Outlook 2000's own Rules Wizard (in `OUTLLIB.DLL` 9.0.0.2711), run in the emulator harness (`windowsharness/o2000corpus.py`). Each case is a user's steps in the wizard and its window. `Outlook2000_<section>_<case>.rwz` is what Export Rules wrote, before OK, and `_Own.rwz` is Outlook 2000's own copy, which OK writes, in `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`. Its own copy starts with a rule of its own, `#NET FOLDERS#` (`0x00E7` and `0x0141`, turned off), which Export Rules leaves out. `Outlook2000Corpus.json` says what was typed in for each case; its `rules` are the export's, and its `ownRules` the own copy's when they differ.

Outlook 2000 was installed as its Windows Installer package says for Corporate or Workgroup mail support on Windows NT 4.0, with its own MAPI and Exchange client, and `AdContac.dll` as the custom action. The Office Assistant was shown in every case. Only the Exchange server is the harness's model, built from the Exchange protocol documents. No product key was used, so Office's licence verification shows "Required registry information is missing and this application cannot run." as Outlook starts, in every case.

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

## Actions

Every action the new-rule wizard offers, alone. `_Sent` cases are in a rule for sent messages.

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
