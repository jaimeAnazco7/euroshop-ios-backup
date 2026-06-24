import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutSuccessDetailViewModel {
    let accessoryId: String
    let appliedDiscount: Double

    private(set) var accessory: Accessory?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let getAccessoryDetail: GetAccessoryDetailUseCase

    init(accessoryId: String, appliedDiscount: Double, getAccessoryDetail: GetAccessoryDetailUseCase) {
        self.accessoryId = accessoryId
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
                ?? "No se pudo cargar el resumen del pedido."
        }
    }

    var productName: String {
        accessory?.name ?? "Llantas Personalizada"
    }

    var quantityLabel: String {
        "Cantidad: 1"
    }

    var linePriceAmount: Double {
        accessory?.finalPrice ?? accessory?.price ?? 200
    }

    var subtotalAmount: Double {
        max(linePriceAmount - appliedDiscount, 0)
    }

    var showsCouponLine: Bool {
        appliedDiscount > 0
    }

    var formattedLinePrice: String {
        formatCurrency(linePriceAmount)
    }

    var formattedDiscount: String {
        "- \(formatCurrency(appliedDiscount))"
    }

    var formattedSubtotal: String {
        formatCurrency(subtotalAmount)
    }

    var formattedTotal: String {
        formatCurrency(subtotalAmount)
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

extension StoreCheckoutSuccessDetailViewModel {
    static func make(
        accessoryId: String,
        appliedDiscount: Double,
        repository: AccessoryRepository
    ) -> StoreCheckoutSuccessDetailViewModel {
        StoreCheckoutSuccessDetailViewModel(
            accessoryId: accessoryId,
            appliedDiscount: appliedDiscount,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: repository)
        )
    }

    static func preview() -> StoreCheckoutSuccessDetailViewModel {
        StoreCheckoutSuccessDetailViewModel(
            accessoryId: "mock-accessory-2",
            appliedDiscount: StoreCheckoutMockDefaults.mockDiscountAmount,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }
}
