import Foundation

final class HelpRepositoryImpl: HelpRepository, Sendable {
    private let dataSource = HelpMockDataSource()

    func fetchHelpContent() async throws -> HelpContent {
        await dataSource.fetchHelpContent()
    }
}
