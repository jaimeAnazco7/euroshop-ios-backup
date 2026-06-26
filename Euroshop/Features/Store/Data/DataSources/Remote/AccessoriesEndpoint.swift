import Foundation
import Networking

enum AccessoriesEndpoint {
    case list(page: Int, pageSize: Int, filter: AccessoryListFilter?)
}

extension AccessoriesEndpoint: Endpoint {
    var path: String {
        switch self {
        case .list:
            return "/me/accesorios"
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
        case .list(let page, let pageSize, let filter):
            var items = [
                URLQueryItem(name: "Pagina", value: String(page)),
                URLQueryItem(name: "TamanioPagina", value: String(pageSize)),
            ]

            guard let filter else { return items }

            if let searchText = filter.searchText?.trimmingCharacters(in: .whitespacesAndNewlines),
               !searchText.isEmpty {
                items.append(URLQueryItem(name: "Texto", value: searchText))
            }
            if let brandId = filter.brandId, !brandId.isEmpty {
                items.append(URLQueryItem(name: "IdMarca", value: brandId))
            }
            if let modelId = filter.modelId, !modelId.isEmpty {
                items.append(URLQueryItem(name: "IdModelo", value: modelId))
            }
            if let inStockOnly = filter.inStockOnly {
                items.append(URLQueryItem(name: "InStock", value: inStockOnly ? "true" : "false"))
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
