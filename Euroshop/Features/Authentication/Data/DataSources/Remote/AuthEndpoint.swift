import Networking
import Foundation

enum AuthEndpoint {
    case login (deviceInfo: String, appVersion: String, canal: String, body: LoginRequestDTO)
    case register(RegisterRequestDTO)
    case forgotPassword(canal: String, body: ForgotPasswordRequestDTO)
    case changePassword(ResetPasswordRequestDTO)
    case logout(LogoutRequestDTO)
}

extension AuthEndpoint: Endpoint {
    var path: String {
        switch self {
        case .login:
            return "/Auth/sesion/iniciar"
        case .register:
            return "/app/usuario"
        case .forgotPassword:
            return "/Auth/contrasena/olvidar"
        case .changePassword:
            return "/Auth/contrasena/cambiar"
        case .logout:
            return "/Auth/sesion/cerrar"
        }
    }
  
    var method: HTTPMethod {
        switch self {
        case .login, .register, .forgotPassword, .changePassword, .logout:
            return .POST
        }
    }
  
    var headers: [String : String]? {
        switch self {
        case .login(let deviceInfo, let appVersion, let canal, _):
            return [
                "X-Dispositivo-Info": deviceInfo,
                "X-App-Version": appVersion,
                "X-Canal-Auth": canal
            ]
        case .forgotPassword(let canal, _):
            return [
                "X-Canal-Auth": canal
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
        case .login(_, _, _, let body):
            return body
        case .register(let body):
            return body
        case .forgotPassword(_, let body):
            return body
        case .changePassword(let body):
            return body
        case .logout(let body):
            return body
        }
    }
  
    var requiresAuth: Bool {
        switch self {
        case.logout:
            return true
        default:
            return false
        }
    }
}
