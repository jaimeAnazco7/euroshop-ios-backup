import Foundation

struct Promotion: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let validUntil: Date
    /// Promotion coupon code from API (`codigo`); nil → hide «Código de cupón» row.
    let couponCode: String?
    /// When non-nil, show badge e.g. "28% OFF" or "S/ 50 OFF".
    let discountBadgeLabel: String?
    /// Remote hero image URL from API.
    let imageURL: URL?
    /// Asset catalog name for hero image; nil → placeholder block.
    let imageAssetName: String?
}
