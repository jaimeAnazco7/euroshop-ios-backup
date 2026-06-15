struct RegisterResponseDTO: Decodable, Sendable {
    let userId: String
    let accessToken: String
    let refreshToken: String
}
