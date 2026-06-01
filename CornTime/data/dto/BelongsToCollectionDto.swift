//
//  BelongsToCollectionDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

struct BelongsToCollectionDto: Codable {
    let id: Int
    let name: String
    let posterPath: String
    let backdropPath: String

    enum CodingKeys: String, CodingKey {
        case id, name
        case posterPath = "poster_path"
        case backdropPath = "backdrop_path"
    }
    
    func toModel() -> BelongsToCollection {
        return BelongsToCollection(id: id, name: name, posterPath: posterPath, backdropPath: backdropPath)
    }
}
