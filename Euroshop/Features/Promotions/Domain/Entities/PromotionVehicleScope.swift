import Foundation

/// Figma tab filter: "Vehículo actual" vs "Todos los vehículos".
enum PromotionVehicleScope: String, Sendable, Hashable, CaseIterable {
    case currentVehicle
    case allVehicles
}
