//
//  Route.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

enum Route: Hashable{
//    case home -> movies
    case movieDetails(Int)
    case actorDetails(Int)
    case login
    case section(MovieSection)
}
