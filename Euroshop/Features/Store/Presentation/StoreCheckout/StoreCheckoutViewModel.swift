import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutViewModel {
    let accessoryId: String
    let discountCode: String
    private(set) var appliedDiscount: Double

    var cardNumber = ""
    var cardholderName = ""
    var expiry = ""
    var cvv = ""
    private(set) var isPaying = false
    private(set) var paymentResult: StorePaymentResult?

    init(accessoryId: String, discountCode: String, appliedDiscount: Double) {
        self.accessoryId = accessoryId
        self.discountCode = discountCode
        self.appliedDiscount = appliedDiscount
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

    var showsCouponSelectedBanner: Bool {
        appliedDiscount > 0
    }
}

extension StoreCheckoutViewModel {
    static func make(
        accessoryId: String,
        discountCode: String,
        appliedDiscount: Double
    ) -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: accessoryId,
            discountCode: discountCode,
            appliedDiscount: appliedDiscount
        )
    }

    static func preview() -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: "mock-accessory-2",
            discountCode: "",
            appliedDiscount: 0
        )
    }

    static func previewCouponApplied() -> StoreCheckoutViewModel {
        StoreCheckoutViewModel(
            accessoryId: "mock-accessory-2",
            discountCode: "ACEITE20",
            appliedDiscount: StoreCheckoutMockDefaults.mockDiscountAmount
        )
    }
}
