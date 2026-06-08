import Foundation
//
//  MoviesViewModel.swift
//  CornTime
//
//  Created by Enmanuel on 5/29/26.
//
import Observation

@Observable
class MoviesVM {

    let dataSource: MoviesDS

    var state = MoviesState()

    init(dataSource: MoviesDS) {
        self.dataSource = dataSource
    }

    func onLoadData() {
        Task {
            await loadData()
        }
    }

    private func loadData() async {
        state.loading = true

        func handleError(_ error: NetworkError) {
            print(error)
            state.errorMessage = error.message
            state.loading = false
            return
        }

        await withTaskGroup { group in
            for section in MovieSection.allCases {
                group.addTask {
                    let result = await self.dataSource.getBySection(
                        page: 1,
                        section: section
                    )
                    return (section: section, result: result)
                }
            }

            for await item in group {
                switch item.result {
                case .success(let movies):
                    state.movies[item.section] = movies.data
                case .failure(let error):
                    group.cancelAll()
                    handleError(error)
                    return
                }
            }

        }

        state.loading = false
    }

    func dismissDialog() {
        state.errorMessage = nil
    }

}

@Observable
class MoviesState {
    var movies = [MovieSection: [Movie]]()
    var loading = false
    var errorMessage: String? = nil

    var showAlert: Bool {
        get {
            errorMessage != nil
        }
        set {
            if !newValue {
                errorMessage = nil
            }
        }
    }

    var moviesList: [(section: MovieSection, items: [Movie])] {
        movies
            .map { ($0.key, $0.value) }
            .sorted { lhs, rhs in
                if lhs.section.showOnTop {
                    return true
                }
                if rhs.section.showOnTop {
                    return false
                }

                return lhs.section.rawValue < rhs.section.rawValue
            }
    }
}

extension MovieSection {

    /**
        ensure the main section shows on top
     */
    var showOnTop: Bool {
        switch self {
        case .nowPlaying:
            true
        default: false
        }
    }
}
