import Foundation
import Networking

final class AddressRepositoryImpl: AddressRepository, @unchecked Sendable {
    private let remoteDataSource: any AddressRemoteDataSourceProtocol

    init(remoteDataSource: any AddressRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func fetchDepartments() async throws -> [ProfileCatalogItem] {
        try await fetchCatalog { try await remoteDataSource.fetchDepartments() }
    }

    func fetchProvinces(departmentId: String) async throws -> [ProfileCatalogItem] {
        try await fetchCatalog { try await remoteDataSource.fetchProvinces(departmentId: departmentId) }
    }

    func fetchDistricts(provinceId: String) async throws -> [ProfileCatalogItem] {
        try await fetchCatalog { try await remoteDataSource.fetchDistricts(provinceId: provinceId) }
    }

    private func fetchCatalog(
        _ request: () async throws -> [ProfileCatalogItemResponseDTO]
    ) async throws -> [ProfileCatalogItem] {
        do {
            let dtos = try await request()
            return LocationMapper.toDomainList(dtos)
        } catch let error as NetworkError {
            throw ProfileErrorMapper.map(error, fallbackMessage: "No se pudieron cargar las ubicaciones.")
        }
    }
}
