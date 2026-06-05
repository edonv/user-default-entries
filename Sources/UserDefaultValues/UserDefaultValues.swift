//
//  UserDefaultValues.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

/// An intermediate and type-safe means for storing and retreiving values from [`UserDefaults`](https://developer.apple.com/documentation/foundation/userdefaults).
public struct UserDefaultValues {
    /// The user defaults store to read and write to.
    public subscript<K: UserDefaultsValueKey>(_ key: K, in userDefaults: UserDefaults? = nil) -> K.Value {
        get {
            K.Value.init(withKey: K.keyName, in: userDefaults ?? .standard) ?? K.defaultValue
        } nonmutating set {
            newValue.store(in: userDefaults ?? .standard, withKey: K.keyName)
        }
    }
}
