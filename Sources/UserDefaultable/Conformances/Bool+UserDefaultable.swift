//
//  Bool+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Bool: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Bool? {
        guard let nsNumber = userDefaults.object(forKey: key) as? NSNumber else { return nil }
        return Bool(exactly: nsNumber)
    }
    
    public static func setValue(_ newValue: Bool, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
