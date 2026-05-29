import SharedDomain
import Networking

final class AuthRepositoryImpl: AuthRepository, @unchecked Sendable {
    private let remoteDataSource: any AuthRemoteDataSourceProtocol

    init(remoteDataSource: any AuthRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func login(with credentials: AuthCredentials) async throws -> UserSession {
        do {
            let requestDTO = AuthMapper.toDTO(credentials)
            let responseDTO = try await remoteDataSource.login(request: requestDTO)
            return AuthMapper.toDomain(responseDTO)
        } catch let error as NetworkError {
            debugPrint(error)
            throw AuthErrorMapper.map(error)
        }
    }

    func register(with credentials: RegisterCredentials) async throws -> UserSession {
        let requestDTO = AuthMapper.toDTO(credentials)
        let responseDTO = try await remoteDataSource.register(request: requestDTO)
        return AuthMapper.toDomain(responseDTO)
    }

    func requestPasswordReset(email: String) async throws {
        _ = try await remoteDataSource.requestPasswordReset(request: ForgotPasswordRequestDTO(email: email))
    }

    func resetPassword(token: String, newPassword: String) async throws {
        _ = try await remoteDataSource.resetPassword(request: ResetPasswordRequestDTO(token: token, newPassword: newPassword))
    }
  
    func logout(token: String) async throws {
        _ = try await remoteDataSource.logout(request: LogoutRequestDTO(token: token))
    }
}
