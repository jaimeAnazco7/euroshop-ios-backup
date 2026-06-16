import Foundation
import Networking

final class PromotionRepositoryImpl: PromotionRepository, @unchecked Sendable {
    private let remoteDataSource: (any PromotionsRemoteDataSourceProtocol)?
    private let mockDataSource: PromotionMockDataSource

    private let pageSize = 50

    init(remoteDataSource: any PromotionsRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.mockDataSource = PromotionMockDataSource()
    }

    private init(mockOnly: Bool) {
        self.remoteDataSource = nil
        self.mockDataSource = PromotionMockDataSource()
        _ = mockOnly
    }

    static var preview: PromotionRepositoryImpl {
        PromotionRepositoryImpl(mockOnly: true)
    }

    func fetchPromotions(
        scope: PromotionVehicleScope,
        brandId: String?
    ) async throws -> [Promotion] {
        if let remoteDataSource {
            return try await fetchFromRemote(remoteDataSource, scope: scope, brandId: brandId)
        }
        return await mockDataSource.fetchPromotions(scope: scope, brandId: brandId)
    }

    private func fetchFromRemote(
        _ remote: any PromotionsRemoteDataSourceProtocol,
        scope: PromotionVehicleScope,
        brandId: String?
    ) async throws -> [Promotion] {
        do {
            let brandIds: [String]? = scope == .allVehicles ? brandId.map { [$0] } : nil
            let dtos = try await fetchAllPages { page in
                try await remote.fetchPromotions(
                    page: page,
                    pageSize: pageSize,
                    brandIds: brandIds
                )
            }
            return dtos.compactMap { PromotionMapper.toDomain($0) }
        } catch let error as NetworkError {
            throw PromotionsErrorMapper.map(error)
        }
    }

    private func fetchAllPages(
        _ fetchPage: (Int) async throws -> PromotionPagedResponseDTO
    ) async throws -> [PromotionDetailResponseDTO] {
        var page = 1
        var items: [PromotionDetailResponseDTO] = []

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
