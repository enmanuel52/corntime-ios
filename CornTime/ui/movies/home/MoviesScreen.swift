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

struct MovieItemCard: View {
    let title: String
    let posterUrl: String
    let voteAverage: Double
    let onItem: () -> Void

    var rating: CGFloat { voteAverage / 2.0 }

    var body: some View {
        VStack(alignment: .center) {
            Button {
                onItem()
            } label: {
                AppImage(url: BASE_POSTER_IMAGE_URL + posterUrl, placeholder: "moviePoster")
            }
            .buttonStyle(.plain)
            .modifier(PosterImageModifier())

            Text(title).font(.title3).lineLimit(1)

            RateView(stars: rating).frame(width: 120)
        }
    }
}

internal struct PosterImageModifier: ViewModifier {
    let aspectRatio: CGFloat = 0.65

    func body(content: Content) -> some View {
        content
            .aspectRatio(self.aspectRatio, contentMode: .fit)
            .cornerRadius(28)
            .shadow(radius: 8, x: 0, y: 8)
    }
}

#Preview {
    MovieItemCard(
        title: "hello",
        posterUrl: "/54roTwbX9fltg85zjsmrooXAs12.jpg",
        voteAverage: 4.0,
        onItem: {}
    ).frame(width: 200)
}
