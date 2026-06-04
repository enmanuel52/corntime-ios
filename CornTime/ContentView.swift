//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct ContentView: View {
    let root: RootComponent
    
    @State var navigation = [Route]()

    var body: some View {
        NavigationStack(path: $navigation) {
            TabView {
                Tab("Movies", systemImage: "movieclapper"){
                    MoviesScreen(viewModel: root.movies.moviesVM) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                }
                Tab("Settings", systemImage: "gear"){
                    SettingsScreen(viewModel: root.settingsVM)
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .movieDetails(let movieId):
                    MovieDetailsScreen(
                        viewModel: root.movies.movieDetailsVM,
                        movieId: movieId
                    ) { actorId in
                        navigation.append(.actorDetails(actorId))
                    }
                case .actorDetails(let actorId):
                    ActorScreen(
                        actorId: actorId,
                        viewModel: root.actor.actorVM
                    ) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                }
            }
        }
    }
}
