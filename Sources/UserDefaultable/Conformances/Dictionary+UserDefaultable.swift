//
//  Dictionary+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Dictionary: UserDefaultable where Key == String, Value: UserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.dictionary(forKey: key) as? Self else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}
