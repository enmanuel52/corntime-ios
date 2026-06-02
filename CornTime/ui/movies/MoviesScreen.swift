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
        ScrollView(.vertical, showsIndicators: false) {
            if viewModel.state.loading {
                ProgressView("Loading movies")
            }

            MovieRow(
                label: "Now Playing",
                movies: viewModel.state.nowPlaying,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: "Upcoming",
                movies: viewModel.state.upcoming,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: "Popular",
                movies: viewModel.state.popular,
                onItem: navToMovieDetails,
            )
            MovieRow(
                label: "Top rated",
                movies: viewModel.state.topRated,
                onItem: navToMovieDetails,
            )
        }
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

    @State var isExpanded: Bool = true

    var body: some View {
        if !movies.isEmpty {
            Section(label, isExpanded: $isExpanded) {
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
                            .padding(
                                .leading,
                                movie == movies.first ? AppDimensions.large : 0
                            )
                            .padding(
                                .trailing,
                                movie == movies.last ? AppDimensions.large : 0
                            )
                        }
                    }
                }
            }.padding(.vertical, AppDimensions.medium)
        }
    }
}

struct MovieItemCard: View {
    let title: String
    let posterUrl: String?
    let voteAverage: Double
    let onItem: () -> Void

    var rating: CGFloat { voteAverage / 2.0 }

    var body: some View {
        VStack(alignment: .center) {
            Button {
                onItem()
            } label: {
                if let url = posterUrl {
                    AsyncImage(
                        url: URL(string: BASE_POSTER_IMAGE_URL + url)
                    ) { image in
                        image.resizable()
                    } placeholder: {
                        Image("moviePoster").resizable()
                    }

                } else {
                    Image("moviePoster")
                        .resizable()
                }
            }
            .buttonStyle(.plain)
            .modifier(PosterImageModifier())

            Text(title).font(.title3).lineLimit(1)

            RateView(stars: rating).frame(width: 120)
        }
    }
}

struct PosterImageModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .aspectRatio(aspectRatio, contentMode: .fit)
            .cornerRadius(28)
            .shadow(radius: 8, x: 0, y: 8)
    }
}

#Preview {
    MovieItemCard(
        title: "hello",
        posterUrl: nil,
        voteAverage: 4.0,
        onItem: {}
    ).frame(width: 200)
}
