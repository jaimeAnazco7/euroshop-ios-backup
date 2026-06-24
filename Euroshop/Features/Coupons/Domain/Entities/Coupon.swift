import Foundation

struct Coupon: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let code: String
    let validUntil: Date
}
