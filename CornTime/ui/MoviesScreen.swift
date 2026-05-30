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
            ScrollView(.vertical) {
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
        .onAppear {
            Task { await viewModel.loadData() }
        }.alert("Error", isPresented: $viewModel.state.showAlert) {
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
                        Spacer(minLength: 8).frame(height: height)
                        ForEach(movies, id: \.id) { movie in
                            MovieItemCard(
                                title: movie.title,
                                posterUrl: movie.posterPath,
                                voteAverage: movie.voteAverage
                            ).frame(maxWidth: width)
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

    var rating: String { String(Int(voteAverage)) }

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

            HStack(alignment: .top) {
                Text(title).font(.headline).lineLimit(2, reservesSpace: true)

                HStack(alignment: .bottom, spacing: 0) {
                    Text(rating).font(.subheadline)
                    Image(systemName: "star.fill", ).resizable()
                        .scaledToFit()
                        .frame(width: 16)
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
            .cornerRadius(12)
            .shadow(radius: 6)
    }
}

#Preview {
    MovieItemCard(
        title: "hello",
        posterUrl: nil,
        voteAverage: 4.0,
    ).frame(width: 200)
}
