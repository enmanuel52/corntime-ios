//
//  User.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

public struct User: Equatable {
    let username: String
    let name: String
    let avatarPath: String?
    
    public static func == (lhs: User, rhs: User) -> Bool {
        lhs.username == rhs.username
    }
}
