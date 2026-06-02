//
//  MovieDetailsVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Observation

@Observable
class MovieDetailsVM {

    let dataSource: MoviesDS

    var state: MovieDetailsState = .init()

    init(dataSource: MoviesDS) {
        self.dataSource = dataSource
    }

    func fetchDetails(for id: Int) async {
        state.loading = true

        let result = await dataSource.get(id: id)
        switch result {
        case .success(let details):
            state.details = details
        case .failure(let error):
            state.errorMessage = error.message
        }

        state.loading = false
    }

    func dismissDialog() {
        state.errorMessage = nil
    }
}

@Observable
class MovieDetailsState {
    var details: MovieDetails? = nil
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
}
