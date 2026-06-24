import Foundation

enum AccessoriesError: LocalizedError {
    case unauthorized
    case networkUnavailable
    case notFound
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .unauthorized:
            return "Tu sesión expiró. Inicia sesión nuevamente."
        case .networkUnavailable:
            return "No hay conexión. Revisa tu red e intenta de nuevo."
        case .notFound:
            return "No se encontró el accesorio."
        case .unknown(let message):
            return message
        }
    }
}
