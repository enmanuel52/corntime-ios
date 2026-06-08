//
//  CategoryVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/7/26.
//

import Combine

class SectionVM{
    let dataSource: MoviesDS
    let paging: Paging<Movie>
    let section: MovieSection
    
    private(set) var cancellables = Set<AnyCancellable>()
    private(set) var loadPageTask: Task<Void, Never>? = nil
    private(set) var initialized = false
    
    init(dataSource: MoviesDS, section: MovieSection) {
        self.dataSource = dataSource
        self.section = section
        
        paging = Paging{ page in
            let page = await dataSource.getBySection(page: page, section: section)

            return page.map { $0.getResult() }
        }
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
}
