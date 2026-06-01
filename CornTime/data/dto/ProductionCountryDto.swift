//
//  SpokenLanguageDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

struct ProductionCountryDto: Codable {
    let iso31661: String
    let name: String
    enum CodingKeys: String, CodingKey {
        case name
        case iso31661 = "iso_3166_1"
    }
    
    func toModel() -> ProductionCountry {
        return ProductionCountry(iso31661: iso31661, name: name)
    }
}
