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
    let dataSource: WatchlistDS

    let paging: Paging<Movie>

    private(set) var cancellables = Set<AnyCancellable>()
    private(set) var loadPageTask: Task<Void, Never>? = nil

    init(dataSource: WatchlistDS) {
        self.dataSource = dataSource

        self.paging = Paging { page in
            let page = await dataSource.getPageBy(page: page)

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

        loadPageTask?.cancel()
        loadPageTask = Task {
            await paging.loadNext()
        }
    }

}
