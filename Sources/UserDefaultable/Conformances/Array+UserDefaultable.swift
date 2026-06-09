//
//  Array+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Array: UserDefaultable where Element: UserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.array(forKey: key) as? Self else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}
