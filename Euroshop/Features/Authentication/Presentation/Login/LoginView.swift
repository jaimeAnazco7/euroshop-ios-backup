import SwiftUI
import DesignSystem

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router
    private let onSuccess: () -> Void

    @State private var appeared = false

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let fieldHeight: CGFloat = 56
        static let inputSpacing: CGFloat = 14
    }

    init(viewModel: LoginViewModel, onSuccess: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onSuccess = onSuccess
    }

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    titleBlock
                        .padding(.top, 56)

                    inputFields
                        .padding(.top, 36)

                    rememberRow
                        .padding(.top, 16)

                    if viewModel.isAccountLocked {
                        lockedBanner
                            .padding(.top, 16)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    } else if let error = viewModel.errorMessage {
                        errorBanner(error)
                            .padding(.top, 16)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    signInButton
                        .padding(.top, 28)

                    loginDivider
                        .padding(.vertical, 28)

                    socialRow

                    footerLink
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, 40)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
        }
        .opacity(appeared ? 1 : 0)
        .onAppear {
            withAnimation(.easeOut(duration: 0.35)) { appeared = true }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.errorMessage)
        .animation(.easeInOut(duration: 0.2), value: viewModel.isAccountLocked)
        .onChange(of: viewModel.isAuthenticated) { _, isAuthenticated in
            if isAuthenticated { onSuccess() }
        }
    }

    // MARK: - Subviews

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: -2) {
            Text("Hey")
            Text("Bienvenido")
            Text("De Vuelta")
        }
        .font(theme.typography.title1)
        .foregroundStyle(theme.colors.dark.base)
    }

    private var inputFields: some View {
        VStack(spacing: Metrics.inputSpacing) {
            AuthTextField(
                placeholder: "Correo",
                text: $viewModel.email,
                icon: theme.icons.auth.email,
                keyboardType: .emailAddress
            )
            AuthTextField(
                placeholder: "Contraseña",
                text: $viewModel.password,
                icon: theme.icons.auth.lockCircle,
                isSecure: true
            )
        }
    }

    private var rememberRow: some View {
        HStack {
            Button {
                viewModel.rememberPassword.toggle()
            } label: {
                HStack(spacing: 8) {
                    Image(systemName: viewModel.rememberPassword ? "checkmark.square.fill" : "square")
                        .font(.system(size: 20))
                        .foregroundStyle(viewModel.rememberPassword ? theme.colors.textPrimary : theme.colors.grey.darkest)
                    Text("Recordar")
                        .font(theme.typography.link)
                        .foregroundStyle(theme.colors.grey.darkest)
                }
            }
            .buttonStyle(.plain)
            .animation(.easeInOut(duration: 0.15), value: viewModel.rememberPassword)

            Spacer()

            forgotPasswordButton
        }
    }

    private var forgotPasswordButton: some View {
        Button("¿Olvidaste tu contraseña?") {
            router.push(.forgotPassword)
        }
        .buttonStyle(.plain)
        .font(theme.typography.link)
        .fontWeight(.semibold)
        .foregroundStyle(theme.colors.textPrimary)
    }

    private var lockedBanner: some View {
        HStack(spacing: 8) {
            Image(systemName: "lock.fill")
                .foregroundStyle(theme.colors.errorSemantic)
            Text(AuthError.accountLocked.errorDescription ?? "")
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.errorSemantic)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(theme.spacing.md)
        .background(theme.colors.errorContainer)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var signInButton: some View {
        Button {
            Task { await viewModel.login() }
        } label: {
            ZStack {
                if viewModel.isLoading {
                    ProgressView().tint(theme.colors.background)
                } else {
                    Text("Inscribirse")
                        .font(theme.typography.button)
                        .foregroundStyle(theme.colors.background)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.fieldHeight)
            .background(theme.colors.button.dark)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .disabled(!viewModel.isFormValid || viewModel.isLoading || viewModel.isAccountLocked)
        //.opacity((!viewModel.isFormValid || viewModel.isAccountLocked) ? 0.55 : 1)
        .animation(.easeInOut(duration: 0.15), value: viewModel.isLoading)
    }

    private var loginDivider: some View {
        HStack(spacing: 12) {
            Rectangle()
                .fill(theme.colors.border)
                .frame(height: 1)
            Text("o")
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.grey.darkest)
                .layoutPriority(1)
            Rectangle()
                .fill(theme.colors.border)
                .frame(height: 1)
        }
    }

    private var socialRow: some View {
        HStack(spacing: 12) {
            SocialLoginButton(image: theme.icons.social.facebook) { }
            SocialLoginButton(image: theme.icons.social.google) { }
            SocialLoginButton(image: Image(systemName: "apple.logo")) { }
        }
    }

    private var footerLink: some View {
        Button {
            router.push(.register)
        } label: {
            (
                Text("¿No tienes una cuenta? ")
                    .foregroundStyle(theme.colors.grey.darkest)
                + Text("Regístrate")
                    .bold()
                    .foregroundStyle(theme.colors.textPrimary)
            )
            .font(theme.typography.link)
            .multilineTextAlignment(.center)
        }
        .buttonStyle(.plain)
    }

    private func errorBanner(_ message: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: "exclamationmark.circle.fill")
                .foregroundStyle(theme.colors.errorSemantic)
            Text(message)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.errorSemantic)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(theme.spacing.md)
        .background(theme.colors.errorContainer)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

// MARK: - SocialLoginButton

private struct SocialLoginButton: View {
    let image: Image
    let action: () -> Void

    @Environment(\.theme) private var theme

    var body: some View {
        Button(action: action) {
            image
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: 22, height: 22)
                .foregroundStyle(theme.colors.grey.darkest)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(theme.colors.surfaceVariant)
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Previews

#Preview("Light") {
    LoginView(
        viewModel: DependencyContainer.shared.makeLoginViewModel(),
        onSuccess: {}
    )
    .applyTheme(.euroshop)
}

#Preview("Dark") {
    LoginView(
        viewModel: DependencyContainer.shared.makeLoginViewModel(),
        onSuccess: {}
    )
    .applyTheme(.euroshop)
    .preferredColorScheme(.dark)
}
