import Networking

enum CouponsErrorMapper {
    static func map(_ error: NetworkError) -> CouponsError {
        switch error {
        case .unathorized, .forbidden:
            return .unauthorized
        case .transport:
            return .networkUnavailable
        case .api(let apiError):
            let message = apiError.message?.trimmingCharacters(in: .whitespacesAndNewlines)
            return .unknown(message?.isEmpty == false ? message! : "No se pudieron cargar los cupones.")
        default:
            return .unknown("No se pudieron cargar los cupones.")
        }
    }
}
