//
//  UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

/// A type that, when conformed to, supports serialization in `UserDefaults`.
///
/// Add conformance of this protocol to any custom types to add support for serialization in `UserDefaults`. If the custom type also conforms to `RawRepresentable` or `Codable`, conformance is already synthesized.
///
/// Associated type `BaseType` **must not be itself**, but rather a type natively supported by `UserDefaults`.
public protocol UserDefaultable: BaseUserDefaultable {
    associatedtype BaseType: BaseUserDefaultable
    
    /// Attempt to initialize a `UserDefaultable` value from the provided `Base` value.
    init?(storableValue: BaseType)
    
    /// A `Base`-type value to store in `UserDefaults`.
    var storableValue: BaseType { get }
}

extension UserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = BaseType(withKey: key, in: userDefaults) else { return nil }
        self.init(storableValue: value)
    }

    public func store(in userDefaults: UserDefaults, withKey key: String) {
        self.storableValue.store(in: userDefaults, withKey: key)
    }
}
