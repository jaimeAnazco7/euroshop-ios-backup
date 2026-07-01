import Foundation
import Observation

@Observable
@MainActor
final class StoreCheckoutSummaryViewModel {
    let accessoryId: String
    var discountCode: String
    private(set) var appliedDiscount: Double
    private(set) var accessory: Accessory?
    private(set) var coupons: [Coupon] = []
    private(set) var isLoading = false
    var selectedTab: StoreCheckoutBenefitTab = .coupons

    private let getAccessoryDetail: GetAccessoryDetailUseCase
    private let getCoupons: GetCouponsUseCase

    init(
        accessoryId: String,
        getAccessoryDetail: GetAccessoryDetailUseCase,
        getCoupons: GetCouponsUseCase
    ) {
        self.accessoryId = accessoryId
        self.discountCode = ""
        self.appliedDiscount = 0
        self.getAccessoryDetail = getAccessoryDetail
        self.getCoupons = getCoupons
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        async let detailTask = getAccessoryDetail.execute(id: accessoryId)
        async let couponsTask = getCoupons.execute(tab: .active)

        do {
            accessory = try await detailTask
        } catch {
            accessory = nil
        }

        do {
            coupons = try await couponsTask
        } catch {
            coupons = []
        }
    }

    func selectTab(_ tab: StoreCheckoutBenefitTab) {
        guard selectedTab != tab else { return }
        selectedTab = tab
    }

    func applyDiscountCode() {
        let code = discountCode.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !code.isEmpty else {
            appliedDiscount = 0
            return
        }
        appliedDiscount = StoreCheckoutMockDefaults.mockDiscountAmount
    }

    func applyCoupon(_ coupon: Coupon) {
        let selection = makeSelection(for: coupon)
        discountCode = selection.code
        appliedDiscount = selection.discountAmount
    }

    func applyPromotion(_ promotion: StoreCheckoutPromotion) {
        let selection = makeSelection(for: promotion)
        discountCode = selection.code
        appliedDiscount = selection.discountAmount
    }

    func makeSelection(for coupon: Coupon) -> StoreCheckoutCouponSelection {
        StoreCheckoutCouponSelection(
            code: coupon.code,
            discountAmount: StoreCheckoutMockDefaults.mockDiscountAmount
        )
    }

    func makeSelection(for promotion: StoreCheckoutPromotion) -> StoreCheckoutCouponSelection {
        StoreCheckoutCouponSelection(
            code: promotion.promoCode,
            discountAmount: promotion.discountAmount
        )
    }

    var promotions: [StoreCheckoutPromotion] {
        StoreCheckoutMockDefaults.checkoutPromotions
    }

    var productNameLine: String {
        guard let name = accessory?.name else { return "Nombre Producto x1" }
        return "\(name) x1"
    }

    var productImageURL: URL? {
        if let url = StoreRemoteImageURL.url(from: accessory?.imagePath) {
            return url
        }
        return accessory?.imagePaths.compactMap { StoreRemoteImageURL.url(from: $0) }.first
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

    var formattedCouponDiscount: String? {
        guard appliedDiscount > 0 else { return nil }
        return "- \(formatCurrency(appliedDiscount))"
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

extension StoreCheckoutSummaryViewModel {
    static func make(
        accessoryId: String,
        accessoryRepository: AccessoryRepository,
        couponRepository: CouponRepository
    ) -> StoreCheckoutSummaryViewModel {
        StoreCheckoutSummaryViewModel(
            accessoryId: accessoryId,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: accessoryRepository),
            getCoupons: GetCouponsUseCase(repository: couponRepository)
        )
    }

    static func preview() -> StoreCheckoutSummaryViewModel {
        StoreCheckoutSummaryViewModel(
            accessoryId: "mock-accessory-2",
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview),
            getCoupons: GetCouponsUseCase(repository: CouponRepositoryImpl.preview)
        )
    }
}
