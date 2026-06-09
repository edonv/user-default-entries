//
//  DefaultEntry.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/6/26.
//

import Foundation
import UserDefaultable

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
///
/// - Parameters:
///   - prefix: An optional string to prepend onto the `UserDefaults` key. Defaults to `"key_"`.
///   - defaultValue: A value to fallback on if there isn't already a value in `UserDefaults`. Must be provided if the attached property type is optional. Otherwise, it must omitted.
@attached(accessor)
public macro DefaultEntry<T: UserDefaultable>(
    prefixedWith prefix: String = "key_",
    default defaultValue: T? = nil
) = #externalMacro(module: "DefaultEntryMacro", type: "DefaultEntryMacro")
