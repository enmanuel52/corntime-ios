//
//  CategoryScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//

import SwiftUI

let columns = [
    GridItem(.adaptive(minimum: 150), spacing: AppDimensions.medium),
]

struct SectionScreen: View {
    @State var viewModel: SectionVM
    let navToMovieDetails: (Int) -> Void

    var movies: [Movie] {
        viewModel.paging.items
    }
    var isLoading: Bool {
        viewModel.paging.state.isLoading
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            if isLoading {
                ProgressView()
            } else if movies.isEmpty {
                VStack {
                    Text("No movies to show")
                }
            }

            if !movies.isEmpty {
                LazyVGrid(columns: columns) {
                    ForEach(movies, id: \.id) { movie in
                        MovieItemCard(
                            title: movie.title,
                            posterUrl: movie.posterPath,
                            voteAverage: movie.voteAverage,
                            onItem: {
                                navToMovieDetails(movie.id)
                            },
                        )
                    }
                }
            }
        }
        .contentMargins(.horizontal, AppDimensions.medium)
        .scrollBounceBehavior(.basedOnSize)
        .navigationTitle(viewModel.section.title)
        .onAppear {
            viewModel.onAppearMovie(nil)
        }
    }
}

extension MovieSection {
    var title: String {
        switch self {
        case .popular:
            return String(localized: "Popular")
        case .topRated:
            return String(localized: "Top Rated")
        case .nowPlaying:
            return String(localized: "Now Playing")
        case .upcoming:
            return String(localized: "Upcoming")
        }
    }
}
