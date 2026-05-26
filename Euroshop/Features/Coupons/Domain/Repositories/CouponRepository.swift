import Foundation

protocol CouponRepository: Sendable {
    func fetchCoupons(tab: CouponListTab) async throws -> [Coupon]
}
