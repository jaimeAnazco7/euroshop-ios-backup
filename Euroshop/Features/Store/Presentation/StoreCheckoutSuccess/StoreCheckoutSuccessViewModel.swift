import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutSuccessViewModel {
    let accessoryId: String
    let appliedDiscount: Double

    init(accessoryId: String, appliedDiscount: Double) {
        self.accessoryId = accessoryId
        self.appliedDiscount = appliedDiscount
    }
}

extension StoreCheckoutSuccessViewModel {
    static func make(accessoryId: String, appliedDiscount: Double) -> StoreCheckoutSuccessViewModel {
        StoreCheckoutSuccessViewModel(accessoryId: accessoryId, appliedDiscount: appliedDiscount)
    }

    static func preview() -> StoreCheckoutSuccessViewModel {
        StoreCheckoutSuccessViewModel(
            accessoryId: "mock-accessory-2",
            appliedDiscount: StoreCheckoutMockDefaults.mockDiscountAmount
        )
    }
}
