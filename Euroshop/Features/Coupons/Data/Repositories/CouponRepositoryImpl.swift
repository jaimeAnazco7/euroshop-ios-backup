import Foundation
import Networking

final class CouponRepositoryImpl: CouponRepository, @unchecked Sendable {
    private let remoteDataSource: (any CouponsRemoteDataSourceProtocol)?
    private let mockDataSource: CouponMockDataSource

    private let firstPage = 1
    private let pageSize = 50

    init(remoteDataSource: any CouponsRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.mockDataSource = CouponMockDataSource()
    }

    private init(mockOnly: Bool) {
        self.remoteDataSource = nil
        self.mockDataSource = CouponMockDataSource()
        _ = mockOnly
    }

    static var preview: CouponRepositoryImpl {
        CouponRepositoryImpl(mockOnly: true)
    }

    func fetchCoupons(tab: CouponListTab) async throws -> [Coupon] {
        if let remoteDataSource {
            return try await fetchFromRemote(remoteDataSource, tab: tab)
        }
        return await mockDataSource.fetchCoupons(tab: tab)
    }

    private func fetchFromRemote(
        _ remote: any CouponsRemoteDataSourceProtocol,
        tab: CouponListTab
    ) async throws -> [Coupon] {
        do {
            let response = try await remote.fetchCoupons(page: firstPage, pageSize: pageSize)
            let coupons = (response.items ?? []).compactMap { CouponMapper.toDomain($0) }
            return CouponMapper.filter(coupons, tab: tab)
        } catch let error as NetworkError {
            throw CouponsErrorMapper.map(error)
        }
    }
}
