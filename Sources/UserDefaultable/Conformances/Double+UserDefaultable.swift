//
//  Double+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Double: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Double? {
        guard let nsNumber = userDefaults.object(forKey: key) as? NSNumber else { return nil }
        return Double(exactly: nsNumber)
    }
    
    public static func setValue(_ newValue: Double, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
