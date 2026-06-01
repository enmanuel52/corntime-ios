//
//  RootComponent.swift
//  CornTime
//
//  Created by Enmanuel on 5/31/26.
//

import Foundation
import NeedleFoundation

class RootComponent: BootstrapComponent {

    nonisolated override init() {
        super.init()
    }
    
    public var network: Network {
        Network.getDefault()
    }
    
    public var movieDS: MoviesDS {
        MovieDSImpl(network: network)
    }

    var networkComponent: NetworkComponent {
        NetworkComponent(parent: self)
    }

    var moviesComponent: MoviesComponent {
        MoviesComponent(parent: self)
    }

    var contentView: ContentView {
        ContentView(moviesScreen: moviesComponent.moviesScreen)
    }
}
