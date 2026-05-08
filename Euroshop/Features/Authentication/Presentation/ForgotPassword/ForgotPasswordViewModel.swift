import Observation

@Observable
@MainActor
final class ForgotPasswordViewModel {
    var email: String = ""
    var isLoading: Bool = false
    var isRequestSent: Bool = false
    var errorMessage: String? = nil

    var emailError: String? {
        guard !email.isEmpty else { return nil }
        return isValidEmail(email) ? nil : "Ingresa un correo válido"
    }

    var isFormValid: Bool {
        !email.isEmpty && isValidEmail(email)
    }

    private let requestPasswordResetUseCase: RequestPasswordResetUseCase

    init(requestPasswordResetUseCase: RequestPasswordResetUseCase) {
        self.requestPasswordResetUseCase = requestPasswordResetUseCase
    }

    func requestReset() async {
        guard isFormValid else { return }
        isLoading = true
        errorMessage = nil

        do {
            try await requestPasswordResetUseCase.execute(email: email)
            isRequestSent = true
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

extension ForgotPasswordViewModel {
    static func make() -> ForgotPasswordViewModel {
        let dataSource = AuthRemoteDataSource()
        let repository = AuthRepositoryImpl(remoteDataSource: dataSource)
        let useCase = RequestPasswordResetUseCase(repository: repository)
        return ForgotPasswordViewModel(requestPasswordResetUseCase: useCase)
    }
}
