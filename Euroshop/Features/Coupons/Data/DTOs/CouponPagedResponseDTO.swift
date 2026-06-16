import Foundation

/// Maps Swagger `PromocionDetalleAppDtoPagedResponse`.
struct CouponPagedResponseDTO: Decodable, Sendable {
    let lista: [CouponDetailResponseDTO]?
    let numeroPagina: Int?
    let tamanioPagina: Int?
    let totalRegistros: Int?
    let totalPaginas: Int?
}
