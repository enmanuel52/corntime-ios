//
//  LoginVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import ComposableArchitecture
import Foundation

class LoginState {
    var username: String = ""
    var password: String = ""
    var token: String = ""

    init(username: String, password: String, token: String) {
        self.username = username
        self.password = password
        self.token = token
    }

    func getRequest() -> CreateSession {
        CreateSession(
            username: username,
            password: password,
            requestToken: token
        )
    }
}

@Reducer
struct LoginReducer {
    let loginChainHandler: LoginChainHandler

    @ObservableState
    struct State {
        var username: String = ""
        var password: String = ""
        var token: String = ""
        var loading = false
        var errorMessage: String? = nil
        var succeed = false
        var usernameError: String? = nil
        var passwordError: String? = nil

        var showAlert: Bool {
            errorMessage != nil
        }

        var buttonEnabled: Bool {
            usernameError == nil && passwordError == nil && !loading
        }

        fileprivate func getLoginState() -> LoginState {
            LoginState(
                username: username,
                password: password,
                token: token
            )
        }
    }

    enum Action: BindableAction {
        case loginButtonTapped
        case validateInput
        case login
        case dismissAlert
        case loginError(Error)
        case loginSucceed
        case binding(BindingAction<State>)
    }

    var body: some Reducer<State, Action> {
        BindingReducer()

        Reduce { state, action in
            
            switch action {
            case .binding(\.username):
                state.usernameError = nil
                return .none
            case .binding(\.password):
                state.passwordError = nil
                return .none
            case .loginButtonTapped:
                return .send(.validateInput)
            case .dismissAlert:
                state.errorMessage = nil
                return .none
            case .validateInput:
                let validation = validateInput(
                    username: state.username,
                    password: state.password
                )

                if validation.isValid {
                    return .send(.login)
                } else {
                    state.usernameError = validation.usernameError
                    state.passwordError = validation.passwordError

                    return .none
                }
            case .login:
                let loginState = state.getLoginState()
                state.loading = true
                return .run { send in
                    switch await login(state: loginState) {
                    case .success(_):
                        await send(.loginSucceed)
                    case .failure(let error):
                        await send(.loginError(error))
                    }
                }
            case .loginSucceed:
                state.loading = false
                state.succeed = true
                return .none
            case .loginError(let error):
                state.loading = false

                if let e = error as? NetworkError {
                    state.errorMessage = e.message
                    return .none
                }

                state.errorMessage = error.localizedDescription
                return .none
            case .binding(_):
                return .none
            }
        }
    }

    struct InputValidation {
        let usernameError: String?
        let passwordError: String?

        init() {
            self.usernameError = nil
            self.passwordError = nil
        }

        init(usernameError: String) {
            self.usernameError = usernameError
            self.passwordError = nil
        }

        init(passwordError: String) {
            self.usernameError = nil
            self.passwordError = passwordError
        }

        var isValid: Bool {
            usernameError == nil && passwordError == nil
        }
    }

    /**
      it's called after the validation has be made
     */
    nonisolated private func login(state: LoginState) async -> Result<
        Bool, Error
    > {
        do {
            try await loginChainHandler.invoke(state)
            return .success(true)
        } catch {
            return .failure(error)
        }
    }

    private func validateInput(username: String, password: String)
        -> InputValidation
    {
        if username.isEmpty {
            let error = String(localized: "Username is required")
            return .init(usernameError: error)
        }

        if password.isEmpty {
            let error = String(localized: "Password is required")
            return .init(passwordError: error)
        } else if password.count < 8 {
            let error = String(
                localized: "Password must be at least 8 characters"
            )
            return .init(passwordError: error)
        }

        return .init()
    }
}
