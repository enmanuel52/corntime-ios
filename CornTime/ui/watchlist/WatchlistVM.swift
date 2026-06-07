//
//  WatchlistVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Combine
import Foundation
import SwiftUI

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

        if initialized && movie == nil {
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

    func onDelete(of offsets: IndexSet) {
        let movies = offsets.map { index in
            paging.items[index]
        }

        Task {
            await withTaskGroup { group in
                for movive in movies {
                    group.addTask {
                        await self.dataSource.deleteFromWatchlist(
                            movieId: movive.id
                        )

                    }
                }
            }
        }

        paging.items.remove(atOffsets: offsets)
    }

}
