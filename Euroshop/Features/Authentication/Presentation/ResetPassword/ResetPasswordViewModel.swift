import Observation

@Observable
@MainActor
final class ResetPasswordViewModel {
    let token: String
    var newPassword: String = ""
    var confirmPassword: String = ""
    var isLoading: Bool = false
    var isSuccess: Bool = false
    var errorMessage: String? = nil

    var passwordError: String? {
        guard !newPassword.isEmpty else { return nil }
        return newPassword.count >= 8 ? nil : "Mínimo 8 caracteres"
    }

    var confirmPasswordError: String? {
        guard !confirmPassword.isEmpty else { return nil }
        return confirmPassword == newPassword ? nil : "Las contraseñas no coinciden"
    }

    var isFormValid: Bool {
        newPassword.count >= 8 && newPassword == confirmPassword
    }

    private let resetPasswordUseCase: ResetPasswordUseCase

    init(token: String, resetPasswordUseCase: ResetPasswordUseCase) {
        self.token = token
        self.resetPasswordUseCase = resetPasswordUseCase
    }

    func resetPassword() async {
        guard isFormValid else { return }
        isLoading = true
        errorMessage = nil

        do {
            try await resetPasswordUseCase.execute(
                token: token,
                newPassword: newPassword,
                confirmPassword: confirmPassword
            )
            isSuccess = true
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoading = false
    }
}

extension ResetPasswordViewModel {
    static func make(token: String) -> ResetPasswordViewModel {
        let dataSource = AuthRemoteDataSource()
        let repository = AuthRepositoryImpl(remoteDataSource: dataSource)
        let useCase = ResetPasswordUseCase(repository: repository)
        return ResetPasswordViewModel(token: token, resetPasswordUseCase: useCase)
    }
}
