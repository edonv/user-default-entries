//
//  Codable+UserDefaultable.swift
//  UserDefaultValues
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension UserDefaultable where Self: Codable {
    public static func getValue(forKey key: String, in userDefaults: UserDefaults) -> Self? {
        Data.getValue(forKey: key, in: userDefaults)
            .flatMap { try? JSONDecoder().decode(Self.self, from: $0) }
    }
    
    public static func setValue(_ newValue: Self, forKey key: String, in userDefaults: UserDefaults) {
        Data.setValue(
            try! JSONEncoder().encode(newValue),
            forKey: key,
            in: userDefaults
        )
    }
}
