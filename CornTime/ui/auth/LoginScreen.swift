//
//  LoginScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import SwiftUI
import ComposableArchitecture

struct LoginScreen: View {
    @Bindable var store: StoreOf<LoginReducer>
    let onLoggedIn: () -> Void
    @Environment(\.openURL) private var openURL
    @Environment(\.dismiss) private var dismiss

    var showAlert: Binding<Bool> {
        Binding(
            get: { store.showAlert == true },
            set: { newValue in
                if newValue == false {
                    store.send(.dismissAlert)
                }
            }
        )
    }

    var body: some View {
        if store.loading {
            ProgressView("Logging in")
        }
        ScrollView(showsIndicators: false) {
            VStack {
                VStack(spacing: AppDimensions.large) {
                    Lottie()
                        .scaledToFit()
                        .frame(maxHeight: 80)

                    Text("Log In").font(.title2).bold()

                    Text(
                        "To log in into your account in the application, enter your username and password"
                    ).textParragraph()

                    BasicField(
                        text: $store.username,
                        label: String(localized: "Username"),
                        leadingImage: "envelope",
                        error: store.usernameError,
                    )

                    PassworField(
                        text: $store.password,
                        label: String(localized: "Password"),
                        leadingImage: "lock.rectangle",
                        error: store.passwordError,
                    )

                    FilledButton(label: String(localized: "Log In")) {
                        store.send(.loginButtonTapped)
                    }
                    .disabled(!store.buttonEnabled)

                    CreateAcountSectionLabel()

                    FilledButton(label: String(localized: "Create an account"))
                    {
                        openURL(
                            URL(string: "https://www.themoviedb.org/signup")!
                        )
                    }.tint(.textFieldBackground)
                        .foregroundColor(.blue)

                    FilledButton(
                        label: String(localized: "Sign in with Apple"),
                        leadingImage: "apple.logo"
                    ) {
                        // something here
                    }
                    .tint(.textFieldBackground)
                    .foregroundColor(.primary)
                }
            }.formGroup()

            FooterText()
        }
        .formBackground()
        .scrollBounceBehavior(.basedOnSize)
        .alert("Error", isPresented: showAlert) {
            Button("Accept", role: .close) {
                store.send(.dismissAlert)
            }
        } message: {
            if let message = store.errorMessage {
                Text(message)
            }
        }
        .onChange(
            of: store.succeed,
            { _, succeed in
                if succeed {
                    onLoggedIn()
                    dismiss()
                }
            }
        )
    }
}

private struct FooterText: View {
    var body: some View {
        Text(
            """
            By clicking \"Continue\" I have read and agree
            with the [Terms and Privacy Policy](https://github.com)
            """,
        )
        .textParragraph()
    }
}

private struct CreateAcountSectionLabel: View {
    var body: some View {
        HStack(spacing: AppDimensions.medium) {
            Color.secondary
                .frame(maxHeight: 1)

            Text("Don't have an account yet?")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(1)
                .layoutPriority(1)

            Color.secondary
                .frame(maxHeight: 1)
        }
    }
}

extension View {

    fileprivate func formGroup() -> some View {
        padding()
            .background(.formGroupBackground)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .padding()
    }

    fileprivate func formBackground() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(.formBackground)
    }

    fileprivate func textParragraph() -> some View {
        font(.subheadline)
            .foregroundColor(.secondary)
            .lineLimit(3)
            .multilineTextAlignment(.center)
    }
}

#Preview {
    @Previewable @State var text = "hi there"

    Form {

        FilledButton(label: "Log In") {}

        CreateAcountSectionLabel()
    }
}
