//
//  MoviesScreen.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct MoviesScreen: View {
    @State var viewModel: MoviesVM
    let navToMovieDetails: (Int) -> Void

    var body: some View {
        List {
            if viewModel.state.loading {
                ProgressView("Loading movies")
            }

            MovieRow(
                label: String(localized:"Now Playing"),
                movies: viewModel.state.nowPlaying,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: String(localized:"Upcoming"),
                movies: viewModel.state.upcoming,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: String(localized:"Popular"),
                movies: viewModel.state.popular,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: String(localized:"Top rated"),
                movies: viewModel.state.topRated,
                onItem: navToMovieDetails,
            )
        }
        .listStyle(.plain)
        .listSectionSpacing(AppDimensions.medium)
        .scrollIndicators(.hidden)
        .navigationTitle("Movies")
        .onAppear(perform: viewModel.onLoadData)
        .alert("Error", isPresented: $viewModel.state.showAlert) {
            Button("Accept", role: .close) {
                viewModel.dismissDialog()
            }
        } message: {
            if let message = viewModel.state.errorMessage {
                Text(message)
            }
        }
    }
}

let aspectRatio = 0.65

struct MovieRow: View {
    let label: String
    let movies: [Movie]
    let onItem: (Int) -> Void

    var body: some View {
        if !movies.isEmpty {
            Section {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: AppDimensions.medium) {
                        ForEach(movies, id: \.id) { movie in
                            MovieItemCard(
                                title: movie.title,
                                posterUrl: movie.posterPath,
                                voteAverage: movie.voteAverage,
                                onItem: {
                                    onItem(movie.id)
                                },
                            )
                            .frame(width: 200)
                            // content padding
                            .modifier(ContentPadding(item: movie, list: movies))
                        }
                    }
                }
            } header: {
                SectionLabel(label:label)
            }
            .listRowInsets(.init())
            .listSectionSeparator(.hidden)
        }
    }
}

internal struct ContentPadding<Item: Hashable>: ViewModifier {
    let item: Item
    let list: [Item]

    func body(content: Content) -> some View {
        content
            .padding(
                .leading,
                item == list.first ? AppDimensions.large : 0
            )
            .padding(
                .trailing,
                item == list.last ? AppDimensions.large : 0
            )
    }
}
