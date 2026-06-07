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
    
    // https://pretzlav.com/blog/2025/02/16/nsobject-observe/
    private var observer: NSKeyValueObservation!
    
    public init(
        _ keyPath: ReferenceWritableKeyPath<UserDefaults, Value>,
        store: UserDefaults? = nil
    ) {
        self.keyPath = keyPath
        self.store = store ?? .standard
        self._value = .init(initialValue: (store ?? .standard)[keyPath: keyPath])
        
        // use KVO to update value
        self.observer = self.store.observe(keyPath, options: [.initial, .new], changeHandler: observerCallback)
    }
    
    @Sendable
    private func observerCallback(defaults: UserDefaults, change: NSKeyValueObservedChange<Value>) {
        guard change.kind == .setting else { return }
        self.value = defaults[keyPath: keyPath]
    }
}
