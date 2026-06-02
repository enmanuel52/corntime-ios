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
}

class MoviesComponent: Component<MoviesDependency> {

    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    var moviesVM: MoviesVM {
        MoviesVM(dataSource: dependency.movieDS)
    }

    var movieDetailsVM: MovieDetailsVM {
        MovieDetailsVM(dataSource: dependency.movieDS)
    }
}
