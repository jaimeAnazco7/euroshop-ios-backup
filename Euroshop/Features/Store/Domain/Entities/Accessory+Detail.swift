import Foundation

extension Accessory {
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

    var detailDescriptionText: String {
        let trimmed = description?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return trimmed.isEmpty ? AccessoryMockDefaults.detailDescription : trimmed
    }
}
