//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        NavigationStack {
            MoviesScreen(
                viewModel: MoviesVM(
                    dataSource: MovieDSImpl(
                        network: Network(
                            baseUrl: BASE_URL,
                            headers: ["Content-Type": "application/json"],
                            query: [
                                "language": "en", "api_key": API_KEY,
                            ]
                        )
                    )
                )
            )
        }
    }
}

#Preview {
    ContentView()
}
