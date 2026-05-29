import Networking
import Foundation

enum AuthEndpoint {
    case login (deviceInfo: String, appVersion: String, body: LoginRequestDTO)
    case register(RegisterRequestDTO)
    case recoveryPassword(ForgotPasswordRequestDTO)
    case resetPassword(ResetPasswordRequestDTO)
    case logout(LogoutRequestDTO)
}

extension AuthEndpoint: Endpoint {
    var path: String {
        switch self {
        case .login:
            return "/iniciar-sesion"
        case .register:
            return "/registrar"
        case .recoveryPassword:
            return "/recuperar-contrasena"
        case .resetPassword:
            return "/restablecer-contrasena"
        case .logout:
            return "/cerrar-sesion"
        }
    }
  
    var method: HTTPMethod {
        switch self {
        case .login, .register, .recoveryPassword, .resetPassword, .logout:
            return .POST
        }
    }
  
    var headers: [String : String]? {
        switch self {
        case .login(let deviceInfo, let appVersion, _):
            return [
                "X-Dispositivo-Info": deviceInfo,
                "X-App-Version": appVersion
            ]
        default:
            return nil
        }
    }
  
    var queryItems: [URLQueryItem]? {
        return nil
    }
  
    var body: (any Encodable)? {
        switch self {
        case .login(_, _, let body):
            return body
        case .register(let body):
            return body
        case .recoveryPassword(let body):
            return body
        case .resetPassword(let body):
            return body
        case .logout(let body):
            return body
        }
    }
  
    var requiresAuth: Bool {
        return false
    }
}
