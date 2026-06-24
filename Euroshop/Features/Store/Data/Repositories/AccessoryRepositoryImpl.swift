import Foundation
import Networking

final class AccessoryRepositoryImpl: AccessoryRepository, @unchecked Sendable {
    private let remoteDataSource: (any AccessoriesRemoteDataSourceProtocol)?
    private let mockDataSource: AccessoryMockDataSource
    private let assetsBaseURL: URL?

    private let pageSize = 50

    init(remoteDataSource: any AccessoriesRemoteDataSourceProtocol, assetsBaseURL: URL) {
        self.remoteDataSource = remoteDataSource
        self.mockDataSource = AccessoryMockDataSource()
        self.assetsBaseURL = AccessoryMapper.assetsBaseURL(from: assetsBaseURL)
    }

    private init(mockOnly: Bool) {
        self.remoteDataSource = nil
        self.mockDataSource = AccessoryMockDataSource()
        self.assetsBaseURL = nil
        _ = mockOnly
    }

    static var preview: AccessoryRepositoryImpl {
        AccessoryRepositoryImpl(mockOnly: true)
    }

    func fetchAccessories(filter: AccessoryListFilter?) async throws -> [Accessory] {
        if let remoteDataSource {
            return try await fetchFromRemote(remoteDataSource, filter: filter)
        }
        return await mockDataSource.fetchAccessories(filter: filter)
    }

    func fetchAccessory(id: String) async throws -> Accessory {
        if let remoteDataSource {
            let items = try await fetchFromRemote(remoteDataSource, filter: nil)
            if let match = items.first(where: { $0.id == id }) {
                return match
            }
            throw AccessoriesError.notFound
        }
        guard let accessory = await mockDataSource.fetchAccessory(id: id) else {
            throw AccessoriesError.notFound
        }
        return accessory
    }

    private func fetchFromRemote(
        _ remote: any AccessoriesRemoteDataSourceProtocol,
        filter: AccessoryListFilter?
    ) async throws -> [Accessory] {
        do {
            let dtos = try await fetchAllPages(filter: filter) { page in
                try await remote.fetchAccessories(page: page, pageSize: pageSize, filter: filter)
            }
            return dtos.compactMap { AccessoryMapper.toDomain($0, assetsBaseURL: assetsBaseURL) }
        } catch let error as NetworkError {
            throw AccessoriesErrorMapper.map(error)
        }
    }

    private func fetchAllPages(
        filter: AccessoryListFilter?,
        _ fetchPage: (Int) async throws -> AccessoryPagedResponseDTO
    ) async throws -> [AccessoryDetailResponseDTO] {
        _ = filter
        var page = 1
        var items: [AccessoryDetailResponseDTO] = []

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
