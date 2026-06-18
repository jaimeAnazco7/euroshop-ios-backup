import Foundation

/// Maps Swagger `AccesorioResponsePagedResponse`.
struct AccessoryPagedResponseDTO: Decodable, Sendable {
    let lista: [AccessoryDetailResponseDTO]?
    let numeroPagina: Int?
    let tamanioPagina: Int?
    let totalRegistros: Int?
    let totalPaginas: Int?
}
