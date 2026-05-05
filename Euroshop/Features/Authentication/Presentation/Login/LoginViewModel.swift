import Observation

@Observable
@MainActor
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var isAuthenticated: Bool = false

    var emailError: String? {
        guard !email.isEmpty else { return nil }
        return isValidEmail(email) ? nil : "Enter a valid email address"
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
        isLoading = true
        errorMessage = nil

        do {
            _ = try await loginUseCase.execute(email: email, password: password)
            isAuthenticated = true
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "An unexpected error occurred. Please try again."
        }

        isLoading = false
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}

extension LoginViewModel {
    /// Builds a LoginViewModel with the real (simulated) dependencies.
    /// Replace `AuthRemoteDataSource` with the real implementation when Networking is wired.
    static func make() -> LoginViewModel {
        let dataSource = AuthRemoteDataSource()
        let repository = AuthRepositoryImpl(remoteDataSource: dataSource)
        let useCase = LoginUseCase(repository: repository)
        return LoginViewModel(loginUseCase: useCase)
    }
}
