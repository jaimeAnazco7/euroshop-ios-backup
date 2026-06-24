import Foundation
import Networking

enum PromotionsEndpoint {
    case list(page: Int, pageSize: Int, brandIds: [String]?)
}

extension PromotionsEndpoint: Endpoint {
    var path: String {
        switch self {
        case .list:
            return "/me/promociones"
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
        case .list(let page, let pageSize, let brandIds):
            var items = [
                URLQueryItem(name: "NumeroPagina", value: String(page)),
                URLQueryItem(name: "TamanioPagina", value: String(pageSize)),
            ]
            brandIds?.forEach { brandId in
                items.append(URLQueryItem(name: "Marcas", value: brandId))
            }
            return items
        }
    }

    var body: (any Encodable)? {
        nil
    }

    var requiresAuth: Bool {
        true
    }
}
