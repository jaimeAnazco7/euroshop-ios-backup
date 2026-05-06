import SwiftUI
import DesignSystem
import UIComponents

struct LoginView: View {
    @State private var viewModel: LoginViewModel
    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    private let onSuccess: () -> Void

    @State private var headerVisible = false
    @State private var logoVisible   = false
    @State private var titleVisible  = false
    @State private var field1Visible = false
    @State private var field2Visible = false
    @State private var buttonVisible = false

    init(viewModel: LoginViewModel, onSuccess: @escaping () -> Void) {
        _viewModel = State(initialValue: viewModel)
        self.onSuccess = onSuccess
    }

    var body: some View {
        ZStack() {
            theme.colors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                headerBand
                formView
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .ignoresSafeArea()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
        .onAppear(perform: startAnimations)
        .onChange(of: viewModel.isAuthenticated) { _, authenticated in
            if authenticated { onSuccess() }
        }
    }

    // MARK: - Header Band

    private var headerBand: some View {
        ZStack(alignment: .bottom) {
            gradientBackground
                .clipShape(WaveShape())

            logoSection
                .padding(.bottom, 52)
                .opacity(logoVisible ? 1 : 0)
                .offset(y: logoVisible ? 0 : -20)
        }
        .frame(height: UIScreen.main.bounds.height * 0.43)
        .opacity(headerVisible ? 1 : 0)
    }

    // MARK: - Form

    private var formView: some View {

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
                .opacity(titleVisible ? 1 : 0)
                .offset(y: titleVisible ? 0 : 16)

                EuroshopTextField(
                    label: "Email",
                    placeholder: "name@example.com",
                    text: $viewModel.email,
                    keyboardType: .emailAddress,
                    errorMessage: viewModel.emailError
                )
                .opacity(field1Visible ? 1 : 0)
                .offset(y: field1Visible ? 0 : 16)

                EuroshopTextField(
                    label: "Password",
                    placeholder: "Your password",
                    text: $viewModel.password,
                    isSecure: true
                )
                .opacity(field2Visible ? 1 : 0)
                .offset(y: field2Visible ? 0 : 16)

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
                .opacity(buttonVisible ? 1 : 0)
                .offset(y: buttonVisible ? 0 : 16)

                Text("Demo: demo@euroshop.com · password123")
                    .font(theme.typography.labelSmall)
                    .foregroundStyle(theme.colors.textDisabled)
                    .multilineTextAlignment(.center)
                    .opacity(buttonVisible ? 1 : 0)
            }
            .padding(.horizontal, theme.spacing.lg)
            .padding(.top, theme.spacing.xl)
            .padding(.bottom, theme.spacing.xxxl)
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
                .fill(Color.white.opacity(0.06))
                .frame(width: 320)
                .offset(x: 130, y: -180)
            Circle()
                .fill(Color.white.opacity(0.04))
                .frame(width: 200)
                .offset(x: -100, y: -100)
        }
    }

    // MARK: - Logo

    private var logoSection: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.15))
                    .frame(width: 88, height: 88)
                Circle()
                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    .frame(width: 88, height: 88)
                Image(systemName: "car.fill")
                    .font(.system(size: 36, weight: .medium))
                    .foregroundStyle(Color.white)
            }
            VStack(spacing: 5) {
                Text("EUROSHOP")
                    .font(.system(size: 22, weight: .bold))
                    .tracking(4)
                    .foregroundStyle(Color.white)
                Text("Automotive Solutions Platform")
                    .font(theme.typography.bodySmall)
                    .foregroundStyle(Color.white.opacity(0.7))
            }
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
        withAnimation(.easeOut(duration: 0.45).delay(0.0))  { headerVisible = true }
        withAnimation(.spring(response: 0.6, dampingFraction: 0.78).delay(0.1)) { logoVisible = true }
        withAnimation(.easeOut(duration: 0.38).delay(0.32)) { titleVisible  = true }
        withAnimation(.easeOut(duration: 0.38).delay(0.44)) { field1Visible = true }
        withAnimation(.easeOut(duration: 0.38).delay(0.56)) { field2Visible = true }
        withAnimation(.easeOut(duration: 0.38).delay(0.68)) { buttonVisible = true }
    }
}

// MARK: - Wave Shape

private struct WaveShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: .zero)
        path.addLine(to: CGPoint(x: rect.maxX, y: 0))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - 44))
        path.addQuadCurve(
            to: CGPoint(x: 0, y: rect.maxY - 44),
            control: CGPoint(x: rect.midX, y: rect.maxY + 48)
        )
        path.closeSubpath()
        return path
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
