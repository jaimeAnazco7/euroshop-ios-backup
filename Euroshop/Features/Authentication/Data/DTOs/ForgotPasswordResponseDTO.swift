struct ForgotPasswordResponseDTO: Decodable, Sendable {
    let message: String
  
    enum CodingKeys: String, CodingKey {
        case message = "message"
    }
}
