//
//  Float+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Float: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Float? {
        guard let nsNumber = userDefaults.object(forKey: key) as? NSNumber else { return nil }
        return Float(exactly: nsNumber)
    }
    
    public static func setValue(_ newValue: Float, forKey key: String, in userDefaults: UserDefaults) {
        userDefaults.set(newValue, forKey: key)
    }
}
