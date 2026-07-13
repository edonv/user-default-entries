//
//  Dictionary+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Dictionary: BaseUserDefaultable where Key == String, Value: BaseUserDefaultable {
    public typealias BaseType = [String: Value.BaseType]
    
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.dictionary(forKey: key) as? BaseType else { return nil }
        self.init(storableValue: value)
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(storableValue, forKey: key)
    }
    
    public init?(storableValue: BaseType) {
        let value = storableValue.compactMapValues(Value.init(storableValue:))
        guard value.count == storableValue.count else { return nil }
        self = value
    }
    
    public var storableValue: BaseType {
        self.mapValues(\.storableValue)
    }
}
