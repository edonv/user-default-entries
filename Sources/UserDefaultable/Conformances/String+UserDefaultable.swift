//
//  String+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension String: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> String? {
        userDefaults.string(forKey: key)
    }
    
    public static func setValue(_ newValue: String, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
