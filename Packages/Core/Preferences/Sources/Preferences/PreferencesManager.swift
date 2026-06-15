import Storage
import Logging

public final class PreferencesManager {
    private let storage: StorageProtocol
    private let logger: LoggerProtocol

    public init(storage: StorageProtocol, logger: LoggerProtocol) {
        self.storage = storage
        self.logger = logger
    }

    public func setLanguage(_ language: String) {
        storage.set(language, forKey: PreferencesKeys.language)
        logger.info("Language updated")
    }

    public func language() -> String {
        storage.get(forKey: PreferencesKeys.language, as: String.self) ?? "es"
    }

    public func setOnboardingCompleted(completed: Bool) {
        storage.set(completed, forKey: PreferencesKeys.completedOnboarding)
    }

    public func isOnboardingCompleted() -> Bool {
        storage.get(forKey: PreferencesKeys.completedOnboarding, as: Bool.self) ?? false
    }

    public func setActiveBrand(_ brand: String) {
        storage.set(brand, forKey: PreferencesKeys.activeBrand)
        logger.info("Brand updated")
    }

    public func brand() -> String {
        storage.get(forKey: PreferencesKeys.activeBrand, as: String.self) ?? "VOLKSWAGEN"
    }
}

enum PreferencesKeys {
    static let completedOnboarding: String = "onboarding_completed"
    static let language: String = "app_language"
    static let activeBrand: String = "active_brand"
}
