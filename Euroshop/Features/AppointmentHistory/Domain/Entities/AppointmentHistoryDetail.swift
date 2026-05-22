import Foundation

/// Full appointment detail for screen 2 — Figma "Detalle de Cita".
struct AppointmentHistoryDetail: Hashable, Sendable {
    let id: String
    let appointmentNumber: String
    let workflowStatus: String
    let dateLabel: String
    let timeLabel: String
    let locationLabel: String
    let brand: String
    let family: String
    let model: String
    let plateMasked: String
    let vinMasked: String
    let advisorName: String
}

extension AppointmentHistoryDetail {
    static func from(listItem: AppointmentHistoryItem) -> AppointmentHistoryDetail {
        AppointmentHistoryDetail(
            id: listItem.id,
            appointmentNumber: listItem.appointmentNumber,
            workflowStatus: "Agendado",
            dateLabel: listItem.dateLabel,
            timeLabel: listItem.timeLabel,
            locationLabel: listItem.locationLabel,
            brand: "Toyota",
            family: "Corolla",
            model: "2024",
            plateMasked: "*********",
            vinMasked: "*********",
            advisorName: "---"
        )
    }

    var statusTimelineLabel: String {
        "\(dateLabel) • \(timeLabel)"
    }

    static let figmaMock = AppointmentHistoryDetail.from(listItem: .figmaMockUpcoming)
}
