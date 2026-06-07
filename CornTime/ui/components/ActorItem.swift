//
//  ActorItem.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//
import SwiftUI

 struct ActorItem: View {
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
