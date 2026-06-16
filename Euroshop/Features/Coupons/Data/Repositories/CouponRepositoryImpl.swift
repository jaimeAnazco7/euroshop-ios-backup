import Foundation
import Networking

final class CouponRepositoryImpl: CouponRepository, @unchecked Sendable {
    private let remoteDataSource: (any CouponsRemoteDataSourceProtocol)?
    private let mockDataSource: CouponMockDataSource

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
            let dtos = try await fetchAllPages { page in
                try await remote.fetchCoupons(page: page, pageSize: pageSize)
            }
            let coupons = dtos.compactMap { CouponMapper.toDomain($0) }
            return CouponMapper.filter(coupons, tab: tab)
        } catch let error as NetworkError {
            throw CouponsErrorMapper.map(error)
        }
    }

    private func fetchAllPages(
        _ fetchPage: (Int) async throws -> CouponPagedResponseDTO
    ) async throws -> [CouponDetailResponseDTO] {
        var page = 1
        var items: [CouponDetailResponseDTO] = []

        while true {
            let response = try await fetchPage(page)
            items.append(contentsOf: response.lista ?? [])
            let totalPages = max(response.totalPaginas ?? 1, 1)
            if page >= totalPages { break }
            page += 1
        }

        return items
    }
}
