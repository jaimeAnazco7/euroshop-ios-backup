import Foundation

struct RegisterRequestDTO: Encodable, Sendable {
    let firstName: String
    let lastName: String
    let documentType: String
    let documentNumber: String
    let email: String
    let phone: String
    let password: String
    let termsAcceptedAt: String
  
    enum CodingKeys: String, CodingKey {
        case firstName = "firstName"
        case lastName = "lastName"
        case documentType = "documentType"
        case documentNumber = "documentNumber"
        case email = "email"
        case phone = "phone"
    }
}
