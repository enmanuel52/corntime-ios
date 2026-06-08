//
//  RootComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import NeedleFoundation

class RootComponent: BootstrapComponent {

    nonisolated override init() {
        super.init()
    }

    // data sources
    public var preferencesDS: PreferencesDS {
        shared { PreferencesDSImpl() }
    }

    public var networkComponent: NetworkComponent {
        shared { NetworkComponent(parent: self) }
    }

    public var movieDS: MoviesDS {
        shared { networkComponent.movieDS }
    }
    public var actorDS: ActorDS {
        shared { networkComponent.actorDS }
    }
    public var authDS: AuthDS {
        shared { networkComponent.authDS }
    }
    public var userMoviesDS: UserMoviesDS {
        networkComponent.userMoviesDS
    }

    // views
    var movies: MoviesComponent {
        MoviesComponent(parent: self)
    }

    var actor: ActorComponent {
        ActorComponent(parent: self)
    }

    var auth: AuthComponent {
        AuthComponent(parent: self)
    }

    var settingsVM: SettingsVM {
        SettingsVM(preferences: preferencesDS, auth: authDS)
    }

    var searchVM: SearchVM {
        .init(dataSource: movieDS)
    }

    var watchlistVM: WatchlistVM {
        .init(dataSource: userMoviesDS)
    }

    func sectionVM(for section: MovieSection) -> SectionVM {
        .init(dataSource: movieDS, section: section)
    }
}
