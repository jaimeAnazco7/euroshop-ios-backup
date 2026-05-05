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
}
