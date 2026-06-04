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
    
    private func observePreferences() {
        let _ = preferences.userPublisher.assign(to: \.user, on: state)
            .store(in: &cancellables)
    }
}

@Observable
class SettingsState{
    var user: UserPref = .init()
    var loading = false
    var errorMessage: String? = nil
}
