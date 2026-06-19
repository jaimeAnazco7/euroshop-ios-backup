import Foundation

enum PromotionMapper {
    static func toDomain(_ dto: PromotionDetailResponseDTO) -> Promotion? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.fechaFin) ?? .distantFuture
        let title = dto.nombre?.trimmingCharacters(in: .whitespacesAndNewlines)
        let detail = dto.descripcion?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let couponCode = dto.codigo?.trimmingCharacters(in: .whitespacesAndNewlines)

        return Promotion(
            id: id,
            title: (title?.isEmpty == false) ? title! : "Promoción",
            detail: detail,
            validUntil: validUntil,
            couponCode: (couponCode?.isEmpty == false) ? couponCode : nil,
            discountBadgeLabel: discountBadgeLabel(from: dto),
            imageURL: imageURL(from: dto.imagenUrl),
            imageAssetName: nil
        )
    }

    private static func discountBadgeLabel(from dto: PromotionDetailResponseDTO) -> String? {
        if let values = dto.descuentos?.compactMap({ Int($0.rounded()) }),
           let maxValue = values.max(),
           maxValue > 0 {
            return "\(maxValue)% OFF"
        }

        guard let value = dto.valorDescuento, value > 0 else { return nil }

        if isPercentDiscount(dto.tipoDescuento) || value <= 100 {
            return "\(Int(value.rounded()))% OFF"
        }

        return "S/ \(formatAmount(value)) OFF"
    }

    private static func isPercentDiscount(_ tipo: PromotionCatalogoItemResponseDTO?) -> Bool {
        let description = tipo?.descripcion?
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased() ?? ""
        return description.contains("porcent")
            || description.contains("percent")
            || description.contains("%")
    }

    private static func formatAmount(_ value: Double) -> String {
        value.truncatingRemainder(dividingBy: 1) == 0
            ? String(Int(value))
            : String(format: "%.2f", value)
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
