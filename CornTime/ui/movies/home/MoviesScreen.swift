//
//  MoviesScreen.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import SwiftUI

struct MoviesScreen: View {
    @State var viewModel: MoviesVM
    let navToMovieSection: (MovieSection) -> Void
    let navToMovieDetails: (Int) -> Void

    var body: some View {
        List {
            if viewModel.state.loading {
                ProgressView("Loading movies")
                    .listSectionSeparator(.hidden)
            }

            ForEach(viewModel.state.moviesList, id: \.self.section) {
                (section: MovieSection, movies: [Movie]) in
                switch section {
                case .nowPlaying:
                    MainMovieRow(
                        label: section.title,
                        movies: movies,
                        onItem: navToMovieDetails,
                    ) { navToMovieSection(section) }
                default:
                    MovieRow(
                        label: section.title,
                        movies: movies,
                        onItem: navToMovieDetails,
                    ) { navToMovieSection(section) }
                }
            }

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
    let onSection: () -> Void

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
                            .hStackPlacing()
                        }
                    }
                }
                .contentMargins(.horizontal, AppDimensions.large)
            } header: {
                SectionLabelRow(label: label, onSeeAll: onSection)
            }
            .listRowInsets(.init())
            .listSectionSeparator(.hidden)
        }
    }
}

struct MainMovieRow: View {
    let label: String
    let movies: [Movie]
    let onItem: (Int) -> Void
    let onSection: () -> Void

    @Environment(\.verticalSizeClass) var verticalSizeClass

    var body: some View {
        if !movies.isEmpty {
            Section {
                ScrollView(.horizontal) {
                    LazyHStack(spacing: 0) {
                        ForEach(movies, id: \.id) { movie in
                            MovieMainCard(movie: movie) {
                                onItem(movie.id)
                            }
                            .containerRelativeFrame(
                                .horizontal,
                                count: verticalSizeClass == .regular ? 1 : 2,
                                spacing: AppDimensions.medium
                            )
                            .intagramStory()
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollIndicators(.visible)
                .contentMargins(AppDimensions.medium, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
            } header: {
                SectionLabelRow(label: label, onSeeAll: onSection)
            }
            .listRowInsets(.init())
            .listSectionSeparator(.hidden)
        }
    }
}

struct SectionLabelRow: View {
    let label: String
    let onSeeAll: () -> Void

    var body: some View {
        HStack(alignment: .center, ) {
            SectionLabel(label: label)

            Spacer()
            
            Button("See all") {
                onSeeAll()
            }
            .padding()
            .buttonStyle(.bordered)
        }
    }
}

#Preview {
    SectionLabelRow(label:"Now playing"){}
}
