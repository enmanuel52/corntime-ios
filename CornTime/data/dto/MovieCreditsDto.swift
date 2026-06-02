//
//  MovieCredits.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//
import Foundation

struct MovieCreditsDto: Codable {
    let id: Int
    let cast: [CastDto]
    let crew: [CrewDto]

    func toModel() -> MovieCredits {
        return MovieCredits(
            id: id,
            cast: cast.map { $0.toModel() },
            crew: crew.map { $0.toModel() },
        )
    }
}
