import Foundation

struct GetNearbyWorkshopsUseCase: Sendable {
    private let repository: WorkshopRepository

    init(repository: WorkshopRepository) {
        self.repository = repository
    }

    func execute() async throws -> [Workshop] {
        try await repository.getNearbyWorkshops()
    }
}
