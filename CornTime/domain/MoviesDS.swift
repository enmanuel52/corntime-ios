//
//  MoviesDataSource.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

public protocol MoviesDS {

    func getUpcoming(page: Int) async -> Result<Page<Movie>, NetworkError>
    func getNowPlaying(page: Int) async -> Result<Page<Movie>, NetworkError>
    func getTopRated(page: Int) async -> Result<Page<Movie>, NetworkError>
    func getPopular(page: Int) async -> Result<Page<Movie>, NetworkError>
    
    func get(id: String) async -> Result<MovieDetails, NetworkError>
}
