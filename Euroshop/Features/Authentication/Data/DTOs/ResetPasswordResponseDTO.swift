struct ResetPasswordResponseDTO: Decodable, Sendable {
    let message: String
  
    enum CodingKeys: String, CodingKey {
        case message = "message"
    }
}
