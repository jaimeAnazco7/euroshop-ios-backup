import Foundation

final class AppointmentBookingRepositoryImpl: AppointmentBookingRepository, Sendable {
    private let dataSource: AppointmentBookingMockDataSource

    init(dataSource: AppointmentBookingMockDataSource = AppointmentBookingMockDataSource()) {
        self.dataSource = dataSource
    }

    func getAdvisors(for workshopId: String) async throws -> [AppointmentAdvisor] {
        await dataSource.getAdvisors(for: workshopId)
    }
}
