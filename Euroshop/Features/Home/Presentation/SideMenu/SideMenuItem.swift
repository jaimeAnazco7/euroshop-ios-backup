import Foundation

/// Side drawer entries (Figma); visible labels stay in Spanish (L-05).
enum SideMenuItem: String, CaseIterable, Identifiable {
    case profile
    case garage
    case appointments
    case promotions
    case discounts
    case help
    case logout

    var id: String { rawValue }

    var title: String {
        switch self {
        case .profile: "Mi perfil"
        case .garage: "Garage"
        case .appointments: "Citas (historial)"
        case .promotions: "Promociones y beneficios"
        case .discounts: "Descuentos"
        case .help: "Ayuda"
        case .logout: "Cerrar sesión"
        }
    }

    var iconAssetName: String {
        switch self {
        case .profile: "SideMenuIconProfile"
        case .garage: "SideMenuIconGarage"
        case .appointments: "SideMenuIconAppointments"
        case .promotions: "SideMenuIconPromotions"
        case .discounts: "SideMenuIconDiscounts"
        case .help: "SideMenuIconHelp"
        case .logout: "SideMenuIconLogout"
        }
    }

    var isLogout: Bool { self == .logout }

    static var navigationItems: [SideMenuItem] {
        allCases.filter { !$0.isLogout }
    }

    /// Typed route when the destination exists in `AppRoute`; nil keeps drawer-only close.
    var navigationRoute: AppRoute? {
        switch self {
        case .profile: .profile
        case .garage: .garage
        case .appointments: .appointments
        case .promotions: .promotions
        case .discounts: .discounts
        case .help: .help
        case .logout: nil
        }
    }
}
