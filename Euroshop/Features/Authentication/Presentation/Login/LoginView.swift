import SwiftUI
import DesignSystem
import UIComponents

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @Environment(\.theme) private var theme

    init(viewModel: LoginViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ZStack {
            theme.colors.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: theme.spacing.xl) {
                    logoSection
                        .padding(.top, theme.spacing.xxxl)

                    headerSection

                    formSection

                    if let error = viewModel.errorMessage {
                        errorBanner(message: error)
                    }

                    EuroshopButton(
                        title: "Sign In",
                        isLoading: viewModel.isLoading,
                        isDisabled: !viewModel.isFormValid
                    ) {
                        await viewModel.login()
                    }

                    demoHint

                    Spacer()
                }
                .padding(.horizontal, theme.spacing.lg)
                .padding(.bottom, theme.spacing.xl)
                .frame(maxWidth: .infinity, minHeight: UIScreen.main.bounds.height)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
    }

    // MARK: - Subviews

    private var logoSection: some View {
        VStack(spacing: theme.spacing.md) {
            Image(systemName: "car.fill")
                .font(.system(size: 56))
                .foregroundStyle(theme.colors.primary)

            Text("EUROSHOP")
                .font(theme.typography.headlineMedium)
                .tracking(3)
                .foregroundStyle(theme.colors.textPrimary)
        }
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: theme.spacing.xs) {
            Text("Welcome back")
                .font(theme.typography.headlineSmall)
                .foregroundStyle(theme.colors.textPrimary)

            Text("Sign in to continue to your account")
                .font(theme.typography.bodyMedium)
                .foregroundStyle(theme.colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var formSection: some View {
        VStack(spacing: theme.spacing.md) {
            EuroshopTextField(
                label: "Email",
                placeholder: "name@example.com",
                text: $viewModel.email,
                keyboardType: .emailAddress,
                errorMessage: viewModel.emailError
            )

            EuroshopTextField(
                label: "Password",
                placeholder: "Your password",
                text: $viewModel.password,
                isSecure: true
            )
        }
    }

    private func errorBanner(message: String) -> some View {
        HStack(spacing: theme.spacing.sm) {
            Image(systemName: "exclamationmark.circle.fill")
                .foregroundStyle(theme.colors.error)

            Text(message)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.error)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(theme.spacing.md)
        .background(theme.colors.errorContainer)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.sm))
        .transition(.opacity.combined(with: .move(edge: .top)))
    }

    private var demoHint: some View {
        VStack(spacing: theme.spacing.xs) {
            Text("Demo credentials")
                .font(theme.typography.labelSmall)
                .foregroundStyle(theme.colors.textDisabled)

            Text("demo@euroshop.com  ·  password123")
                .font(theme.typography.labelSmall)
                .foregroundStyle(theme.colors.textDisabled)
                .multilineTextAlignment(.center)
        }
        .padding(.top, theme.spacing.sm)
    }
}

#Preview("Light") {
    LoginView(viewModel: .make())
        .applyTheme(.euroshop)
}

#Preview("Dark") {
    LoginView(viewModel: .make())
        .applyTheme(.euroshop)
        .preferredColorScheme(.dark)
}
