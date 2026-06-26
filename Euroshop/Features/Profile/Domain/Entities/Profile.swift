import Foundation

struct Profile: Sendable, Equatable {
    let id: String
    let firstName: String
    let additionalName: String?
    let paternalLastName: String?
    let maternalLastName: String?
    let email: String?
    let phone: String?
    let address: String?
    let documentNumber: String?
    let vehicles: [ProfileVehicle]
    let appointments: [ProfileAppointment]
}
