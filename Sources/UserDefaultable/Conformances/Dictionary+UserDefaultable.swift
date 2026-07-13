//
//  Dictionary+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

// MARK: - Value: BaseUserDefaultable

extension Dictionary: BaseUserDefaultable where Key == String, Value: BaseUserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.dictionary(forKey: key) as? Self else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}

// MARK: - Value: UserDefaultable

extension Dictionary: UserDefaultable where Key == String, Value: UserDefaultable {
    public typealias BaseType = [Key: Value.BaseType]
    
    public init?(storableValue: BaseType) {
        let value = storableValue.compactMapValues(Value.init(storableValue:))
        guard value.count == storableValue.count else { return nil }
        self = value
    }
    
    public var storableValue: BaseType {
        self.mapValues(\.storableValue)
    }
}
