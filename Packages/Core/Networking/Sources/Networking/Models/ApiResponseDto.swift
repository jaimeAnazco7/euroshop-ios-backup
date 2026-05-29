public struct ApiResponseDto<T: Decodable> : Decodable {
    public let success: Bool
    public let data: T?
    public let error: ApiErrorDto?
  
    enum CodingKeys: String, CodingKey {
        case success = "exito"
        case data = "dato"
        case error = "error"
    }
}
