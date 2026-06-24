import Foundation

extension Promotion {
    var displayTitle: String {
        let trimmed = title.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Promoción" : trimmed
    }

    var formattedValidUntilLabel: String {
        "Válido hasta: \(Self.spanishLongDate(validUntil))"
    }

    /// When non-nil, show badge e.g. "28% OFF" or "S/ 50 OFF".
    var discountBadgeLabel: String? {
        if let values = discountValues?.compactMap({ Int($0.rounded()) }),
           let maxValue = values.max(),
           maxValue > 0 {
            return "\(maxValue)% OFF"
        }

        guard let value = discountValue, value > 0 else { return nil }

        if isPercentDiscount || value <= 100 {
            return "\(Int(value.rounded()))% OFF"
        }

        return "S/ \(Self.formatAmount(value)) OFF"
    }

    private var isPercentDiscount: Bool {
        let description = discountTypeDescription?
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
