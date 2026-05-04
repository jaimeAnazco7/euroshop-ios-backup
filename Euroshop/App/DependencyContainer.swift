import Foundation
import UIComponents

@MainActor
final class DependencyContainer: Sendable {
    static let shared = DependencyContainer()

    private init() {}

    func makeMapExploreViewModel() -> MapExploreViewModel {
        MapExploreViewModel()
    }
}
