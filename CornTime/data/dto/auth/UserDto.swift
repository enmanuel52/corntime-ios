//
//  UserDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

struct UserDto: Codable {
    let avatar: AvatarDto
    let id: Int
    let name: String
    let username: String

    func toModel() -> User {
        User(username: username, name: name, avatarPath: avatar.tmdb.path)
    }
}

struct AvatarDto: Codable {
    let tmdb: TmdbAvatarDto
}

struct TmdbAvatarDto: Codable {
    let path: String

    enum CodingKeys: String, CodingKey {
        case path = "avatar_path"
    }
}
