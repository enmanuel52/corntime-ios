//
//  ActorComponent.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation
import NeedleFoundation

protocol ActorDependency: Dependency {
    var actorDS: ActorDS { get }
}

class ActorComponent: Component<ActorDependency> {

    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    var getKnownMoviesChainHandler: GetKnownMoviesChainHandler {
        GetKnownMoviesChainHandler(dataSource: dependency.actorDS)
    }

    var getActorDetailsChainHandler: GetActorDetailsChainHandler {
        GetActorDetailsChainHandler(
            dataSource: dependency.actorDS,
            getKnownMovies: getKnownMoviesChainHandler,
        )
    }

    var getAllActorDetailsChainHandler: GetAllActorDetailsChainHandler {
        GetAllActorDetailsChainHandler(
            getDetailsHandler: getActorDetailsChainHandler
        )
    }

    var actorVM: ActorVM {
        ActorVM(getDetailsChainHandler: getAllActorDetailsChainHandler)
    }
}
