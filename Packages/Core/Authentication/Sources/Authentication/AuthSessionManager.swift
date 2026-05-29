import Storage
import Logging
import Networking
import SharedDomain

public final class AuthSessionManager: AuthTokenProvider, Sendable {
    private let storage: StorageProtocol
    private let logger: LoggerProtocol

    public init(storage: StorageProtocol, logger: LoggerProtocol) {
        self.storage = storage
        self.logger = logger
    }

    public func save(_ session: UserSession) {
        storage.set(session, forKey: SessionKeys.session)
        logger.info("Session saved")
    }

    public func session() -> UserSession? {
        storage.get(forKey: SessionKeys.session, as: UserSession.self)
    }

    public func logout() {
        storage.remove(forKey: SessionKeys.session)
        logger.info("User logout")
    }
  
    public func accessToken()
    async -> String? {
        session()?.accessToken
    }
}
