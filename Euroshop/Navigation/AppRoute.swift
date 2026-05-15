import Foundation

enum AppRoute: Hashable {
    case welcome
    case login
    case register
    case home
    case garage
    case appointments
    case profile
    case settings
    case forgotPassword
    case forgotPasswordConfirmation(email: String)
    case resetPassword(token: String)
    case workshopsNearby
}
