//
//  Array+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Array: UserDefaultable where Element: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Self? {
        userDefaults.array(forKey: key) as? Self
    }
    
    public static func setValue(_ newValue: Self, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
