//
//  Codable+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension UserDefaultable where Self: Codable {
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = Data(withKey: key, in: userDefaults)
            .flatMap({ try? JSONDecoder().decode(Self.self, from: $0) }) else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        (try! JSONEncoder().encode(self))
            .store(in: userDefaults, withKey: key)
    }
}
