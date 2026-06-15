struct LoginRequestDTO: Encodable, Sendable {
    let documentType: String
    let documentNumber: String
    let password: String
  
    enum CodingKeys: String, CodingKey {
        case documentType = "tipoDocumento"
        case documentNumber = "numDocumento"
        case password = "contraseña"
    }
}
