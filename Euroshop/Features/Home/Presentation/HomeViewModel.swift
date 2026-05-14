import Foundation
import Observation

/// First home landing (start hero); advances to the HU-010 dashboard shell after the primary CTA.
enum HomeFlowPhase: Equatable {
    case startHero
    case mainContent
}

/// Mock telematics row shown on the start hero (replace with domain/API later).
struct HomeStartHeroMetrics: Equatable {
    let temperatureValue: String
    let maintenanceValue: String
    let mileageValue: String

    static let mock = HomeStartHeroMetrics(
        temperatureValue: "120°",
        maintenanceValue: "100",
        mileageValue: "873"
    )
}

@Observable
@MainActor
final class HomeViewModel {
    private(set) var vehicles: [Vehicle] = []
    private(set) var selectedVehicle: Vehicle?
    private(set) var isLoaded = false
    private(set) var homePhase: HomeFlowPhase = .startHero
    var showingPicker = false
    var pendingSelection: Vehicle?
    /// Local filter string for the vehicle picker list (mock data).
    var vehiclePickerSearchQuery: String = ""
    /// Until profile/session exists; replace with user entity.
    var userFirstName: String = "Kristinne"
    var showingSideMenu = false
    /// Service shortcut cards (indices match design labels; align with product / HU-010 later).
    var selectedServiceShortcutIndex: Int = 0
    /// Bottom pill tab: 0 home, 1 calendar, 2 store, 3 help.
    var selectedMainTabIndex: Int = 0

    private let getVehiclesUseCase: GetVehiclesUseCase

    init(getVehiclesUseCase: GetVehiclesUseCase) {
        self.getVehiclesUseCase = getVehiclesUseCase
    }

    func loadVehicles() async {
        guard let list = try? await getVehiclesUseCase.execute(), !list.isEmpty else { return }
        vehicles = list
        if selectedVehicle == nil { selectedVehicle = list.first }
        pendingSelection = selectedVehicle
        isLoaded = true
    }

    func confirmSelection() {
        guard let pending = pendingSelection else { return }
        selectedVehicle = pending
        showingPicker = false
    }

    /// Clears picker search when the sheet is presented.
    func resetVehiclePickerSearch() {
        vehiclePickerSearchQuery = ""
    }

    /// Placeholder until the add-vehicle flow exists (future HU).
    func tapAddVehiclePlaceholder() {}

    /// Vehicles matching `vehiclePickerSearchQuery` (name, brand, plate, color, year).
    var filteredVehiclesForPicker: [Vehicle] {
        let trimmed = vehiclePickerSearchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return vehicles }
        let q = trimmed.lowercased()
        return vehicles.filter { vehicle in
            vehicle.name.lowercased().contains(q)
                || vehicle.brand.lowercased().contains(q)
                || vehicle.plate.lowercased().contains(q)
                || vehicle.color.lowercased().contains(q)
                || String(vehicle.year).contains(q)
        }
    }

    func startHeroMetrics(for vehicle: Vehicle?) -> HomeStartHeroMetrics {
        _ = vehicle
        return .mock
    }

    func continueAfterStartHero() {
        homePhase = .mainContent
        selectedMainTabIndex = 0
    }

    /// Mock odometer until garage/API exposes it.
    func odometerLabel(for vehicle: Vehicle?) -> String {
        guard vehicle != nil else { return "—" }
        return "210 km"
    }
}

extension HomeViewModel {
    static func make() -> HomeViewModel {
        let repository = VehicleRepositoryImpl()
        let useCase = GetVehiclesUseCase(repository: repository)
        return HomeViewModel(getVehiclesUseCase: useCase)
    }
}
