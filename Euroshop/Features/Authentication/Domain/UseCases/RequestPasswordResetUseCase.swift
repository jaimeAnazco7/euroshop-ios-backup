struct RequestPasswordResetUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(email: String) async throws {
        guard !email.isEmpty else { throw AuthError.emptyFields }
        guard isValidEmail(email) else { throw AuthError.invalidEmail }
        try await repository.requestPasswordReset(email: email)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}
