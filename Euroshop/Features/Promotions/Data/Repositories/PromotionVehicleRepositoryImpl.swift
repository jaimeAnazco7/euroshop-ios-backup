import Foundation

final class PromotionVehicleRepositoryImpl: PromotionVehicleRepository, Sendable {
    private let dataSource = PromotionVehicleMockDataSource()

    func fetchVehicles() async throws -> [PromotionVehicle] {
        await dataSource.fetchVehicles()
    }
}
