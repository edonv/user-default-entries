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
/// Associated type `BaseType` **must not be itself**, but rather a type natively supported by `UserDefaults` (that conforms to ``BaseUserDefaultable`` where its `BaseType` is itself).
public protocol UserDefaultable: BaseUserDefaultable {}

extension UserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = BaseType(withKey: key, in: userDefaults) else { return nil }
        self.init(storableValue: value)
    }

    public func store(in userDefaults: UserDefaults, withKey key: String) {
        self.storableValue.store(in: userDefaults, withKey: key)
    }
}
