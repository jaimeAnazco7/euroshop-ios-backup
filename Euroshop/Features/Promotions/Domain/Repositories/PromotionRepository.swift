import Foundation

protocol PromotionRepository: Sendable {
    func fetchPromotions(
        scope: PromotionVehicleScope,
        vehicleId: String?
    ) async throws -> [Promotion]
}
