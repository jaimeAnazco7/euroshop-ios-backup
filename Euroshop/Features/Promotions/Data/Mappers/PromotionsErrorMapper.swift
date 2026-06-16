import Networking

enum PromotionsErrorMapper {
    static func map(_ error: NetworkError) -> PromotionsError {
        switch error {
        case .unathorized, .forbidden:
            return .unauthorized
        case .transport:
            return .networkUnavailable
        case .api(let apiError):
            let message = apiError.message?.trimmingCharacters(in: .whitespacesAndNewlines)
            return .unknown(message?.isEmpty == false ? message! : "No se pudieron cargar las promociones.")
        default:
            return .unknown("No se pudieron cargar las promociones.")
        }
    }
}
