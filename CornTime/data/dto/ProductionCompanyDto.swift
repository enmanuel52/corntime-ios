//
//  ProductionCompanyDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

struct ProductionCompanyDto: Codable {
    let id: Int
    let logoPath: String?
    let name: String
    let originCountry: String
    enum CodingKeys: String, CodingKey {
        case id, name
        case logoPath = "logo_path"
        case originCountry = "origin_country"
    }
    
    func toModel() -> ProductionCompany {
        return ProductionCompany(id: id, logoPath: logoPath, name: name, originCountry: originCountry)
    }
}
