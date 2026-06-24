import Foundation

struct Coupon: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let code: String
    let validUntil: Date
    /// When non-nil, show the expiring-soon banner (e.g. 3 → "Vence en 3 días").
    let daysUntilExpiry: Int?
    /// Optional category chip (e.g. checkout promotions tab «Planchado»).
    let badgeLabel: String?

    init(
        id: String,
        title: String,
        detail: String,
        code: String,
        validUntil: Date,
        daysUntilExpiry: Int?,
        badgeLabel: String? = nil
    ) {
        self.id = id
        self.title = title
        self.detail = detail
        self.code = code
        self.validUntil = validUntil
        self.daysUntilExpiry = daysUntilExpiry
        self.badgeLabel = badgeLabel
    }
}
