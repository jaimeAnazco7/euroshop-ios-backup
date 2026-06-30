import Networking

enum ProfileErrorMapper {
    static func map(
        _ error: NetworkError,
        fallbackMessage: String = "No se pudo completar la operación."
    ) -> ProfileError {
        switch error {
        case .unathorized, .forbidden:
            return .unauthorized
        case .notFound:
            return .notFound
        case .transport:
            return .networkUnavailable
        case .api(let apiError):
            let message = apiError.message?.trimmingCharacters(in: .whitespacesAndNewlines)
            return .unknown(message?.isEmpty == false ? message! : fallbackMessage)
        default:
            return .unknown(fallbackMessage)
        }
    }
}
