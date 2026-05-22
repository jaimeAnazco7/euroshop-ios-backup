import Foundation

struct GetGarageOverviewUseCase: Sendable {
    private let repository: GarageOverviewRepository

    init(repository: GarageOverviewRepository) {
        self.repository = repository
    }

    func execute(vehicleId: String) async throws -> GarageOverview? {
        try await repository.fetchOverview(vehicleId: vehicleId)
    }
}
