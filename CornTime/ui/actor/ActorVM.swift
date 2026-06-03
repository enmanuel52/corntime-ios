//
//  ActorVM.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import Foundation
import Observation

@Observable
class ActorVM {

    let getDetailsChainHandler: GetAllActorDetailsChainHandler

    var state: ActorDetailsState = .init()

    init(getDetailsChainHandler: GetAllActorDetailsChainHandler) {
        self.getDetailsChainHandler = getDetailsChainHandler
    }

    func fetchDetails(for actorId: Int) async {
        state.actorId = actorId

        state.loading = true
        do {
            try await getDetailsChainHandler.invoke(state)
        } catch let error as NetworkError {
            state.errorMessage = error.message
        } catch {
            state.errorMessage = error.localizedDescription
        }
        state.loading = false

    }

    func dismissDialog() {
        state.errorMessage = nil
    }

}

@Observable
class ActorDetailsState {
    var actorId: Int = -1
    var details: ActorDetails? = nil
    var knownMovies = [KnownMovie]()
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
