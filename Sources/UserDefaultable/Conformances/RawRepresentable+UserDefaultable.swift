//
//  RawRepresentable+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension UserDefaultable where Self: RawRepresentable, RawValue: UserDefaultable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = RawValue(withKey: key, in: userDefaults)
            .flatMap(Self.init(rawValue:)) else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        self.rawValue.store(in: userDefaults, withKey: key)
    }
}
