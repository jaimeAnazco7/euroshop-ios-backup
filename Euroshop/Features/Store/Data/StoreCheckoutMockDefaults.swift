enum StoreCheckoutMockDefaults {
    static let summarySubtitle = "Lorem ipsum dolor sit amet consectetur."

    /// Mock discount applied when user taps Aplicar with a non-empty code.
    static let mockDiscountAmount: Double = 10

    static let productThumbnailAsset = "StoreCheckoutProductThumb"

    static let successTitle = "Tu compra se realizó con éxito"
    static let successSubtitle =
        "Recibirás un correo con los detalles de tu pedido y el comprobante de pago."

    static let failureTitle = "Tu pago no se pudo completar"
    static let failureSubtitle =
        "Lorem ipsum dolor sit amet consectetur. Magna aenean amet ornare eget tortor lectus."

    static let promotionMaintenanceImageAsset = "StoreCheckoutPromotionMaintenance"

    /// Checkout picker — promotions tab (Figma screen 8; no promotions API wired in checkout yet).
    static let checkoutPromotions: [StoreCheckoutPromotion] = [
        StoreCheckoutPromotion(
            id: "promo-maintenance-package",
            title: "Paquete de mantenimiento completo",
            detail: "Cambio de aceite, filtros, revisión de frenos y rotación de llantas",
            promoCode: "MANTO28",
            discountBadge: "28% OFF",
            imageAsset: promotionMaintenanceImageAsset,
            validUntilLabel: "Válido hasta: 24 de mayo de 2026",
            discountAmount: mockDiscountAmount
        ),
        StoreCheckoutPromotion(
            id: "promo-maintenance-package-2",
            title: "Paquete de mantenimiento completo",
            detail: "Cambio de aceite, filtros, revisión de frenos y rotación de llantas",
            promoCode: "MANTO28B",
            discountBadge: "28% OFF",
            imageAsset: promotionMaintenanceImageAsset,
            validUntilLabel: "Válido hasta: 30 may 2026",
            discountAmount: mockDiscountAmount
        ),
    ]
}
