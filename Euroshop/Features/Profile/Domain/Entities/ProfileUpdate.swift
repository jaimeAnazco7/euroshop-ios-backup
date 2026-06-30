import Foundation

struct ProfileUpdate: Sendable, Equatable {
    let firstName: String?
    let additionalName: String?
    let paternalLastName: String?
    let maternalLastName: String?
    let genderId: String?
    let birthDate: Date?
    let email: String?
    let phone: String?
    let address: String?
    let departmentId: String?
    let provinceId: String?
    let districtId: String?
}
