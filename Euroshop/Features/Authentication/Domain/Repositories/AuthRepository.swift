import SharedDomain

protocol AuthRepository: Sendable {
    func login(with credentials: AuthCredentials) async throws -> UserSession
    func register(with credentials: RegisterCredentials) async throws -> UserSession
    func requestPasswordReset(documentType: String, documentNumber: String) async throws
    func resetPassword(currentPassword: String, newPassword: String) async throws
    func logout(token: String) async throws
}
