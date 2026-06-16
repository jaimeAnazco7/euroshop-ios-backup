import Foundation
import Observation

@Observable
@MainActor
final class PromotionsBenefitsViewModel {
    private(set) var promotions: [Promotion] = []
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    var selectedScope: PromotionVehicleScope = .currentVehicle
    var showingVehiclePicker = false
    var pendingVehicleId: String?
    private(set) var selectedVehicle: PromotionVehicle?

    private let getPromotions: GetPromotionsUseCase
    private let getPromotionVehicles: GetPromotionVehiclesUseCase

    init(
        getPromotions: GetPromotionsUseCase,
        getPromotionVehicles: GetPromotionVehiclesUseCase
    ) {
        self.getPromotions = getPromotions
        self.getPromotionVehicles = getPromotionVehicles
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        let vehicleId: String? = selectedScope == .allVehicles ? selectedVehicle?.id : nil

        do {
            promotions = try await getPromotions.execute(
                scope: selectedScope,
                vehicleId: vehicleId
            )
        } catch {
            promotions = []
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudieron cargar las promociones."
        }
    }

    func selectScope(_ scope: PromotionVehicleScope) {
        guard selectedScope != scope else { return }

        if scope == .allVehicles {
            selectedScope = .allVehicles
            if selectedVehicle == nil {
                showingVehiclePicker = true
                promotions = []
            } else {
                Task { await load() }
            }
        } else {
            selectedScope = .currentVehicle
            showingVehiclePicker = false
            Task { await load() }
        }
    }

    func vehiclesForPicker() async -> [PromotionVehicle] {
        (try? await getPromotionVehicles.execute()) ?? []
    }

    func prepareVehiclePickerIfNeeded() {
        if pendingVehicleId == nil {
            pendingVehicleId = selectedVehicle?.id
        }
    }

    func cancelVehiclePicker() {
        showingVehiclePicker = false
        pendingVehicleId = nil
        if selectedVehicle == nil {
            selectedScope = .currentVehicle
            Task { await load() }
        }
    }

    func confirmVehiclePicker(vehicles: [PromotionVehicle]) async {
        guard let id = pendingVehicleId,
              let vehicle = vehicles.first(where: { $0.id == id })
        else { return }

        selectedVehicle = vehicle
        showingVehiclePicker = false
        await load()
    }

    func openVehiclePicker() {
        pendingVehicleId = selectedVehicle?.id
        showingVehiclePicker = true
    }

    func usePromotion(_ promotion: Promotion) {
        _ = promotion
    }
}

extension PromotionsBenefitsViewModel {
    static func make(
        promotionRepository: PromotionRepository,
        vehicleRepository: PromotionVehicleRepository
    ) -> PromotionsBenefitsViewModel {
        PromotionsBenefitsViewModel(
            getPromotions: GetPromotionsUseCase(repository: promotionRepository),
            getPromotionVehicles: GetPromotionVehiclesUseCase(repository: vehicleRepository)
        )
    }

    static func preview() -> PromotionsBenefitsViewModel {
        PromotionsBenefitsViewModel(
            getPromotions: GetPromotionsUseCase(repository: PromotionRepositoryImpl.preview),
            getPromotionVehicles: GetPromotionVehiclesUseCase(repository: PromotionVehicleRepositoryImpl())
        )
    }
}
