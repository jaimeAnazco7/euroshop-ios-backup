import Foundation

enum AuthError: LocalizedError, Sendable {
    case emptyFields
    case invalidEmail
    case invalidCredentials
    case networkUnavailable
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .emptyFields:          return "Please fill in all fields."
        case .invalidEmail:         return "Please enter a valid email address."
        case .invalidCredentials:   return "Incorrect email or password."
        case .networkUnavailable:   return "No internet connection. Please try again."
        case .unknown(let message): return message
        }
    }
}
