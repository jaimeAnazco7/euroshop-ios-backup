import Foundation

enum MastersError: LocalizedError, Sendable {
    case typeNotFound
    case networkUnavailable
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .typeNotFound:             return "Tipo de maestro no encontrado."
        case .networkUnavailable:       return "Sin conexión a internet. Intenta de nuevo."
        case .unknown(let message):     return message
        }
    }
}
