import Foundation

protocol AddressRepository: Sendable {
    func fetchDepartments() async throws -> [ProfileCatalogItem]
    func fetchProvinces(departmentId: String) async throws -> [ProfileCatalogItem]
    func fetchDistricts(provinceId: String) async throws -> [ProfileCatalogItem]
}
