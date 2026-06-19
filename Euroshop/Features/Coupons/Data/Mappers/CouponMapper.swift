import Foundation

enum CouponMapper {
    /// Days until `endDate` to show the expiring-soon banner and the "Por vencer" tab.
    static let expiringSoonMaxDays = 7

    static func toDomain(_ dto: CouponDetailResponseDTO) -> Coupon? {
        guard let id = dto.id, !id.isEmpty else { return nil }

        let validUntil = parseDate(dto.endDate) ?? .distantFuture
        let daysRemaining = daysUntilEndOfDay(validUntil)
        let daysUntilExpiry: Int? = (daysRemaining >= 0 && daysRemaining <= expiringSoonMaxDays)
            ? daysRemaining
            : nil

        return Coupon(
            id: id,
            title: dto.name?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
                ? dto.name!.trimmingCharacters(in: .whitespacesAndNewlines)
                : "Cupón",
            detail: dto.description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            code: dto.code?.trimmingCharacters(in: .whitespacesAndNewlines) ?? "",
            validUntil: validUntil,
            daysUntilExpiry: daysUntilExpiry
        )
    }

    static func filter(_ coupons: [Coupon], tab: CouponListTab) -> [Coupon] {
        switch tab {
        case .active:
            return coupons.filter { coupon in
                let days = daysUntilEndOfDay(coupon.validUntil)
                return days > expiringSoonMaxDays
            }
        case .expiringSoon:
            return coupons.filter { coupon in
                guard let days = coupon.daysUntilExpiry else { return false }
                return days >= 0 && days <= expiringSoonMaxDays
            }
        }
    }

    private static func daysUntilEndOfDay(_ date: Date, calendar: Calendar = Calendar(identifier: .gregorian)) -> Int {
        let start = calendar.startOfDay(for: .now)
        let end = calendar.startOfDay(for: date)
        return calendar.dateComponents([.day], from: start, to: end).day ?? 0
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
