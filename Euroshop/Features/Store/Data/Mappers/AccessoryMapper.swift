import Foundation

enum AccessoryMapper {
    static func toDomain(_ dto: AccessoryDetailResponseDTO, assetsBaseURL: URL?) -> Accessory? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let sortedImages = (dto.images ?? [])
            .sorted { ($0.displayOrder ?? 0) < ($1.displayOrder ?? 0) }

        let imageURLs = sortedImages.compactMap {
            resolveImageURL($0.imageURL, assetsBaseURL: assetsBaseURL)
        }

        let imagePath = sortedImages.first(where: { $0.isPrimary == true })?.imageURL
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
            imageURL: resolveImageURL(imagePath, assetsBaseURL: assetsBaseURL),
            imageURLs: imageURLs,
            categoryLabels: (dto.categories ?? []).compactMap(\.description),
            isInStock: (dto.stock ?? 0) > 0
        )
    }

    static func resolveImageURL(_ path: String?, assetsBaseURL: URL?) -> URL? {
        guard let path, !path.isEmpty else { return nil }

        if let absolute = URL(string: path), absolute.scheme != nil {
            return absolute
        }

        guard let assetsBaseURL else { return nil }

        let normalizedPath = path.hasPrefix("/") ? String(path.dropFirst()) : path
        return assetsBaseURL.appending(path: normalizedPath)
    }

    /// Strips `/api` from the API base URL to resolve relative `/files/...` paths.
    static func assetsBaseURL(from apiBaseURL: URL) -> URL {
        var components = URLComponents(url: apiBaseURL, resolvingAgainstBaseURL: false)
        if components?.path.hasSuffix("/api") == true {
            components?.path = String(components!.path.dropLast(4))
        }
        return components?.url ?? apiBaseURL.deletingLastPathComponent()
    }
}
