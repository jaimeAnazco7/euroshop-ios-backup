import Foundation

/// Maps Swagger `PromocionDetalleAppDtoPagedResponse`.
struct PromotionPagedResponseDTO: Decodable, Sendable {
    let items: [PromotionDetailResponseDTO]?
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
