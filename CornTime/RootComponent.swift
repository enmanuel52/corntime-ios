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
    public var authDS: AuthDS {
        shared { networkComponent.authDS }
    }
    public var preferencesDS: PreferencesDS {
        shared { PreferencesDSImpl() }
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
        SettingsVM(preferences: preferencesDS)
    }
}
