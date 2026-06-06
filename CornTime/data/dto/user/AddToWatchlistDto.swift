//
//  AddToWatchlistDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

struct AddToWatchlistDto: Codable{
    let mediaId: Int
    let watchlist: Bool
    let mediaType = "movie"
    
    enum CodingKeys: String, CodingKey{
        case mediaId = "media_id"
        case mediaType = "media_type"
        case watchlist
    }
}
