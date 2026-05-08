struct LoginResponseDTO: Decodable, Sendable {
    let userId: String
    let accessToken: String
    let refreshToken: String
}
