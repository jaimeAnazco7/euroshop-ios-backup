import Networking
import DeviceInfo

protocol AuthRemoteDataSourceProtocol: Sendable {
    func login(request: LoginRequestDTO) async throws -> LoginResponseDTO
    func register(request: RegisterRequestDTO) async throws -> RegisterResponseDTO
    func forgotPassword(request: ForgotPasswordRequestDTO) async throws -> ForgotPasswordResponseDTO
    func changePassword(request: ResetPasswordRequestDTO) async throws -> ResetPasswordResponseDTO
    func logout(request: LogoutRequestDTO) async throws -> Bool
}

final class AuthRemoteDataSource: AuthRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient
    private let deviceInfoProvider: DeviceInfoProvider
  
    init(api: APIClient, deviceInfoProvider: DeviceInfoProvider) {
        self.api = api
        self.deviceInfoProvider = deviceInfoProvider
    }
  
    func login(request: LoginRequestDTO) async throws -> LoginResponseDTO {
        return try await api.request(AuthEndpoint.login(
            deviceInfo: deviceInfoProvider.deviceInfo,
            appVersion: deviceInfoProvider.appVersion,
            canal: "app",
            body: request
        ), response: LoginResponseDTO.self)
    }

    func register(request: RegisterRequestDTO) async throws -> RegisterResponseDTO {
        return try await api.request(AuthEndpoint.register(request), response: RegisterResponseDTO.self)
    }

    func forgotPassword(request: ForgotPasswordRequestDTO) async throws -> ForgotPasswordResponseDTO {
        return try await api.request(AuthEndpoint.forgotPassword(canal: "", body: request), response: ForgotPasswordResponseDTO.self)
    }

    func changePassword(request: ResetPasswordRequestDTO) async throws -> ResetPasswordResponseDTO {
        return try await api.request(AuthEndpoint.changePassword(request), response: ResetPasswordResponseDTO.self)
    }
  
    func logout(request: LogoutRequestDTO) async throws -> Bool {
        return try await api.request(AuthEndpoint.logout(request), response: Bool.self)
    }
}
