import Foundation

enum ProfileError: LocalizedError, Sendable {
    case networkUnavailable
    case unauthorized
    case notFound
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "Sin conexión a internet. Intenta de nuevo."
        case .unauthorized:
            return "Tu sesión expiró. Inicia sesión de nuevo."
        case .notFound:
            return "No se encontró tu perfil."
        case .unknown(let message):
            return message
        }
    }
}
