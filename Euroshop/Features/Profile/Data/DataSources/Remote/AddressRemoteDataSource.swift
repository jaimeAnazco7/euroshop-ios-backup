import Networking

protocol AddressRemoteDataSourceProtocol: Sendable {
    func fetchDepartments() async throws -> [ProfileCatalogItemResponseDTO]
    func fetchProvinces(departmentId: String) async throws -> [ProfileCatalogItemResponseDTO]
    func fetchDistricts(provinceId: String) async throws -> [ProfileCatalogItemResponseDTO]
}

final class AddressRemoteDataSource: AddressRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchDepartments() async throws -> [ProfileCatalogItemResponseDTO] {
        try await api.request(AddressEndpoint.departments, response: [ProfileCatalogItemResponseDTO].self)
    }

    func fetchProvinces(departmentId: String) async throws -> [ProfileCatalogItemResponseDTO] {
        try await api.request(
            AddressEndpoint.provinces(departmentId: departmentId),
            response: [ProfileCatalogItemResponseDTO].self
        )
    }

    func fetchDistricts(provinceId: String) async throws -> [ProfileCatalogItemResponseDTO] {
        try await api.request(
            AddressEndpoint.districts(provinceId: provinceId),
            response: [ProfileCatalogItemResponseDTO].self
        )
    }
}
