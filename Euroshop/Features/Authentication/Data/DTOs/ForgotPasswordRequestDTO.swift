struct ForgotPasswordRequestDTO: Encodable, Sendable {
  let documentType: String
  let documentNumber: String
  
    enum CodingKeys: String, CodingKey {
        case documentType = "tipoDocumento"
        case documentNumber = "numDocumento"
    }
}
