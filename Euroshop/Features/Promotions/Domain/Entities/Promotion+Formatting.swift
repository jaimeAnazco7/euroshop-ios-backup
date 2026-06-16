import Foundation

extension Promotion {
    var formattedValidUntilLabel: String {
        "Válido hasta: \(Self.spanishShortDate(validUntil))"
    }

    var discountBadgeLabel: String? {
        guard let discountPercent else { return nil }
        return "\(discountPercent)% OFF"
    }

    private static let spanishMonthsShort = [
        "ene", "feb", "mar", "abr", "may", "jun",
        "jul", "ago", "sep", "oct", "nov", "dic",
    ]

    /// Figma: "30 may 2026"
    private static func spanishShortDate(_ date: Date) -> String {
        let calendar = Calendar(identifier: .gregorian)
        let day = calendar.component(.day, from: date)
        let month = calendar.component(.month, from: date)
        let year = calendar.component(.year, from: date)
        let monthName = spanishMonthsShort[max(0, min(month - 1, 11))]
        return "\(day) \(monthName) \(year)"
    }
}
