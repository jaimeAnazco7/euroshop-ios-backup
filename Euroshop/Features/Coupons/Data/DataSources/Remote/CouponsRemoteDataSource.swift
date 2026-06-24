import Networking

protocol CouponsRemoteDataSourceProtocol: Sendable {
    func fetchCoupons(page: Int, pageSize: Int) async throws -> CouponPagedResponseDTO
}

final class CouponsRemoteDataSource: CouponsRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchCoupons(page: Int, pageSize: Int) async throws -> CouponPagedResponseDTO {
        try await api.request(
            CouponsEndpoint.list(page: page, pageSize: pageSize),
            response: CouponPagedResponseDTO.self
        )
    }
}
