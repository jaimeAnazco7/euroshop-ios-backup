import Foundation

enum AuthError: LocalizedError, Sendable {
    case emptyFields
    case invalidEmail
    case invalidCredentials
    case networkUnavailable
    case emailAlreadyRegistered
    case emailNotFound
    case accountLocked
    case tokenExpired
    case accountNotVerified
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .emptyFields:              return "Por favor completa todos los campos."
        case .invalidEmail:             return "Por favor ingresa un correo válido."
        case .invalidCredentials:       return "Correo o contraseña incorrectos."
        case .networkUnavailable:       return "Sin conexión a internet. Intenta de nuevo."
        case .emailAlreadyRegistered:   return "Este correo ya está registrado."
        case .emailNotFound:            return "No encontramos una cuenta con ese correo."
        case .accountLocked:            return "Cuenta bloqueada temporalmente. Intenta más tarde."
        case .tokenExpired:             return "El enlace ha expirado. Solicita uno nuevo."
        case .accountNotVerified:       return "Aun no ha verificado su cuenta"
        case .unknown(let message):     return message
        }
    }
}
