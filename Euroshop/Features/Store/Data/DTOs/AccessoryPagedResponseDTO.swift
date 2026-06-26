import Foundation

/// Maps Swagger `AccesorioResponsePagedResponse`.
struct AccessoryPagedResponseDTO: Decodable, Sendable {
    let items: [AccessoryDetailResponseDTO]?
    let pageNumber: Int?
    let pageSize: Int?
    let totalRecords: Int?
    let totalPages: Int?

    enum CodingKeys: String, CodingKey {
        case items = "lista"
        case pageNumber = "numeroPagina"
        case pageSize = "tamanioPagina"
        case totalRecords = "totalRegistros"
        case totalPages = "totalPaginas"
    }
}
