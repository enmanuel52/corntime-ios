//
//  NetworkComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import NeedleFoundation

protocol NetworkDependency: Dependency {
    var preferencesDS: PreferencesDS { get }
}

class NetworkComponent: Component<NetworkDependency> {

    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    fileprivate var network: Network {
        Network.getDefault()
    }

    public var movieDS: MoviesDS {
        MoviesDSImpl(network: network)
    }

    public var actorDS: ActorDS {
        ActorDSImpl(network: network)
    }

    public var authDS: AuthDS {
        AuthDSImpl(network: network, preferences: dependency.preferencesDS)
    }

    public var userMoviesDS: UserMoviesDS {
        let sessionId = dependency.preferencesDS.getSessionId() ?? ""
        
        return UserMoviesDSImpl(
            network: network,
            sessionId: sessionId,
        )
    }
}
