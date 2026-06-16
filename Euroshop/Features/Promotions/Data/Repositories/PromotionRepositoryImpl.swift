import Foundation
import Networking

final class PromotionRepositoryImpl: PromotionRepository, @unchecked Sendable {
    private let remoteDataSource: (any PromotionsRemoteDataSourceProtocol)?
    private let mockDataSource: PromotionMockDataSource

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
        vehicleId: String?
    ) async throws -> [Promotion] {
        if let remoteDataSource {
            return try await fetchFromRemote(remoteDataSource, scope: scope, vehicleId: vehicleId)
        }
        return await mockDataSource.fetchPromotions(scope: scope, vehicleId: vehicleId)
    }

    private func fetchFromRemote(
        _ remote: any PromotionsRemoteDataSourceProtocol,
        scope: PromotionVehicleScope,
        vehicleId: String?
    ) async throws -> [Promotion] {
        do {
            let brandIds: [String]? = scope == .allVehicles ? vehicleId.map { [$0] } : nil
            let response = try await remote.fetchPromotions(
                page: 1,
                pageSize: 50,
                brandIds: brandIds
            )
            return (response.lista ?? []).compactMap { PromotionMapper.toDomain($0) }
        } catch let error as NetworkError {
            throw PromotionsErrorMapper.map(error)
        }
    }
}
