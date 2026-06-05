//
//  URL+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension URL: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> URL? {
        userDefaults.url(forKey: key)
    }
    
    public static func setValue(_ newValue: URL, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
