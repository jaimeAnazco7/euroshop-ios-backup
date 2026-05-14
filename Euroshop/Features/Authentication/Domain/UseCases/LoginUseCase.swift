struct LoginUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(email: String, password: String) async throws -> AuthSession {
        guard !email.isEmpty, !password.isEmpty else {
            throw AuthError.emptyFields
        }
        guard isValidEmail(email) else {
            throw AuthError.invalidEmail
        }
        let credentials = AuthCredentials(email: email, password: password)
        return try await repository.login(with: credentials)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}
