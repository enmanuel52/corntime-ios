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

    var state: MovieDetailsState? = nil

    init(getDetailsChainHandler: GetAllMovieDetailsChainHandler) {
        self.getDetailsChainHandler = getDetailsChainHandler
    }

    func fetchDetails(for id: Int) async {
        state = .init(movieId: id)

        if let uiState = state {
            uiState.loading = true
            do {
                try await getDetailsChainHandler.invoke(uiState)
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
}

@Observable
class MovieDetailsState {
    let movieId: Int
    var details: MovieDetails? = nil
    var credits: MovieCredits? = nil
    var loading = false
    var errorMessage: String? = nil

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

extension MovieCredits{
    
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
