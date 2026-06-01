//
//  RootComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import Foundation
import NeedleFoundation

class RootComponent: BootstrapComponent {
    
    let networkComponent = NetworkComponent()

    nonisolated override init() {
        super.init()
    }
    
    // data sources
    public var movieDS: MoviesDS {
        networkComponent.movieDS
    }

    // views
    var moviesComponent: MoviesComponent {
        MoviesComponent(parent: self)
    }

    var contentView: ContentView {
        ContentView(moviesScreen: moviesComponent.moviesScreen)
    }
}
