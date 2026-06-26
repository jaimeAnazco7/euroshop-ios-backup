import Foundation

extension Accessory {
    var priceLabel: String {
        let amount = finalPrice ?? price
        guard let amount else { return "—" }

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        let value = formatter.string(from: NSNumber(value: amount)) ?? String(format: "%.2f", amount)
        let currency = currencyLabel?.trimmingCharacters(in: .whitespacesAndNewlines)
        if let currency, !currency.isEmpty {
            return "\(currency) \(value)"
        }
        return value
    }

    var stockLabel: String {
        guard let stock else { return "Stock no disponible" }
        return stock > 0 ? "En stock (\(stock))" : "Sin stock"
    }

    /// Grid card price label — Figma "Tienda - Home" (`s/150.00`).
    var storeGridPriceLabel: String {
        let amount = finalPrice ?? price
        guard let amount else { return "—" }

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        let value = formatter.string(from: NSNumber(value: amount)) ?? String(format: "%.2f", amount)
        return "s/\(value)"
    }

    /// Detail screen price — Figma `S/ 200.00`.
    var storeDetailPriceLabel: String {
        let amount = finalPrice ?? price
        guard let amount else { return "—" }

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        let value = formatter.string(from: NSNumber(value: amount)) ?? String(format: "%.2f", amount)
        return "S/ \(value)"
    }

    var displayDescription: String {
        let trimmed = description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return trimmed.isEmpty ? "Sin descripción" : trimmed
    }
}
