protocol AuthRepository: Sendable {
    func login(with credentials: AuthCredentials) async throws -> AuthSession
    func register(with credentials: RegisterCredentials) async throws -> AuthSession
    func requestPasswordReset(email: String) async throws
    func resetPassword(token: String, newPassword: String) async throws
}
