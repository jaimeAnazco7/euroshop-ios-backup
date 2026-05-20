import Foundation
import Observation

enum GarageDetailTab: Int, CaseIterable {
    case generalInfo
    case maintenance

    var title: String {
        switch self {
        case .generalInfo: "Información Gen."
        case .maintenance: "Mantenimientos"
        }
    }
}

@Observable
@MainActor
final class GarageGeneralInfoViewModel {
    private(set) var overview: GarageOverview?
    private(set) var isLoaded = false
    var selectedTab: GarageDetailTab = .generalInfo
    var showingVehiclePicker = false
    var pendingVehicleId: String?

    private let getGarageOverview: GetGarageOverviewUseCase
    private let getVehicles: GetVehiclesUseCase

    init(
        getGarageOverview: GetGarageOverviewUseCase,
        getVehicles: GetVehiclesUseCase,
        initialVehicleId: String? = nil
    ) {
        self.getGarageOverview = getGarageOverview
        self.getVehicles = getVehicles
        self.pendingVehicleId = initialVehicleId
    }

    func load() async {
        if pendingVehicleId == nil {
            if let list = try? await getVehicles.execute(), let first = list.first {
                pendingVehicleId = first.id
            }
        }
        await reloadOverview()
        isLoaded = true
    }

    func reloadOverview() async {
        guard let id = pendingVehicleId else {
            overview = nil
            return
        }
        overview = try? await getGarageOverview.execute(vehicleId: id)
    }

    func openVehiclePicker() {
        pendingVehicleId = overview?.vehicle.id ?? pendingVehicleId
        showingVehiclePicker = true
    }

    func cancelVehiclePicker() {
        pendingVehicleId = overview?.vehicle.id
        showingVehiclePicker = false
    }

    func confirmVehicleChange() async {
        showingVehiclePicker = false
        await reloadOverview()
    }

    func vehiclesForPicker() async -> [Vehicle] {
        (try? await getVehicles.execute()) ?? []
    }
}

extension GarageGeneralInfoViewModel {
    static func make(initialVehicleId: String? = nil) -> GarageGeneralInfoViewModel {
        let overviewRepo = GarageOverviewRepositoryImpl()
        let vehicleRepo = VehicleRepositoryImpl()
        return GarageGeneralInfoViewModel(
            getGarageOverview: GetGarageOverviewUseCase(repository: overviewRepo),
            getVehicles: GetVehiclesUseCase(repository: vehicleRepo),
            initialVehicleId: initialVehicleId
        )
    }
}
