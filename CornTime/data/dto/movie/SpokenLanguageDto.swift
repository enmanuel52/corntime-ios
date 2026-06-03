//
//  SpokenLanguageDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

struct SpokenLanguageDto: Codable {
    let englishName: String
    let iso6391: String
    let name: String
    enum CodingKeys: String, CodingKey {
        case name
        case englishName = "english_name"
        case iso6391 = "iso_639_1"
    }

    func toModel() -> SpokenLanguage {
        return SpokenLanguage(
            englishName: englishName,
            iso6391: iso6391,
            name: name
        )
    }
}
