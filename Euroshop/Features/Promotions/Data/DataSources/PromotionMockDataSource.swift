import Foundation

final class PromotionMockDataSource: Sendable {
    func fetchPromotions(
        scope: PromotionVehicleScope,
        brandId: String?
    ) async -> [Promotion] {
        try? await Task.sleep(for: .milliseconds(250))
        switch scope {
        case .currentVehicle:
            return Self.currentVehiclePromotions
        case .allVehicles:
            guard let brandId else { return [] }
            return Self.allVehiclesPromotionsByBrandId[brandId] ?? []
        }
    }

    private static func date(year: Int, month: Int, day: Int) -> Date {
        Calendar(identifier: .gregorian).date(
            from: DateComponents(year: year, month: month, day: day)
        ) ?? .now
    }

    private static let currentVehiclePromotions: [Promotion] = [
        Promotion(
            id: "promo-maintenance-package",
            title: "Paquete de mantenimiento completo",
            detail: "Cambio de aceite, filtros, revisión de frenos y rotación de llantas",
            validUntil: date(year: 2026, month: 5, day: 24),
            couponCode: "ACEITE20",
            discountValue: nil,
            discountValues: [28],
            discountTypeDescription: nil,
            imageURL: nil,
            imageAssetName: "PromotionsImageMaintenancePackage"
        ),
        Promotion(
            id: "promo-placeholder-second",
            title: "Próxima promoción",
            detail: "Contenido de ejemplo para segunda tarjeta del listado.",
            validUntil: date(year: 2026, month: 6, day: 15),
            couponCode: nil,
            discountValue: nil,
            discountValues: nil,
            discountTypeDescription: nil,
            imageURL: nil,
            imageAssetName: nil
        ),
    ]

    private static let allVehiclesPromotionsByBrandId: [String: [Promotion]] = [
        PromotionVehicleMockDataSource.brandIdMazda: [
            Promotion(
                id: "promo-ac-premium",
                title: "Aire acondicionado: servicio premium",
                detail: "Recarga de gas, limpieza de sistema y cambio de filtro de cabina",
                validUntil: date(year: 2026, month: 5, day: 30),
                couponCode: nil,
                discountValue: nil,
                discountValues: [48],
                discountTypeDescription: nil,
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
        PromotionVehicleMockDataSource.brandIdToyota: [
            Promotion(
                id: "promo-toyota-service",
                title: "Diagnóstico computarizado",
                detail: "Escaneo completo del sistema electrónico sin costo adicional.",
                validUntil: date(year: 2026, month: 6, day: 1),
                couponCode: nil,
                discountValue: 15,
                discountValues: nil,
                discountTypeDescription: "Porcentaje",
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
        PromotionVehicleMockDataSource.brandIdHonda: [
            Promotion(
                id: "promo-honda-brakes",
                title: "Pastillas de freno con instalación",
                detail: "Incluye revisión del sistema de frenos y líquido de frenos.",
                validUntil: date(year: 2026, month: 7, day: 10),
                couponCode: nil,
                discountValue: 20,
                discountValues: nil,
                discountTypeDescription: "Porcentaje",
                imageURL: nil,
                imageAssetName: nil
            ),
        ],
    ]
}
