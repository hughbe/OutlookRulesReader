//
//  FormParameter.swift
//
//
//  Created by Hugh Bellamy on 29/07/2020.
//

import DataStream
import Foundation
import MAPI

public struct FormParameter: RuleParameter {
    public var reserved: UInt32 = 0
    public var forms: [String]
    public var documentProperties: [DocumentProperty]
    public var classes: [String]
    
    public init(forms: [String], documentProperties: [DocumentProperty], classes: [String]) {
        self.forms = forms
        self.documentProperties = documentProperties
        self.classes = classes
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Reserved (4 bytes)
        self.reserved = try dataStream.read(endianess: .littleEndian)

        /// Forms (variable)
        let forms: String
        if version >= .outlook2002 {
            forms = try UTF16String(dataStream: &dataStream).value
        } else {
            forms = try ASCIIString(dataStream: &dataStream, version: version).value
        }
        
        self.forms = forms.count == 0 ? [] : forms.components(separatedBy: ";")
        
        /// Number of Document Properties (2 or 6 bytes)
        let numberOfDocumentProperties = try ArchiveCount.read(from: &dataStream)
        
        /// Document Properties (variable)
        var documentProperties: [DocumentProperty] = []
        /// The count comes from the file, so don't reserve more than it could hold.
        documentProperties.reserveCapacity(min(Int(numberOfDocumentProperties), dataStream.remainingCount))
        for _ in 0..<numberOfDocumentProperties {
            let documentProperty = try DocumentProperty(dataStream: &dataStream, version: version)
            documentProperties.append(documentProperty)
        }
        
        self.documentProperties = documentProperties
        
        /// Number of Classes (4 bytes)
        let numberOfClasses: UInt32 = try dataStream.read(endianess: .littleEndian)
        
        /// Classes (variable)
        var classes: [String] = []
        /// The count comes from the file, so don't reserve more than it could hold: every class is at least 1 byte.
        classes.reserveCapacity(min(Int(numberOfClasses), dataStream.remainingCount))
        for _ in 0..<numberOfClasses {
            /// Message (variable)
            classes.append(try ASCIIString(dataStream: &dataStream, version: version).value)
        }
        
        self.classes = classes
    }
    
    public func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion) {
        /// Reserved (4 bytes)
        dataStream.write(reserved, endianess: .littleEndian)

        /// Forms (variable)
        let formsValue = forms.joined(separator: ";")
        if version >= .outlook2002 {
            UTF16String(value: formsValue).write(to: &dataStream)
        } else {
            ASCIIString(value: formsValue).write(to: &dataStream, version: version)
        }
        
        /// Number of Document Properties (2 or 6 bytes)
        ArchiveCount.write(UInt32(documentProperties.count), to: &dataStream)
        
        /// Document Properties (variable)
        for documentProperty in documentProperties {
            documentProperty.write(to: &dataStream, version: version)
        }
        
        /// Number of Classes (4 bytes)
        dataStream.write(UInt32(classes.count), endianess: .littleEndian)
        
        /// Classes (variable)
        for `class` in classes {
            ASCIIString(value: `class`).write(to: &dataStream, version: version)
        }
    }
}
