import Foundation

protocol HelpRepository: Sendable {
    func fetchHelpContent() async throws -> HelpContent
}
