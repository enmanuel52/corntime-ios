//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {
    let moviesComponent: MoviesComponent
    @State var navigation = [Route]()
    
    var body: some View {
        NavigationStack(path: $navigation) {
            MoviesScreen(viewModel: moviesComponent.moviesVM) { movieId in
                navigation.append(.movieDetails(movieId))
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .movieDetails(let movieId):
                    MovieDetailsScreen(
                        viewModel: moviesComponent.movieDetailsVM,
                        movieId: movieId
                    )
                    
                }
            }
        }
    }
}
