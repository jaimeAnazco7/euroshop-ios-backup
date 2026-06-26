import Networking

protocol AccessoriesRemoteDataSourceProtocol: Sendable {
    func fetchAccessories(
        page: Int,
        pageSize: Int,
        filter: AccessoryListFilter?
    ) async throws -> AccessoryPagedResponseDTO
}

final class AccessoriesRemoteDataSource: AccessoriesRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchAccessories(
        page: Int,
        pageSize: Int,
        filter: AccessoryListFilter?
    ) async throws -> AccessoryPagedResponseDTO {
        try await api.request(
            AccessoriesEndpoint.list(page: page, pageSize: pageSize, filter: filter),
            response: AccessoryPagedResponseDTO.self
        )
    }
}
