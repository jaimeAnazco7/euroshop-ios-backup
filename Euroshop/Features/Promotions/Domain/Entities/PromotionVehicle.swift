import Foundation

/// Vehicle row for promotions flow (Figma «Cambiar vehículo» sheet).
struct PromotionVehicle: Identifiable, Sendable, Hashable {
    let id: String
    let name: String
    let year: Int
    let color: String
    let plate: String
    let thumbnailAssetName: String?
}
