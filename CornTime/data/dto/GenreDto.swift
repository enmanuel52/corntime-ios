//
//  GenreDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

struct GenreDto: Codable {
    let id: Int
    let name: String
    
    func toModel() -> Genre {
        return Genre(id: id, name: name)
    }
}
