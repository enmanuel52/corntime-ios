//
//  LoginChainHandler.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

class LoginChainHandler: ChainHandler {
    typealias Request = LoginState
    typealias Next = CreateRequestTokenChainHandler

    let createRequestToken: Next

    init(createRequestToken: Next) {
        self.createRequestToken = createRequestToken
    }

    var next: Next? { createRequestToken }

    func handle(_ request: Request) async {}
}

class CreateRequestTokenChainHandler: ChainHandler {
    typealias Request = LoginState
    typealias Next = CreateSessionChainHandler

    let createSession: Next
    let dataSource: AuthDS

    init(createSession: Next, dataSource: AuthDS) {
        self.createSession = createSession
        self.dataSource = dataSource
    }

    var next: Next? { createSession }
    
    func handle(_ request: LoginState) async throws {
        let result = await dataSource.createRequestToken()
        switch result {
        case .success(let token):
            request.token = token
        case .failure(let error):
            throw error
        }
    }
}

class CreateSessionChainHandler: ChainHandler {
    typealias Request = LoginState
    typealias Next = CreateSessionIdChainHandler
    
    let createSessionId: Next
    let dataSource: AuthDS
    
    init(createSessionId: Next, dataSource: AuthDS) {
        self.createSessionId = createSessionId
        self.dataSource = dataSource
    }
    
    var next: Next? { createSessionId }
    
    func handle(_ request: LoginState) async throws {
        let result = await dataSource.createSessionFromLogin(request.getRequest())
        switch result {
        case .success(_):
            print("create session succeeded")
        case .failure(let error):
            throw error
        }
    }
}

class CreateSessionIdChainHandler: ChainHandler {
    typealias Request = LoginState
    typealias Next = CreateSessionIdChainHandler
    
    let dataSource: AuthDS
    let preferences: PreferencesDS
    
    init(dataSource: AuthDS, preferences: PreferencesDS) {
        self.dataSource = dataSource
        self.preferences = preferences
    }

    var next: Next? { nil }
    
    func handle(_ request: LoginState) async throws {
        let result = await dataSource.createSessionId(with: request.token)
        switch result {
        case .success(let id):
            preferences.setSessionId(id)
        case .failure(let error):
            throw error
        }
    }
}
