//
//  MovieDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation
import Playgrounds

extension MovieSection{
    var enpoint: String {
        switch self {
        case .nowPlaying:  "now_playing"
        case .popular:  "popular"
        case .topRated:  "top_rated"
        case .upcoming:  "upcoming"
        }
    }
}

class MoviesDSImpl: MoviesDS {
    let network: Network

    init(network: Network) {
        self.network = network
    }
    
    func getBySection(page: Int, section: MovieSection) async -> Result<Page<Movie>, NetworkError> {
        await runCatching {
            let pageDto: PageDto<MovieDto> = try await network.get(
                "movie/\(section.enpoint)",
                query: ["page": String(page)]
            )
            return pageDto.toModel
        }
    }

    func get(id: Int) async -> Result<MovieDetails, NetworkError> {
        await runCatching {
            let movie: MovieDetailsDTO = try await network.get("movie/\(id)")
            return movie.toModel()
        }
    }

    func getCredits(id: Int) async -> Result<MovieCredits, NetworkError> {
        await runCatching{
            let credits: MovieCreditsDto = try await network.get("movie/\(id)/credits")
            return credits.toModel()
        }
    }

    func getPageBy(query: String, page: Int) async -> Result<
        Page<Movie>, NetworkError
    > {
        await runCatching {
            let dto: PageDto<MovieDto> = try await network.get(
                "search/movie",
                query: ["query": query, "page": String(page)]
            )
            
            return dto.toModel
        }
    }
}

extension PageDto<MovieDto> {
    var toModel: Page<Movie> {
        Page(
            data: data.map { $0.toModel() },
            totalPages: totalPages,
            page: page,
        )
    }
}

#Playground {
    Task {
        let details = await MoviesDSImpl(
            network: Network.getDefault()
        ).get(id: 33)

        switch details {
        case .success(let resut):
            print(resut)
        case .failure(let error):
            print(error)
        }
    }
}
