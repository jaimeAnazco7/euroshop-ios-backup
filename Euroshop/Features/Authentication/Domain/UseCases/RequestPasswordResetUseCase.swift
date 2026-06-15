struct RequestPasswordResetUseCase: Sendable {
    private let repository: any AuthRepository

    init(repository: any AuthRepository) {
        self.repository = repository
    }

    func execute(email: String) async throws {
        guard !email.isEmpty else { throw AuthError.emptyFields }
        try await repository.requestPasswordReset(documentType: "", documentNumber: "")
    }
}
