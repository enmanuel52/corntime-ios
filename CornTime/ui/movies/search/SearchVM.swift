//
//  SearchVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/5/26.
//

import Combine
import Foundation

@Observable
class SearchVM {
    let dataSource: MoviesDS

    private(set) var paging: Paging<Movie>? = nil

    private(set) var cancellables = Set<AnyCancellable>()
    private(set) var loadPageTask: Task<Void, Never>? = nil

    private let querySubject = CurrentValueSubject<String, Never>("")

    init(dataSource: MoviesDS) {
        self.dataSource = dataSource
        
        onQuerySideEffect()
    }

    deinit {
        loadPageTask?.cancel()
        cancellables.forEach { $0.cancel() }
    }

    func onQuery(_ query: String) {
        querySubject.send(query)
    }

    /**
        when nil load the first page
     */
    func onAppearMovie(_ movie: Movie?) {
        guard movie == paging?.items.last else {
            return
        }

        loadPageTask?.cancel()
        loadPageTask = Task {
            await paging?.loadNext()
        }
    }

    /**
        updating paging with debounce
     */
    private func onQuerySideEffect() {
        let _ =
            querySubject
            .debounce(for: 0.5, scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { value in
                self.paging = self.getPagination(for: value)
                self.onAppearMovie(nil)
            }
            .store(in: &cancellables)
    }

    private func getPagination(for query: String) -> Paging<Movie> {
        Paging { page in
            let page = await self.dataSource.getPageBy(query: query, page: page)

            return page.map { $0.getResult() }
        }
    }

}

extension Page<Movie> {

    fileprivate func getInfo() -> PageInfo {
        PageInfo(page: page, totalPages: totalPages)
    }

    func getResult() -> PageResult<Movie> {
        PageResult(info: getInfo(), results: data)
    }
}
