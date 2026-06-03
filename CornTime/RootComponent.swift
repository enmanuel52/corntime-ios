//
//  RootComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import NeedleFoundation

class RootComponent: BootstrapComponent {

    let networkComponent = NetworkComponent()

    nonisolated override init() {
        super.init()
    }

    // data sources
    public var movieDS: MoviesDS {
        shared { networkComponent.movieDS }
    }
    public var actorDS: ActorDS {
        shared { networkComponent.actorDS }
    }

    // views
    var moviesComponent: MoviesComponent {
        MoviesComponent(parent: self)
    }
    
    var actorComponent: ActorComponent {
        ActorComponent(parent: self)
    }
}
