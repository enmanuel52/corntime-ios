//
//  SettingsVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Combine
import Foundation

@Observable
class SettingsVM {

    let preferences: PreferencesDS
    let authDS: AuthDS

    var cancellables: Set<AnyCancellable> = []

    init(preferences: PreferencesDS, auth: AuthDS) {
        self.preferences = preferences
        self.authDS = auth

        observePreferences()
    }

    var state = SettingsState()

    func onTheme(_ theme: Theme) {
        preferences.setTheme(theme)
    }

    func logout() {
        preferences.clear()
    }

    func syncUser() {
        Task {
            let result = await authDS.syncUser()
            switch result {
            case .success(_):
                print("user synced")

            case .failure(let error):
                print("user sync failed due to \(error.message)")
            }
        }
    }

    private func observePreferences() {
        let _ = preferences.userPublisher.assign(to: \.userPref, on: state)
            .store(in: &cancellables)
    }

    func dismissDialog() {
        state.errorMessage = nil
    }
}

@Observable
class SettingsState {
    var userPref: UserPref = .init()
    var loading = false
    var errorMessage: String? = nil

    var user: User? {
        userPref.user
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
}
