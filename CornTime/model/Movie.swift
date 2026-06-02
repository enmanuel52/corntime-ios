//
//  Movie.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

public struct Movie: Equatable {
    let adult: Bool
    let backdropPath: String?
    let genreIds: [Int]
    let id: Int
    let originalLanguage: String
    let originalTitle: String
    let overview: String
    let popularity: Double
    let posterPath: String
    let releaseDate: String
    let title: String
    let video: Bool
    let voteAverage: Double
    let voteCount: Int

    var releaseYear: String {
        releaseDate.count > 3 ? releaseDate.substring(of: 0...3) : releaseDate
    }
}
