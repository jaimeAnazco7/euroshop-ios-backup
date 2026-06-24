import Foundation

extension Coupon {
    /// Days until `validUntil` to show the expiring-soon banner and the "Por vencer" tab.
    static let expiringSoonMaxDays = 7

    var displayTitle: String {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Cupón" : trimmed
    }

    var formattedValidUntilLabel: String {
        "Válido hasta: \(Self.spanishLongDate(validUntil))"
    }

    /// When non-nil, show the expiring-soon banner (e.g. 3 → "Vence en 3 días").
    var daysUntilExpiry: Int? {
        let days = Self.daysUntilEndOfDay(validUntil)
        return (days >= 0 && days <= Self.expiringSoonMaxDays) ? days : nil
    }

    var expiringSoonLabel: String? {
        guard let daysUntilExpiry else { return nil }
        return daysUntilExpiry == 1
            ? "Vence en 1 día"
            : "Vence en \(daysUntilExpiry) días"
    }

    static func filtered(_ coupons: [Coupon], tab: CouponListTab) -> [Coupon] {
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

    private static let spanishMonths = [
        "enero", "febrero", "marzo", "abril", "mayo", "junio",
        "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre",
    ]

    private static func spanishLongDate(_ date: Date) -> String {
        let calendar = Calendar(identifier: .gregorian)
        let day = calendar.component(.day, from: date)
        let month = calendar.component(.month, from: date)
        let year = calendar.component(.year, from: date)
        let monthName = spanishMonths[max(0, min(month - 1, 11))]
        return "\(day) de \(monthName) de \(year)"
    }
}
