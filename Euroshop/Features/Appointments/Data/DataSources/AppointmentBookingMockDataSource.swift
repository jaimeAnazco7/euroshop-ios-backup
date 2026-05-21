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
