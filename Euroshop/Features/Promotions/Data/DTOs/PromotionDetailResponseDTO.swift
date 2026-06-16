import Foundation

/// Maps Swagger `PromocionDetalleAppDto` from `GET /me/promociones`.
struct PromotionDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let imagenUrl: String?
    let nombre: String?
    let descripcion: String?
    let legal: String?
    let codigo: String?
    let tipoDescuento: PromotionCatalogoItemResponseDTO?
    let valorDescuento: Double?
    let montoMinimo: Double?
    let descuentoMaximo: Double?
    let acumulable: Bool?
    let tiempoValides: Int64?
    let cantidad: Int?
    let esPublico: Bool?
    let fechaInicio: String?
    let fechaFin: String?
    let estado: Int?
    let descuentos: [Double]?
}

/// Maps Swagger `CatalogoItemDto`.
struct PromotionCatalogoItemResponseDTO: Decodable, Sendable {
    let id: String?
    let descripcion: String?
}
