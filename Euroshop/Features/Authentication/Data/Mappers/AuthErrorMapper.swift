import Networking

enum AuthErrorMapper {
  static func map(_ error: NetworkError) -> AuthError {
    switch error {
    case .unathorized:
      return .invalidCredentials
    case .locked:
      return .accountLocked
    case .tooManyRequest:
      return .unknown("Ha excedido el número de intentos permitido. Intente más tarde")
    case .badRequest:
      return .unknown("No se enviaron los datos correctos")
    case .api(let apiError):
      switch apiError.code {
      case "1":
        return .accountNotVerified
      default:
        return .unknown(apiError.message!)
      }
    default:
      return .unknown(error.localizedDescription)
    }
  }
}
