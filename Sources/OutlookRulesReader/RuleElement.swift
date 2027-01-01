//
//  RuleElement.swift
//
//
//  Created by Hugh Bellamy on 11/08/2020.
//

import DataStream

public struct RuleElement: CustomDebugStringConvertible {
    /// The number of bytes the element occupies when written in the Unicode (Outlook 2002 and later) format.
    /// Use `dataSize(version:)` for other formats.
    public var dataSize: UInt32 {
        dataSize(version: .outlook2010)
    }

    /// The number of bytes the element occupies when written in the format of the given version.
    public func dataSize(version: OutlookRulesVersion) -> UInt32 {
        8 + parameters.reduce(0, { $0 + $1.dataSize(version: version) })
    }
    
    public var identifier: RuleElementIdentifier
    public var parameters: [RuleParameter]
    
    public var parameter: RuleParameter? {
        parameters.first
    }

    /// Whether the element needs a value but has none, such as a move with no folder. Outlook can crash when it uploads
    /// or runs a rule with such an element (spec OutlookBugs §24 and §73).
    public var lacksValue: Bool {
        /// "From any RSS Feed" can hold a parameter, but Outlook normally writes it without one.
        guard let type = identifier.parameterType, type != ReservedParameter.self else {
            return false
        }

        return parameters.isEmpty
    }

    public init(identifier: RuleElementIdentifier, parameter: RuleParameter) {
        self.init(identifier: identifier, parameters: [parameter])
    }
    
    public init(identifier: RuleElementIdentifier, parameters: [RuleParameter] = []) {
        /// Identifier (4 bytes)
        self.identifier = identifier
        
        /// Parameters (variable)
        self.parameters = parameters
    }
    
    public init(dataStream: inout DataStream, version: OutlookRulesVersion) throws {
        /// Identifier (4 bytes)
        let identifierRaw: UInt32 = try dataStream.read(endianess: .littleEndian)
        guard let identifier = RuleElementIdentifier(rawValue: identifierRaw) else {
            throw OutlookRulesReadError.unknownElement(identifier: identifierRaw)
        }
        
        self.identifier = identifier
        
        /// Number of Parameters (4 bytes). Outlook 97 reads any non-zero value as "has a parameter", and reads one, so the
        /// formats only it reads and writes (its exports and its own copy) are read the same way (spec §5.3).
        let storedNumberOfParameters: UInt32 = try dataStream.read(endianess: .littleEndian)
        let outlook97 = version == .outlook97 || version == .outlook97Profile
        let numberOfParameters: UInt32 = outlook97 ? min(storedNumberOfParameters, 1) : storedNumberOfParameters
        
        /// Parameters (variable)
        var parameters: [RuleParameter] = []
        /// The count comes from the file, so don't reserve more than it could hold: every parameter is at least 4 bytes.
        parameters.reserveCapacity(min(Int(numberOfParameters), dataStream.remainingCount / 4))
        for _ in 0..<numberOfParameters {
            /// Outlook 97 reads its plain String parameter for an element that takes none (spec §5.3).
            guard let parameterType = identifier.parameterType ?? (outlook97 ? StringParameter.self : nil) else {
                throw OutlookRulesReadError.unexpectedParameter(element: identifier)
            }

            parameters.append(try parameterType.init(dataStream: &dataStream, version: version))
        }
        
        self.parameters = parameters
    }
    
    /// `firstParameterOnly` writes at most the first parameter, for the formats of Outlook 97 and 98, which read only
    /// one (spec §5.3).
    func write(to dataStream: inout OutputDataStream, version: OutlookRulesVersion, firstParameterOnly: Bool = false) {
        let parameters = firstParameterOnly ? Array(self.parameters.prefix(1)) : self.parameters

        /// Identifier (4 bytes)
        dataStream.write(identifier.rawValue, endianess: .littleEndian)
        
        /// Number of Parameters (4 bytes)
        dataStream.write(UInt32(parameters.count), endianess: .littleEndian)
        
        /// Data (variable)
        for parameter in parameters {
            parameter.write(to: &dataStream, version: version)
        }
    }

    /// The element's identifier and parameters, such as `fromCondition: AddressParameter(...)`.
    public var debugDescription: String {
        guard !parameters.isEmpty else {
            return "\(identifier)"
        }

        return "\(identifier): " + parameters.map { "\($0)" }.joined(separator: ", ")
    }
}
