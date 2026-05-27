import Foundation

final class PromotionRepositoryImpl: PromotionRepository, Sendable {
    private let dataSource = PromotionMockDataSource()

    func fetchPromotions(scope: PromotionVehicleScope) async throws -> [Promotion] {
        await dataSource.fetchPromotions(scope: scope)
    }
}
