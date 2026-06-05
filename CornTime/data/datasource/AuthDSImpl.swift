//
//  AuthDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

class AuthDSImpl: AuthDS {
    let network: Network
    let preferences: PreferencesDS

    init(network: Network, preferences: PreferencesDS) {
        self.network = network
        self.preferences = preferences
    }

    func createRequestToken() async -> Result<String, NetworkError> {
        await runCatching {
            let dto: TokenDto = try await network.get(
                "authentication/token/new"
            )
            if dto.success {
                return dto.token
            } else {
                throw NetworkError.unauthorized
            }
        }
    }

    func createSessionFromLogin(_ request: CreateSession) async -> Result<
        String, NetworkError
    > {
        await runCatching {
            let dto: TokenDto = try await network.post(
                "authentication/token/validate_with_login",
                body: request.toDto(),
            )

            if dto.success {
                return dto.token
            } else {
                throw NetworkError.unauthorized
            }
        }
    }

    func createSessionId(with token: String) async -> Result<
        String, NetworkError
    > {
        await runCatching {
            let dto: SessionDto = try await network.post(
                "authentication/session/new",
                body: RequestTokenDto(token: token)
            )

            if dto.success {
                return dto.sessionId
            } else {
                throw NetworkError.unauthorized
            }
        }
    }

    func syncUser() async -> Result<Void, NetworkError> {
        guard let sessionId = preferences.getSessionId() else {
            return .failure(.unauthorized)
        }

        return await runCatching {
            let dto: UserDto = try await network.get(
                "account/\(ObfuscatedLiterals.$ACCOUNT_ID)",
                query: ["session_id": sessionId],
            )

            preferences.setUser(dto.toModel())

            return
        }
    }
}
