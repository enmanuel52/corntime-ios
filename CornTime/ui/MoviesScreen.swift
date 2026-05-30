//
//  MoviesScreen.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct MoviesScreen: View {
    @State var viewModel: MoviesVM

    var body: some View {

        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                if viewModel.state.loading {
                    ProgressView("loading movies")
                }

                MovieRow(
                    label: "Now Playing",
                    movies: viewModel.state.nowPlaying
                )
                MovieRow(
                    label: "Upcoming",
                    movies: viewModel.state.upcoming,
                )
                MovieRow(
                    label: "Popular",
                    movies: viewModel.state.popular,
                )
                MovieRow(
                    label: "Top rated",
                    movies: viewModel.state.topRated,
                )
            }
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

    let width = 200.0
    let height = 200.0 / 0.65
    @State var isExpanded: Bool = true

    var body: some View {
        if !movies.isEmpty {
            Section(label, isExpanded: $isExpanded) {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 8) {
                        Spacer(minLength: 8).frame(height: height)  // the height was defined, otherwise the cards shink
                        ForEach(movies, id: \.id) { movie in
                            MovieItemCard(
                                title: movie.title,
                                posterUrl: movie.posterPath,
                                voteAverage: movie.voteAverage
                            ).frame(width: width)
                        }
                        Spacer(minLength: 8)
                    }
                }
            }
        }
    }
}

struct MovieItemCard: View {
    let title: String
    let posterUrl: String?
    let voteAverage: Double

    var rating: String { String(Int(voteAverage / 2)) }

    var body: some View {
        VStack(alignment: .center) {

            if let url = posterUrl {
                AsyncImage(
                    url: URL(string: BASE_POSTER_IMAGE_URL + url)
                ) { image in
                    image.resizable()
                } placeholder: {
                    Image("moviePoster").resizable()
                }.modifier(PosterImageModifier())

            } else {
                Image("moviePoster")
                    .resizable()
                    .modifier(PosterImageModifier())
            }

            HStack(alignment: .center) {
                Text(title).font(.title3).lineLimit(1)

                HStack(alignment: .center, spacing: 1) {
                    Text(rating).font(.default)
                    Image(systemName: "star.fill", ).resizable()
                        .scaledToFit()
                        .frame(width: 14)
                        .foregroundColor(.yellow)
                }.padding(.leading, 2).padding(.top, 1)
            }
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
    ).frame(width: 200)
}
