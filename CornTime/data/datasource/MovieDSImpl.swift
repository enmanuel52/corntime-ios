//
//  MovieDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation
import Playgrounds

class MovieDSImpl: MoviesDS {

    func getUpcoming(page: Int) async -> Result<Page<Movie>, NetworkError> {
        guard
            let request = Network.get(
                with: "movie/upcoming",
                query: ["page": String(page)]
            )
        else {
            return Result.failure(NetworkError.unknown)
        }

        return await Network.safeCall(
            for: request,
            mapper: \PageDto<MovieDto>.toModel
        )
    }

    func getNowPlaying(page: Int) async -> Result<Page<Movie>, NetworkError> {
        guard let request = Network.get(with: "movie/upcoming?page=\(page)")
        else {
            return Result.failure(NetworkError.unknown)
        }

        return await Network.safeCall(
            for: request,
            mapper: \PageDto<MovieDto>.toModel
        )
    }

    func getPopular(page: Int) async -> Result<Page<Movie>, NetworkError> {
        guard let request = Network.get(with: "movie/upcoming?page=\(page)")
        else {
            return Result.failure(NetworkError.unknown)
        }

        return await Network.safeCall(
            for: request,
            mapper: \PageDto<MovieDto>.toModel
        )
    }

    func getTopRated(page: Int) async -> Result<Page<Movie>, NetworkError> {
        guard let request = Network.get(with: "movie/upcoming?page=\(page)")
        else {
            return Result.failure(NetworkError.unknown)
        }

        return await Network.safeCall(
            for: request,
            mapper: \PageDto<MovieDto>.toModel
        )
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
        let playing = await MovieDSImpl().getNowPlaying(page: 1)

        switch playing {
        case .success(let page):
            print(page)
        case .failure(let error):
            print(error)
        }
    }
}
