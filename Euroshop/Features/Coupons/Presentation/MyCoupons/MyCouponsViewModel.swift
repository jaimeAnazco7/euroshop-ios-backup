import Foundation
import Observation

@Observable
@MainActor
final class MyCouponsViewModel {
    private(set) var coupons: [Coupon] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    var selectedTab: CouponListTab = .active

    private let getCoupons: GetCouponsUseCase

    init(getCoupons: GetCouponsUseCase) {
        self.getCoupons = getCoupons
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            coupons = try await getCoupons.execute(tab: selectedTab)
        } catch {
            coupons = []
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar los cupones."
        }
    }

    func selectTab(_ tab: CouponListTab) {
        guard selectedTab != tab else { return }
        selectedTab = tab
        Task { await load() }
    }

    func useCoupon(_ coupon: Coupon) {
        _ = coupon
    }
}

extension MyCouponsViewModel {
    static func make(repository: CouponRepository) -> MyCouponsViewModel {
        MyCouponsViewModel(getCoupons: GetCouponsUseCase(repository: repository))
    }

    static func preview() -> MyCouponsViewModel {
        MyCouponsViewModel(getCoupons: GetCouponsUseCase(repository: CouponRepositoryImpl.preview))
    }
}
