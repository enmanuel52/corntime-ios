//
//  MoviesComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import Foundation
import NeedleFoundation

protocol MoviesDependency: Dependency {
    var movieDS: MoviesDS { get }
    var userMoviesDS: UserMoviesDS { get }
}

class MoviesComponent: Component<MoviesDependency> {

    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    var moviesVM: MoviesVM {
        MoviesVM(dataSource: dependency.movieDS)
    }

    var getCreditsChainHandler: GetMovieCreditsChainHandler {
        GetMovieCreditsChainHandler(dataSource: dependency.movieDS)
    }

    var getMovieDetailsChainHandler: GetMovieDetailsChainHandler {
        GetMovieDetailsChainHandler(
            dataSource: dependency.movieDS,
            getCreditsHandler: getCreditsChainHandler
        )
    }

    var getDetailsChainHandler: GetAllMovieDetailsChainHandler {
        GetAllMovieDetailsChainHandler(
            getDetailsHandler: getMovieDetailsChainHandler
        )
    }

    var movieDetailsVM: MovieDetailsVM {
        MovieDetailsVM(
            getDetailsChainHandler: getDetailsChainHandler,
            userMoviesDS: dependency.userMoviesDS
        )
    }
}
