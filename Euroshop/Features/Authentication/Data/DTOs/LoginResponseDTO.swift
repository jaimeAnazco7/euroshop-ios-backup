struct LoginResponseDTO: Decodable, Sendable {
    let token: String
    let expirationDate: String
    let userId: String
    let refreshToken: String
    let refreshTokenDate: String
  
    enum CodingKeys: String, CodingKey {
        case token = "token"
        case expirationDate = "expiracion"
        case userId = "usuarioId"
        case refreshToken = "tokenRefrescar"
        case refreshTokenDate = "tokenRefrescarExpiracion"
    }
}
