import Foundation

extension Coupon {
    var formattedValidUntilLabel: String {
        "Válido hasta: \(Self.spanishLongDate(validUntil))"
    }

    var expiringSoonLabel: String? {
        guard let daysUntilExpiry else { return nil }
        return daysUntilExpiry == 1
            ? "Vence en 1 día"
            : "Vence en \(daysUntilExpiry) días"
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
