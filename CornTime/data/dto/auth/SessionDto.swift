//
//  SessionDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

struct SessionDto: Codable{
    let success: Bool
    let sessionId: String
    
    enum CodingKeys: String, CodingKey {
        case success
        case sessionId = "session_id"
    }
}
