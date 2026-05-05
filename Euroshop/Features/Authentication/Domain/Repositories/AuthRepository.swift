protocol AuthRepository: Sendable {
    func login(with credentials: AuthCredentials) async throws -> AuthSession
}
