//
//  WatchlistDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

class WatchlistDSImpl: WatchlistDS {
    let network: Network
    let sessionId: String

    init(network: Network, sessionId: String) {
        self.network = network
        self.sessionId = sessionId
    }

    func add(movieId: Int) async -> Result<Void, NetworkError> {

        return await runCatching {
            let _: SuccessDto = try await network.post(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)/watchlist",
                body: AddToWatchlistDto(mediaId: movieId, watchlist: true),
                query: ["session_id": sessionId],
            )

            return
        }
    }

    func delete(movieId: Int) async -> Result<Void, NetworkError> {

        return await runCatching {
            let _: SuccessDto = try await network.post(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)/watchlist",
                body: AddToWatchlistDto(mediaId: movieId, watchlist: false),
                query: ["session_id": sessionId],
            )

            return
        }
    }

    func getPageBy(page: Int) async -> Result<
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
}
