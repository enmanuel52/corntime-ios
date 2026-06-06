//
//  WatchlistDS.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

public protocol UserMoviesDS {

    func addToWatchlist(movieId: Int) async -> Result<Void, NetworkError>
    func deleteFromWatchlist(movieId: Int) async -> Result<Void, NetworkError>

    func getWatchlistPageBy(page: Int) async -> Result<
        Page<Movie>, NetworkError
    >

    func getMovieUserState(movieId: Int) async -> Result<
        MovieUserState, NetworkError
    >
}
