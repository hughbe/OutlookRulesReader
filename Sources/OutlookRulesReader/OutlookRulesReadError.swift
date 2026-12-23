//
//  OutlookRulesReadError.swift
//  
//
//  Created by Hugh Bellamy on 28/07/2020.
//

/// An error reading a rules stream. Running out of data throws `DataStreamError.noSpace` instead.
public enum OutlookRulesReadError: Error, Equatable {
    /// In an Outlook 97 stream, the class descriptor before the first rule element names a class other than
    /// `CRuleElement` (spec §2.5). Outlook 2000 and later take any name in their own formats, and so does this library.
    case unknownRuleClass(ruleClass: String)
    /// In an Outlook 97 stream, a rule element is preceded by an object tag other than `0xFFFF` or `0x8001`
    /// (spec §2.5). In later formats any other tag means the same as `0x8001`.
    case invalidObjectTag(tag: UInt16)
    /// In an Outlook 97 stream, the `CRuleElement` class descriptor appears more than once, or an element refers to it before it appears
    /// (spec §2.5).
    case invalidClassDeclaration
    /// In an Outlook 97 stream, the `CRuleElement` class descriptor has a schema other than 0, which Outlook 97 refuses
    /// (spec §2.5).
    case incorrectSchema(schema: UInt16)
    /// A rule element has an identifier that no version of Outlook defines (spec §7).
    case unknownElement(identifier: UInt32)
    /// A rule element that takes no parameters declares one (spec §7).
    case unexpectedParameter(element: RuleElementIdentifier)
    /// A rule's "apply this rule" (0x0190) element has no event parameter.
    case missingEventFlags
    /// No longer thrown. A rule whose elements can be read is read whatever its DataSize says, as Outlook reads it
    /// (spec §5.5).
    @available(*, deprecated, message: "A wrong DataSize is no longer an error")
    case dataSizeMismatch(dataSize: UInt32, actualSize: Int)
    /// A length, count or offset in the stream points past the data it describes.
    case lengthOutOfRange
    /// A UTF-16 string contains an unpaired surrogate.
    case invalidString
    /// An address holds a MAPI property of a type this library can't read (spec §8.4).
    case unsupportedPropertyType(type: UInt16)
}
