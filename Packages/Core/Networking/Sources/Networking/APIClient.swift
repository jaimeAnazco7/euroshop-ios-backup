import Foundation

public protocol APIClient {
    func request<T: Decodable>(_ endpoint: Endpoint, response: T.Type) async throws -> T
}

public final class DefaultAPIClient: APIClient {
    private let baseUrl: URL
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    private let interceptor: RequestInterceptor?
  
    public init(
      baseUrl: URL,
      session: URLSession = .shared,
      decoder: JSONDecoder = .init(),
      encoder: JSONEncoder = .init(),
      interceptor: RequestInterceptor? = nil
    ) {
        self.baseUrl = baseUrl
        self.session = session
        self.decoder = decoder
        self.encoder = encoder
        self.interceptor = interceptor
    }
  
    public func request<T>(_ endpoint: Endpoint, response: T.Type) async throws -> T where T: Decodable {
        var request = try buildRequest(endpoint)
      
        let data: Data
        let urlResponse: URLResponse
      
        if let interceptor {
            request = try await interceptor.adapt(request, endpoint: endpoint)
        }
        debugPrint("Url")
        debugPrint(request.url)
        debugPrint("Headers")
        debugPrint(request.allHTTPHeaderFields)
        debugPrint("Method")
        debugPrint(request.httpMethod)
        debugPrint("Body")
        debugPrint(request.httpBody != nil ? String(data: request.httpBody!, encoding: .utf8) : "No Body")
        
        do {
            (data, urlResponse) = try await session.data(for: request)
        } catch {
            throw NetworkError.transport(error)
        }
        
        guard let httpResponse = urlResponse as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        switch httpResponse.statusCode {
        case 200...299:
            break
        case 400:
            throw NetworkError.badRequest
        case 401:
            throw NetworkError.unathorized
        case 403:
            throw NetworkError.forbidden
        case 404:
            throw NetworkError.notFound
        case 423:
            throw NetworkError.locked
        case 429:
            throw NetworkError.tooManyRequest
        default:
            throw NetworkError.server(statusCode: httpResponse.statusCode)
        }
        
        do {
            let apiResponse = try decoder.decode(ApiResponseDto<T>.self, from: data)
            
            guard apiResponse.success else {
                throw NetworkError.api(apiResponse.error ?? ApiErrorDto(code: "", message: ""))
            }
            
            guard let payload = apiResponse.data else {
                throw NetworkError.emptyData
            }
            
            return payload
          } catch let error as NetworkError {
              throw error
          } catch {
              throw NetworkError.decoding(error)
          }
      }
}

private extension DefaultAPIClient {
    func buildRequest(_ endpoint: Endpoint) throws -> URLRequest {
        guard var components = URLComponents(
            url: baseUrl.appending(path: endpoint.path),
            resolvingAgainstBaseURL: false
        ) else {
            throw NetworkError.invalidURL
        }
    
        components.queryItems = endpoint.queryItems
    
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
    
        var request = URLRequest(url: url)
    
        request.httpMethod = endpoint.method.rawValue
    
        endpoint.headers?.forEach {
            request.setValue($1, forHTTPHeaderField: $0)
        }
    
        if let body = endpoint.body {
            request.httpBody = try encoder.encode(body)
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
    
        return request
    }
}
