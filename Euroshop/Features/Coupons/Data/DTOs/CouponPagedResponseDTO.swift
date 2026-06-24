import Foundation

/// Maps Swagger `PromocionDetalleAppDtoPagedResponse`.
struct CouponPagedResponseDTO: Decodable, Sendable {
    let items: [CouponDetailResponseDTO]?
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
