import Foundation

struct RegisterRequestDTO: Sendable {
    let fullName: String
    let email: String
    let password: String
    let termsAcceptedAt: String  // ISO8601
}
