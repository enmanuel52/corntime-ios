//
//  AuthComponent.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import NeedleFoundation

protocol AuthDependency: Dependency {
    var preferencesDS: PreferencesDS { get }
    var authDS: AuthDS { get }
}

class AuthComponent: Component<AuthDependency> {

    nonisolated override init(parent: any Scope) {
        super.init(parent: parent)
    }

    var createSessionIdChainHandler: CreateSessionIdChainHandler {
        CreateSessionIdChainHandler(
            dataSource: dependency.authDS,
            preferences: dependency.preferencesDS,
        )
    }

    var createSessionChainHandler: CreateSessionChainHandler {
        CreateSessionChainHandler(
            createSessionId: createSessionIdChainHandler,
            dataSource: dependency.authDS,
        )
    }

    var createRequestTokenChainHandler: CreateRequestTokenChainHandler {
        CreateRequestTokenChainHandler(
            createSession: createSessionChainHandler,
            dataSource: dependency.authDS
        )
    }

    var loginChainHandler: LoginChainHandler {
        LoginChainHandler(createRequestToken: createRequestTokenChainHandler)
    }

    var loginReducer: LoginReducer {
        .init(loginChainHandler: loginChainHandler)
    }
}
