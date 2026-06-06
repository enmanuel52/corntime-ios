//
//  WatchlistDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

class UserMoviesDSImpl: UserMoviesDS {
    let network: Network
    let sessionId: String

    init(network: Network, sessionId: String) {
        self.network = network
        self.sessionId = sessionId
    }

    func addToWatchlist(movieId: Int) async -> Result<Void, NetworkError> {

        return await runCatching {
            let _: SuccessDto = try await network.post(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)/watchlist",
                body: AddToWatchlistDto(mediaId: movieId, watchlist: true),
                query: ["session_id": sessionId],
            )

            return
        }
    }

    func deleteFromWatchlist(movieId: Int) async -> Result<Void, NetworkError> {

        return await runCatching {
            let _: SuccessDto = try await network.post(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)/watchlist",
                body: AddToWatchlistDto(mediaId: movieId, watchlist: false),
                query: ["session_id": sessionId],
            )

            return
        }
    }

    func getWatchlistPageBy(page: Int) async -> Result<
        Page<Movie>, NetworkError
    > {

        return await runCatching {
            let dto: PageDto<MovieDto> = try await network.get(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)/watchlist/movies",
                query: ["session_id": sessionId, "page": String(page)]
            )

            return dto.toModel
        }
    }

    func getMovieUserState(movieId: Int) async -> Result<
        MovieUserState, NetworkError
    > {
        return await runCatching {
            let dto: MovieUserStateDto = try await network.get(
                "movie/\(movieId)/account_states",
                query: ["session_id": sessionId],
            )
            
            return dto.toModel()
        }
    }
}
