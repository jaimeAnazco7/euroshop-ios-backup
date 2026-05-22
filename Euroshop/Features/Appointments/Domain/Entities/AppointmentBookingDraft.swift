import Foundation

struct AppointmentBookingDraft: Hashable, Sendable {
    let workshop: AppointmentWorkshopSnapshot
    var selectedAdvisorId: String?
    var selectedAdvisorName: String?
    var selectedDay: AppointmentDaySelection?
}
