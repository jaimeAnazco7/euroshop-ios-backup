import Networking

enum AccessoriesErrorMapper {
    static func map(_ error: NetworkError) -> AccessoriesError {
        switch error {
        case .unathorized, .forbidden:
            return .unauthorized
        case .transport:
            return .networkUnavailable
        case .api(let apiError):
            let message = apiError.message?.trimmingCharacters(in: .whitespacesAndNewlines)
            return .unknown(message?.isEmpty == false ? message! : "No se pudieron cargar los accesorios.")
        default:
            return .unknown("No se pudieron cargar los accesorios.")
        }
    }
}
