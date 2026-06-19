import Foundation

/// Maps Swagger `PromocionDetalleAppDto` from `GET /me/promociones`.
struct PromotionDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let imageURL: String?
    let name: String?
    let description: String?
    let legal: String?
    let code: String?
    let discountType: PromotionCatalogItemResponseDTO?
    let discountValue: Double?
    let minimumAmount: Double?
    let maximumDiscount: Double?
    let isStackable: Bool?
    let validityDuration: Int64?
    let quantity: Int?
    let isPublic: Bool?
    let startDate: String?
    let endDate: String?
    let status: Int?
    let discounts: [Double]?

    enum CodingKeys: String, CodingKey {
        case id
        case imageURL = "imagenUrl"
        case name = "nombre"
        case description = "descripcion"
        case legal
        case code = "codigo"
        case discountType = "tipoDescuento"
        case discountValue = "valorDescuento"
        case minimumAmount = "montoMinimo"
        case maximumDiscount = "descuentoMaximo"
        case isStackable = "acumulable"
        case validityDuration = "tiempoValides"
        case quantity = "cantidad"
        case isPublic = "esPublico"
        case startDate = "fechaInicio"
        case endDate = "fechaFin"
        case status = "estado"
        case discounts = "descuentos"
    }
}

/// Maps Swagger `CatalogoItemDto`.
struct PromotionCatalogItemResponseDTO: Decodable, Sendable {
    let id: String?
    let description: String?

    enum CodingKeys: String, CodingKey {
        case id
        case description = "descripcion"
    }
}
