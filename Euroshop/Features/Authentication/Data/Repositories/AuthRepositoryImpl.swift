final class AuthRepositoryImpl: AuthRepository, @unchecked Sendable {
    private let remoteDataSource: any AuthRemoteDataSourceProtocol

    init(remoteDataSource: any AuthRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func login(with credentials: AuthCredentials) async throws -> AuthSession {
        let requestDTO = AuthMapper.toDTO(credentials)
        let responseDTO = try await remoteDataSource.login(request: requestDTO)
        return AuthMapper.toDomain(responseDTO)
    }

    func register(with credentials: RegisterCredentials) async throws -> AuthSession {
        let requestDTO = AuthMapper.toDTO(credentials)
        let responseDTO = try await remoteDataSource.register(request: requestDTO)
        return AuthMapper.toDomain(responseDTO)
    }

    func requestPasswordReset(email: String) async throws {
        try await remoteDataSource.requestPasswordReset(request: ForgotPasswordRequestDTO(email: email))
    }

    func resetPassword(token: String, newPassword: String) async throws {
        try await remoteDataSource.resetPassword(request: ResetPasswordRequestDTO(token: token, newPassword: newPassword))
    }
}
