import Networking

enum MastersErrorMapper {
  static func map(_ error: NetworkError) -> MastersError {
    switch error {
    case .badRequest:
        return .unknown("No se enviaron los datos correctos")
    case .api(let apiError):
        return .unknown(apiError.message!)
    default:
        return .unknown(error.localizedDescription)
    }
  }
}
