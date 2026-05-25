import Foundation

final class AppointmentBookingMockDataSource: Sendable {
    func getAdvisors(for workshopId: String) async -> [AppointmentAdvisor] {
        _ = workshopId
        try? await Task.sleep(for: .milliseconds(200))
        return [
            AppointmentAdvisor(
                id: "juan-perez",
                name: "Juan Perez",
                role: "Mecánico",
                avatarAssetName: "AppointmentAdvisorAvatarJuan"
            ),
            AppointmentAdvisor(
                id: "josue-cordova",
                name: "Josue Cordova",
                role: "Mecánico",
                avatarAssetName: "AppointmentAdvisorAvatarJosue"
            ),
            AppointmentAdvisor(
                id: "lucas-linares",
                name: "Lucas Linares",
                role: "Mecánico",
                avatarAssetName: "AppointmentAdvisorAvatarLucas"
            ),
        ]
    }
}

/// Figma / simulator defaults for the booking wizard. Lives in Data mocks — not on domain entities.
enum AppointmentBookingMockDefaults {
    /// Calendar step (Figma Agendar Cita — 2): April 2024.
    static let selectedDay = AppointmentDaySelection(year: 2024, month: 4, day: 8)
    /// Summary preview copy sample: `08 Abril 2026`.
    static let summaryPreviewDay = AppointmentDaySelection(year: 2026, month: 4, day: 8)
    static let defaultTimeLabel = "14:00"
    static let timeSlots = [
        "09:00", "10:00", "11:20", "12:10", "13:00", "14:00",
    ]
}
