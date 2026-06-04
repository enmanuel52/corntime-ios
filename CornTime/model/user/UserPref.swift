//
//  UserPref.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation

class UserPref: Codable, Equatable {
    var theme: Theme

    init() {
        self.theme = Theme.system
    }

    static func == (lhs: UserPref, rhs: UserPref) -> Bool {
        lhs.theme == rhs.theme
    }
}
