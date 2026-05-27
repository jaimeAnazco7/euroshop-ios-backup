import Foundation

protocol PromotionRepository: Sendable {
    func fetchPromotions(scope: PromotionVehicleScope) async throws -> [Promotion]
}
