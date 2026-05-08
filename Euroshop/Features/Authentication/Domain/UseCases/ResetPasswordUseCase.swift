struct ResetPasswordUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(token: String, newPassword: String, confirmPassword: String) async throws {
        guard newPassword.count >= 8 else { throw AuthError.emptyFields }
        guard newPassword == confirmPassword else { throw AuthError.emptyFields }
        try await repository.resetPassword(token: token, newPassword: newPassword)
    }
}
