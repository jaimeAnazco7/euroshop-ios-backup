import Foundation
import Observation

@Observable
@MainActor
final class MyCouponsViewModel {
    private(set) var coupons: [Coupon] = []
    private(set) var isLoading = false
    var selectedTab: CouponListTab = .active

    private let getCoupons: GetCouponsUseCase

    init(getCoupons: GetCouponsUseCase) {
        self.getCoupons = getCoupons
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            coupons = try await getCoupons.execute(tab: selectedTab)
        } catch {
            coupons = []
        }
    }

    func selectTab(_ tab: CouponListTab) {
        guard selectedTab != tab else { return }
        selectedTab = tab
        Task { await load() }
    }

    func useCoupon(_ coupon: Coupon) {
        // Maquetación: redeem flow will call a UseCase when API exists.
        _ = coupon
    }
}

extension MyCouponsViewModel {
    static func make() -> MyCouponsViewModel {
        let repository = CouponRepositoryImpl()
        let useCase = GetCouponsUseCase(repository: repository)
        return MyCouponsViewModel(getCoupons: useCase)
    }
}
