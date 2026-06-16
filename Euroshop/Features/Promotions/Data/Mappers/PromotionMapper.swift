import Foundation

enum PromotionMapper {
    static func toDomain(_ dto: PromotionDetailResponseDTO) -> Promotion? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.fechaFin) ?? .distantFuture
        let title = dto.nombre?.trimmingCharacters(in: .whitespacesAndNewlines)
        let detail = dto.descripcion?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        return Promotion(
            id: id,
            title: (title?.isEmpty == false) ? title! : "Promoción",
            detail: detail,
            validUntil: validUntil,
            discountPercent: discountPercent(from: dto),
            imageURL: imageURL(from: dto.imagenUrl),
            imageAssetName: nil
        )
    }

    private static func discountPercent(from dto: PromotionDetailResponseDTO) -> Int? {
        if let values = dto.descuentos?.compactMap({ Int($0.rounded()) }), let maxValue = values.max() {
            return maxValue
        }
        if let value = dto.valorDescuento {
            return Int(value.rounded())
        }
        return nil
    }

    private static func imageURL(from value: String?) -> URL? {
        guard let value = value?.trimmingCharacters(in: .whitespacesAndNewlines),
              !value.isEmpty else { return nil }
        return URL(string: value)
    }

    private static func parseDate(_ value: String?) -> Date? {
        guard let value, !value.isEmpty else { return nil }

        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        let standard = ISO8601DateFormatter()
        standard.formatOptions = [.withInternetDateTime]

        for formatter in [fractional, standard] {
            if let date = formatter.date(from: value) {
                return date
            }
        }

        let fallback = DateFormatter()
        fallback.locale = Locale(identifier: "en_US_POSIX")
        fallback.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        return fallback.date(from: value)
    }
}
