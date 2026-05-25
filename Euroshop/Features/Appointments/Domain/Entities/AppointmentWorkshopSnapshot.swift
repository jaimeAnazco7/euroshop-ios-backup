import Foundation

/// Workshop context passed from step 1 into the booking wizard.
struct AppointmentWorkshopSnapshot: Hashable, Sendable {
    let id: String
    let name: String
    let address: String
}

extension AppointmentWorkshopSnapshot {
    init(workshop: Workshop) {
        id = workshop.id
        name = workshop.name
        address = workshop.address
    }
}
