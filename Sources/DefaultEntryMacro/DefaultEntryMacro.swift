//
//  DefaultEntryMacro.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/6/26.
//

import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

/// A macro to generate getter/setter for a value in `UserDefaults`, intended for use with the `@UserDefault` property wrapper.
///
/// > Important: The default value, if specified, is not automatically stored. Instead, it is only used as a fallback when there isn't a stored value.
///
/// ## Usage
///
/// The following example:
///
/// ```swift
/// extension UserDefaults {
///     @DefaultEntry("defaultValue")
///     var exampleWithDefault: String
///
///     @DefaultEntry<String>
///     var exampleWithoutDefault: String?
///
///     @DefaultEntry(123)
///     var exampleIntWithDefault: Int
///
///     @DefaultEntry<Int>(prefixedWith: "customPrefix_")
///     var exampleIntWithoutDefault: Int?
/// }
/// ```
///
/// would result in the following output:
///
/// ```swift
/// extension UserDefaults {
///     @DefaultEntry("defaultValue")
///     var exampleWithDefault: String {
///         get { String(withKey: "key_exampleWithDefault", in: self) ?? "defaultValue" }
///         set { newValue.store(in: self, withKey: "key_exampleWithDefault") }
///     }
///
///     @DefaultEntry<String>
///     var exampleWithoutDefault: String? {
///         get { String(withKey: "key_exampleWithoutDefault", in: self) }
///         set { newValue.store(in: self, withKey: "key_exampleWithoutDefault") }
///     }
///
///     @DefaultEntry(123)
///     var exampleIntWithDefault: Int {
///         get { Int(withKey: "key_exampleIntWithDefault", in: self) ?? "defaultValue" }
///         set { newValue.store(in: self, withKey: "key_exampleValue") }
///     }
///
///     @DefaultEntry<Int>(prefixedWith: "customPrefix_")
///     var exampleIntWithoutDefault: Int? {
///         get { Int(withKey: "customPrefix_exampleIntWithoutDefault", in: self) }
///         set { newValue.store(in: self, withKey: "customPrefix_exampleIntWithoutDefault") }
///     }
/// }
/// ```
public struct DefaultEntryMacro: AccessorMacro {
#warning("TODO: replace throwings with diagnostics??")
    
    public static func expansion(
        of node: AttributeSyntax,
        providingAccessorsOf declaration: some DeclSyntaxProtocol,
        in context: some MacroExpansionContext
    ) throws -> [AccessorDeclSyntax] {
        // Get list of attribute params
        let paramList = node.arguments
            .flatMap { $0.as(LabeledExprListSyntax.self) }
        
        let keyPrefixExpr = getArgumentValue(forLabel: "prefixedWith", fromArgs: paramList)
            .flatMap { $0.as(StringLiteralExprSyntax.self) }
        ?? .init(content: "key_")
        
        // Get default value from attribute, if present
        let defaultValueExpr = getArgumentValue(forLabel: "default", fromArgs: paramList)
        
        // Ensure macro is attached to property in UserDefaults extension
        guard let wrappingNode = context.lexicalContext.first(where: { $0.is(ExtensionDeclSyntax.self) }),
              let extensionNode = wrappingNode.as(ExtensionDeclSyntax.self),
              let parentNodeIdentifierType = extensionNode.extendedType.as(IdentifierTypeSyntax.self),
              parentNodeIdentifierType.name.text == "UserDefaults" else {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.mustBeInUserDefaultsExtension
                )
            )
            return []
        }
        
        // Get info from property declaration
        guard let propertyDecl = declaration.as(VariableDeclSyntax.self) else {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.mustBeAttachedToProperty,
                )
            )
            return []
        }
        
        // Ensure macro is attached to an instance property (not static)
        guard !propertyDecl.modifiers.contains(where: { $0.name.text == "static" }) else {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.mustNotBeAttachedToStaticProperty
                )
            )
            return []
        }
        
        // Find property name
        guard let propertyName = propertyDecl.bindings.first?.pattern.as(IdentifierPatternSyntax.self) else {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.couldNotFindPropertyName,
                )
            )
            return []
        }
        
        // Find property type
        guard let propertyTypeSyntax = propertyDecl.bindings.first?.typeAnnotation?.type else {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.couldNotFindPropertyType,
                )
            )
            return []
        }
        
        let isOptional = propertyTypeSyntax.is(OptionalTypeSyntax.self)
        let typeName: TypeSyntax
        if let optionalType = propertyTypeSyntax.as(OptionalTypeSyntax.self) {
            typeName = optionalType.wrappedType
        }
        else {
            typeName = propertyTypeSyntax
        }
        
        // If there is a defaultValueExpr and the type is optional, throw error
        if defaultValueExpr != nil && isOptional {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.optionalPropertyMustNotHaveDefaultValue,
                )
            )
            return []
        }
        
        // If there is no defaultValueExpr and the type is not optional, throw error
        if defaultValueExpr == nil && !isOptional {
            context.diagnose(
                .init(
                    node: node,
                    message: DefaultEntryDiagnostics.nonOptionalPropertyRequiresDefaultValue,
                )
            )
            return []
        }
        
        // Create key
        let keyName = ExprSyntax("\(keyPrefixExpr.segments)\(propertyName)")
        
        return [
            try AccessorDeclSyntax("get") {
                if let defaultValueExpr,
                   !isOptional {
                    CodeBlockItemSyntax("\(typeName)(withKey: \"\(keyName)\", in: self) ?? \(defaultValueExpr)")
                } else {
                    CodeBlockItemSyntax("\(typeName)(withKey: \"\(keyName)\", in: self)")
                }
            },
            try AccessorDeclSyntax("set") {
                CodeBlockItemSyntax("newValue.store(in: self, withKey: \"\(keyName)\")")
            },
        ]
    }
    
    private static func getArgumentValue(
        forLabel labelName: String,
        fromArgs arguments: LabeledExprListSyntax?
    ) -> ExprSyntax? {
        arguments
            .flatMap { args in args.first(where: { $0.label?.text == labelName }) }
            .map(\.expression)
    }
}
