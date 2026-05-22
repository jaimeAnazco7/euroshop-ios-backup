import Foundation

final class GarageOverviewRepositoryImpl: GarageOverviewRepository, Sendable {
    private let dataSource: GarageOverviewMockDataSource

    init(dataSource: GarageOverviewMockDataSource = GarageOverviewMockDataSource()) {
        self.dataSource = dataSource
    }

    func fetchOverview(vehicleId: String) async throws -> GarageOverview? {
        await dataSource.fetchOverview(vehicleId: vehicleId)
    }
}
