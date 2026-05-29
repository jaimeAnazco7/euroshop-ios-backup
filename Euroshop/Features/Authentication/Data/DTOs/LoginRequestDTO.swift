struct LoginRequestDTO: Encodable, Sendable {
    let email: String
    let password: String
  
    enum CodingKeys: String, CodingKey {
        case email = "correo"
        case password = "contraseña"
    }
}
