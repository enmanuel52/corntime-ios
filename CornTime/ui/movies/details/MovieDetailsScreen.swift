//
//  MovieDetailsScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import SwiftUI

struct MovieDetailsScreen: View {
    @State var viewModel: MovieDetailsVM
    let movieId: Int
    let navToActorDetails: (Int) -> Void

    var showAlert: Binding<Bool> {
        Binding(
            get: { viewModel.state?.showAlert == true },
            set: { newValue in
                viewModel.state?.showAlert = newValue
            }
        )
    }
    var loading: Bool {
        viewModel.state?.loading == true
    }
    var watchlist: Bool? {
        viewModel.state?.watchlist
    }

    var body: some View {
        VStack {
            if loading {
                ProgressView("loading movies")
            }

            ScrollView {
                if let details = viewModel.state?.details {
                    DetailsImage(url: details.backdropPath)

                    Information(
                        title: details.title,
                        year: details.releaseYear,
                        rating: details.voteAverage / 2.0,
                        genres: details.formattedGenres,
                        duration: details.duration
                    ).padding(.horizontal, AppDimensions.medium)

                    Overview(
                        text: details.overview,
                    ).padding(
                        .horizontal,
                        AppDimensions.medium
                    )
                }

                if let credits = viewModel.state?.credits {
                    PersonRow(
                        label: "Cast",
                        persons: credits.castUi
                    ) { navToActorDetails($0.id) }

                    PersonRow(
                        label: "Crew",
                        persons: credits.crewUi
                    ) { navToActorDetails($0.id) }
                }
            }
        }
        .navigationBarTitle("Details", displayMode: .inline)
        .toolbar {
            if let saved = watchlist {
                Button {
                    Task {
                        if saved {
                            await viewModel.removeWatchlist()
                        } else {
                            await viewModel.addToWatchlist()
                        }
                    }
                } label: {
                    Image(systemName: saved ? "bookmark.fill" : "bookmark")
                }
            }
        }
        .onAppear {
            Task {
                await viewModel.fetchDetails(for: movieId)
            }
        }
        .alert("Error", isPresented: showAlert) {
            Button("Accept", role: .close) {
                viewModel.dismissDialog()
            }
        } message: {
            if let message = viewModel.state?.errorMessage {
                Text(message)
            }
        }
    }
}

private struct PersonRow: View {
    let label: String
    let persons: [PersonUi]
    let onClick: (PersonUi) -> Void

    init(
        label: String,
        persons: [PersonUi],
        onClick: @escaping (PersonUi) -> Void
    ) {
        self.label = label
        self.persons = Array(Set(persons))
        self.onClick = onClick
    }

    var body: some View {
        Section {
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: AppDimensions.medium) {
                    ForEach(persons) { person in
                        ActorItem(
                            person: person,
                            onClick: {
                                onClick(person)
                            }
                        ).frame(width: 160)
                            .modifier(
                                ContentPadding(item: person, list: persons)
                            )
                    }
                }
            }
        } header: {
            SectionLabel(label: label)
        }
    }
}

struct SectionLabel: View {
    let label: String

    var body: some View {
        Text(label)
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundStyle(.gray)
            .padding()
    }
}

#Preview("label") {
    SectionLabel(label: "This is a label")
}
private struct ActorItem: View {
    let person: PersonUi
    let onClick: () -> Void

    var body: some View {
        VStack {
            Button {
                onClick()
            } label: {
                AppImage(
                    url: BASE_POSTER_IMAGE_URL + person.profilePath,
                    placeholder: "personPoster"
                )
            }
            .buttonStyle(.plain)
            .modifier(PosterImageModifier())

            Text(person.name).lineLimit(1)
        }
    }

}

private struct Overview: View {
    let text: String
    @State var isOverviewExpanded = false

    var body: some View {
        Section {
            Button {
                withAnimation { isOverviewExpanded.toggle() }
            } label: {
                Text(text)
                    .font(.caption)
                    .lineLimit(isOverviewExpanded ? Int.max : 3)
            }
            .buttonStyle(.plain)
        } header: {
            SectionLabel(label: "Overview")
        }
    }
}

private struct Information: View {
    let title: String
    let year: String
    let rating: Double
    let genres: String
    let duration: String

    var body: some View {
        VStack(alignment: .leading) {
            Text(title + "(\(year))")
                .font(.title2)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity)
                .lineLimit(1)

            HStack {
                Text(genres + " - " + duration)
                    .font(.default)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .lineLimit(1)

                RateView(stars: rating, spacing: 2)
                    .frame(width: 120)
            }
        }
    }
}

#Preview {
    Information(
        title: "This is some title, let's see how it goes",
        year: "2023",
        rating: 4.5,
        genres: "Action/ Comedy",
        duration: "1h 30m"
    )
}

private struct DetailsImage: View {
    let url: String

    var body: some View {
        AsyncImage(url: URL(string: BASE_BACKDROP_IMAGE_URL + url)) { image in
            image.resizable()
                .frame(maxWidth: .infinity)
                .scaledToFit()
        } placeholder: {
            Image("movieBackdrop")
                .frame(maxWidth: .infinity)
                .scaledToFit()
        }
    }
}
