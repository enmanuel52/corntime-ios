//
//  MovieItemRow.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//
import SwiftUI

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
