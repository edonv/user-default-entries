//
//  BaseUserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 7/13/26.
//

import Foundation

/// A *core* type that, when conformed to, supports native serialization in `UserDefaults`.
///
/// Though you should not need to add conformance of this protocol to anything manually, you may add it to any types natively supported by `UserDefaults` that haven't been already been given conformance by this library (i.e. extra integer types).
///
/// Do not add conformance of this protocol to any custom types. Use ``UserDefaultable`` instead.
public protocol BaseUserDefaultable: Sendable, Hashable {
    associatedtype BaseType: BaseUserDefaultable
    
    /// Attempt to initialize a `BaseUserDefaultable` value from the provided `UserDefaults` store with the provided key.
    ///
    /// There should not be a need to call this directly as long as the `DefaultEntry` macro is being used.
    ///
    /// This initializer should only be defined on types that conform directly to `BaseUserDefaultable`. For types conforming to `UserDefaultable`, add definition of ``init(storableValue:)``.
    init?(withKey key: String, in userDefaults: UserDefaults)
    
    /// Store the current instance's value in the provided `UserDefaults` store with the provided key.
    ///
    /// There should not be a need to call this directly as long as the `DefaultEntry` macro is being used.
    ///
    /// This function should only be defined on types that conform directly to `BaseUserDefaultable`. For types conforming to `UserDefaultable`, add definition of ``storableValue``.
    func store(in userDefaults: UserDefaults, withKey key: String)
    
    /// Attempt to initialize a `UserDefaultable` value from the provided `Base` value.
    ///
    /// This initializer should only be defined on types that conform to ``UserDefaultable``. For types conforming to `BaseUserDefaultable`, add definition of ``init(withKey:in:)``.
    init?(storableValue: BaseType)
    
    /// A `Base`-type value to store in `UserDefaults`.
    ///
    /// This property should only be defined on types that conform to ``UserDefaultable``. For types conforming to `BaseUserDefaultable`, add definition of ``store(in:withKey:)``.
    var storableValue: BaseType { get }
}

extension BaseUserDefaultable {
    public init?(storableValue: Self) {
        self = storableValue
    }
    
    public var storableValue: Self { self }
}
