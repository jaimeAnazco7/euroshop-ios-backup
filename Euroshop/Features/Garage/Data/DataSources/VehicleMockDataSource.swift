import Foundation

actor VehicleMockDataSource {
    static let shared = VehicleMockDataSource()

    private var vehicles: [Vehicle] = [
        Vehicle(
            id: "1",
            name: "Mazda CX-5",
            brand: "Mazda",
            year: 2023,
            color: "Gris Metálico",
            plate: "ABC-1234",
            description: "Diseño sofisticado, tecnología innovadora y una experiencia de conducción",
            typographyTheme: "playfair",
            thumbnailAssetName: "VehiclePickerThumbMazdaCX5",
            heroAssetName: "HomeStartHeroVehicle",
            odometerKm: 210
        ),
        Vehicle(
            id: "2",
            name: "Toyota RAV4",
            brand: "Toyota",
            year: 2022,
            color: "Blanco Perla",
            plate: "XYZ-5678",
            description: "Confiabilidad y versatilidad para cada aventura que la vida te presente.",
            typographyTheme: nil,
            thumbnailAssetName: "VehiclePickerThumbToyotaRAV4",
            heroAssetName: "HomeStartHeroVehicle",
            odometerKm: 1233
        ),
        Vehicle(
            id: "3",
            name: "Honda CR-V",
            brand: "Honda",
            year: 2021,
            color: "Azul Marino",
            plate: "DEF-9012",
            description: "Espacioso, eficiente y pensado para toda la familia.",
            typographyTheme: nil,
            thumbnailAssetName: "VehiclePickerThumbMazdaCX5",
            heroAssetName: "HomeStartHeroVehicle",
            odometerKm: 873
        ),
    ]

    func getVehicles() async -> [Vehicle] {
        try? await Task.sleep(for: .milliseconds(300))
        return vehicles
    }

    func addVehicle(plate: String) async -> Vehicle {
        try? await Task.sleep(for: .milliseconds(400))
        let normalized = plate.uppercased()
        let vehicle = Vehicle(
            id: UUID().uuidString,
            name: "Vehículo \(normalized)",
            brand: "Euroshop",
            year: Calendar.current.component(.year, from: Date()),
            color: "—",
            plate: normalized,
            description: "Vehículo añadido desde la app.",
            typographyTheme: nil,
            thumbnailAssetName: nil,
            heroAssetName: "HomeStartHeroVehicle",
            odometerKm: 0
        )
        vehicles.append(vehicle)
        return vehicle
    }
}
