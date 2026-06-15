import Foundation
import Authentication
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
    var errorMessage: String? = nil
    var showingPicker = false
    var pendingSelection: Vehicle?
    /// Shown over home while mock vehicle switch completes (Figma loading state).
    private(set) var isChangingVehicle = false
    /// Local filter string for the vehicle picker list (mock data).
    var vehiclePickerSearchQuery: String = ""
    /// Until profile/session exists; replace with user entity.
    var userFirstName: String = "Kristinne"
    var showingSideMenu = false
    /// HU-007 / HU-011: confirmation before sign-out.
    var showingLogoutConfirmation = false
    /// Wired from `RootView` when session ends.
    var onSignOut: (() -> Void)?
    /// Service shortcut cards (indices match design labels; align with product / HU-010 later).
    var selectedServiceShortcutIndex: Int = 0
    /// Bottom pill tab: 0 home, 1 calendar, 2 store, 3 help.
    var selectedMainTabIndex: Int = 0

    private let getVehiclesUseCase: GetVehiclesUseCase
    private let logoutUseCase: LogoutUseCase

    init(getVehiclesUseCase: GetVehiclesUseCase, logoutUseCase: LogoutUseCase) {
        self.getVehiclesUseCase = getVehiclesUseCase
        self.logoutUseCase = logoutUseCase
    }

    func loadVehicles() async {
        guard let list = try? await getVehiclesUseCase.execute(), !list.isEmpty else { return }
        vehicles = list
        if selectedVehicle == nil { selectedVehicle = list.first }
        pendingSelection = selectedVehicle
        isLoaded = true
    }
  
    func logout() async {
        isLoaded = false
        errorMessage = nil

        do {
            try await logoutUseCase.execute()
        } catch let error as AuthError {
            errorMessage = error.errorDescription
        } catch {
            errorMessage = "Ocurrió un error inesperado. Intenta de nuevo."
        }

        isLoaded = false
      
        onSignOut?()
    }

    func confirmSelection() async {
        guard let pending = pendingSelection else { return }
        showingPicker = false

        if pending.id == selectedVehicle?.id { return }

        isChangingVehicle = true
        try? await Task.sleep(for: .milliseconds(1_200))
        selectedVehicle = pending
        isChangingVehicle = false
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

    /// Odometer label for dashboard / hero (mock until garage/API exposes it).
    func odometerLabel(for vehicle: Vehicle?) -> String {
        guard let vehicle else { return "—" }
        return "\(vehicle.odometerKm) km"
    }

    /// Asset catalog name for the large vehicle image on start / dashboard.
    func heroAssetName(for vehicle: Vehicle?) -> String {
        vehicle?.heroAssetName ?? "HomeStartHeroVehicle"
    }
}

extension HomeViewModel {
    static func make(vehicleRepository: VehicleRepository, authRepository: AuthRepository, authSesionManager: AuthSessionManager) -> HomeViewModel {
        let getVehicleUseCase = GetVehiclesUseCase(repository: vehicleRepository)
        let logoutUseCase = LogoutUseCase(repository: authRepository, authSessionManger: authSesionManager)
        return HomeViewModel(getVehiclesUseCase: getVehicleUseCase, logoutUseCase: logoutUseCase)
    }
}
