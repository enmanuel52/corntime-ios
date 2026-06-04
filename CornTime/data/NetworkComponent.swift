//
//  NetworkComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import Foundation

class NetworkComponent {

    fileprivate var network: Network {
        Network.getDefault()
    }

    public var movieDS: MoviesDS {
        MovieDSImpl(network: network)
    }

    public var actorDS: ActorDS {
        ActorDSImpl(network: network)
    }
    
    public var authDS: AuthDS {
        AuthDSImpl(network: network)
    }
}
