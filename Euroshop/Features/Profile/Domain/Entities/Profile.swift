import Foundation

struct Profile: Sendable, Equatable {
    let id: String
    let firstName: String
    let additionalName: String?
    let paternalLastName: String?
    let maternalLastName: String?
    let gender: ProfileCatalogItem?
    let birthDate: Date?
    let email: String?
    let phone: String?
    let address: String?
    let documentNumber: String?
    let department: ProfileCatalogItem?
    let province: ProfileCatalogItem?
    let district: ProfileCatalogItem?
    let vehicles: [ProfileVehicle]
    let appointments: [ProfileAppointment]
}
