import Foundation

struct GetAccessoriesUseCase: Sendable {
    private let repository: AccessoryRepository

    init(repository: AccessoryRepository) {
        self.repository = repository
    }

    func execute(filter: AccessoryListFilter? = nil) async throws -> [Accessory] {
        try await repository.fetchAccessories(filter: filter)
    }
}
