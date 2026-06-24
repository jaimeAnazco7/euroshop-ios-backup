import Foundation

enum CouponMapper {
    static func toDomain(_ dto: CouponDetailResponseDTO) -> Coupon? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.endDate) ?? .distantFuture
        let title = dto.name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let detail = dto.description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let code = dto.code?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        return Coupon(
            id: id,
            title: title,
            detail: detail,
            code: code,
            validUntil: validUntil
        )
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
