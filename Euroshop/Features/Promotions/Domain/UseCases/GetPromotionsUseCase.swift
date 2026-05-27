import Foundation

struct GetPromotionsUseCase: Sendable {
    private let repository: any PromotionRepository

    init(repository: any PromotionRepository) {
        self.repository = repository
    }

    func execute(
        scope: PromotionVehicleScope,
        vehicleId: String? = nil
    ) async throws -> [Promotion] {
        try await repository.fetchPromotions(scope: scope, vehicleId: vehicleId)
    }
}
