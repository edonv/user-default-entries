//
//  UserDefault.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/6/26.
//

import SwiftUI
import UserDefaultable

@propertyWrapper
public struct UserDefault<Value: UserDefaultable>: DynamicProperty, @unchecked Sendable {
    @State
    private var value: Value
    
    public var wrappedValue: Value {
        get { value }
        nonmutating set {
            store[keyPath: keyPath] = newValue
            value = newValue
        }
    }
    
    private let keyPath: ReferenceWritableKeyPath<UserDefaults, Value>
    private let store: UserDefaults
    
    public var projectedValue: Binding<Value> {
        .init {
            wrappedValue
        } set: { newValue in
            wrappedValue = newValue
        }
    }
    
    public init(
        _ keyPath: ReferenceWritableKeyPath<UserDefaults, Value>,
        store: UserDefaults? = nil
    ) {
        self.keyPath = keyPath
        self.store = store ?? .standard
        self._value = .init(initialValue: (store ?? .standard)[keyPath: keyPath])
    }
}
