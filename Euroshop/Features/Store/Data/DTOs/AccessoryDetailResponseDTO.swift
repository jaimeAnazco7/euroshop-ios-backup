import Foundation

/// Maps Swagger `AccesorioResponse` from `GET /me/accesorios`.
struct AccessoryDetailResponseDTO: Decodable, Sendable {
    let id: String?
    let codigo: String?
    let nombre: String?
    let descripcion: String?
    let descripcionInterna: String?
    let marcaAccesorio: String?
    let proveedor: String?
    let costo: Double?
    let precio: Double?
    let descuento: Double?
    let precioFinal: Double?
    let stock: Int?
    let moneda: AccessoryCatalogItemResponseDTO?
    let marca: AccessoryCatalogItemResponseDTO?
    let modelo: AccessoryCatalogItemResponseDTO?
    let sede: AccessoryCatalogItemResponseDTO?
    let imagenes: [AccessoryImageResponseDTO]?
    let categorias: [AccessoryCatalogItemResponseDTO]?
    let estado: Int?
}

/// Maps Swagger `AccesorioImagenDto`.
struct AccessoryImageResponseDTO: Decodable, Sendable {
    let id: String?
    let urlImagen: String?
    let esPrincipal: Bool?
    let ordenVisualizacion: Int?
}

/// Maps Swagger `CatalogoItemDto`.
struct AccessoryCatalogItemResponseDTO: Decodable, Sendable {
    let id: String?
    let descripcion: String?
}
