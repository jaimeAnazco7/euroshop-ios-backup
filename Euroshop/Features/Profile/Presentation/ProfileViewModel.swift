import Foundation
import Observation

@Observable
@MainActor
final class ProfileViewModel {
    private(set) var profile: Profile?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    var discountsNotificationsEnabled = true
    var promotionsNotificationsEnabled = true
    var benefitsNotificationsEnabled = false

    private let getProfile: GetProfileUseCase

    init(getProfile: GetProfileUseCase) {
        self.getProfile = getProfile
    }

    var displayName: String {
        profile?.displayName ?? "—"
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            profile = try await getProfile.execute()
        } catch {
            profile = nil
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudo cargar el perfil."
        }
    }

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
    static func make(repository: ProfileRepository) -> ProfileViewModel {
        ProfileViewModel(getProfile: GetProfileUseCase(repository: repository))
    }

    static func preview() -> ProfileViewModel {
        ProfileViewModel(getProfile: GetProfileUseCase(repository: ProfileRepositoryImpl.preview))
    }
}
