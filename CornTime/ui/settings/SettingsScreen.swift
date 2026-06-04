//
//  SettingsScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/3/26.
//

import SwiftUI

struct SettingsScreen: View {
    @State var viewModel: SettingsVM
    let navToLogin: () -> Void

    var theme: Binding<Theme> {
        Binding(
            get: { viewModel.state.userPref.theme },
            set: { viewModel.onTheme($0) }
        )
    }

    var body: some View {
        Form {
            Section("Account") {
                if let user = viewModel.state.user {
                    UserRow(user: user)
                } else {
                    Button("Log in", action: navToLogin)
                }
            }

            Section("Appearance") {
                Picker("Appearance", selection: theme) {
                    ForEach(Theme.allCases, id: \.self) {
                        Text($0.message)
                    }
                }
                .pickerStyle(.inline)
                .labelsHidden()
            }

            if viewModel.state.user != nil {
                Section {
                    Button {
                        viewModel.dismissDialog()
                    } label: {
                        Text("Log out").foregroundColor(.red)
                    }
                } header: {
                    Text("Danger").foregroundColor(.red.opacity(0.5))
                }
            }
        }
        .navigationTitle("Settings")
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

struct UserRow: View {
    var user: User
    var body: some View {
        HStack(spacing: AppDimensions.large) {
            AppImage(
                url: BASE_IMAGE_URL + (user.avatarPath ?? ""),
                placeholder: "personPoster"
            )
            .aspectRatio(1.0, contentMode: .fit)
            .frame(width: 70)
            .cornerRadius(50)

            VStack(alignment: .leading, spacing: AppDimensions.small) {
                Text(user.name).font(.headline).bold()
                Text(user.username).font(.caption)
            }
        }
    }
}

#Preview {
    Form {
        UserRow(
            user: User(
                username: "johndoe",
                name: "John Doe",
                avatarPath: nil
            )
        )
    }

}
