//
//  WatchlistScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import SwiftUI

struct WatchlistScreen: View {
    @State var viewModel: WatchlistVM
    let navToMovieDetails: (Int) -> Void
    
    var movies: [Movie] {
        viewModel.paging.items
    }
    var isLoading: Bool {
        viewModel.paging.state.isLoading
    }
    
    var body: some View {
        VStack {
            if isLoading {
                ProgressView()
            } else if movies.isEmpty {
                VStack {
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
                    .onDelete(perform: viewModel.onDelete)
                }
                .scrollBounceBehavior(.basedOnSize)
                .listStyle(.plain)
            }
        }
        .navigationTitle("Watchlist")
        .toolbar {
            if !movies.isEmpty {
                EditButton()
            }
        }
        .onAppear {
            viewModel.onAppearMovie(nil)
        }
    }
}
