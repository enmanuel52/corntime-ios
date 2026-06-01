//
//  NetworkComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import Foundation
import NeedleFoundation

protocol NetworkDependency: Dependency {

}

class NetworkComponent: Component<NetworkDependency> {
    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    public var network: Network {
        shared { Network.getDefault() }
    }

    public var movieDS: MoviesDS {
        shared { MovieDSImpl(network: network) }
    }
}
