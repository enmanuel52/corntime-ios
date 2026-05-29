//
//  MoviesDataSource.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//

import Foundation

public protocol MoviesDS{
    
    func getUpcoming(page: Int) async -> Result<Page<Movie>, NetworkError>
}
