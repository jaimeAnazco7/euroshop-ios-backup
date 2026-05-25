import Foundation

protocol AppointmentBookingRepository: Sendable {
    func getAdvisors(for workshopId: String) async throws -> [AppointmentAdvisor]
}
