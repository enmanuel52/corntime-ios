//
//  GetActorDetailsChainHandler.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

class GetAllActorDetailsChainHandler: ChainHandler {
    typealias Request = ActorDetailsState
    typealias Next = GetActorDetailsChainHandler

    let getDetailsHandler: Next

    init(getDetailsHandler: Next) {
        self.getDetailsHandler = getDetailsHandler
    }

    var next: Next? { getDetailsHandler }

    func handle(_ request: Request) async {}

}

class GetActorDetailsChainHandler: ChainHandler {
    typealias Request = ActorDetailsState
    typealias Next = GetKnownMoviesChainHandler

    let dataSource: ActorDS
    let getKnownMoviesChainHandler: Next

    init(dataSource: ActorDS, getKnownMovies: Next) {
        self.dataSource = dataSource
        self.getKnownMoviesChainHandler = getKnownMovies
    }

    var next: Next? { getKnownMoviesChainHandler }

    func handle(_ request: ActorDetailsState) async throws {
        let result = await dataSource.get(id: request.actorId)
        switch result {
        case .success(let actor):
            request.details = actor
        case .failure(let error):
            throw error
        }
    }

}

class GetKnownMoviesChainHandler: ChainHandler {
    typealias Request = ActorDetailsState
    typealias Next = GetKnownMoviesChainHandler

    let dataSource: ActorDS

    init(dataSource: ActorDS) {
        self.dataSource = dataSource
    }

    var next: Next? { nil }

    func handle(_ request: Request) async throws {
        let result = await dataSource.getKnownMovies(actorId: request.actorId)
        switch result {
        case .success(let movies):
            request.knownMovies = movies
        case .failure(let error):
            throw error
        }
    }
}
