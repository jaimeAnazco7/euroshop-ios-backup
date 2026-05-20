import Foundation
import Observation

@Observable
@MainActor
final class GarageAddVehicleViewModel {
    var plate = ""
    private(set) var isSubmitting = false

    private let addVehicle: AddVehicleUseCase

    init(addVehicle: AddVehicleUseCase) {
        self.addVehicle = addVehicle
    }

    var canSubmit: Bool {
        !plate.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isSubmitting
    }

    func submit() async throws -> Vehicle {
        let trimmed = plate.trimmingCharacters(in: .whitespacesAndNewlines)
        isSubmitting = true
        defer { isSubmitting = false }
        return try await addVehicle.execute(plate: trimmed)
    }
}

extension GarageAddVehicleViewModel {
    static func make() -> GarageAddVehicleViewModel {
        let repository = VehicleRepositoryImpl()
        return GarageAddVehicleViewModel(
            addVehicle: AddVehicleUseCase(repository: repository)
        )
    }
}
