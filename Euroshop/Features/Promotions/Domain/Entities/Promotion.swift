import Foundation

struct Promotion: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let validUntil: Date
    /// When non-nil, show badge e.g. "28% OFF".
    let discountPercent: Int?
    /// Asset catalog name for hero image; nil → placeholder block.
    let imageAssetName: String?
}
