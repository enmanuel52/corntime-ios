//
//  ActorDetailsDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

struct ActorDetailsDto: Codable {
    let adult: Bool
    let alsoKnownAs: [String]
    let biography: String
    let birthday: String?
    let deathday: String?
    let gender: Int
    let homepage: String?
    let id: Int
    let imdbId: String?
    let knownForDepartment: String
    let name: String
    let placeOfBirth: String?
    let popularity: Double
    let profilePath: String?
    
    enum CodingKeys: String, CodingKey {
        case adult, biography, birthday, gender, homepage, id, name, popularity, deathday
        case alsoKnownAs = "also_known_as"
        case placeOfBirth = "place_of_birth"
        case knownForDepartment = "known_for_department"
        case profilePath = "profile_path"
        case imdbId = "imdb_id"
        
    }

    func toModel() -> ActorDetails {
        ActorDetails(
            adult: adult,
            alsoKnownAs: alsoKnownAs,
            biography: biography,
            birthday: birthday ?? "",
            deathday: deathday,
            gender: gender,
            homepage: homepage,
            id: id,
            imdbId: imdbId ?? "",
            knownForDepartment: knownForDepartment,
            name: name,
            placeOfBirth: placeOfBirth ?? "",
            popularity: popularity,
            profilePath: profilePath ?? "",
        )
    }
}
