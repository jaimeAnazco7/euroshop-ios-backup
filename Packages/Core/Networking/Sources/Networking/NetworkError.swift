public enum NetworkError: Error {
  case invalidURL
  case invalidResponse
  case transport(Error)
  case badRequest
  case unathorized
  case forbidden
  case notFound
  case locked
  case tooManyRequest
  case server(statusCode: Int)
  case decoding(Error)
  case api(ApiErrorDto)
  case emptyData
}
