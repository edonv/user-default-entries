//
//  DefaultEntryDiagnostics.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/7/26.
//

import Foundation
import SwiftDiagnostics

enum DefaultEntryDiagnostics: String, DiagnosticMessage {
    case mustBeInUserDefaultsExtension
    case mustBeAttachedToProperty
    case mustNotBeAttachedToStaticProperty
    case couldNotFindPropertyName
    case couldNotFindPropertyType
    
    case optionalPropertyMustNotHaveDefaultValue
    case nonOptionalPropertyRequiresDefaultValue
    
    var message: String {
        switch self {
        case .mustBeInUserDefaultsExtension:
            "`@DefaultEntry` macro must be used in an extension of `UserDefaults`."
        case .mustBeAttachedToProperty:
            "`@DefaultEntry` macro must be attached to a property."
        case .mustNotBeAttachedToStaticProperty:
            "`@DefaultEntry` macro cannot be attached to a static property."
        case .couldNotFindPropertyName:
            "Could not find name of attached property."
        case .couldNotFindPropertyType:
            "Could not find type of attached property."
            
        case .optionalPropertyMustNotHaveDefaultValue:
            "If property type is optional, the attribute must not have `defaultValue` specified."
        case .nonOptionalPropertyRequiresDefaultValue:
            "If property type is not optional, the attribute must have a `defaultValue` specified."
        }
    }
    
    var diagnosticID: MessageID {
        .init(domain: "DefaultEntryMacro", id: rawValue)
    }
    
    var severity: DiagnosticSeverity { .error }
    var category: DiagnosticCategory? { nil }
}

struct DefaultEntryOtherIssueDiagnostic: DiagnosticMessage {
    let message: String
    
    var diagnosticID: MessageID {
        .init(domain: "DefaultEntryMacro", id: "DefaultEntryOtherIssueDiagnostic")
    }
    
    var severity: DiagnosticSeverity { .error }
    
    var category: DiagnosticCategory? { nil }

}
