import Foundation
import Networking

enum ProfileEndpoint {
    case profile
    case updateUser(UpdateProfileRequestDTO)
}

extension ProfileEndpoint: Endpoint {
    var path: String {
        switch self {
        case .profile:
            return "/me/perfil"
        case .updateUser:
            return "/me/usuario"
        }
    }

    var method: HTTPMethod {
        switch self {
        case .profile:
            return .GET
        case .updateUser:
            return .PUT
        }
    }

    var headers: [String: String]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        nil
    }

    var body: (any Encodable)? {
        switch self {
        case .profile:
            return nil
        case .updateUser(let body):
            return body
        }
    }

    var requiresAuth: Bool {
        true
    }
}
