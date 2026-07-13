//
//  Array+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

extension Array: UserDefaultable where Element: UserDefaultable {
    // MARK: - Element: UserDefaultable, RawRepresentable
    
    public init?(withKey key: String, in userDefaults: UserDefaults) where Element: RawRepresentable {
        guard let array = userDefaults.array(forKey: key) as? [Element.RawValue] else { return nil }
        
        let value = array.compactMap(Element.init(rawValue:))
        guard value.count == array.count else { return nil }
        
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) where Element: RawRepresentable {
        userDefaults.set(self.map(\.rawValue), forKey: key)
    }
    
    // MARK: - Element: UserDefaultable, Codable
    
    public init?(withKey key: String, in userDefaults: UserDefaults) where Element: Codable {
        guard let array = userDefaults.array(forKey: key) as? [Data] else { return nil }
        
        let value = array.compactMap(Element.init(fromData:))
        guard value.count == array.count else { return nil }
        
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) where Element: Codable {
        userDefaults.set(self.map(\.storableValue), forKey: key)
    }
    
    // MARK: - Element: UserDefaultable
    
    public init?(withKey key: String, in userDefaults: UserDefaults) {
        guard let value = userDefaults.array(forKey: key) as? Self else { return nil }
        self = value
    }
    
    public func store(in userDefaults: UserDefaults, withKey key: String) {
        userDefaults.set(self, forKey: key)
    }
}
