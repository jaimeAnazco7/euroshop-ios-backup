import Foundation

/// Notification categories on the profile screen (mock until preferences API exists).
enum ProfileNotificationPreference: String, CaseIterable, Identifiable {
    case discounts
    case promotions
    case benefits

    var id: String { rawValue }

    var title: String {
        switch self {
        case .discounts: "Descuentos"
        case .promotions: "Promociones"
        case .benefits: "Beneficios"
        }
    }

    var subtitle: String {
        switch self {
        case .discounts: "Recibe alertas de nuevos descuentos"
        case .promotions: "Mantente informado de ofertas especiales"
        case .benefits: "Notificaciones de puntos y recompensas"
        }
    }

    /// Asset catalog name (Figma row icon); falls back to SF Symbol in the view.
    var iconAssetName: String {
        switch self {
        case .discounts: "ProfileIconDiscounts"
        case .promotions: "ProfileIconPromotions"
        case .benefits: "ProfileIconBenefits"
        }
    }
}
