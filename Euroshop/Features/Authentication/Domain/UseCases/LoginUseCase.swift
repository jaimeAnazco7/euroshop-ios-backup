import SharedDomain
import Authentication

struct LoginUseCase {
    private let repository: any AuthRepository
    private let authSessionManager: AuthSessionManager

    init(repository: any AuthRepository, authSessionManger: AuthSessionManager) {
        self.repository = repository
        self.authSessionManager = authSessionManger
    }

    func execute(email: String, password: String) async throws {
        guard !email.isEmpty, !password.isEmpty else {
            throw AuthError.emptyFields
        }
        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }
        let credentials = AuthCredentials(email: email, password: password)
        let authSession = try await repository.login(with: credentials)
        authSessionManager.save(authSession)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}
