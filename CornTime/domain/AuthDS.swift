//
//  AuthDS.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

public protocol AuthDS {

    /**
    * Create an intermediate request token that can be used to validate a user login
    */
    func createRequestToken() async -> Result<String, NetworkError>

    /**
    * @param sessionBody validate a request token
    * by entering it the request token won't change
     */
    func createSessionFromLogin(_ request: CreateSession) async -> Result<
        String, NetworkError
    >
    
    func createSessionId(with token: String) async -> Result<
        String, NetworkError
    >
    
    func syncUser() async -> Result<Void, NetworkError>
}
