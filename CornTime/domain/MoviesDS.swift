//
//  MoviesDataSource.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

public protocol MoviesDS {

    func getBySection(page: Int, section: MovieSection) async -> Result<Page<Movie>, NetworkError>
    
    func get(id: Int) async -> Result<MovieDetails, NetworkError>
    func getCredits(id: Int) async -> Result<MovieCredits, NetworkError>
    
    func getPageBy(query: String, page: Int) async -> Result<Page<Movie>, NetworkError>
}
