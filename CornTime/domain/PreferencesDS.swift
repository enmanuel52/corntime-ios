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
    
    func clear()
}
