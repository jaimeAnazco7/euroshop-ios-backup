import Networking

protocol PromotionsRemoteDataSourceProtocol: Sendable {
    func fetchPromotions(
        page: Int,
        pageSize: Int,
        brandIds: [String]?
    ) async throws -> PromotionPagedResponseDTO
}

final class PromotionsRemoteDataSource: PromotionsRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchPromotions(
        page: Int,
        pageSize: Int,
        brandIds: [String]?
    ) async throws -> PromotionPagedResponseDTO {
        try await api.request(
            PromotionsEndpoint.list(page: page, pageSize: pageSize, brandIds: brandIds),
            response: PromotionPagedResponseDTO.self
        )
    }
}
