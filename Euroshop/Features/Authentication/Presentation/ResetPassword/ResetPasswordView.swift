import SwiftUI
import DesignSystem

struct ResetPasswordView: View {
    @State private var viewModel: ResetPasswordViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let fieldHeight: CGFloat = 56
        static let inputSpacing: CGFloat = 14
    }

    init(viewModel: ResetPasswordViewModel) {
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

                    inputFields
                        .padding(.top, 36)

                    if let error = viewModel.errorMessage {
                        errorBanner(error)
                            .padding(.top, 16)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    saveButton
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
        .onChange(of: viewModel.isSuccess) { _, isSuccess in
            if isSuccess { router.popToRoot() }
        }
    }

    // MARK: - Subviews

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Nueva")
            Text("Contraseña")
        }
        .font(theme.typography.title1)
        .foregroundStyle(theme.colors.textPrimary)
    }

    private var inputFields: some View {
        VStack(spacing: Metrics.inputSpacing) {
            fieldWithError(
                AuthTextField(
                    placeholder: "Nueva contraseña",
                    text: $viewModel.newPassword,
                    icon: theme.icons.auth.lockCircle,
                    isSecure: true
                ),
                error: viewModel.passwordError
            )
            fieldWithError(
                AuthTextField(
                    placeholder: "Confirmar contraseña",
                    text: $viewModel.confirmPassword,
                    icon: theme.icons.auth.lockCircle,
                    isSecure: true
                ),
                error: viewModel.confirmPasswordError
            )
        }
    }

    private var saveButton: some View {
        Button {
            Task { await viewModel.resetPassword() }
        } label: {
            ZStack {
                if viewModel.isLoading {
                    ProgressView().tint(theme.colors.background)
                } else {
                    Text("Guardar nueva contraseña")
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

    private func fieldWithError(_ field: some View, error: String?) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            field
            if let error {
                Text(error)
                    .font(theme.typography.paragraphSmall)
                    .foregroundStyle(theme.colors.errorSemantic)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .animation(.easeInOut(duration: 0.15), value: error)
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

#Preview("Light — Valid token") {
    NavigationStack {
        ResetPasswordView(
            viewModel: DependencyContainer.shared.makeResetPassowrdViewModel(token: "valid-token")
        )
        .applyTheme(.euroshop)
    }
}

#Preview("Light — Expired token") {
    NavigationStack {
        ResetPasswordView(
            viewModel: DependencyContainer.shared.makeResetPassowrdViewModel(token: "expired-token")
        )
        .applyTheme(.euroshop)
    }
}
