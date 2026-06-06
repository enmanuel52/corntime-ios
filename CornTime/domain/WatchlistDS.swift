//
//  WatchlistDS.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Foundation

public protocol WatchlistDS{
    
    func add(movieId: Int) async -> Result<Void, NetworkError>
    func delete(movieId: Int) async -> Result<Void, NetworkError>
    
    func getPageBy(page: Int) async -> Result<Page<Movie>, NetworkError>
}
