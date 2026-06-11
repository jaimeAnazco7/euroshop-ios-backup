import Foundation
import SharedDomain

enum AuthMapper {
    static func toDomain(_ dto: LoginResponseDTO) -> UserSession {
        UserSession(
            userId: dto.userId,
            accessToken: dto.token,
            refreshToken: dto.refreshToken
        )
    }

    static func toDTO(_ credentials: AuthCredentials) -> LoginRequestDTO {
        LoginRequestDTO(
            documentType: credentials.documentType,
            documentNumber: credentials.documentNumber,
            password: credentials.password
        )
    }

    static func toDomain(_ dto: RegisterResponseDTO) -> UserSession {
        UserSession(
            userId: dto.userId,
            accessToken: dto.accessToken,
            refreshToken: dto.refreshToken
        )
    }

    static func toDTO(_ credentials: RegisterCredentials) -> RegisterRequestDTO {
        let iso8601 = ISO8601DateFormatter().string(from: credentials.termsAcceptedAt)
        return RegisterRequestDTO(
            firstName: credentials.firstName,
            lastName: credentials.lastName,
            documentType: credentials.documentType,
            documentNumber: credentials.documentNumber,
            email: credentials.email,
            phone: credentials.phone,
            password: credentials.password,
            termsAcceptedAt: iso8601
        )
    }
}
