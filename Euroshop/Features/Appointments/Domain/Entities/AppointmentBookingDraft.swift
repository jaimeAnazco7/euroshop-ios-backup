import Foundation

struct AppointmentBookingDraft: Hashable, Sendable {
    let workshop: AppointmentWorkshopSnapshot
    var selectedAdvisorId: String?
    var selectedAdvisorName: String?
    var selectedDay: AppointmentDaySelection?
    /// Display label e.g. "14:00" (Figma step 3).
    var selectedTimeLabel: String?
}
