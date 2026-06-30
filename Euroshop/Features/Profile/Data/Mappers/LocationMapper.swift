import Foundation

enum LocationMapper {
    static func toDomain(_ dto: ProfileCatalogItemResponseDTO) -> ProfileCatalogItem? {
        guard let id = dto.id, !id.isEmpty else { return nil }
        let description = dto.description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard !description.isEmpty else { return nil }
        return ProfileCatalogItem(id: id, description: description)
    }

    static func toDomainList(_ dtos: [ProfileCatalogItemResponseDTO]) -> [ProfileCatalogItem] {
        dtos.compactMap(toDomain)
    }
}
