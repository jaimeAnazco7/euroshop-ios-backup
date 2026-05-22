import Foundation
import Observation

@Observable
@MainActor
final class ProfileViewModel {
    let displayName = "Carlos Hernández"
    var discountsNotificationsEnabled = true
    var promotionsNotificationsEnabled = true
    var benefitsNotificationsEnabled = false

    func isEnabled(for preference: ProfileNotificationPreference) -> Bool {
        switch preference {
        case .discounts: discountsNotificationsEnabled
        case .promotions: promotionsNotificationsEnabled
        case .benefits: benefitsNotificationsEnabled
        }
    }

    func setEnabled(_ enabled: Bool, for preference: ProfileNotificationPreference) {
        switch preference {
        case .discounts: discountsNotificationsEnabled = enabled
        case .promotions: promotionsNotificationsEnabled = enabled
        case .benefits: benefitsNotificationsEnabled = enabled
        }
    }
}

extension ProfileViewModel {
    static func make() -> ProfileViewModel {
        ProfileViewModel()
    }
}
