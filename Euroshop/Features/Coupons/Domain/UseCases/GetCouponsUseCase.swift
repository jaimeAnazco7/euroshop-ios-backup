import Foundation

struct GetCouponsUseCase: Sendable {
    private let repository: any CouponRepository

    init(repository: any CouponRepository) {
        self.repository = repository
    }

    func execute(tab: CouponListTab) async throws -> [Coupon] {
        try await repository.fetchCoupons(tab: tab)
    }
}
