import Foundation

struct GetPromotionVehiclesUseCase: Sendable {
    private let repository: any PromotionVehicleRepository

    init(repository: any PromotionVehicleRepository) {
        self.repository = repository
    }

    func execute() async throws -> [PromotionVehicle] {
        try await repository.fetchVehicles()
    }
}
