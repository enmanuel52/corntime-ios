//
//  RequestTokenDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

struct TokenDto: Codable{
    let success: Bool
    let token: String
    
    enum CodingKeys: String, CodingKey {
        case success
        case token = "request_token"
    }
}
