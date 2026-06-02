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

                    Overview(text: details.overview).padding(.horizontal, AppDimensions.medium)
                    
                    
                }
            }
        }
        .navigationBarTitle("Details", displayMode: .inline)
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

private struct Overview: View {
    let text: String
    
    @State var isExpanded = false

    var body: some View {
        VStack {
            Text("Overview").bold()
            Button{
                isExpanded.toggle()
            } label: {
                Text(text)
                    .lineLimit(isExpanded ? Int.max : 3)
                    .animation(.default, value: isExpanded)
            }
            .buttonStyle(.plain)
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
