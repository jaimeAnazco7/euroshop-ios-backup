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
