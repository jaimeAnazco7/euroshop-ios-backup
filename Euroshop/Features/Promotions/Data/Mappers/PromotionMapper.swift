import Foundation

enum PromotionMapper {
    static func toDomain(_ dto: PromotionDetailResponseDTO) -> Promotion? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.endDate) ?? .distantFuture
        let title = dto.name?.trimmingCharacters(in: .whitespacesAndNewlines)
        let detail = dto.description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let couponCode = dto.code?.trimmingCharacters(in: .whitespacesAndNewlines)

        return Promotion(
            id: id,
            title: (title?.isEmpty == false) ? title! : "Promoción",
            detail: detail,
            validUntil: validUntil,
            couponCode: (couponCode?.isEmpty == false) ? couponCode : nil,
            discountBadgeLabel: discountBadgeLabel(from: dto),
            imageURL: imageURL(from: dto.imageURL),
            imageAssetName: nil
        )
    }

    private static func discountBadgeLabel(from dto: PromotionDetailResponseDTO) -> String? {
        if let values = dto.discounts?.compactMap({ Int($0.rounded()) }),
           let maxValue = values.max(),
           maxValue > 0 {
            return "\(maxValue)% OFF"
        }

        guard let value = dto.discountValue, value > 0 else { return nil }

        if isPercentDiscount(dto.discountType) || value <= 100 {
            return "\(Int(value.rounded()))% OFF"
        }

        return "S/ \(formatAmount(value)) OFF"
    }

    private static func isPercentDiscount(_ type: PromotionCatalogItemResponseDTO?) -> Bool {
        let description = type?.description?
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
