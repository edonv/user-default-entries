//
//  Codable+UserDefaultable.swift
//  user-default-entries
//
//  Created by Edon Valdman on 6/5/26.
//

import Foundation

//extension UserDefaultable where Self: Codable {
//    public init?(withKey key: String, in userDefaults: UserDefaults) {
//        guard let data = Data(withKey: key, in: userDefaults),
//              let value = Self(fromData: data) else { return nil }
//        self = value
//    }
//    
//    public func store(in userDefaults: UserDefaults, withKey key: String) {
//        storableValue
//            .store(in: userDefaults, withKey: key)
//    }
//    
//    
//    
////    internal init?(storableValue: Data) {
////        guard let value = try? JSONDecoder().decode(Self.self, from: storableValue) else { return nil }
////        self = value
////    }
////    
////    internal var storableValue: Data {
////        try! JSONEncoder().encode(self)
////    }
//}
