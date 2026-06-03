//
//  ActorDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

class ActorDSImpl: ActorDS {
    let network: Network

    init(network: Network) {
        self.network = network
    }

    func get(id: Int) async -> Result<ActorDetails, NetworkError> {
        await runCatching {
            let actor: ActorDetailsDto = try await network.get("person/\(id)")
            return actor.toModel()
        }
    }

    func getKnownMovies(actorId: Int) async -> Result<
        [SimpleMovie], NetworkError
    > {
        await runCatching {
            let wrapper: KnownMovieDtoWrapper = try await network.get(
                "person/\(actorId)/movie_credits"
            )
            return wrapper.movies.map { $0.toModel() }
        }
    }
}
