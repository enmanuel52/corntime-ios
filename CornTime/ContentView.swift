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

    @State var query = ""
    @State var cancellables: Set<AnyCancellable> = []

    @State var navigation = [Route]()
    @State var theme = Theme.system
    @State var user: User? = nil

    var body: some View {

        TabView {
            Tab("Movies", systemImage: "movieclapper") {
                NavigationStack(path: $navigation) {
                    MoviesScreen(viewModel: root.movies.moviesVM) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                    .toolbar(
                        navigation.isEmpty ? .visible : .hidden,
                        for: .tabBar
                    )
                    .navigationDestination(root: root) { navigation.append($0) }
                }
            }

            if user != nil {
                Tab("Watchlist", systemImage: "bookmark.fill") {
                    NavigationStack(path: $navigation) {
                        WatchlistScreen(viewModel: root.watchlistVM) {
                            movieId in
                            navigation.append(.movieDetails(movieId))
                        }
                        .navigationDestination(root: root) {
                            navigation.append($0)
                        }
                    }
                }
            }

            Tab("Settings", systemImage: "gear") {
                NavigationStack(path: $navigation) {
                    SettingsScreen(viewModel: root.settingsVM) {
                        navigation.append(.login)
                    }
                    .navigationDestination(root: root) {
                        navigation.append($0)
                    }
                }
            }

            Tab(role: .search) {
                NavigationStack(path: $navigation) {
                    SearchScreen(viewModel: root.searchVM, query: query) { movieId in
                        navigation.append(.movieDetails(movieId))
                    }
                    .navigationDestination(root: root) {
                        navigation.append($0)
                    }
                }
                .searchable(text: $query)
            }
        }
        .onAppear(perform: observePreferences)
        .preferredColorScheme(theme.colorScheme)
    }

    fileprivate func observePreferences() {
        root.preferencesDS.userPublisher
            .map { $0.theme }
            .removeDuplicates()
            .assign(to: \.theme, on: self)
            .store(in: &cancellables)
        
        root.preferencesDS.userPublisher
            .map { $0.user }
            .removeDuplicates()
            .assign(to: \.user, on: self)
            .store(in: &cancellables)
    }
}

extension View {
    func navigationDestination(
        root: RootComponent,
        onNavigate: @escaping (Route) -> Void
    ) -> some View {
        navigationDestination(for: Route.self) { route in
            switch route {
            case .movieDetails(let movieId):
                MovieDetailsScreen(
                    viewModel: root.movies.movieDetailsVM,
                    movieId: movieId
                ) { actorId in
                    onNavigate(.actorDetails(actorId))
                }
            case .actorDetails(let actorId):
                ActorScreen(
                    actorId: actorId,
                    viewModel: root.actor.actorVM
                ) { movieId in
                    onNavigate(.movieDetails(movieId))
                }
            case .login:
                LoginScreen(viewModel: root.auth.loginVM)
            }
        }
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
