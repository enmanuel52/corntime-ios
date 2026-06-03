//
//  ActorScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import SwiftUI

struct ActorScreen: View {
    let actorId: Int
    @State var viewModel: ActorVM
    let navToMovieDetails: (Int) -> Void

    var showAlert: Binding<Bool> {
        Binding(
            get: { viewModel.state.showAlert },
            set: { newValue in
                viewModel.state.showAlert = newValue
            }
        )
    }

    var body: some View {
        VStack {
            if viewModel.state.loading {
                ProgressView("loading movies")
            }
            List {
                ActorBio(
                    profilePath: viewModel.state.details?.profilePath,
                    biography: viewModel.state.details?.biography,
                )
                .frame(maxHeight: 250)
                .listRowSeparator(.hidden)

                Section("Known movies") {
                    ForEach(viewModel.state.knownMovies) { movie in
                        Button {
                            navToMovieDetails(movie.id)
                        } label: {
                            MovieItemRow(movie: movie).frame(height: 90)
                        }
                        .buttonStyle(.plain)
                    }
                }

            }
            .listStyle(.plain)
        }
        .navigationBarTitle(viewModel.state.details?.name ?? "Details")
        .onAppear {
            Task {
                await viewModel.fetchDetails(for: actorId)
            }
        }
        .alert("Error", isPresented: showAlert) {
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

struct ActorBio: View {
    var profilePath: String?
    var biography: String?

    var bio: String {
        biography == nil || biography == "" ? "No info" : biography!
    }

    var body: some View {
        HStack(alignment: .center, spacing: AppDimensions.large) {
            if let path = profilePath {
                AppImage(
                    url: BASE_POSTER_IMAGE_URL + path,
                    placeholder: "personPoster"
                )
                .modifier(PosterImageModifier())
            }

            Text(bio).font(.caption).frame(maxWidth: .infinity)
        }
    }
}

// A fixed height should be given
struct MovieItemRow: View {
    let movie: SimpleMovie

    var rating: Double { movie.voteAverage / 2.0 }

    var body: some View {
        HStack(spacing: AppDimensions.medium) {
            AppImage(
                url: BASE_BACKDROP_IMAGE_URL + (movie.backdropPath ?? ""),
                placeholder: "moviePoster"
            )
            .frame(maxHeight: .infinity)
            .modifier(PlainPosterImageModifier(aspectRatio: 1.4))

            VStack(spacing: AppDimensions.medium) {
                Text(movie.title).font(.title2).lineLimit(2)

                RateView(stars: rating).frame(width: 120)
            }.frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    MovieItemRow(
        movie: SimpleMovie(
            id: 2,
            posterPath: nil,
            backdropPath: "/rvRGFevvZK48onX0PYI1eQLbuJd.jpg",
            title: "hello this is a long long text",
            voteAverage: 8.6,
        )
    ).frame(height: 100)
}

internal struct PlainPosterImageModifier: ViewModifier {
    var aspectRatio: CGFloat = 0.65

    func body(content: Content) -> some View {
        content
            .aspectRatio(self.aspectRatio, contentMode: .fit)
            .cornerRadius(22)
    }
}
