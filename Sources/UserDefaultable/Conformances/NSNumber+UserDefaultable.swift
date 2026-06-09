//
//  NSNumber+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

//extension NSNumber: UserDefaultable {
//    public convenience init?(withKey key: String, in userDefaults: UserDefaults) {
//        guard let value = userDefaults.object(forKey: key) as? NSNumber else { return nil }
//        self.init(value: value)
//    }
//    
//    public func store(in userDefaults: UserDefaults, withKey key: String) {
//        userDefaults.set(self, forKey: key)
//    }
//    
//    public static func getValue(withKey key: String, in userDefaults: UserDefaults) -> Self? {
//        userDefaults.object(forKey: key) as? Self
//    }
//    
//    public static func setValue(_ newValue: NSNumber, forKey key: String, in userDefaults: UserDefaults) {
//        userDefaults.set(newValue, forKey: key)
//    }
//}
