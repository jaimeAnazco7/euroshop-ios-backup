import Foundation
import Observation

@Observable
@MainActor
final class PromotionsBenefitsViewModel {
    private(set) var promotions: [Promotion] = []
    private(set) var isLoading = false
    var selectedScope: PromotionVehicleScope = .currentVehicle

    private let getPromotions: GetPromotionsUseCase

    init(getPromotions: GetPromotionsUseCase) {
        self.getPromotions = getPromotions
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            promotions = try await getPromotions.execute(scope: selectedScope)
        } catch {
            promotions = []
        }
    }

    func selectScope(_ scope: PromotionVehicleScope) {
        guard selectedScope != scope else { return }
        selectedScope = scope
        Task { await load() }
    }

    func usePromotion(_ promotion: Promotion) {
        // Maquetación: redeem / coupon flow when API exists.
        _ = promotion
    }
}

extension PromotionsBenefitsViewModel {
    static func make() -> PromotionsBenefitsViewModel {
        let repository = PromotionRepositoryImpl()
        let useCase = GetPromotionsUseCase(repository: repository)
        return PromotionsBenefitsViewModel(getPromotions: useCase)
    }
}
