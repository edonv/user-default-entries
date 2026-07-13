//
//  Double+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Double: BaseUserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let nsNumber = userDefaults.object(forKey: key) as? NSNumber else { return nil }
        self.init(exactly: nsNumber)
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}
