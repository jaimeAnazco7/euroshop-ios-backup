import Foundation
import Networking

enum ProfileEndpoint {
    case profile
}

extension ProfileEndpoint: Endpoint {
    var path: String {
        switch self {
        case .profile:
            return "/me/perfil"
        }
    }

    var method: HTTPMethod {
        .GET
    }

    var headers: [String: String]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        nil
    }

    var body: (any Encodable)? {
        nil
    }

    var requiresAuth: Bool {
        true
    }
}
