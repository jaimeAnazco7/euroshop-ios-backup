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
}
