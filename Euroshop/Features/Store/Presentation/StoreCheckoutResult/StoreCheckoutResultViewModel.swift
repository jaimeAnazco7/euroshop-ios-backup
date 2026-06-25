import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutResultViewModel {
    let accessoryId: String
    let appliedDiscount: Double
    let outcome: StorePaymentResult

    var isOrderDetailExpanded = false

    private(set) var accessory: Accessory?
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private let getAccessoryDetail: GetAccessoryDetailUseCase

    init(
        accessoryId: String,
        appliedDiscount: Double,
        outcome: StorePaymentResult,
        getAccessoryDetail: GetAccessoryDetailUseCase
    ) {
        self.accessoryId = accessoryId
        self.appliedDiscount = appliedDiscount
        self.outcome = outcome
        self.getAccessoryDetail = getAccessoryDetail
    }

    var isSuccess: Bool {
        outcome == .success
    }

    var title: String {
        isSuccess ? StoreCheckoutMockDefaults.successTitle : StoreCheckoutMockDefaults.failureTitle
    }

    var subtitle: String {
        isSuccess ? StoreCheckoutMockDefaults.successSubtitle : StoreCheckoutMockDefaults.failureSubtitle
    }

    func toggleOrderDetails() async {
        guard isSuccess else { return }
        isOrderDetailExpanded.toggle()
        if isOrderDetailExpanded, accessory == nil, errorMessage == nil {
            await loadAccessory()
        }
    }

    func collapseOrderDetails() {
        isOrderDetailExpanded = false
    }

    private func loadAccessory() async {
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

extension StoreCheckoutResultViewModel {
    static func make(
        accessoryId: String,
        appliedDiscount: Double,
        outcome: StorePaymentResult,
        repository: AccessoryRepository
    ) -> StoreCheckoutResultViewModel {
        StoreCheckoutResultViewModel(
            accessoryId: accessoryId,
            appliedDiscount: appliedDiscount,
            outcome: outcome,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: repository)
        )
    }

    static func previewSuccess() -> StoreCheckoutResultViewModel {
        StoreCheckoutResultViewModel(
            accessoryId: "mock-accessory-2",
            appliedDiscount: StoreCheckoutMockDefaults.mockDiscountAmount,
            outcome: .success,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }

    static func previewFailure() -> StoreCheckoutResultViewModel {
        StoreCheckoutResultViewModel(
            accessoryId: "mock-accessory-2",
            appliedDiscount: 0,
            outcome: .failure,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }
}
