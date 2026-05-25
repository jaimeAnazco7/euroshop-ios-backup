import Foundation

struct AppointmentBookingDraft: Hashable, Sendable {
    let workshop: AppointmentWorkshopSnapshot
    var selectedAdvisorId: String?
    var selectedAdvisorName: String?
    var selectedDay: AppointmentDaySelection?
    /// Display label e.g. "14:00" (Figma step 3).
    var selectedTimeLabel: String?
}

extension AppointmentBookingDraft {
    private static let spanishMonths = [
        "", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
        "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre",
    ]

    /// Figma sample: `08 Abril 2026`
    var formattedSelectedDate: String? {
        guard let selectedDay else { return nil }
        let monthName = Self.spanishMonths.indices.contains(selectedDay.month)
            ? Self.spanishMonths[selectedDay.month]
            : ""
        return String(format: "%02d %@ %d", selectedDay.day, monthName, selectedDay.year)
    }

    var isReadyForSummary: Bool {
        formattedSelectedDate != nil
            && selectedTimeLabel != nil
            && selectedAdvisorName != nil
    }
}
