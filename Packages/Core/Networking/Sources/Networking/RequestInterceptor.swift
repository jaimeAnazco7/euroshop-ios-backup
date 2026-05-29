import Foundation

public protocol RequestInterceptor {
  func adapt(_ request: URLRequest, endpoint: Endpoint) async throws -> URLRequest
}

public final class AuthInterceptor: RequestInterceptor {
  private let tokenProvider: AuthTokenProvider
  
  public init(tokenProvider: AuthTokenProvider) {
    self.tokenProvider = tokenProvider
  }
  
  public func adapt(_ request: URLRequest, endpoint: any Endpoint) async throws -> URLRequest {
    guard endpoint.requiresAuth else { return request }
    
    guard let token = await tokenProvider.accessToken() else {
      return request
    }
    
    var request = request
    
    request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
    
    return request
  }
}
