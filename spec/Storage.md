# Outlook's Copy of the Rules

This document describes where Outlook keeps its own copy of the rules, how it finds and migrates it, and the rules Outlook creates, keeps or deletes by itself. It is a companion to the [file format specification](Rules.md), which defines the stream stored in the rules message.

As in the format specification, a statement about an Outlook version was read from that version's code, and the addresses are in [Decompilation notes](Decompilation.md).

## Contents

* [1. The rules message](#1-the-rules-message)
  * [1.1 The ClientRules message](#11-the-clientrules-message)
* [2. Rules Outlook creates itself](#2-rules-outlook-creates-itself)
  * [2.1 By version](#21-by-version)
  * [2.2 The "Clear categories on mail" rule](#22-the-clear-categories-on-mail-rule)
  * [2.3 Outlook 98's junk filter](#23-outlook-98s-junk-filter)
* [3. Outlook 97's rules file](#3-outlook-97s-rules-file)

## 1. The rules message

From Outlook 2002 the rules live in a hidden message in each store ([Rules §1.2](Rules.md#12-where-rules-are-stored)). Each store has its own rules, and Outlook saves the rules of every store whose rules have changed.

**Finding it** (Outlook 2003). Outlook opens the Inbox's associated contents table, keeps the rows whose `PR_MESSAGE_CLASS` is `IPM.RuleOrganizer`, sorts them by `PR_LAST_MODIFICATION_TIME`, newest first, and uses the first. So if a store holds several rules messages, the most recently modified wins. It reads the rules from that message's `PR_RW_RULES_STREAM` in its own-copy mode ([Rules §9.2](Rules.md#92-a-rules-own-version)).

**Creating it.** If there is no rules message and Outlook needs one, it creates an associated message with subject `Outlook Rules Organizer` and writes the stream to `PR_RW_RULES_STREAM`.

**Migrating older rules** (Outlook 2003 and 2007). When a store has no rules message, and a per-store "already migrated" setting is still clear, Outlook looks for older rules to import:

1. It reads the profile name (`PR_PROFILE_NAME`) from the profile section and opens `%APPDATA%\Microsoft\Outlook\<profile name>.RWZ`, the file Outlook 2000 and earlier keep.
2. If it can't get the profile name, it opens `PR_RW_RULES_STREAM` on the profile section itself instead.

It loads what it found in import mode, which clears every ServerRuleId, and Outlook 2003 raises the stream's stamp to at least 1100000. It then sets the "migrated" setting and marks the rules to be saved into the store's rules message.

Outlook 2010 and 2013 no longer migrate. When a store has no rules message, they start with an empty rule list and don't look for the `.RWZ` file or the profile section's stream. Outlook 2013 no longer contains the `.RWZ` file name at all, and neither do Outlook 2016–2024 and Microsoft 365.

How Outlook runs rules in Cached Exchange Mode is described in [Running §1.1](Running.md#11-cached-exchange-mode).

### 1.1 The ClientRules message

Outlook 2019–2024 and Microsoft 365 can keep a second hidden message next to the rules message. Its class is `IPM.RuleOrganizer.ClientRules`, its subject is also `Outlook Rules Organizer`, and it holds a rules stream in the same format.

Outlook uses it only when two Office feature flags are on. Outlook 2019's `OLMAPI32.DLL` defines them as:

* `Microsoft.Office.Outlook.RulesWizard.BatchedUpdate` (`RulesWizard.BatchedUpdate` for short), which is on by default;
* `Microsoft.Office.Outlook.RulesWizard.ReliableUpdate` (`RulesWizard.ReliableUpdate`), which is off by default.

Office's settings can change either.

* In Outlook 2019 and 2021 those settings are feature gates of Office's experimentation framework, looked up by the flag's name.
* The framework keeps its data in the registry under `HKEY_CURRENT_USER\Software\Microsoft\Office\16.0\Common` (for example `FeatureFlightMapping` and `ExperimentEcs`), and **[Inferred]** fills it from configuration that Office downloads from Microsoft.
* In Outlook 2019, until Office has set the framework up, every lookup returns the flag's default. No file in Office 2019 links to the step that sets it up, so **[Inferred]** Outlook 2019 gets the defaults unless something finds that step at run time; the code alone can't settle which.
* Which of its stores decides the two flags wasn't traced either ([Decompilation §12.2](Decompilation.md#122-the-clientrules-message)).

With the defaults, Outlook 2019 sends the same rules to the server as Outlook 2016, through a new routine that writes them in one batch ([Server rules §2.5](ServerRules.md#25-writing-the-rules-in-one-batch)), and doesn't use the `ClientRules` message. With both flags off, it works as Outlook 2016 does.

* **In Outlook 2021 both flags are on by default** (Office's settings can still turn them off). So by default Outlook 2021 works as described below: the `ClientRules` message is part of how it keeps its rules.
* **In Outlook 2024 they are always on**: its `OLMAPI32.DLL` no longer has their names, and answers their IDs with a gate that is always true.
* **Microsoft 365** (November 2026) is the same: its build numbers the two features differently, but answers them through the same always-true gate ([Decompilation §15.2](Decompilation.md#152-the-clientrules-message)).

With both flags on:

* **Writing to the server.** As before, Outlook doesn't send the rules the server can't hold: rules that don't apply to received messages and can't run on the server, in practice rules on sent messages. Unlike before, disabled rules go to the server too.
* **Saving.** Outlook also writes all its rules to the `ClientRules` message, exactly as it writes them to the rules message ([Rules §9.2](Rules.md#92-a-rules-own-version)). When a disabled rule has gone to the server, it deletes the `IPM.RuleOrganizer` message instead of saving it.
* **Loading.** If the store has no `IPM.RuleOrganizer` message, Outlook loads the `ClientRules` message. When it takes the server's rules after a conflict ([Server rules §6](ServerRules.md#6-client-and-server-rules-conflict)), it first loads the `ClientRules` message, keeping only the rules the server can't hold and clearing their ServerRuleIds, and then adds the server's rules. When the local rules win but there are none, it loads the `ClientRules` message.

**[Inferred]** So with these features on, the server's rules table becomes the main copy of every rule on received messages, and the `ClientRules` message keeps the rest.

## 2. Rules Outlook creates itself

Outlook creates some rules by itself: junk-mail rules and a Download Options rule (Outlook 2000 and 2002), a Net Folders rule (Outlook 98 and 2000) and a "Clear categories on mail" rule (Outlook 2007 and 2010). It marks most of them with bits of the rule's Flags field; [Rules §5.2](Rules.md#52-rule-flags) lists the flags and the elements each rule has.

### 2.1 By version

* **Outlook 98** keeps its junk filter as a hidden rule in memory, not in the file ([§2.3](#23-outlook-98s-junk-filter)). Outlook 98's and 2000's Net Folders feature adds a hidden rule named `#NET FOLDERS#`, with condition `0x00E7` and action `0x0141`, which Outlook finds again by its name ([Rules §7.3](Rules.md#73-conditions)).
* **Outlook 2000 and 2002** create the four rules listed in [Rules §5.2](Rules.md#52-rule-flags), and find them again by their flags.
* **Outlook 2003** replaces the junk-mail rules with its Junk E-mail Filter.
  * Every time it saves the rules, it first deletes each rule with Flags `0x08`, `0x10` or `0x20`, and each rule containing condition `0x00E9` ("from senders on my *Exception List*"), `0x00EB` ("suspected to be junk e-mail or from *Junk Senders*") or `0x00EC` ("containing adult content or from *Adult Content Senders*").
  * It keeps the Download Options rule (`0x40`), but at version 1100000 writes it with no element list ([Rules §5.5](Rules.md#55-rules-from-newer-versions)).
* **Outlook 2007** deletes the same junk-mail rules on every save and keeps the Download Options rule, writing its elements at 1200000. It also creates one new rule of its own, which it finds by its elements rather than by a flag ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)). It doesn't delete rules by name when it saves.
* **Outlook 2010** deletes the same junk-mail rules and keeps the Download Options rule. When it saves, it also deletes every rule whose name starts with `#NET`, which includes the `#NET FOLDERS#` rule.
* **Outlook 2013–2024** do the same as Outlook 2010.

### 2.2 The "Clear categories on mail" rule

Outlook 2007 and 2010 create this rule once, and record that they have done so in bit `0x1` of the header's ClearCategoriesRuleCreated field ([Rules §4.3](Rules.md#43-clearcategoriesrulecreated)).

**Outlook 2007** checks the bit and the registry value `AcceptCategories` after loading the rules:

* If `AcceptCategories` is `0` (the default) and the bit is clear, Outlook adds a rule named "Clear categories on mail (recommended)" with "assigned to any category" (`0x00F6`) and "clear message's categories" (`0x0152`), and VersionStamp 1200000. Outlook then sets the bit. It doesn't add the rule:
  * if WriterVersion is below 1000000;
  * if a rule with exactly those elements already exists;
  * if the store's 8-byte server version property (`0x66570014`) has a top word of `8` or more, which **[Inferred]** marks a server of Exchange 2007 or later.
* If the bit is already set, Outlook only raises an existing rule of that shape to VersionStamp 1200000.
* If `AcceptCategories` is non-zero and the bit is set, Outlook marks the rule deleted and clears the bit.

So a user who deletes the rule doesn't get it back, because the bit stays set. Outlook finds the rule by its elements (`0x0064`, `0x00F6` and `0x0152`), not by its name or Flags.

**Outlook 2010** does the same. It creates the same rule, still with VersionStamp 1200000, and sets, keeps or clears the bit in the same cases.

**Outlook 2013** still loads and saves the field, but no longer makes the rule: the registry value `AcceptCategories` and the rule's name are gone from it. Nothing in Outlook 2013 sets the bit, so it only keeps a `1` it finds. Outlook 2016–2024 are the same: they load and save the field, have no `AcceptCategories` value and don't make the rule. Microsoft 365 has no `AcceptCategories` value either.

### 2.3 Outlook 98's junk filter

Outlook 98 keeps its junk filter as a hidden rule that it builds in memory rather than saving. The rule has one "perform a custom action" element (`0x013F`), whose location is `4.0;<Office path>\outlas.dll;1;00000101001100` and whose name is `AntiSpam`.

`OUTLAS.DLL` is an Exchange client extension that exports `ScanMessage` and `HrGetAntiSpamList`. It turns its built-in keyword lists, one for junk and one for adult content, into MAPI restrictions:

* `SUBJECT` tests `PR_NORMALIZED_SUBJECT`, `BODY` tests `PR_BODY`, `HEADER` tests `PR_TRANSPORT_MESSAGE_HEADERS` and `FROM` tests `PR_SENDER_EMAIL_ADDRESS`.
* `BEGIN_AND` and `BEGIN_OR` tokens group the tests.

The file `filters.txt` on the CD describes the same lists in prose. The sender lists are the files `Junk Senders.txt`, `Adult Content Senders.txt` and `Exception List.txt`, which the user edits through `OUTLAS.DLL`'s dialogs.

## 3. Outlook 97's rules file

Outlook 97 keeps its rules in a file in the **Windows directory**, named after the profile: `<Windows directory>\<profile name>.RWZ`, for example `C:\WINDOWS\Outlook.RWZ` for the profile `Outlook`. The file holds Outlook 97's own copy, a G1 stream at version 970102 ([Rules §3.1](Rules.md#31-generations)). What follows was seen by running Outlook 97's Rules Wizard ([Decompilation §3.6](Decompilation.md#36-checked-by-running-it)).

**The file name.** Outlook 97 makes the profile name a safe file name first, in two steps:

1. If the name is a device name (`CON`, `AUX`, `COM1`–`COM4`, `LPT1`–`LPT4`, `PRN` or `NUL`, alone or followed by `:` or `::`), it replaces the name's last character with `_`. So `CON` gives `CO_.RWZ` and `LPT1:` gives `LPT1_.RWZ`. The test is case-sensitive: `nul` is kept as it is.
2. It replaces each `.`, `,`, `:`, `"`, `*`, `?`, `/`, `\`, `<`, `>` and `|` with a space. So the profile `Mr. Smith, Jr.` gives `Mr  Smith  Jr .RWZ`.

**Reading.** Outlook 97 reads the file. Only if it can't open it does Outlook 97 read the rules from the profile instead: the profile's rules property (`0x60030102`) of the profile section.

**The profile section first.** Before it reads the file, Outlook 97 opens its rules' profile section (`f86ed290-3a4a-11cf-b57e-524153480001`) without asking to change it.

* In a profile that has never saved rules, the section doesn't exist. Outlook 97 then starts with no rules and doesn't open the file, even when one is there.
* It makes the section the first time it saves rules. From then on the file is read.
* This was run on Windows Messaging's own MAPI.

**Saving.** Outlook 97 deletes the file and writes it again. It never writes the rules to the profile. If the file is read-only, Outlook 97 can neither delete it nor write it again, and says nothing: the file keeps the rules it had.

**A file it can't read.** Outlook 97 reads its own copy only at versions 960706 to 970102 ([Rules §3.2](Rules.md#32-identifying-the-format)). For any other version, and so for an exported file (G0) put in the file's place, and for a stream it can't read, it:

1. drops the rules it has read;
2. deletes the file;
3. sets the header fields back to `0`, except ServerUpdateMode, which becomes `2` (Automatically), and both Inbox Assistant fields, which become `1` ([Rules §4](Rules.md#4-rulesheader)), and sets its version to 970102;
4. if the profile has an Exchange mailbox, default store or not, shows the "Updating the server" dialog and takes its own rules off the server: the server rules whose provider is `RuleOrganizer` go, and other clients' rules stay ([Server rules §2](ServerRules.md#2-uploading-rules)); with no Exchange mailbox it skips this step;
5. shows "There was an error reading your rules:" followed by what went wrong:
   * "your rules contains an incorrect schema." for a version outside the range;
   * "has a bad format." for an element identifier it doesn't know, or an object tag that names a class entry that doesn't exist. The message has no file name, so it reads "There was an error reading your rules:   has a bad format.", with three spaces;
   * "Out of memory." for an object tag that names an object where a class should be;
   * "An attempt was made to access past its end." when it reads past the end of the stream, for example in a stream at a version before 970102 whose DocumentProperty records have MatchIfMissing.

It then goes on with no rules. OK in the Rules Wizard writes no file while nothing has changed. The next save after a change writes a file with those header fields and the rules made since.

A stream that simply ends early doesn't always get a message. Depending on where it ends, Outlook 97 refused it with one of these messages or with "contained an unexpected object.", accepted it, or failed without a message. Some reads past the end get nothing, and Outlook goes on with the values it already holds. A read of a 4-byte value that finds only 2 or 3 of its bytes gets no message either. Outlook builds the value from those bytes and the bytes before them in its read buffer, and every later 4-byte read gives the same value. A file cut after 6 bytes, the stamp and half of the next value, loaded with no rules and no message, and the next save wrote each of the eight header values after the stamp as `0x000E0000`: the 2 bytes `00 00` and the stamp's last 2 bytes, `0E 00`. The result depends only on the stream and where it ends: with other bytes left in memory, every length gave the same result.

