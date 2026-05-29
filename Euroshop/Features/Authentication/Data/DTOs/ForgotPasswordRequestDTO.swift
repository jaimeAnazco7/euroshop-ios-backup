struct ForgotPasswordRequestDTO: Encodable, Sendable {
    let email: String
  
    enum CodingKeys: String, CodingKey {
        case email = "correo"
    }
}
