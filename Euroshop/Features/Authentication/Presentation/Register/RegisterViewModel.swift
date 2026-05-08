import Observation
import Foundation

@Observable
@MainActor
final class RegisterViewModel {
    var fullName: String = ""
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var hasAcceptedTerms: Bool = false
    var termsAcceptedAt: Date? = nil
    var isLoading: Bool = false
    var isRegistered: Bool = false
    var errorMessage: String? = nil

    var fullNameError: String? {
        guard !fullName.isEmpty else { return nil }
        return fullName.count >= 2 ? nil : "Ingresa tu nombre completo"
    }

    var emailError: String? {
        guard !email.isEmpty else { return nil }
        return isValidEmail(email) ? nil : "Ingresa un correo válido"
    }

    var passwordError: String? {
        guard !password.isEmpty else { return nil }
        return password.count >= 8 ? nil : "Mínimo 8 caracteres"
    }

    var confirmPasswordError: String? {
        guard !confirmPassword.isEmpty else { return nil }
        return confirmPassword == password ? nil : "Las contraseñas no coinciden"
    }

    var isFormValid: Bool {
        !fullName.isEmpty &&
        isValidEmail(email) &&
        password.count >= 8 &&
        password == confirmPassword &&
        hasAcceptedTerms
    }

    private let registerUseCase: RegisterUseCase

    init(registerUseCase: RegisterUseCase) {
        self.registerUseCase = registerUseCase
    }

    func toggleTerms() {
        hasAcceptedTerms.toggle()
        termsAcceptedAt = hasAcceptedTerms ? Date() : nil
    }

    func register() async {
        guard isFormValid, let acceptedAt = termsAcceptedAt else { return }
        isLoading = true
        errorMessage = nil

        do {
            _ = try await registerUseCase.execute(
                fullName: fullName,
                email: email,
                password: password,
                confirmPassword: confirmPassword,
                termsAcceptedAt: acceptedAt
            )
            isRegistered = true
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoading = false
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}

extension RegisterViewModel {
    static func make() -> RegisterViewModel {
        let dataSource = AuthRemoteDataSource()
        let repository = AuthRepositoryImpl(remoteDataSource: dataSource)
        let useCase = RegisterUseCase(repository: repository)
        return RegisterViewModel(registerUseCase: useCase)
    }
}
