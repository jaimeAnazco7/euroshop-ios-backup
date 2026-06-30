import Foundation

struct UpdateProfileUseCase: Sendable {
    private let repository: any ProfileRepository

    init(repository: any ProfileRepository) {
        self.repository = repository
    }

    func execute(_ update: ProfileUpdate) async throws {
        try await repository.updateProfile(update)
    }
}
