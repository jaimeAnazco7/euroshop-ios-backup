import Observation
import Authentication
import Foundation

@MainActor
@Observable
final class SessionManager {
    var isAuthenticated = false
  
    private let authSessionManager: AuthSessionManager
  
    init(authSessionManager: AuthSessionManager) {
        self.authSessionManager = authSessionManager
    }
  
    func restoreSession() {
        isAuthenticated = authSessionManager.session() != nil
    }
}
