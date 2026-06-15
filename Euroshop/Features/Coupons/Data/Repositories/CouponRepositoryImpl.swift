import Foundation

final class CouponRepositoryImpl: CouponRepository, @unchecked Sendable {
    private let mockDataSource: CouponMockDataSource

    init(mockDataSource: CouponMockDataSource = CouponMockDataSource()) {
        self.mockDataSource = mockDataSource
    }

    func fetchCoupons(tab: CouponListTab) async throws -> [Coupon] {
        await mockDataSource.fetchCoupons(tab: tab)
    }
}
