import Foundation

/// Maps Swagger `PromocionDetalleAppDto` from `GET /me/cupones`.
struct CouponDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let imagenUrl: String?
    let nombre: String?
    let descripcion: String?
    let legal: String?
    let codigo: String?
    let tipoDescuento: CouponCatalogoItemResponseDTO?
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
struct CouponCatalogoItemResponseDTO: Decodable, Sendable {
    let id: String?
    let descripcion: String?
}
