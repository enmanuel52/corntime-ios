//
//  UserPref.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import Foundation

public class UserPref {
    
    var theme: Theme
    var user: User? = nil

    init(
        theme: Theme = .system,
        user: User? = nil
    ) {
        self.theme = theme
        self.user = user
    }
}
