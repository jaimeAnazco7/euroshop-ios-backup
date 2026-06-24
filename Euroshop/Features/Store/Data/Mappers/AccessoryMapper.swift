import Foundation

enum AccessoryMapper {
    static func toDomain(_ dto: AccessoryDetailResponseDTO, assetsBaseURL: URL?) -> Accessory? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let sortedImages = (dto.imagenes ?? [])
            .sorted { ($0.ordenVisualizacion ?? 0) < ($1.ordenVisualizacion ?? 0) }

        let imageURLs = sortedImages.compactMap {
            resolveImageURL($0.urlImagen, assetsBaseURL: assetsBaseURL)
        }

        let imagePath = sortedImages.first(where: { $0.esPrincipal == true })?.urlImagen
            ?? sortedImages.first?.urlImagen

        return Accessory(
            id: id,
            name: dto.nombre?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
                ? dto.nombre!.trimmingCharacters(in: .whitespacesAndNewlines)
                : "Accesorio",
            description: dto.descripcion?.trimmingCharacters(in: .whitespacesAndNewlines),
            price: dto.precio,
            finalPrice: dto.precioFinal ?? dto.precio,
            stock: dto.stock,
            currencyLabel: dto.moneda?.descripcion,
            brandLabel: dto.marca?.descripcion ?? dto.marcaAccesorio,
            modelLabel: dto.modelo?.descripcion,
            imageURL: resolveImageURL(imagePath, assetsBaseURL: assetsBaseURL),
            imageURLs: imageURLs,
            categoryLabels: (dto.categorias ?? []).compactMap(\.descripcion),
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
