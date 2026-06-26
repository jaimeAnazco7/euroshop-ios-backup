import Foundation

enum AccessoryMapper {
    static func toDomain(_ dto: AccessoryDetailResponseDTO) -> Accessory? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let sortedImages = (dto.images ?? [])
            .sorted { ($0.displayOrder ?? 0) < ($1.displayOrder ?? 0) }

        let imagePaths = sortedImages.compactMap { trimmedPath($0.imageURL) }

        let primaryPath = sortedImages.first(where: { $0.isPrimary == true })?.imageURL
            ?? sortedImages.first?.imageURL

        return Accessory(
            id: id,
            name: dto.name?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
                ? dto.name!.trimmingCharacters(in: .whitespacesAndNewlines)
                : "Accesorio",
            description: dto.description?.trimmingCharacters(in: .whitespacesAndNewlines),
            price: dto.price,
            finalPrice: dto.finalPrice ?? dto.price,
            stock: dto.stock,
            currencyLabel: dto.currency?.description,
            brandLabel: dto.brand?.description ?? dto.accessoryBrand,
            modelLabel: dto.model?.description,
            imagePath: trimmedPath(primaryPath),
            imagePaths: imagePaths,
            categoryLabels: (dto.categories ?? []).compactMap(\.description),
            isInStock: (dto.stock ?? 0) > 0
        )
    }

    private static func trimmedPath(_ value: String?) -> String? {
        guard let value else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}
