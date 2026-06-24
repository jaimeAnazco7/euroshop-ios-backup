import Foundation

enum PromotionMapper {
    static func toDomain(_ dto: PromotionDetailResponseDTO) -> Promotion? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.endDate) ?? .distantFuture
        let title = dto.name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let detail = dto.description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let couponCode = dto.code?.trimmingCharacters(in: .whitespacesAndNewlines)
        let discountTypeDescription = dto.discountType?.description?
            .trimmingCharacters(in: .whitespacesAndNewlines)

        return Promotion(
            id: id,
            title: title,
            detail: detail,
            validUntil: validUntil,
            couponCode: (couponCode?.isEmpty == false) ? couponCode : nil,
            discountValue: dto.discountValue,
            discountValues: dto.discounts,
            discountTypeDescription: (discountTypeDescription?.isEmpty == false)
                ? discountTypeDescription
                : nil,
            imageURL: imageURL(from: dto.imageURL),
            imageAssetName: nil
        )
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
