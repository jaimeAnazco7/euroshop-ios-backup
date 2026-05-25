import Foundation

struct GetAppointmentAdvisorsUseCase: Sendable {
    private let repository: AppointmentBookingRepository

    init(repository: AppointmentBookingRepository) {
        self.repository = repository
    }

    func execute(workshopId: String) async throws -> [AppointmentAdvisor] {
        try await repository.getAdvisors(for: workshopId)
    }
}
