//
//  NSNumber+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension NSNumber: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Self? {
        userDefaults.object(forKey: key) as? Self
    }
    
    public static func setValue(_ newValue: NSNumber, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
