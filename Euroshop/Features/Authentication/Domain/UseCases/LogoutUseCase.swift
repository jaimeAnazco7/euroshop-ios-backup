import SharedDomain
import Authentication

struct LogoutUseCase {
    private let repository: any AuthRepository
    private let authSessionManager: AuthSessionManager

    init(repository: any AuthRepository, authSessionManger: AuthSessionManager) {
        self.repository = repository
        self.authSessionManager = authSessionManger
    }

    func execute() async throws {
        guard let token = authSessionManager.session()?.refreshToken else {
          authSessionManager.logout()
          throw AuthError.tokenExpired
        }
      
        do {
            try await repository.logout(token: token)
            authSessionManager.logout()
        } catch {
            authSessionManager.logout()
        }
    }
}
