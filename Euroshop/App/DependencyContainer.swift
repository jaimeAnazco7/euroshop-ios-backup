import Foundation

@MainActor
final class DependencyContainer: Sendable {
    static let shared = DependencyContainer()

    private init() {}
}
