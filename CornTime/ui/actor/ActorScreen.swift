//
//  ActorScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/2/26.
//

import SwiftUI

struct ActorScreen: View {
    let actorId: Int
    @State var viewModel: ActorVM
    let navToMovieDetails: (Int) -> Void

    var body: some View {
        VStack {
            if viewModel.state.loading {
                ProgressView("loading movies")
            }
            Text("Actor Screen \(actorId)")
        }.navigationBarTitle(viewModel.state.details?.name ?? "Details")
            .onAppear {
                Task {
                    await viewModel.fetchDetails(for: actorId)
                }
            }
            .alert("Error", isPresented: $viewModel.state.showAlert) {
                Button("Accept", role: .close) {
                    viewModel.dismissDialog()
                }
            } message: {
                if let message = viewModel.state.errorMessage {
                    Text(message)
                }
            }
    }
}
