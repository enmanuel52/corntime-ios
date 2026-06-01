//
//  MovieDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation
import Playgrounds

class MovieDSImpl: MoviesDS {
    let network: Network

    init(network: Network) {
        self.network = network
    }

    func getUpcoming(page: Int) async -> Result<Page<Movie>, NetworkError> {

        await runCatching {
            let pageDto: PageDto<MovieDto> = try await network.get(
                "movie/upcoming",
                query: ["page": String(page)]
            )
            return pageDto.toModel
        }
    }

    func getNowPlaying(page: Int) async -> Result<Page<Movie>, NetworkError> {

        await runCatching {
            let pageDto: PageDto<MovieDto> = try await network.get(
                "movie/now_playing",
                query: ["page": String(page)]
            )
            return pageDto.toModel
        }
    }

    func getPopular(page: Int) async -> Result<Page<Movie>, NetworkError> {

        await runCatching {
            let pageDto: PageDto<MovieDto> = try await network.get(
                "movie/popular",
                query: ["page": String(page)]
            )
            return pageDto.toModel
        }
    }

    func getTopRated(page: Int) async -> Result<Page<Movie>, NetworkError> {

        await runCatching {
            let pageDto: PageDto<MovieDto> = try await network.get(
                "movie/top_rated",
                query: ["page": String(page)]
            )
            return pageDto.toModel
        }
    }

    func get(id: String) async -> Result<MovieDetails, NetworkError> {
        await runCatching {
            let movie: MovieDetailsDTO = try await network.get("movie/\(id)")
            return movie.toModel()
        }
    }
}

extension PageDto<MovieDto> {
    fileprivate var toModel: Page<Movie> {
        Page(
            data: data.map { $0.toModel() },
            totalPages: totalPages,
        )
    }
}

#Playground {
    Task {
        let playing = await MovieDSImpl(
            network: Network(
                baseUrl: BASE_URL,
                headers: ["Content-Type": "application/json"],
                query: [
                    "language": "en",
                    "api_key": API_KEY,
                ]
            )
        ).getNowPlaying(page: 1)

        switch playing {
        case .success(let page):
            print(page)
        case .failure(let error):
            print(error)
        }
    }
}
