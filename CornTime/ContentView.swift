//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {
    let moviesComponent: MoviesComponent
    let actorComponent: ActorComponent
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
                    ) { actorId in
                        navigation.append(.actorDetails(actorId))
                    }
                case .actorDetails(let actorId):
                    ActorScreen(
                        actorId: actorId,
                        viewModel: actorComponent.actorVM
                    ) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                }
            }
        }
    }
}
