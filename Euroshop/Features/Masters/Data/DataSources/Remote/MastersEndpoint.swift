import Networking
import Foundation

enum MastersEndpoint {
    case getTypes
    case getList(String)
}

extension MastersEndpoint: Endpoint {
    var path: String {
        switch self {
        case .getTypes:
            return "/maestros/tipos"
        case .getList(let guidTypeMaster):
            return "/maestros/\(guidTypeMaster)"
        }
    }
  
    var method: HTTPMethod {
        switch self {
        case .getTypes, .getList:
            return .GET
        }
    }
  
    var headers: [String : String]? {
        return nil
    }
  
    var queryItems: [URLQueryItem]? {
        return nil
    }
  
    var body: (any Encodable)? {
        return nil
    }
  
    var requiresAuth: Bool {
        return false
    }
}
