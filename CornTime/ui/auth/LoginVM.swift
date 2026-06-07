//
//  LoginVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import Foundation

@Observable
class LoginVM{
    let loginChainHandler: LoginChainHandler
    
    var state: LoginState = .init()
    
    init(loginChainHandler: LoginChainHandler) {
        self.loginChainHandler = loginChainHandler
    }
    
    /**
     it's called when the validation has be made*/
    func login() async {
        state.loading = true
        
        do{
            try await loginChainHandler.invoke(state)
            state.succeed = true
        } catch let error as NetworkError {
            state.errorMessage = error.message
        }catch{
            state.errorMessage = error.localizedDescription
        }
        state.loading = false
    }
    
    func dismissDialog() {
        state.errorMessage = nil
    }
}

@Observable
class LoginState {
    var username: String = ""
    var password: String = ""
    var token: String = ""
    var loading = false
    var errorMessage: String? = nil
    var succeed = false

    var request: CreateSession {
        CreateSession(
            username: username,
            password: password,
            requestToken: token
        )
    }
    
    var showAlert: Bool {
        get {
            errorMessage != nil
        }
        set {
            if !newValue {
                errorMessage = nil
            }
        }
    }
    
    
    var usernameError: String? {
        if username.isEmpty {
            return String(localized:"Username is required")
        }
        return nil
    }
    var passwordError: String? {
        if password.isEmpty {
            return String(localized:"Password is required")
        } else if password.count < 8 {
            return String(localized:"Password must be at least 8 characters")
        }
        
        return nil
    }
    
    var isInputValid: Bool {
        !username.isEmpty && !password.isEmpty
    }
}
