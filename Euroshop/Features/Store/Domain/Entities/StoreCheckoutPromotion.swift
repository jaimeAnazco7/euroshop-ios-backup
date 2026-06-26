import Foundation

/// Checkout promotion row — Figma screen 8 (image card + discount badge; API pending).
struct StoreCheckoutPromotion: Identifiable, Hashable, Sendable {
    let id: String
    let title: String
    let detail: String
    let promoCode: String
    let discountBadge: String
    let imageAsset: String
    let validUntilLabel: String
    let discountAmount: Double
}
