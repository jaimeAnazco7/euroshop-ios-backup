import Foundation

struct RegisterCredentials: Sendable {
    let fullName: String
    let email: String
    let password: String
    let termsAcceptedAt: Date
}
