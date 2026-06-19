import Foundation

extension Promotion {
    var formattedValidUntilLabel: String {
        "Válido hasta: \(Self.spanishLongDate(validUntil))"
    }

    private static let spanishMonths = [
        "enero", "febrero", "marzo", "abril", "mayo", "junio",
        "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre",
    ]

    /// Figma: "30 de mayo de 2026"
    private static func spanishLongDate(_ date: Date) -> String {
        let calendar = Calendar(identifier: .gregorian)
        let day = calendar.component(.day, from: date)
        let month = calendar.component(.month, from: date)
        let year = calendar.component(.year, from: date)
        let monthName = spanishMonths[max(0, min(month - 1, 11))]
        return "\(day) de \(monthName) de \(year)"
    }
}
