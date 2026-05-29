import Observation

@MainActor
@Observable
final class RootViewModel {
    enum Flow {
        case loading
        case onboarding
        case home
        case login
    }

    private let sessionManager: SessionManager
    var flow: Flow = .loading

    init(sessionManager: SessionManager) {
        self.sessionManager = sessionManager
        self.sessionManager.restoreSession()
    }

    func handleSplashFinished() {
        flow = .onboarding
    }

    func handleOnboardingFinished() {
        flow = sessionManager.isAuthenticated ? .home : .login
    }

    func userDidAuthenticate() {
        sessionManager.isAuthenticated = true
        flow = .home
    }

    func signOut() {
        sessionManager.isAuthenticated = false
        flow = .login
    }
}
