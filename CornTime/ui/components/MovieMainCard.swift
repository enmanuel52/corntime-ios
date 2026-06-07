//
//  MovieMainCard.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//

import SwiftUI

struct MovieMainCard: View {
    let movie: Movie
    let onItem: () -> Void

    var body: some View {
        Button {
            onItem()
        } label: {
            VStack(spacing: AppDimensions.medium) {
                DetailsImage(url: movie.backdropPath ?? "")
                    .modifier(PosterImageModifier(aspectRatio: 1.7))
                
                HStack {
                    Text(movie.title)
                        .font(.title2)
                        .lineLimit(1)

                    RateView(
                        stars: movie.voteAverage / 2,
                        spacing: 1
                    )
                    .frame(width: 80)
                }

            }
        }
        .buttonStyle(.plain)
    }
}
