//
//  LoginScreen.swift
//  CornTime
//
//  Created by Enmanuel on 6/4/26.
//

import SwiftUI

struct LoginScreen: View {
    @State var viewModel: LoginVM
    let onLoggedIn: () -> Void
    @Environment(\.openURL) private var openURL
    @Environment(\.dismiss) private var dismiss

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
            ProgressView("Loading movies")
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
                        text: $viewModel.state.username,
                        label: String(localized:"Username"),
                        leadingImage: "envelope",
                        error: viewModel.state.usernameError,
                    )

                    PassworField(
                        text: $viewModel.state.password,
                        label: String(localized:"Password"),
                        leadingImage: "lock.rectangle",
                        error: viewModel.state.passwordError,
                    )

                    FilledButton(label: String(localized:"Log In")) {
                        Task { await viewModel.login() }
                    }
                    .disabled(!viewModel.state.isInputValid)

                    CreateAcountSectionLabel()

                    FilledButton(label: String(localized:"Create an account")) {
                        openURL(
                            URL(string: "https://www.themoviedb.org/signup")!
                        )
                    }.tint(.textFieldBackground)
                        .foregroundColor(.blue)

                    FilledButton(
                        label: String(localized:"Sign in with Apple"),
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
                viewModel.dismissDialog()
            }
        } message: {
            if let message = viewModel.state.errorMessage {
                Text(message)
            }
        }
        .onChange(
            of: viewModel.state.succeed,
            { _, succeed in
                if succeed {
                    onLoggedIn()
                    dismiss()
                }
            }
        )
    }
}

struct FooterText: View {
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

struct CreateAcountSectionLabel: View {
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

struct FilledButton: View {
    let label: String
    var leadingImage: String? = nil
    let onClick: () -> Void

    var body: some View {
        Button(
            action: onClick,
            label: {
                HStack(spacing: AppDimensions.medium) {
                    if let image = leadingImage {
                        LeadingIcon(image: image)
                    }
                    Text(label)
                        .font(.body)
                }
                .padding(AppDimensions.buttonPadding)
                .frame(maxWidth: .infinity)
            }
        )
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
    }
}

struct PassworField: View {
    let text: Binding<String>
    let label: String
    let leadingImage: String?
    var error: String?
    @State private var showError = true

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                if let image = leadingImage {
                    LeadingIcon(image: image)
                }
                SecureField(label, text: text)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            .textFieldStyle(leadingImage: leadingImage != nil)
            .animation(nil, value: showError)

            if showError {
                Text(error ?? "").foregroundColor(.red)
                    .transition(.scale)
                    .animation(.default, value: error)
            }

        }
        .onChange(of: error) { _, newValue in
            withAnimation {
                showError = newValue != nil
            }
        }
    }
}

struct BasicField: View {
    let text: Binding<String>
    let label: String
    let leadingImage: String?
    var error: String?
    @State private var showError = true

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                if let image = leadingImage {
                    LeadingIcon(image: image)
                }
                TextField(label, text: text)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }
            .textFieldStyle(leadingImage: leadingImage != nil)
            .animation(nil, value: showError)

            if showError {
                Text(error ?? "").foregroundColor(.red)
                    .transition(.scale)
                    .animation(.default, value: error)
            }

        }
        .onChange(of: error) { _, newValue in
            withAnimation {
                showError = newValue != nil
            }
        }
    }
}

struct LeadingIcon: View {
    let image: String
    var body: some View {
        Image(systemName: image).resizable()
            .aspectRatio(contentMode: .fit)
            .frame(height: 18)
            .foregroundColor(.secondary)
    }
}

let textFieldCornerRadius = 12.0

extension View {
    /**
     @param [leadingImage] for the padding
     */
    func textFieldStyle(leadingImage: Bool) -> some View {
        padding(.vertical, AppDimensions.textField)
            .padding(
                .horizontal,
                leadingImage
                    ? AppDimensions.textField : AppDimensions.textFieldHPadding
            )
            .background(.textFieldBackground)
            .clipShape(RoundedRectangle(cornerRadius: textFieldCornerRadius))
    }

    func textParragraph() -> some View {
        font(.subheadline)
            .foregroundColor(.secondary)
            .lineLimit(3)
            .multilineTextAlignment(.center)
    }

    func formGroup() -> some View {
        padding()
            .background(.formGroupBackground)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .padding()
    }

    func formBackground() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(.formBackground)
    }
}

#Preview {
    @Previewable @State var text = "hi there"

    Form {
        BasicField(
            text: $text,
            label: "this is a label",
            leadingImage: nil,
            error: nil
        ).frame(maxWidth: .infinity)
            .padding(12)
        BasicField(
            text: $text,
            label: "this is a label",
            leadingImage: "envelope.fill",
            error: "hi there"
        ).frame(maxWidth: .infinity)
            .padding(12)

        FilledButton(label: "Log In") {}

        CreateAcountSectionLabel()
    }
}
