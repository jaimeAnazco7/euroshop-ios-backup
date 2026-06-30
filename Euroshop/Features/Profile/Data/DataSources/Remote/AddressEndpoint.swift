import Foundation
import Networking

enum AddressEndpoint {
    case departments
    case provinces(departmentId: String)
    case districts(provinceId: String)
}

extension AddressEndpoint: Endpoint {
    var path: String {
        switch self {
        case .departments:
            return "/Direccion/departamento"
        case .provinces:
            return "/Direccion/provincia"
        case .districts:
            return "/Direccion/distrito"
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
        case .departments:
            return nil
        case .provinces(let departmentId):
            return [URLQueryItem(name: "departamentoGuid", value: departmentId)]
        case .districts(let provinceId):
            return [URLQueryItem(name: "provinciaGuid", value: provinceId)]
        }
    }

    var body: (any Encodable)? {
        nil
    }

    var requiresAuth: Bool {
        true
    }
}
