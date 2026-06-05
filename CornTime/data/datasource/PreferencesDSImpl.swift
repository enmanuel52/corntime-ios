//
//  PreferencesDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Combine
import Foundation

private let userPrefKey = "userPref"
private let sessionIdfKey = "sessionIdfKey"

class PreferencesDSImpl: PreferencesDS {
    private let _userPublisher = CurrentValueSubject<UserPref, Never>(
        UserDefaults.standard.userPref.toModel()
    )
    private var cancellable: AnyCancellable? = nil

    init() {
        //        logUserDefaults()
        observeUserPublisher()
    }

    deinit {
        cancellable?.cancel()
    }

    var userPublisher: CurrentValueSubject<UserPref, Never> {
        _userPublisher
    }

    func setTheme(_ theme: Theme) {
        let userPref = UserDefaults.standard.userPref
        userPref.theme = theme
        try! Preferences.set(userPrefKey, value: userPref)
    }
    
    func clear() {
        Preferences.remove(userPrefKey)
        Preferences.remove(sessionIdfKey)
    }
    
    func getSessionId() -> String? {
        try? Preferences.get(sessionIdfKey)
    }
    
    func setSessionId(_ id: String) {
        try! Preferences.set(sessionIdfKey, value: id)
    }
    
    func setUser(_ user: User) {
        let userPref = UserDefaults.standard.userPref
        userPref.avatarPath = user.avatarPath
        userPref.username = user.username
        userPref.name = user.name
        try! Preferences.set(userPrefKey, value: userPref)
    }

    // it triggers only on change
    private func observeUserPublisher() {
        let publisher: AnyPublisher<UserPrefDto, Never> = NotificationCenter
            .default.publisher(for: UserDefaults.didChangeNotification)
            .map { _ in UserDefaults.standard.userPref }
            .removeDuplicates()
            .eraseToAnyPublisher()

        cancellable = publisher.sink { self._userPublisher.send($0.toModel()) }
    }

    fileprivate func logUserDefaults() {
        let pref =
            UserDefaults.standard.dictionaryRepresentation()["userPref"]
            as? Data
        if let data = pref {
            print(String(data: data, encoding: .utf8) ?? "")
        }
    }
}

extension UserDefaults {
    var userPref: UserPrefDto {
        (try? Preferences.get(userPrefKey)) ?? .init()
    }
}
