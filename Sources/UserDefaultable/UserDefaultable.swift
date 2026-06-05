//
//  UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

/// A type that, when conformed to, supports serialization in `UserDefaults`.
///
/// Do not add conformance of this protocol to any custom types unless the custom type conforms to `RawRepresentable` or `Codable`.
public protocol UserDefaultable: Sendable, Hashable {
    static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Self?
    static func setValue(_ newValue: Self, forKey key: String, in userDefaults: UserDefaults)
}
