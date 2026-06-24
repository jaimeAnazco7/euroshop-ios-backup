import Foundation
import Networking

enum CouponsEndpoint {
    case list(page: Int, pageSize: Int)
}

extension CouponsEndpoint: Endpoint {
    var path: String {
        switch self {
        case .list:
            return "/me/cupones"
        }
    }

    var method: HTTPMethod {
        .GET
    }

    var headers: [String: String]? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        switch self {
        case .list(let page, let pageSize):
            return [
                URLQueryItem(name: "NumeroPagina", value: String(page)),
                URLQueryItem(name: "TamanioPagina", value: String(pageSize)),
            ]
        }
    }

    var body: (any Encodable)? {
        nil
    }

    var requiresAuth: Bool {
        true
    }
}
