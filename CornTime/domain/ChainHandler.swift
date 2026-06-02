//
//  ChainHandler.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation

protocol ChainHandler{
    associatedtype Request
    associatedtype Next: ChainHandler where Next.Request == Request
    
    var next: Next? { get }
    
    func handle(_ request: Request) async throws
}

extension ChainHandler{
    func invoke(_ request: Request) async throws{
        try await handle(request)
        try await next?.invoke(request)
    }
}
