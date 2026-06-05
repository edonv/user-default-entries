//
//  Data+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Data: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Data? {
        userDefaults.data(forKey: key)
    }
    
    public static func setValue(_ newValue: Data, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
