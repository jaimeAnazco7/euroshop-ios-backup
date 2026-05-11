import SwiftUI
import DesignSystem

struct ForgotPasswordConfirmationView: View {
    let email: String
    @Environment(\.theme) private var theme
    @Environment(AppRouter.self) private var router

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                confirmationContent

                Spacer()

                VStack(spacing: 16) {
                    backToLoginButton

                    #if DEBUG
                    debugSection
                    #endif
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .navigationBarBackButtonHidden(false)
    }

    private var confirmationContent: some View {
        VStack(spacing: 24) {
            Image(systemName: "envelope.badge.checkmark")
                .font(.system(size: 64, weight: .light))
                .foregroundStyle(theme.colors.dark.base)

            VStack(spacing: 8) {
                Text("Revisa tu correo")
                    .font(theme.typography.title2)
                    .foregroundStyle(theme.colors.textPrimary)

                Text("Enviamos un enlace de recuperación a\n**\(email)**")
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.grey.darkest)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(.horizontal, 24)
    }

    private var backToLoginButton: some View {
        Button {
            router.popToRoot()
        } label: {
            Text("Volver al inicio de sesión")
                .font(theme.typography.button)
                .foregroundStyle(theme.colors.background)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(theme.colors.button.dark)
                .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
    }

    #if DEBUG
    private var debugSection: some View {
        VStack(spacing: 8) {
            Text("Debug — Probar reset")
                .font(theme.typography.paragraphSmall)
                .foregroundStyle(theme.colors.grey.darkest)

            HStack(spacing: 12) {
                Button("Token válido") {
                    router.push(.resetPassword(token: "valid-token"))
                }
                .buttonStyle(.plain)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(theme.colors.surfaceVariant)
                .clipShape(RoundedRectangle(cornerRadius: 12))

                Button("Token expirado") {
                    router.push(.resetPassword(token: "expired-token"))
                }
                .buttonStyle(.plain)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.errorSemantic)
                .frame(maxWidth: .infinity)
                .frame(height: 44)
                .background(theme.colors.errorContainer)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
    #endif
}

#Preview {
    NavigationStack {
        ForgotPasswordConfirmationView(email: "usuario@ejemplo.com")
            .applyTheme(.euroshop)
    }
}
