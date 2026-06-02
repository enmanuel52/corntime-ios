//
//  MovieDetailsDto.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation

public struct MovieDetails {
    let adult: Bool
    let backdropPath: String
    let belongsToCollection: BelongsToCollection?
    let budget: Int
    let genres: [Genre]
    let homepage: String
    let id: Int
    let imdbId: String
    let originalLanguage: String
    let originalTitle: String
    let overview: String
    let popularity: Double
    let posterPath: String
    let productionCompanies: [ProductionCompany]
    let productionCountries: [ProductionCountry]
    let releaseDate: String
    let revenue: Int
    let runtime: Int
    let spokenLanguages: [SpokenLanguage]
    let status: String
    let tagline: String
    let title: String
    let video: Bool
    let voteAverage: Double
    let voteCount: Int

    var releaseYear: String {
        releaseDate.count > 3 ? releaseDate.substring(of: 0...3) : releaseDate
    }

    var formattedGenres: String {
        genres.isEmpty
            ? "Unavailable" : genres.map(\.name).joined(separator: "/")
    }

    var duration: String {
        var result = ""
        let hours = runtime / 60
        result.append("\(hours) h ")
        let minutes = runtime % 60
        result.append("\(minutes) m")
        return result
    }
}
