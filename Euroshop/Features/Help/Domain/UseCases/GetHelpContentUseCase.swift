import Foundation

struct GetHelpContentUseCase: Sendable {
    private let repository: any HelpRepository

    init(repository: any HelpRepository) {
        self.repository = repository
    }

    func execute() async throws -> HelpContent {
        try await repository.fetchHelpContent()
    }
}
