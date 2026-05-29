struct ResetPasswordRequestDTO: Encodable, Sendable {
    let token: String
    let newPassword: String
  
    enum CodingKeys: String, CodingKey {
        case token = "token"
        case newPassword = "nueva_contrasena"
    }
}
