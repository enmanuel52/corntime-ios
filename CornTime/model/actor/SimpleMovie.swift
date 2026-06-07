//
//  KnownMovie.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

public struct SimpleMovie: Identifiable {
    public let id: Int
    let posterPath: String?
    let backdropPath: String?
    let title: String
    let voteAverage: Double
}

extension Movie {
    public func asSimple() -> SimpleMovie {
        SimpleMovie(
            id: id,
            posterPath: posterPath,
            backdropPath: backdropPath,
            title: title,
            voteAverage: voteAverage
        )
    }
}
