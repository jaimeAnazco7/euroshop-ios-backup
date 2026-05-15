import Foundation

@MainActor
final class DependencyContainer: Sendable {
    static let shared = DependencyContainer()
    let sessionManager: SessionManager

    private init() {
        sessionManager = SessionManager()
    }

    func makeRootViewModel() -> RootViewModel {
        RootViewModel(sessionManager: sessionManager)
    }

    func makeWorkshopsNearbyViewModel() -> WorkshopsNearbyViewModel {
        WorkshopsNearbyViewModel.make()
    }
}
