import Foundation

struct Promotion: Identifiable, Sendable, Hashable {
    let id: String
    let title: String
    let detail: String
    let validUntil: Date
    /// Promotion coupon code from API (`codigo`); nil → hide «Código de cupón» row.
    let couponCode: String?
    let discountValue: Double?
    let discountValues: [Double]?
    /// Raw catalog label from API (`tipoDescuento.descripcion`).
    let discountTypeDescription: String?
    /// Remote hero image URL from API.
    let imageURL: URL?
    /// Asset catalog name for hero image; nil → placeholder block.
    let imageAssetName: String?
}
