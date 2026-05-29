import Observation
import Authentication

@Observable
@MainActor
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var rememberPassword: Bool = false
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var isAuthenticated: Bool = false
    private(set) var failedAttempts: Int = 0

    var isAccountLocked: Bool { failedAttempts >= 5 }

    var emailError: String? {
        guard !email.isEmpty else { return nil }
        return isValidEmail(email) ? nil : "Ingresa un correo válido"
    }

    var isFormValid: Bool {
        !email.isEmpty && !password.isEmpty && isValidEmail(email)
    }

    private let loginUseCase: LoginUseCase

    init(loginUseCase: LoginUseCase) {
        self.loginUseCase = loginUseCase
    }

    func login() async {
        guard isFormValid else { return }
        guard !isAccountLocked else {
            errorMessage = AuthError.accountLocked.errorDescription
            return
        }
        isLoading = true
        errorMessage = nil

        do {
            try await loginUseCase.execute(email: email, password: password)
            failedAttempts = 0
            isAuthenticated = true
        } catch let error as AuthError {
            switch error {
            case .accountNotVerified:
              // redirige a vista de verificar telefono
              errorMessage = error.errorDescription
            default:
              failedAttempts += 1
              errorMessage = error.errorDescription
            }
        } catch {
            failedAttempts += 1
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoading = false
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}

extension LoginViewModel {
    static func make(authRepository: AuthRepository, authSesionManager: AuthSessionManager) -> LoginViewModel {
        let useCase = LoginUseCase(repository: authRepository, authSessionManger: authSesionManager)
        return LoginViewModel(loginUseCase: useCase)
    }
}
