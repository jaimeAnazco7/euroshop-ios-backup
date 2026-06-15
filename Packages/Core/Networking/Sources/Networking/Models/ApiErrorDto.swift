public struct ApiErrorDto: Decodable, Sendable {
    public let code: String?
    public let message: String?
  
    enum CodingKeys: String, CodingKey {
        case code = "codigo"
        case message = "mensaje"
    }
}
