import Foundation

final class PromotionRepositoryImpl: PromotionRepository, Sendable {
    private let dataSource = PromotionMockDataSource()

    func fetchPromotions(
        scope: PromotionVehicleScope,
        vehicleId: String?
    ) async throws -> [Promotion] {
        await dataSource.fetchPromotions(scope: scope, vehicleId: vehicleId)
    }
}
