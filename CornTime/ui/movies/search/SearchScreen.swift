//
//  SearchScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import SwiftUI

struct SearchScreen: View {
    @State var viewModel: SearchVM
    var query: String
    let navToMovieDetails: (Int) -> Void

    var movies: [Movie] {
        viewModel.paging?.items ?? []
    }
    var isLoading: Bool {
        viewModel.paging?.state.isLoading ?? false
    }

    var body: some View {
        VStack {
            if isLoading {
                ProgressView()
            } else if movies.isEmpty {
                VStack{
                    Text("No movies to show")
                }
            }

            if !movies.isEmpty {
                List {
                    ForEach(movies, id: \.id) { movie in
                        Button {
                            navToMovieDetails(movie.id)
                        } label: {
                            MovieItemRow(movie: movie.asSimple()).frame(
                                height: 90
                            )
                        }
                        .buttonStyle(.plain)
                        .onAppear {
                            viewModel.onAppearMovie(movie)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
        .onChange(of: query) { _, newValue in
            viewModel.onQuery(newValue)
        }
        
    }
}

extension Movie {
    func asSimple() -> SimpleMovie {
        SimpleMovie(
            id: id,
            posterPath: posterPath,
            backdropPath: backdropPath,
            title: title,
            voteAverage: voteAverage
        )
    }
}
