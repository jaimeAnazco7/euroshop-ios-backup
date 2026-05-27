import Foundation

final class CouponMockDataSource: Sendable {
    func fetchCoupons(tab: CouponListTab) async -> [Coupon] {
        try? await Task.sleep(for: .milliseconds(250))
        switch tab {
        case .active:
            return Self.activeCoupons
        case .expiringSoon:
            return Self.expiringSoonCoupons
        }
    }

    private static let activeCoupons: [Coupon] = [
        Coupon(
            id: "coupon-oil-discount",
            title: "20% de descuento en cambio de aceite",
            detail: "Válido para servicio completo de cambio de aceite sintético",
            code: "ACEITE20",
            validUntil: CouponMockDefaults.date(year: 2026, month: 5, day: 24),
            daysUntilExpiry: nil
        ),
        Coupon(
            id: "coupon-free-inspection",
            title: "Revisión gratuita de 20 puntos",
            detail: "Inspección completa del vehículo sin costo y sin nada de precios.",
            code: "REVISION20",
            validUntil: CouponMockDefaults.date(year: 2026, month: 5, day: 29),
            daysUntilExpiry: nil
        ),
    ]

    private static let expiringSoonCoupons: [Coupon] = [
        Coupon(
            id: "coupon-alignment",
            title: "Alineación y balanceo gratis",
            detail: "Al comprar 4 llantas nuevas",
            code: "LLANTAS2026",
            validUntil: CouponMockDefaults.date(year: 2026, month: 5, day: 14),
            daysUntilExpiry: CouponMockDefaults.expiringSoonPreviewDays
        ),
    ]
}
