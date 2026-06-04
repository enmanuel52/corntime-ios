//
//  RequestTokenDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

struct RequestTokenDto: Codable{
    let token: String
    
    enum CodingKeys: String, CodingKey {
        case token = "request_token"
    }
}
