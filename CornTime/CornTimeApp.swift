//
//  CornTimeApp.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import NeedleFoundation
import SwiftUI

@main
struct CornTimeApp: App {
    var root: RootComponent{
        RootComponent()
    }

    init() {
        registerProviderFactories()
    }

    var body: some Scene {
        WindowGroup {
            ContentView(
                moviesComponent: root.moviesComponent,
                actorComponent: root.actorComponent
            )
        }
    }
}
