//
//  MovieItemCard.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//
import SwiftUI

struct MovieItemCard: View {
    let title: String
    let posterUrl: String
    let voteAverage: Double
    let onItem: () -> Void

    var rating: CGFloat { voteAverage / 2.0 }

    var body: some View {
        VStack(alignment: .center) {
            Button {
                onItem()
            } label: {
                AppImage(url: BASE_POSTER_IMAGE_URL + posterUrl, placeholder: "moviePoster")
            }
            .buttonStyle(.plain)
            .modifier(PosterImageModifier())

            Text(title).font(.title3).lineLimit(1)

            RateView(stars: rating).frame(width: 120)
        }
    }
}

internal struct PosterImageModifier: ViewModifier {
    let aspectRatio: CGFloat = 0.65

    func body(content: Content) -> some View {
        content
            .aspectRatio(self.aspectRatio, contentMode: .fit)
            .cornerRadius(28)
            .shadow(radius: 8, x: 0, y: 8)
    }
}

#Preview {
    MovieItemCard(
        title: "hello",
        posterUrl: "/54roTwbX9fltg85zjsmrooXAs12.jpg",
        voteAverage: 4.0,
        onItem: {}
    ).frame(width: 200)
}
