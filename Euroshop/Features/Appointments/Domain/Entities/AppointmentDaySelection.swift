import Foundation

/// Selected calendar day for the booking wizard (domain; month/year explicit for mocks).
struct AppointmentDaySelection: Hashable, Sendable {
    let year: Int
    let month: Int
    let day: Int

    var dateComponents: DateComponents {
        DateComponents(year: year, month: month, day: day)
    }
}

extension AppointmentDaySelection {
    /// Figma mock default — 8 April 2024.
    static let figmaDefault = AppointmentDaySelection(year: 2024, month: 4, day: 8)
}
