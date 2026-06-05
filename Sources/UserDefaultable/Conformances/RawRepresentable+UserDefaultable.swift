//
//  RawRepresentable+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension UserDefaultable where Self: RawRepresentable, RawValue: UserDefaultable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Self? {
        RawValue.getValue(forKey: key, in: userDefaults)
            .flatMap(Self.init(rawValue:))
    }
    
    public static func setValue(_ newValue: Self, forKey key: String, in userDefaults: UserDefaults) {
        RawValue.setValue(newValue.rawValue, forKey: key, in: userDefaults)
    }
}
