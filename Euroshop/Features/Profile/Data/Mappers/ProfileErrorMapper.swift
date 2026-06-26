import Networking

enum ProfileErrorMapper {
    static func map(_ error: NetworkError) -> ProfileError {
        switch error {
        case .unathorized, .forbidden:
            return .unauthorized
        case .notFound:
            return .notFound
        case .transport:
            return .networkUnavailable
        case .api(let apiError):
            let message = apiError.message?.trimmingCharacters(in: .whitespacesAndNewlines)
            return .unknown(message?.isEmpty == false ? message! : "No se pudo cargar el perfil.")
        default:
            return .unknown("No se pudo cargar el perfil.")
        }
    }
}
