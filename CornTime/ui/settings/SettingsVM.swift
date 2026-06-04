//
//  SettingsVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation
import Combine

@Observable
class SettingsVM {
    
    let preferences: PreferencesDS
    
    var cancellables: Set<AnyCancellable> = []
    
    init(preferences: PreferencesDS) {
        self.preferences = preferences
        
        observePreferences()
    }
    
    var state = SettingsState()
    
    func onTheme(_ theme: Theme){
        preferences.setTheme(theme)
    }
    
    func logout() {
        preferences.clear()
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
class SettingsState{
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
