//
//  UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

/// A type that, when conformed to, supports serialization in `UserDefaults`.
///
/// Do not add conformance of this protocol to any custom types unless the custom type conforms to `RawRepresentable` or `Codable`.
public protocol UserDefaultable: Sendable, Hashable {
    /// Attempt to initialize a `UserDefaultable` value from the provided `UserDefaults` store with the provided key.
    ///
    /// There should not be a need to call this directly as long as the `DefaultEntry` macro is being used.
    init?(withKey key: String, in userDefaults: UserDefaults)
    
    /// Store the current instance's value in the provided `UserDefaults` store with the provided key.
    ///
    /// There should not be a need to call this directly as long as the `DefaultEntry` macro is being used.
    func store(in userDefaults: UserDefaults, withKey key: String)
}
