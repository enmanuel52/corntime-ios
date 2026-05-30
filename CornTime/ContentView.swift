//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        NavigationStack{
            MoviesScreen(
                viewModel: MoviesVM(
                    dataSource: MovieDSImpl()
                )
            )
        }
    }
}

#Preview {
    ContentView()
}
