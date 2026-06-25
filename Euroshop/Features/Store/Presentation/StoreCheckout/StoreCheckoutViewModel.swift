import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutViewModel {
    let accessoryId: String

    private(set) var accessory: Accessory?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    var cardNumber = ""
    var cardholderName = ""
    var expiry = ""
    var cvv = ""
    let discountCode: String
    private(set) var appliedDiscount: Double
    private(set) var isPaying = false
    private(set) var paymentResult: StorePaymentResult?

    private let getAccessoryDetail: GetAccessoryDetailUseCase

    init(
        accessoryId: String,
        discountCode: String,
        appliedDiscount: Double,
        getAccessoryDetail: GetAccessoryDetailUseCase
    ) {
        self.accessoryId = accessoryId
        self.discountCode = discountCode
        self.appliedDiscount = appliedDiscount
        self.getAccessoryDetail = getAccessoryDetail
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            accessory = try await getAccessoryDetail.execute(id: accessoryId)
        } catch {
            accessory = nil
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudo cargar el resumen de compra."
        }
    }

    func pay() async {
        isPaying = true
        defer { isPaying = false }
        // Payment gateway mock — no API in swagger.
        // Tarjeta terminada en 0002 → fallo (pantalla 5); cualquier otra → éxito (pantalla 4).
        try? await Task.sleep(for: .milliseconds(400))
        let digits = cardNumber.filter(\.isNumber)
        paymentResult = digits.hasSuffix("0002") ? .failure : .success
    }

    func clearPaymentResult() {
        paymentResult = nil
    }

    var productNameLine: String {
        guard let name = accessory?.name else { return "Nombre Producto x1" }
        return "\(name) x1"
    }

    var subtotalAmount: Double {
        accessory?.finalPrice ?? accessory?.price ?? 200
    }

    var totalAmount: Double {
        max(subtotalAmount - appliedDiscount, 0)
    }

    var formattedSubtotal: String {
        formatCurrency(subtotalAmount)
    }

    var formattedTotal: String {
        formatCurrency(totalAmount)
    }

    var productImageURL: URL? {
        if let imageURL = accessory?.imageURL {
            return imageURL
        }
        return accessory?.imageURLs.first
    }

    var showsCouponSelectedBanner: Bool {
        appliedDiscount > 0
    }

    var formattedCouponDiscount: String? {
        guard appliedDiscount > 0 else { return nil }
        return "- \(formatCurrency(appliedDiscount))"
    }

    /// Figma screen 9 — «Total» row shows subtotal before the coupon line.
    var summaryTotalLabel: String {
        formattedSubtotal
    }

    private func formatCurrency(_ amount: Double) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 2
        formatter.maximumFractionDigits = 2
        let value = formatter.string(from: NSNumber(value: amount)) ?? String(format: "%.2f", amount)
        return "s/\(value)"
    }
}

extension StoreCheckoutViewModel {
    static func make(
        accessoryId: String,
        discountCode: String,
        appliedDiscount: Double,
        repository: AccessoryRepository
    ) -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: accessoryId,
            discountCode: discountCode,
            appliedDiscount: appliedDiscount,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: repository)
        )
    }

    static func preview() -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: "mock-accessory-2",
            discountCode: "",
            appliedDiscount: 0,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }

    static func previewCouponApplied() -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: "mock-accessory-2",
            discountCode: "ACEITE20",
            appliedDiscount: StoreCheckoutMockDefaults.mockDiscountAmount,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }
}
