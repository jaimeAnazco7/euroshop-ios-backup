import Observation

@Observable
@MainActor
final class HomeViewModel {
    private(set) var vehicles: [Vehicle] = []
    private(set) var selectedVehicle: Vehicle?
    private(set) var isLoaded = false
    var showingPicker = false
    var pendingSelection: Vehicle?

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
}

extension HomeViewModel {
    static func make() -> HomeViewModel {
        let repository = VehicleRepositoryImpl()
        let useCase = GetVehiclesUseCase(repository: repository)
        return HomeViewModel(getVehiclesUseCase: useCase)
    }
}
