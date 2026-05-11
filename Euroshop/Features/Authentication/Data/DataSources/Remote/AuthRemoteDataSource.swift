// Replace the simulated implementation with a real APIClient call
// once the Networking module is wired into DependencyContainer.
protocol AuthRemoteDataSourceProtocol: Sendable {
    func login(request: LoginRequestDTO) async throws -> LoginResponseDTO
    func register(request: RegisterRequestDTO) async throws -> RegisterResponseDTO
    func requestPasswordReset(request: ForgotPasswordRequestDTO) async throws
    func resetPassword(request: ResetPasswordRequestDTO) async throws
}

final class AuthRemoteDataSource: AuthRemoteDataSourceProtocol, @unchecked Sendable {
    func login(request: LoginRequestDTO) async throws -> LoginResponseDTO {
        try await Task.sleep(for: .seconds(1.5))

        guard request.email == "demo@euroshop.com", request.password == "password123" else {
            throw AuthError.invalidCredentials
        }

        return LoginResponseDTO(
            userId: "usr-001",
            accessToken: "mock-access-token",
            refreshToken: "mock-refresh-token"
        )
    }

    func register(request: RegisterRequestDTO) async throws -> RegisterResponseDTO {
        try await Task.sleep(for: .seconds(1.5))

        if request.email == "registered@demo.com" {
            throw AuthError.emailAlreadyRegistered
        }

        return RegisterResponseDTO(
            userId: "usr-\(Int.random(in: 100...999))",
            accessToken: "mock-access-token",
            refreshToken: "mock-refresh-token"
        )
    }

    func requestPasswordReset(request: ForgotPasswordRequestDTO) async throws {
        try await Task.sleep(for: .seconds(1.5))

        if request.email == "noexiste@demo.com" {
            throw AuthError.emailNotFound
        }
    }

    func resetPassword(request: ResetPasswordRequestDTO) async throws {
        try await Task.sleep(for: .seconds(1.5))

        if request.token == "expired-token" {
            throw AuthError.tokenExpired
        }
    }
}
