//
//  PreferencesDSImpl.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Combine
import Foundation

private let userPrefKey = "userPref"

class PreferencesDSImpl: PreferencesDS {
    private let _userPublisher = CurrentValueSubject<UserPref, Never>(
        UserDefaults.standard.userPref
    )
    private var cancellable: AnyCancellable? = nil

    init() {
        //        logUserDefaults()
        _userPublisher.send(UserDefaults.standard.userPref)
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

    // it triggers only on change
    private func observeUserPublisher() {
        let publisher: AnyPublisher<UserPref, Never> = NotificationCenter
            .default.publisher(for: UserDefaults.didChangeNotification)
            .map { _ in UserDefaults.standard.userPref }
            .removeDuplicates()
            .eraseToAnyPublisher()

        cancellable = publisher.sink { self._userPublisher.send($0) }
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
    var userPref: UserPref {
        (try? Preferences.get(userPrefKey)) ?? .init()
    }
}
