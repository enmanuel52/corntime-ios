//
//  WatchlistVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Combine
import Foundation

@Observable
class WatchlistVM {
    let dataSource: UserMoviesDS

    let paging: Paging<Movie>

    private(set) var cancellables = Set<AnyCancellable>()
    private(set) var loadPageTask: Task<Void, Never>? = nil
    private(set) var initialized = false

    init(dataSource: UserMoviesDS) {
        self.dataSource = dataSource

        self.paging = Paging { page in
            let page = await dataSource.getWatchlistPageBy(page: page)

            return page.map { $0.getResult() }
        }
    }

    deinit {
        loadPageTask?.cancel()
        cancellables.forEach { $0.cancel() }
    }

    /**
        when nil load the first page
     */
    func onAppearMovie(_ movie: Movie?) {
        guard movie == paging.items.last else {
            return
        }

        if initialized && movie == nil  {
            return
        }
        
        if movie == nil {
            initialized = true
        }

        loadPageTask?.cancel()
        loadPageTask = Task {
            await paging.loadNext()
        }
    }

}
