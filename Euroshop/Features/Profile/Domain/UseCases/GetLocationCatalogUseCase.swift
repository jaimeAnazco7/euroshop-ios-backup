import Foundation

enum LocationCatalogLevel: Sendable {
    case departments
    case provinces(departmentId: String)
    case districts(provinceId: String)
}

struct GetLocationCatalogUseCase: Sendable {
    private let repository: any AddressRepository

    init(repository: any AddressRepository) {
        self.repository = repository
    }

    func execute(level: LocationCatalogLevel) async throws -> [ProfileCatalogItem] {
        switch level {
        case .departments:
            return try await repository.fetchDepartments()
        case .provinces(let departmentId):
            return try await repository.fetchProvinces(departmentId: departmentId)
        case .districts(let provinceId):
            return try await repository.fetchDistricts(provinceId: provinceId)
        }
    }
}
