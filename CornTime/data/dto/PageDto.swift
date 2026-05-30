//
//  PageDto.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

struct PageDto<T: Codable>: Codable {
    let data: [T]
    let totalPages: Int
    
    enum CodingKeys: String, CodingKey {
        case data = "results"
        case totalPages = "total_pages"
    }
}
