import Foundation

final class PromotionMockDataSource: Sendable {
    func fetchPromotions(
        scope: PromotionVehicleScope,
        vehicleId: String?
    ) async -> [Promotion] {
        try? await Task.sleep(for: .milliseconds(250))
        switch scope {
        case .currentVehicle:
            return Self.currentVehiclePromotions
        case .allVehicles:
            guard let vehicleId else { return [] }
            return Self.allVehiclesPromotionsByVehicleId[vehicleId] ?? []
        }
    }

    private static let currentVehiclePromotions: [Promotion] = [
        Promotion(
            id: "promo-maintenance-package",
            title: "Paquete de mantenimiento completo",
            detail: "Cambio de aceite, filtros, revisión de frenos y rotación de llantas",
            validUntil: PromotionMockDefaults.date(year: 2026, month: 5, day: 30),
            discountPercent: 28,
            imageURL: nil,
            imageAssetName: "PromotionsImageMaintenancePackage"
        ),
        Promotion(
            id: "promo-placeholder-second",
            title: "Próxima promoción",
            detail: "Contenido de ejemplo para segunda tarjeta del listado.",
            validUntil: PromotionMockDefaults.date(year: 2026, month: 6, day: 15),
            discountPercent: nil,
            imageURL: nil,
            imageAssetName: nil
        ),
    ]

    /// Figma «Todos los vehículos» — promos per selected vehicle (screen 3 preview).
    private static let allVehiclesPromotionsByVehicleId: [String: [Promotion]] = [
        "promo-vehicle-mazda": [
            Promotion(
                id: "promo-ac-premium",
                title: "Aire acondicionado: servicio premium",
                detail: "Recarga de gas, limpieza de sistema y cambio de filtro de cabina",
                validUntil: PromotionMockDefaults.date(year: 2026, month: 5, day: 30),
                discountPercent: 48,
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
        "promo-vehicle-toyota": [
            Promotion(
                id: "promo-toyota-service",
                title: "Diagnóstico computarizado",
                detail: "Escaneo completo del sistema electrónico sin costo adicional.",
                validUntil: PromotionMockDefaults.date(year: 2026, month: 6, day: 1),
                discountPercent: 15,
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
        "promo-vehicle-honda": [
            Promotion(
                id: "promo-honda-brakes",
                title: "Pastillas de freno con instalación",
                detail: "Incluye revisión del sistema de frenos y líquido de frenos.",
                validUntil: PromotionMockDefaults.date(year: 2026, month: 7, day: 10),
                discountPercent: 20,
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
    ]
}
