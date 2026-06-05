//
//  Int+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Int: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Int? {
        guard let nsNumber = userDefaults.object(forKey: key) as? NSNumber else { return nil }
        return Int(exactly: nsNumber)
    }
    
    public static func setValue(_ newValue: Int, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
