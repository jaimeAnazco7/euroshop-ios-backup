import Foundation

/// Maps Swagger `PromocionDetalleAppDtoPagedResponse`.
struct PromotionPagedResponseDTO: Decodable, Sendable {
    let lista: [PromotionDetailResponseDTO]?
    let numeroPagina: Int?
    let tamanioPagina: Int?
    let totalRegistros: Int?
    let totalPaginas: Int?
}
