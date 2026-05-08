import Foundation

struct RegisterUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(fullName: String, email: String, password: String, confirmPassword: String, termsAcceptedAt: Date) async throws -> AuthSession {
        guard !fullName.isEmpty else { throw AuthError.emptyFields }
        guard isValidEmail(email) else { throw AuthError.invalidEmail }
        guard password.count >= 8 else { throw AuthError.emptyFields }
        guard password == confirmPassword else { throw AuthError.emptyFields }
        let credentials = RegisterCredentials(
            fullName: fullName,
            email: email,
            password: password,
            termsAcceptedAt: termsAcceptedAt
        )
        return try await repository.register(with: credentials)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }
}
