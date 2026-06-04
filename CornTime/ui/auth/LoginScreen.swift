//
//  LoginScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import SwiftUI

struct LoginScreen: View {
    @State var viewModel: LoginVM

    var showAlert: Binding<Bool> {
        Binding(
            get: { viewModel.state.showAlert == true },
            set: { newValue in
                viewModel.state.showAlert = newValue
            }
        )
    }

    var body: some View {
        if viewModel.state.loading {
            ProgressView("loading movies")
        }
        Form {
            Text("Log In").font(.largeTitle)

            BasicField(
                text: $viewModel.state.username,
                label: "Username",
                error: viewModel.state.usernameError,
            )

            PassworField(
                text: $viewModel.state.password,
                label: "Password",
                error: viewModel.state.passwordError,
            )

            Button("Log In") {
                Task { await viewModel.login() }
            }
            .disabled(!viewModel.state.isInputValid)

        }.alert("Error", isPresented: showAlert) {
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

struct PassworField: View {
    let text: Binding<String>
    let label: String
    var error: String?
    @State private var showError = true

    var body: some View {
        VStack(alignment: .leading) {
            SecureField(label, text: text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .animation(nil, value: showError)

            Group {
                if showError {
                    Text(error ?? "").foregroundColor(.red)
                        .transition(.scale)
                        .animation(.default, value: error)
                }
            }.onChange(of: error) { _, newValue in
                withAnimation {
                    showError = newValue != nil
                }
            }
        }
    }
}

struct BasicField: View {
    let text: Binding<String>
    let label: String
    var error: String?
    @State private var showError = true

    var body: some View {
        VStack(alignment: .leading) {
            TextField(label, text: text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .animation(nil, value: showError)

            Group {
                if showError {
                    Text(error ?? "").foregroundColor(.red)
                        .transition(.scale)
                        .animation(.default, value: error)
                }
            }.onChange(of: error) { _, newValue in
                withAnimation {
                    showError = newValue != nil
                }
            }
        }
    }
}
