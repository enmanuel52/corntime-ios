//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {
    var moviesScreen: MoviesScreen

    var body: some View {
        NavigationStack {
            moviesScreen
        }
    }
}
