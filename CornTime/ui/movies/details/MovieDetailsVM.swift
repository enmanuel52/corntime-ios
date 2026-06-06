//
//  MovieDetailsVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/1/26.
//

import Foundation
import Observation

@Observable
class MovieDetailsVM {

    let getDetailsChainHandler: GetAllMovieDetailsChainHandler
    let userMoviesDS: UserMoviesDS

    var state: MovieDetailsState? = nil

    init(
        getDetailsChainHandler: GetAllMovieDetailsChainHandler,
        userMoviesDS: UserMoviesDS
    ) {
        self.getDetailsChainHandler = getDetailsChainHandler
        self.userMoviesDS = userMoviesDS
    }

    func fetchDetails(for id: Int) async {
        state = .init(movieId: id)

        if let uiState = state {
            uiState.loading = true
            do {
                try await getDetailsChainHandler.invoke(uiState)

                await checkWatchlist()
            } catch let error as NetworkError {
                uiState.errorMessage = error.message
            } catch {
                uiState.errorMessage = error.localizedDescription
            }

            uiState.loading = false
        }
    }

    func dismissDialog() {
        state?.errorMessage = nil
    }

    func addToWatchlist() async {
        if let uiState = state {
            uiState.loading = true

            let result = await userMoviesDS.addToWatchlist(
                movieId: uiState.movieId
            )

            switch result {
            case .success(_):
                uiState.watchlist = true
            case .failure(let error):
                uiState.errorMessage = error.localizedDescription
            }

            uiState.loading = false
        }
    }

    func removeWatchlist() async {
        if let uiState = state {
            uiState.loading = true

            let result = await userMoviesDS.deleteFromWatchlist(
                movieId: uiState.movieId
            )

            switch result {
            case .success(_):
                uiState.watchlist = false
            case .failure(let error):
                uiState.errorMessage = error.localizedDescription
            }

            uiState.loading = false
        }
    }

    private func checkWatchlist() async {
        if let uiState = state {

            let result = await userMoviesDS.getMovieUserState(
                movieId: uiState.movieId
            )

            switch result {
            case .success(let info):
                uiState.watchlist = info.watchlist
            case .failure(let error):
                print(error.message)
            }
        }
    }
}

@Observable
class MovieDetailsState {
    let movieId: Int
    var details: MovieDetails? = nil
    var credits: MovieCredits? = nil
    var loading = false
    var errorMessage: String? = nil
    var watchlist: Bool? = nil

    init(movieId: Int) {
        self.movieId = movieId
    }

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

extension Crew {
    var toPerson: PersonUi {
        PersonUi(id: id, name: name, profilePath: profilePath ?? "")
    }
}

extension Cast {
    var toPerson: PersonUi {
        PersonUi(id: id, name: name, profilePath: profilePath ?? "")
    }
}

extension MovieCredits {

    var crewUi: [PersonUi] {
        crew.map(\.toPerson)
    }

    var castUi: [PersonUi] {
        cast.map(\.toPerson)
    }
}

struct PersonUi: Identifiable, Hashable, Comparable {
    static func < (lhs: PersonUi, rhs: PersonUi) -> Bool {
        lhs.popularity < rhs.popularity
    }

    let id: Int
    let name: String
    let profilePath: String
    let popularity: Double = 0.0
}
