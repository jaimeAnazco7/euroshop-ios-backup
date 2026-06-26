import Foundation

final class GetAccessoryDetailUseCase: Sendable {
    private let repository: AccessoryRepository

    init(repository: AccessoryRepository) {
        self.repository = repository
    }

    func execute(id: String) async throws -> Accessory {
        try await repository.fetchAccessory(id: id)
    }
}
