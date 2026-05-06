import SwiftUI
import DesignSystem
import UIComponents

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    private let onSuccess: () -> Void

    @State private var headerAppeared = false
    @State private var formAppeared = false

    init(viewModel: LoginViewModel, onSuccess: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onSuccess = onSuccess
    }

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    headerSection
                    formCard
                        .padding(.horizontal, theme.spacing.lg)
                        .offset(y: -36)
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .scrollIndicators(.hidden)
        }
        .onAppear(perform: startAnimations)
        .onChange(of: viewModel.isAuthenticated) { _, authenticated in
            if authenticated { onSuccess() }
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        ZStack {
            gradientBackground
                .clipShape(
                    UnevenRoundedRectangle(
                        bottomLeadingRadius: 32,
                        bottomTrailingRadius: 32
                    )
                )

            VStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.12))
                        .frame(width: 80, height: 80)
                    Circle()
                        .stroke(.white.opacity(0.25), lineWidth: 1)
                        .frame(width: 80, height: 80)
                    Image(systemName: "car.fill")
                        .font(.system(size: 32, weight: .medium))
                        .foregroundStyle(.white)
                }

                VStack(spacing: 4) {
                    Text("EUROSHOP")
                        .font(.system(size: 20, weight: .bold))
                        .tracking(3)
                        .foregroundStyle(.white)
                    Text("Automotive Solutions Platform")
                        .font(theme.typography.bodySmall)
                        .foregroundStyle(.white.opacity(0.65))
                }
            }
            .padding(.bottom, 48)
        }
        .frame(height: UIScreen.main.bounds.height * 0.38)
        .opacity(headerAppeared ? 1 : 0)
        .offset(y: headerAppeared ? 0 : -16)
    }

    // MARK: - Form Card

    private var formCard: some View {
        VStack(spacing: theme.spacing.lg) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Welcome back")
                    .font(theme.typography.headlineSmall)
                    .foregroundStyle(theme.colors.textPrimary)
                Text("Sign in to continue to your account")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textSecondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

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

            Text("Demo: demo@euroshop.com \u{00B7} password123")
                .font(theme.typography.labelSmall)
                .foregroundStyle(theme.colors.textDisabled)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
        }
        .padding(theme.spacing.lg)
        .background(theme.colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: theme.radius.xl))
        .shadow(color: .black.opacity(colorScheme == .dark ? 0.3 : 0.08), radius: 20, y: 10)
        .opacity(formAppeared ? 1 : 0)
        .offset(y: formAppeared ? 0 : 24)
    }

    // MARK: - Gradient

    private var gradientBackground: some View {
        ZStack {
            LinearGradient(
                colors: colorScheme == .dark
                    ? [Color(red: 0.04, green: 0.09, blue: 0.20),
                       Color(red: 0.11, green: 0.22, blue: 0.52)]
                    : [Color(red: 0.06, green: 0.18, blue: 0.42),
                       Color(red: 0.10, green: 0.34, blue: 0.86)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Circle()
                .fill(.white.opacity(0.05))
                .frame(width: 280)
                .offset(x: 120, y: -140)
            Circle()
                .fill(.white.opacity(0.03))
                .frame(width: 200)
                .offset(x: -110, y: -60)
        }
    }

    // MARK: - Error Banner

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
        .animation(.spring(response: 0.4), value: viewModel.errorMessage)
    }

    // MARK: - Animations

    private func startAnimations() {
        withAnimation(.easeOut(duration: 0.5)) {
            headerAppeared = true
        }
        withAnimation(.spring(response: 0.6, dampingFraction: 0.82).delay(0.2)) {
            formAppeared = true
        }
    }
}

// MARK: - Previews

#Preview("Light") {
    LoginView(viewModel: .make(), onSuccess: {})
        .applyTheme(.euroshop)
}

#Preview("Dark") {
    LoginView(viewModel: .make(), onSuccess: {})
        .applyTheme(.euroshop)
        .preferredColorScheme(.dark)
}
