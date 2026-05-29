struct LogoutRequestDTO: Encodable, Sendable {
    let token: String
  
    enum CodingKeys: String, CodingKey {
        case token = "tokenRefrescar"
    }
}
