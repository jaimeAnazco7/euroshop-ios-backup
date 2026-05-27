import Foundation

struct Coupon: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let code: String
    let validUntil: Date
    /// When non-nil, show the expiring-soon banner (e.g. 3 → "Vence en 3 días").
    let daysUntilExpiry: Int?
}
