import Foundation

final class PromotionMockDataSource: Sendable {
    func fetchPromotions(scope: PromotionVehicleScope) async -> [Promotion] {
        try? await Task.sleep(for: .milliseconds(250))
        switch scope {
        case .currentVehicle:
            return Self.currentVehiclePromotions
        case .allVehicles:
            return []
        }
    }

    private static let currentVehiclePromotions: [Promotion] = [
        Promotion(
            id: "promo-maintenance-package",
            title: "Paquete de mantenimiento completo",
            detail: "Cambio de aceite, filtros, revisión de frenos y rotación de llantas",
            validUntil: PromotionMockDefaults.date(year: 2026, month: 5, day: 30),
            discountPercent: 28,
            imageAssetName: "PromotionsImageMaintenancePackage"
        ),
        Promotion(
            id: "promo-placeholder-second",
            title: "Próxima promoción",
            detail: "Contenido de ejemplo para segunda tarjeta del listado.",
            validUntil: PromotionMockDefaults.date(year: 2026, month: 6, day: 15),
            discountPercent: nil,
            imageAssetName: nil
        ),
    ]
}
