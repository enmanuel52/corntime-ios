//
//  Preferences.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation

class Preferences {

    static func get<T: Codable>(_ key: String) throws -> T {
        guard let data = UserDefaults.standard.data(forKey: key),
            let dto = try? JSONDecoder().decode(T.self, from: data)
        else {
            throw AppError.decoding
        }

        return dto
    }
    
    static func set<T: Codable>(_ key: String, value: T) throws {
        guard let data = try? JSONEncoder().encode(value)
        else {
            throw AppError.encoding
        }
        UserDefaults.standard.set(data, forKey: key)
    }
    
    static func remove(_ key: String) {
        UserDefaults.standard.removeObject(forKey: key)
    }
}
