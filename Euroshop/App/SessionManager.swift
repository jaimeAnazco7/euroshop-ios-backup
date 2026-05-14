import Observation

@MainActor
@Observable
final class SessionManager {
    var isAuthenticated = false
}
