//
//  Date+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Date: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Date? {
        userDefaults.object(forKey: key) as? Date
    }
    
    public static func setValue(_ newValue: Date, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
