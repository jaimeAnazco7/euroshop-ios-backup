import Foundation

struct RegisterCredentials: Sendable {
    let firstName: String
    let lastName: String
    let documentType: String
    let documentNumber: String
    let email: String
    let phone: String
    let password: String
    let termsAcceptedAt: Date
}
