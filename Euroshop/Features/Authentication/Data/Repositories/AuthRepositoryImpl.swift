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

    func requestPasswordReset(documentType: String, documentNumber: String) async throws {
        _ = try await remoteDataSource.forgotPassword(request: ForgotPasswordRequestDTO(documentType: documentType, documentNumber: documentNumber))
    }

    func resetPassword(currentPassword: String, newPassword: String) async throws {
        _ = try await remoteDataSource.changePassword(request: ResetPasswordRequestDTO(currentPassword: currentPassword, newPassword: newPassword))
    }
  
    func logout(token: String) async throws {
        do {
            _ = try await remoteDataSource.logout(request: LogoutRequestDTO(token: token))
        } catch let error as NetworkError {
            debugPrint(error)
            throw AuthErrorMapper.map(error)
        }
    }
}
