//
//  UserPref.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation

class UserPrefDto: Codable, Equatable {
    var theme: Theme
    var username: String?
    var name: String?
    var avatarPath: String?

    init(
        theme: Theme = .system,
        username: String? = nil,
        name: String? = nil,
        avatarPath: String? = nil,
    ) {
        self.theme = theme
        self.username = username
        self.name = name
        self.avatarPath = avatarPath
    }

    static func == (lhs: UserPrefDto, rhs: UserPrefDto) -> Bool {
        lhs.theme == rhs.theme && lhs.username == rhs.username
    }

    func toModel() -> UserPref {
        if let username = username, let name = name {
            return UserPref(
                theme: theme,
                user: User(
                    username: username,
                    name: name,
                    avatarPath: avatarPath
                )
            )
        } else {
            return UserPref(theme: theme, user: nil)
        }
    }
}

extension UserPref {
    func toDto() -> UserPrefDto {
        UserPrefDto(
            theme: theme,
            username: user?.username,
            name: user?.name,
            avatarPath: user?.avatarPath
        )
    }
}
