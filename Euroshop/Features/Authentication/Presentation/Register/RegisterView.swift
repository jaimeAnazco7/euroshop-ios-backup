import SwiftUI
import DesignSystem

struct RegisterView: View {
    @State private var viewModel: RegisterViewModel
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router
    private let onSuccess: () -> Void

    @State private var showingTerms = false

    private enum Metrics {
        static let hPad: CGFloat = 24
        static let fieldHeight: CGFloat = 56
        static let inputSpacing: CGFloat = 14
    }

    init(viewModel: RegisterViewModel, onSuccess: @escaping () -> Void) {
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

                    termsCheckbox
                        .padding(.top, 20)

                    if let error = viewModel.errorMessage {
                        errorBanner(error)
                            .padding(.top, 16)
                            .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    registerButton
                        .padding(.top, 28)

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
        .navigationBarBackButtonHidden(false)
        .animation(.easeInOut(duration: 0.2), value: viewModel.errorMessage)
        .onChange(of: viewModel.isRegistered) { _, isRegistered in
            if isRegistered { onSuccess() }
        }
        .sheet(isPresented: $showingTerms) {
            TermsAndConditionsView(isPresented: $showingTerms)
                .applyTheme(.euroshop)
        }
        .task {
            await viewModel.getDocumentTypes()
        }
    }

    // MARK: - Subviews

    private var titleBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Crear")
            Text("Cuenta")
        }
        .font(theme.typography.title1)
        .foregroundStyle(theme.colors.dark.base)
    }

    private var inputFields: some View {
        VStack(spacing: Metrics.inputSpacing) {
            fieldWithError(
                AuthTextField(
                    placeholder: "Nombres",
                    text: $viewModel.firstName,
                    icon: theme.icons.auth.profile
                ),
                error: viewModel.firstName
            )
            fieldWithError(
                AuthTextField(
                    placeholder: "Apellidos",
                    text: $viewModel.lastName,
                    icon: theme.icons.auth.profile
                ),
                error: viewModel.lastNameError
            )
            fieldWithError(
                AuthTextField(
                    placeholder: "Correo",
                    text: $viewModel.email,
                    icon: theme.icons.auth.email,
                    keyboardType: .emailAddress
                ),
                error: viewModel.emailError
            )
            fieldWithError(
                AuthTextField(
                    placeholder: "Contraseña",
                    text: $viewModel.password,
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

    private var termsCheckbox: some View {
        HStack(spacing: 12) {
            Button {
                viewModel.toggleTerms()
            } label: {
                Image(systemName: viewModel.hasAcceptedTerms ? "checkmark.square.fill" : "square")
                    .font(.system(size: 22))
                    .foregroundStyle(viewModel.hasAcceptedTerms ? theme.colors.textPrimary : theme.colors.grey.darkest)
            }
            .buttonStyle(.plain)

            (
                Text("Acepto los ")
                    .foregroundStyle(theme.colors.grey.darkest)
                + Text("Términos y condiciones")
                    .bold()
                    .foregroundStyle(theme.colors.textPrimary)
            )
            .font(theme.typography.link)
            .onTapGesture {
                showingTerms = true
            }
        }
    }

    private var registerButton: some View {
        Button {
            Task { await viewModel.register() }
        } label: {
            ZStack {
                if viewModel.isLoading {
                    ProgressView().tint(theme.colors.background)
                } else {
                    Text("Crear cuenta")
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
        //.opacity(!viewModel.isFormValid ? 0.55 : 1)
        .animation(.easeInOut(duration: 0.15), value: viewModel.isLoading)
    }

    private var footerLink: some View {
        Button {
            router.pop()
        } label: {
            (
                Text("¿Ya tienes una cuenta? ")
                    .foregroundStyle(theme.colors.grey.darkest)
                + Text("Inicia sesión")
                    .bold()
                    .foregroundStyle(theme.colors.textPrimary)
            )
            .font(theme.typography.link)
            .multilineTextAlignment(.center)
        }
        .buttonStyle(.plain)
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

#Preview("Light") {
    NavigationStack {
        RegisterView(
            viewModel: DependencyContainer.shared.makeRegisterViewModel(),
            onSuccess: {}
        )
        .applyTheme(.euroshop)
    }
}

#Preview("Dark") {
    NavigationStack {
        RegisterView(
            viewModel: DependencyContainer.shared.makeRegisterViewModel(),
            onSuccess: {}
        )
        .applyTheme(.euroshop)
        .preferredColorScheme(.dark)
    }
}
