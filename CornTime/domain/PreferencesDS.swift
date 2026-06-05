//
//  PreferencesDS.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation
import Combine

protocol PreferencesDS {
    
    var userPublisher: CurrentValueSubject<UserPref, Never> { get }
    
    func setTheme(_ theme: Theme)
    
    func setSessionId(_ id: String)
    
    func getSessionId() -> String?
    
    func setUser(_ user: User)
    
    func clear()
}
