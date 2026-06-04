//
//  NewSession.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

struct CreateSessionDto: Codable {
    let username: String
    let password: String
    let requestToken: String

    enum CodingKeys: String, CodingKey {
        case username, password
        case requestToken = "request_token"
    }
}

extension CreateSession {
    func toDto() -> CreateSessionDto {
        CreateSessionDto(
            username: username,
            password: password,
            requestToken: requestToken
        )
    }
}
