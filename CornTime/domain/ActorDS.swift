//
//  ActorDS.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

public protocol ActorDS{
    func get(id: Int) async -> Result<ActorDetails, NetworkError>
    
    func getKnownMovies(actorId: Int) async -> Result<[SimpleMovie], NetworkError>
}
