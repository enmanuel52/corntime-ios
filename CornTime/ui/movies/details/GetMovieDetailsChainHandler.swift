//
//  GetDetailsChainHandler.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

class GetAllMovieDetailsChainHandler: ChainHandler {
    typealias Request = MovieDetailsState
    typealias Next = GetMovieDetailsChainHandler

    let getDetailsHandler: Next

    init(getDetailsHandler: Next) {
        self.getDetailsHandler = getDetailsHandler
    }

    var next: Next? { getDetailsHandler }

    func handle(_ request: Request) async {}

}

class GetMovieDetailsChainHandler: ChainHandler {
    typealias Request = MovieDetailsState
    typealias Next = GetMovieCreditsChainHandler

    let dataSource: MoviesDS
    let getCreditsHandler: Next

    init(dataSource: MoviesDS, getCreditsHandler: Next) {
        self.dataSource = dataSource
        self.getCreditsHandler = getCreditsHandler
    }

    var next: Next? { getCreditsHandler }

    func handle(_ request: Request) async throws{
        let result = await dataSource.get(id: request.movieId)
        switch result {
        case .success(let details):
            request.details = details
        case .failure(let error):
            throw error
        }
    }
}

class GetMovieCreditsChainHandler: ChainHandler {
    typealias Request = MovieDetailsState
    typealias Next = GetMovieCreditsChainHandler

    let dataSource: MoviesDS
    
    init(dataSource: MoviesDS) {
        self.dataSource = dataSource
    }
    
    var next: Next? { nil }
    
    func handle(_ request: Request) async throws{
        let result = await dataSource.getCredits(id: request.movieId)
        switch result {
        case .success(let credits):
            request.credits = credits
        case .failure(let error):
            throw error
        }
    }
}
