import Foundation

struct GetPromotionsUseCase: Sendable {
    private let repository: any PromotionRepository

    init(repository: any PromotionRepository) {
        self.repository = repository
    }

    func execute(scope: PromotionVehicleScope) async throws -> [Promotion] {
        try await repository.fetchPromotions(scope: scope)
    }
}
