import Foundation

enum AuthMapper {
    static func toDomain(_ dto: LoginResponseDTO) -> AuthSession {
        AuthSession(
            userId: dto.userId,
            accessToken: dto.accessToken,
            refreshToken: dto.refreshToken
        )
    }

    static func toDTO(_ credentials: AuthCredentials) -> LoginRequestDTO {
        LoginRequestDTO(email: credentials.email, password: credentials.password)
    }

    static func toDomain(_ dto: RegisterResponseDTO) -> AuthSession {
        AuthSession(
            userId: dto.userId,
            accessToken: dto.accessToken,
            refreshToken: dto.refreshToken
        )
    }

    static func toDTO(_ credentials: RegisterCredentials) -> RegisterRequestDTO {
        let iso8601 = ISO8601DateFormatter().string(from: credentials.termsAcceptedAt)
        return RegisterRequestDTO(
            fullName: credentials.fullName,
            email: credentials.email,
            password: credentials.password,
            termsAcceptedAt: iso8601
        )
    }
}
