import Foundation

protocol PromotionRepository: Sendable {
    func fetchPromotions(
        scope: PromotionVehicleScope,
        brandId: String?
    ) async throws -> [Promotion]
}
