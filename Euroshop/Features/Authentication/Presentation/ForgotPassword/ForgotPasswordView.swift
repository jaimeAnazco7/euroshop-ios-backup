import SwiftUI
import DesignSystem

struct ForgotPasswordView: View {
    @State private var viewModel: ForgotPasswordViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let fieldHeight: CGFloat = 56
    }

    init(viewModel: ForgotPasswordViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    titleBlock
                        .padding(.top, 56)

                    subtitleText
                        .padding(.top, 12)

                    emailField
                        .padding(.top, 36)

                    if let error = viewModel.errorMessage {
                        errorBanner(error)
                            .padding(.top, 16)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    sendButton
                        .padding(.top, 28)
                }
                .padding(.horizontal, Metrics.hPad)
                .padding(.bottom, 40)
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
        }
        .navigationBarBackButtonHidden(false)
        .animation(.easeInOut(duration: 0.2), value: viewModel.errorMessage)
        .onChange(of: viewModel.isRequestSent) { _, isSent in
            if isSent {
                router.push(.forgotPasswordConfirmation(email: viewModel.email))
            }
        }
    }

    // MARK: - Subviews

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Recuperar")
            Text("Contraseña")
        }
        .font(theme.typography.title1)
        .foregroundStyle(theme.colors.dark.base)
    }

    private var subtitleText: some View {
        Text("Ingresa tu correo electrónico y te enviaremos un enlace para restablecer tu contraseña.")
            .font(theme.typography.bodyMedium)
            .foregroundStyle(theme.colors.grey.darkest)
    }

    private var emailField: some View {
        VStack(alignment: .leading, spacing: 6) {
            AuthTextField(
                placeholder: "Correo",
                text: $viewModel.email,
                icon: theme.icons.auth.email,
                keyboardType: .emailAddress
            )
            if let error = viewModel.emailError {
                Text(error)
                    .font(theme.typography.paragraphSmall)
                    .foregroundStyle(theme.colors.errorSemantic)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.15), value: viewModel.emailError)
    }

    private var sendButton: some View {
        Button {
            Task { await viewModel.requestReset() }
        } label: {
            ZStack {
                if viewModel.isLoading {
                    ProgressView().tint(theme.colors.background)
                } else {
                    Text("Enviar")
                        .font(theme.typography.button)
                        .foregroundStyle(theme.colors.background)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: Metrics.fieldHeight)
            .background(theme.colors.button.dark)
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .disabled(!viewModel.isFormValid || viewModel.isLoading)
        .opacity(!viewModel.isFormValid ? 0.55 : 1)
        .animation(.easeInOut(duration: 0.15), value: viewModel.isLoading)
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

#Preview("Light") {
    NavigationStack {
        ForgotPasswordView(
            viewModel: DependencyContainer.shared.makeForgotPassowrdViewModel()
        )
        .applyTheme(.euroshop)
    }
}

#Preview("Dark") {
    NavigationStack {
        ForgotPasswordView(
            viewModel: DependencyContainer.shared.makeForgotPassowrdViewModel()
        )
        .applyTheme(.euroshop)
        .preferredColorScheme(.dark)
    }
}
