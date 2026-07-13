//
//  UserDefault.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/6/26.
//

import SwiftUI
import UserDefaultable

@propertyWrapper
public struct UserDefault<Value: BaseUserDefaultable>: DynamicProperty, @unchecked Sendable {
    @State
    private var state: Value
    
    public var wrappedValue: Value {
        get { state }
        nonmutating set {
            store[keyPath: keyPath] = newValue
            state = newValue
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
        self._state = .init(initialValue: (store ?? .standard)[keyPath: keyPath])
    }
}
