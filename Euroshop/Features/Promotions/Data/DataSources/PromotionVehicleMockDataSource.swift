import Foundation

final class PromotionVehicleMockDataSource: Sendable {
    static let brandIdMazda = "11111111-1111-1111-1111-111111111101"
    static let brandIdToyota = "22222222-2222-2222-2222-222222222222"
    static let brandIdHonda = "33333333-3333-3333-3333-333333333333"

    func fetchVehicles() async -> [PromotionVehicle] {
        try? await Task.sleep(for: .milliseconds(200))
        return Self.vehicles
    }

    private static let vehicles: [PromotionVehicle] = [
        PromotionVehicle(
            id: "promo-vehicle-mazda",
            brandId: brandIdMazda,
            name: "Mazda CX-5",
            year: 2023,
            color: "Gris Metálico",
            plate: "ABC-1234",
            thumbnailAssetName: "VehiclePickerThumbMazdaCX5"
        ),
        PromotionVehicle(
            id: "promo-vehicle-toyota",
            brandId: brandIdToyota,
            name: "Toyota RAV4",
            year: 2022,
            color: "Blanco Perla",
            plate: "XYZ-5678",
            thumbnailAssetName: "VehiclePickerThumbToyotaRAV4"
        ),
        PromotionVehicle(
            id: "promo-vehicle-honda",
            brandId: brandIdHonda,
            name: "Honda CR-V",
            year: 2021,
            color: "Azul Marino",
            plate: "DEF-9012",
            thumbnailAssetName: "VehiclePickerThumbHondaCRV"
        ),
    ]
}
