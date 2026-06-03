//
//  KnownMovie.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

struct KnownMovieDto: Codable, Hashable {
    let id: Int
    let posterPath: String?
    let backdropPath: String?
    let title: String
    let voteAverage: Double

    enum CodingKeys: String, CodingKey {
        case id, title
        case posterPath = "poster_path"
        case voteAverage = "vote_average"
        case backdropPath = "backdrop_path"
    }

    func toModel() -> SimpleMovie {
        return SimpleMovie(
            id: id,
            posterPath: posterPath,
            backdropPath: backdropPath,
            title: title,
            voteAverage: voteAverage
        )
    }
}

struct KnownMovieDtoWrapper: Codable {
    let cast: [KnownMovieDto]
    let crew: [KnownMovieDto]

    var movies: [KnownMovieDto] {
        Array(Set(cast + crew))
    }
}
