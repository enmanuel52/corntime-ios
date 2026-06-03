//
//  ActorDetailsDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

public struct ActorDetails: Codable {
    let adult: Bool
    let alsoKnownAs: [String]
    let biography: String
    let birthday: String
    let deathday: String?
    let gender: Int
    let homepage: String?
    let id: Int
    let imdbId: String
    let knownForDepartment: String
    let name: String
    let placeOfBirth: String
    let popularity: Double
    let profilePath: String
}
