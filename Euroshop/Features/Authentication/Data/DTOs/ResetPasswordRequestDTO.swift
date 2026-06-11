struct ResetPasswordRequestDTO: Encodable, Sendable {
    let currentPassword: String
    let newPassword: String
  
    enum CodingKeys: String, CodingKey {
        case currentPassword = "passwordActual"
        case newPassword = "passwordNuevo"
    }
}
