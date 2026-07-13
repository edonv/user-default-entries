//
//  Array+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

// MARK: - Element: BaseUserDefaultable

extension Array: BaseUserDefaultable where Element: BaseUserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.array(forKey: key) as? Self else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}

// MARK: - Element: UserDefaultable

extension Array: UserDefaultable where Element: UserDefaultable {
    public typealias BaseType = [Element.BaseType]
    
    public init?(storableValue: BaseType) {
        let value = storableValue.compactMap(Element.init(storableValue:))
        guard value.count == storableValue.count else { return nil }
        self = value
    }
    
    public var storableValue: BaseType {
        self.map(\.storableValue)
    }
}
