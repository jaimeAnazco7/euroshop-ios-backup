import Foundation

/// Maps Swagger `AccesorioResponse` from `GET /me/accesorios`.
struct AccessoryDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let code: String?
    let name: String?
    let description: String?
    let internalDescription: String?
    let accessoryBrand: String?
    let supplier: String?
    let cost: Double?
    let price: Double?
    let discount: Double?
    let finalPrice: Double?
    let stock: Int?
    let currency: AccessoryCatalogItemResponseDTO?
    let brand: AccessoryCatalogItemResponseDTO?
    let model: AccessoryCatalogItemResponseDTO?
    let branch: AccessoryCatalogItemResponseDTO?
    let images: [AccessoryImageResponseDTO]?
    let categories: [AccessoryCatalogItemResponseDTO]?
    let status: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case code = "codigo"
        case name = "nombre"
        case description = "descripcion"
        case internalDescription = "descripcionInterna"
        case accessoryBrand = "marcaAccesorio"
        case supplier = "proveedor"
        case cost = "costo"
        case price = "precio"
        case discount = "descuento"
        case finalPrice = "precioFinal"
        case stock
        case currency = "moneda"
        case brand = "marca"
        case model = "modelo"
        case branch = "sede"
        case images = "imagenes"
        case categories = "categorias"
        case status = "estado"
    }
}

/// Maps Swagger `AccesorioImagenDto`.
struct AccessoryImageResponseDTO: Decodable, Sendable {
    let id: String?
    let imageURL: String?
    let isPrimary: Bool?
    let displayOrder: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case imageURL = "urlImagen"
        case isPrimary = "esPrincipal"
        case displayOrder = "ordenVisualizacion"
    }
}

/// Maps Swagger `CatalogoItemDto`.
struct AccessoryCatalogItemResponseDTO: Decodable, Sendable {
    let id: String?
    let description: String?

    enum CodingKeys: String, CodingKey {
        case id
        case description = "descripcion"
    }
}
