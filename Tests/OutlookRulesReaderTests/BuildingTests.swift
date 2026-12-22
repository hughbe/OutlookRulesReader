//
//  BuildingTests.swift
//
//
//  Created by Hugh Bellamy on 13/12/2026.
//

import DataStream
import Foundation
import MAPI
import WindowsDataTypes
import XCTest
@testable import OutlookRulesReader

/// Parameters made with the library's own initialisers, written in every format that can hold their element and read
/// back. These cover the code no sample reaches: the initialisers themselves, the ANSI strings of formats up to
/// Outlook 2000's for elements Outlook 97 doesn't have, and elements no sample has.
final class BuildingTests: XCTestCase {
    private static let versions: [OutlookRulesVersion] = [
        .outlook97, .outlook97Profile, .signatureZero, .outlook98, .outlook2000, .outlook2002, .outlook2003,
        .outlook2007, .outlook2010
    ]

    private func tag(_ bytes: [UInt8]) throws -> PropertyTag {
        var stream = DataStream(bytes)
        return try PropertyTag(dataStream: &stream)
    }

    /// Writes `parameter` in the format of `version`, checks the size the library gives for it, reads it back with its
    /// own type and checks that it writes back the same bytes. Returns what was read.
    @discardableResult
    private func roundTrip(_ parameter: RuleParameter, _ version: OutlookRulesVersion,
                           file: StaticString = #filePath, line: UInt = #line) throws -> RuleParameter {
        var output = OutputDataStream()
        parameter.write(to: &output, version: version)
        XCTAssertEqual(UInt32(output.data.count), parameter.dataSize(version: version), "\(version)", file: file, line: line)

        var input = DataStream(output.data)
        let read = try type(of: parameter).init(dataStream: &input, version: version)
        XCTAssertEqual(0, input.remainingCount, "\(version)", file: file, line: line)

        var again = OutputDataStream()
        read.write(to: &again, version: version)
        XCTAssertEqual(output.data, again.data, "\(version)", file: file, line: line)
        return read
    }

    func testEveryInitialiserRoundTripsInEveryFormatThatHoldsItsElement() throws {
        let short = try tag([0x02, 0x00, 0x01, 0x80])
        let long = try tag([0x03, 0x00, 0x02, 0x80])
        let text = try tag([0x1E, 0x00, 0x03, 0x80])
        let yesNo = try tag([0x0B, 0x00, 0x04, 0x80])
        let after = Date(timeIntervalSince1970: 852_076_800) // 1 January 1997
        let elements: [(RuleElementIdentifier, RuleParameter)] = [
            (.sizeInSpecificRangeCondition, SizeParameter(minimum: 5, maximum: 100)),
            (.relevanceInSpecificRangeCondition, RelevanceRangeParameter(maximum: 10)),
            (.deferDeliveryAction, DeferParameter(minutes: 30)),
            (.flagColorAction, FlagColorParameter(color: 6)),
            (.displayMessageInNewItemAlertWindowAction, MessageParameter(message: "Mail from Zoë")),
            (.replyUsingTemplateAction, TemplateParameter(path: "C:\\Templates\\Reply.oft")),
            (.playSoundAction, SoundParameter(path: "C:\\WINDOWS\\MEDIA\\ding.wav")),
            (.startApplicationAction, ApplicationParameter(path: "C:\\WINDOWS\\NOTEPAD.EXE")),
            (.performCustomActionAction, CustomActionParameter(location: "4.0;C:\\AdContac.DLL;1",
                                                               name: "AddSenderToContacts", options: "Contacts",
                                                               value: "Add Sender to Contacts")),
            (.usesFormCondition, FormTypeParameter(name: "Vacation Request", messageClass: "IPM.Note.Vacation")),
            (.exceptionListCondition, SendersListParameter(name: "Exception List")),
            (.addToRelevanceAction, RelevanceParameter(value: 3)),
            (.onThisComputerOnlyCondition, ProfileStampParameter(stamp: GUID(0x01020304, 0x0506, 0x0708, 0x090A, 0x0B0C0D0E0F10))),
            (.alertCondition, AlertParameter(name: "Stock alert")),
            (.alertCondition, AlertParameter(displayName: "Stock alert", identifier: "{12345678-ABCD}")),
            (.applyRetentionPolicyAction, RetentionPolicyParameter(policyId: GUID(0x56453412, 0x7867, 0x9089, 0x0112, 0x233445566778),
                                                                   name: "Delete after a year")),
            (.fromRSSFeedsWithSpecifiedTextInTitleCondition, StringParameter(value: "news")),
            (.assignToCategoryAction, CategoryParameter(categories: ["Work", "Home"])),
            (.markSensitivityAction, SensitivityParameter(sensitivity: .confidential)),
            (.flagAction, FlagParameter(action: "Follow up", days: 3)),
            (.flagForFollowUpAction, FlagForFollowUpParameter(action: "Call", followUp: .nextWeek)),
            (.throughSpecifiedAccountCondition, AccountParameter(accountName: "Work", accountStamp: "0001")),
            (.runScriptAction, ScriptParameter(name: "Project1.Module1.Run", function: "Run")),
            (.receivedInSpecificDateSpanCondition, TimeParameter(after: after)),
            (.receivedInSpecificDateSpanCondition, TimeParameter(before: after)),
            (.withSelectedPropertiesOfDocumentOrFormsCondition, FormParameter(forms: ["Vacation Request"], documentProperties: [
                DocumentProperty(field: "Title", propTag: text, matchType: .doesNotContain, stringValue: "draft"),
                DocumentProperty(field: "Pages", propTag: short, matchType: .isAtLeast, numberValue: -7),
                DocumentProperty(field: "Words", propTag: long, matchType: .isLessThan, numberValue: 70_000),
                DocumentProperty(field: "Done", propTag: yesNo, boolValue: true),
            ], classes: ["IPM.Note.Vacation"])),
        ]

        for (identifier, parameter) in elements {
            XCTAssertTrue(identifier.parameterType == type(of: parameter), "\(identifier)")
            let held = Self.versions.filter { identifier.isSupported(in: $0) }
            XCTAssertFalse(held.isEmpty, "\(identifier)")
            for version in held {
                try roundTrip(parameter, version)
            }
        }
    }

    /// A string parameter is ANSI in the formats up to Outlook 2000's and UTF-16 from Outlook 2002's (spec Rules §2.2),
    /// whether or not the element that has it is older: the parameter alone is written in each.
    func testStringParametersAreAnsiUpToOutlook2000() throws {
        for parameter in [StringParameter(value: "news") as RuleParameter, ApplicationParameter(path: "news"),
                          SendersListParameter(name: "news")] {
            for version in Self.versions {
                var output = OutputDataStream()
                parameter.write(to: &output, version: version)
                // Reserved, then a one-byte length and the characters: one byte each in ANSI, two in UTF-16.
                XCTAssertEqual(4 + 1 + 4 * (version >= .outlook2002 ? 2 : 1), output.data.count, "\(version)")
                try roundTrip(parameter, version)
            }
        }
    }

    /// Strings of 255 characters or more have the longer length prefixes (spec Rules §2.2), and the sizes the library
    /// gives count them. From 65534 characters the prefix is the 7-byte form: a Length16 of `0xFFFE` is MFC's Unicode
    /// marker.
    func testLongStringsCountTheirLengthPrefix() throws {
        for count in [254, 255, 0xFFFD, 0xFFFE, 0xFFFF, 70_000] {
            let message = String(repeating: "x", count: count)
            let prefix = count < 0xFF ? 1 : count < 0xFFFE ? 3 : 7
            for version in [OutlookRulesVersion.outlook98, .outlook2010] {
                let read = try roundTrip(MessageParameter(message: message), version) as! MessageParameter
                XCTAssertEqual(message, read.message)
                let width = version >= .outlook2002 ? 2 : 1
                XCTAssertEqual(UInt32(4 + prefix + count * width), MessageParameter(message: message).dataSize(version: version))
            }
        }
    }

    /// The whole file: an Outlook 2000 file with "start an application" keeps its path, and an Outlook 2010 file with
    /// "apply retention policy" its policy.
    func testElementsNoSampleHasRoundTripInAFile() throws {
        let start = Rule(eventFlags: .afterReceived, name: "Notepad", actions: [
            RuleElement(identifier: .startApplicationAction, parameter: ApplicationParameter(path: "C:\\WINDOWS\\NOTEPAD.EXE"))
        ])
        let policy = GUID(0x56453412, 0x7867, 0x9089, 0x0112, 0x233445566778)
        let retain = Rule(eventFlags: .afterReceived, name: "Keep", actions: [
            RuleElement(identifier: .applyRetentionPolicyAction, parameter: RetentionPolicyParameter(policyId: policy, name: "One year"))
        ])
        for (rule, version) in [(start, OutlookRulesVersion.outlook2000), (retain, .outlook2010)] {
            let data = OutlookRules(rules: [rule]).getData(version: version)
            let file = try OutlookRules(data: data)
            XCTAssertEqual(data, file.getData())
            XCTAssertEqual(rule.elements.last?.identifier, file.rules[0].elements.last?.identifier)
            XCTAssertEqual(rule.elements.last.map { $0.dataSize(version: version) },
                           file.rules[0].elements.last.map { $0.dataSize(version: version) })
        }
        let read = try OutlookRules(data: OutlookRules(rules: [retain]).getData(version: .outlook2010))
        let parameter = try XCTUnwrap(read.rules[0].elements.last?.parameter as? RetentionPolicyParameter)
        XCTAssertEqual(policy, parameter.policyId)
        XCTAssertEqual("One year", parameter.name)
    }

    /// A number test keeps its value where Outlook does: NumberValue1 for a 16-bit (`PT_I2`) property, NumberValue2
    /// for a 32-bit one, and zero in the other (spec FormParameter). Outlook 97's corpus file with "Pages is at least 5"
    /// on a `PT_LONG` field has NumberValue1 0 and NumberValue2 5.
    func testNumberPropertiesPutTheValueInTheFieldForTheirType() throws {
        let short = DocumentProperty(field: "Pages", propTag: try tag([0x02, 0x00, 0x01, 0x80]), matchType: .isAtLeast, numberValue: 5)
        XCTAssertEqual([5, 0], [short.numberValue1, short.numberValue2])
        let long = DocumentProperty(field: "Words", propTag: try tag([0x03, 0x00, 0x02, 0x80]), matchType: .isAtLeast, numberValue: 5)
        XCTAssertEqual([0, 5], [long.numberValue1, long.numberValue2])
        XCTAssertEqual(.isAtLeast, long.numberMatchType)
        XCTAssertEqual(0, long.rawStringMatchType)
        XCTAssertEqual("", long.stringValue)

        let text = DocumentProperty(field: "Title", propTag: try tag([0x1E, 0x00, 0x03, 0x80]), matchType: .isExactly, stringValue: "Plan")
        XCTAssertEqual(.isExactly, text.stringMatchType)
        XCTAssertEqual("Plan", text.stringValue)
        XCTAssertEqual([0, 0], [text.numberValue1, text.numberValue2])
        XCTAssertEqual(0x8003001E, text.rawPropTag)
    }

    /// Setters change the stored value only when the meaning changes, so a file read and changed back writes the same
    /// bytes, and setting nil on an enumeration leaves the stored value.
    func testSetters() throws {
        var sensitivity = SensitivityParameter(sensitivity: .personal)
        sensitivity.sensitivity = .private
        XCTAssertEqual(2, sensitivity.rawSensitivity)
        sensitivity.sensitivity = nil
        XCTAssertEqual(2, sensitivity.rawSensitivity)

        var followUp = FlagForFollowUpParameter(action: "Call", followUp: .today)
        followUp.followUp = .thisMonth
        XCTAssertEqual(FollowUp.thisMonth.rawValue, followUp.rawFollowUp)
        followUp.followUp = nil
        XCTAssertEqual(FollowUp.thisMonth.rawValue, followUp.rawFollowUp)

        var categories = CategoryParameter(categories: ["Work"])
        categories.categories = ["A", "B"]
        XCTAssertEqual("A;B", categories.rawCategories)

        var flag = FlagParameter(action: "Follow up")
        flag.rawIsCondition = 7
        flag.isCondition = true
        XCTAssertEqual(7, flag.rawIsCondition)
        flag.isCondition = false
        XCTAssertEqual(0, flag.rawIsCondition)

        var address = AddressParameter(values: [])
        address.rawIsCc = 9
        address.isCc = true
        XCTAssertEqual(9, address.rawIsCc)
        address.isCc = false
        XCTAssertEqual(0, address.rawIsCc)

        var time = TimeParameter()
        time.hasAfter = true
        time.hasBefore = true
        XCTAssertTrue(time.hasAfter && time.hasBefore)
        time.hasAfter = false
        XCTAssertFalse(time.hasAfter)

        let alert = AlertParameter(displayName: "Stock\u{1}alert", identifier: "{1}")
        XCTAssertEqual("Stock\u{1}alert", alert.displayName)
        XCTAssertEqual("{1}", alert.identifier)
        XCTAssertNil(AlertParameter(name: "Plain").identifier)
        XCTAssertEqual("Plain", AlertParameter(name: "Plain").displayName)

        let element = RuleElement(identifier: .deferDeliveryAction, parameter: DeferParameter(minutes: 1))
        XCTAssertEqual(element.dataSize(version: .outlook2010), element.dataSize)
    }
}
