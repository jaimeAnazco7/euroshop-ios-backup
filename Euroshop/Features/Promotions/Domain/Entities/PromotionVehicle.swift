import Foundation

/// Vehicle row for promotions flow (Figma «Cambiar vehículo» sheet).
struct PromotionVehicle: Identifiable, Sendable, Hashable {
    let id: String
    /// Brand UUID for `Marcas` query on `GET /me/promociones`.
    let brandId: String
    let name: String
    let year: Int
    let color: String
    let plate: String
    let thumbnailAssetName: String?
}
