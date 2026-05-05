// Replace the simulated implementation with a real APIClient call
// once the Networking module is wired into DependencyContainer.
protocol AuthRemoteDataSourceProtocol: Sendable {
    func login(request: LoginRequestDTO) async throws -> LoginResponseDTO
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
}
