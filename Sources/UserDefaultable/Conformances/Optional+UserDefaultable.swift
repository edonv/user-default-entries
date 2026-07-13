//
//  Optional+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/7/26.
//

import Foundation

// MARK: - Wrapped: BaseUserDefaultable

extension Optional: BaseUserDefaultable where Wrapped: BaseUserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        self = Wrapped(withKey: key, in: userDefaults)
    }
    
    /// Store the current instance's value in the provided `UserDefaults` store with the provided key.
    ///
    /// If the instance's value is `nil`, the provided key's value is removed from the provided `UserDefaults` store.
    ///
    /// There should not be a need to call this directly as long as the `DefaultEntry` macro is being used.
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        switch self {
        case .some(let value):
            value.store(in: userDefaults, withKey: key)
        case .none:
            userDefaults.set(nil, forKey: key)
        }
    }
}

// MARK: - Wrapped: UserDefaultable

extension Optional: UserDefaultable where Wrapped: UserDefaultable {
    public typealias BaseType = Wrapped?
    
    public init?(storableValue: BaseType) {
        self = storableValue
    }
    
    public var storableValue: Wrapped? {
        self
    }
}
