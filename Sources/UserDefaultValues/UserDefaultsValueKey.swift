//
//  UserDefaultsValueKey.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation
import UserDefaultable

/// A key for accessing values from [`UserDefaults`](https://developer.apple.com/documentation/foundation/userdefaults).
///
/// If the associated `Value` is an optional type and ``defaultValue`` is not defined explicitly, its default `defaultValue` will be `nil`.
public protocol UserDefaultsValueKey: Hashable {
    /// The associated type representing the type of the `UserDefaults` key's value.
    associatedtype Value: UserDefaultable
    
    /// The default value for the `UserDefaults` key.
    static var defaultValue: Self.Value { get }
    /// The key name for the value in `UserDefaults`.
    static var keyName: String { get }
}

extension UserDefaultsValueKey where Value: ExpressibleByNilLiteral {
    static var defaultValue: Value { nil }
}
