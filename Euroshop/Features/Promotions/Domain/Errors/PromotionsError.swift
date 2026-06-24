import Foundation

enum PromotionsError: LocalizedError, Sendable {
    case networkUnavailable
    case unauthorized
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "Sin conexión a internet. Intenta de nuevo."
        case .unauthorized:
            return "Tu sesión expiró. Inicia sesión de nuevo."
        case .unknown(let message):
            return message
        }
    }
}
