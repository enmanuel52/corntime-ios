//
//  ContentView.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Combine
import SwiftUI

struct ContentView: View {
    let root: RootComponent
    
    @State var cancellables: Set<AnyCancellable> = []
    
    @State var navigation = [Route]()
    @State var userPref = UserPref.init()

    var body: some View {
        NavigationStack(path: $navigation) {
            TabView {
                Tab("Movies", systemImage: "movieclapper") {
                    MoviesScreen(viewModel: root.movies.moviesVM) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                }
                Tab("Settings", systemImage: "gear") {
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
            .onAppear(perform: observePreferences)
            .preferredColorScheme(userPref.theme.colorScheme)
        }
    }

    fileprivate func observePreferences() {
        root.preferencesDS.userPublisher.assign(to: \.userPref, on: self)
            .store(in: &cancellables)
    }
}

extension Theme {
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light: return .light
        case .dark: return .dark
        }
    }
}
