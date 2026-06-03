//
//  KnownMovie.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

struct KnownMovieDto: Codable {
    let id: Int
    let posterPath: String?
    let title: String
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id, title
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
    }

    func toModel() -> KnownMovie {
        return KnownMovie(
            id: id,
            posterPath: posterPath,
            title: title,
            voteAverage: voteAverage
        )
    }
}

struct KnownMovieDtoWrapper: Codable {
    let movies: [KnownMovieDto]
    
    enum CodingKeys: String, CodingKey {
        case movies = "cast"
    }
}
