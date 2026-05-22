import Foundation

struct AppointmentHistoryItem: Identifiable, Hashable, Sendable {
    let id: String
    let appointmentNumber: String
    let statusLabel: String
    let dateLabel: String
    let timeLabel: String
    let locationLabel: String
    let vehicleLabel: String
    let isUpcoming: Bool
}

extension AppointmentHistoryItem {
    static let figmaMockUpcoming = AppointmentHistoryItem(
        id: "0012345",
        appointmentNumber: "0012345",
        statusLabel: "Próximo",
        dateLabel: "30/01/2026",
        timeLabel: "12:00",
        locationLabel: "Sede Taller",
        vehicleLabel: "Toyota Corolla 2024",
        isUpcoming: true
    )
}
