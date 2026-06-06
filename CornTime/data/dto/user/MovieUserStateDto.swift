//
//  MovieUserState.swift
//  CornTime
//
//  Created by Enmanuel on 6/6/26.
//

import Foundation

struct MovieUserStateDto: Codable {
    let id: Int
    let favorite: Bool
    let rated: Bool
    let watchlist: Bool

    func toModel() -> MovieUserState {
        MovieUserState(
            id: id,
            favorite: favorite,
            rated: rated,
            watchlist: watchlist
        )
    }
}
