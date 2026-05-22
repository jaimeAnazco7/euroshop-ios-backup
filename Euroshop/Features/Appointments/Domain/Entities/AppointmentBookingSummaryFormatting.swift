import Foundation

enum AppointmentBookingSummaryFormatting {
    private static let spanishMonths = [
        "", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
        "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre",
    ]

    /// Figma sample: `08 Abril 2026`
    static func formattedDate(_ selection: AppointmentDaySelection) -> String {
        let monthName = spanishMonths.indices.contains(selection.month)
            ? spanishMonths[selection.month]
            : ""
        return String(format: "%02d %@ %d", selection.day, monthName, selection.year)
    }
}

extension AppointmentBookingDraft {
    var formattedSelectedDate: String? {
        guard let selectedDay else { return nil }
        return AppointmentBookingSummaryFormatting.formattedDate(selectedDay)
    }

    var isReadyForSummary: Bool {
        formattedSelectedDate != nil
            && selectedTimeLabel != nil
            && selectedAdvisorName != nil
    }
}
