import Foundation

final class GarageOverviewMockDataSource: Sendable {
    private let vehiclesDataSource = VehicleMockDataSource()

    func fetchOverview(vehicleId: String) async -> GarageOverview? {
        let vehicles = await vehiclesDataSource.getVehicles()
        guard let vehicle = vehicles.first(where: { $0.id == vehicleId }) else {
            return nil
        }

        let cards: [GarageInfoCard] = [
            GarageInfoCard(
                id: "soat",
                title: "SOAT",
                subtitle: "12/12/26",
                statusLabel: "Vigente",
                iconAssetName: "GarageIconDocument"
            ),
            GarageInfoCard(
                id: "warranty",
                title: "Garantía",
                subtitle: "12/12/26",
                statusLabel: "Activa",
                iconAssetName: "GarageIconShield"
            ),
            GarageInfoCard(
                id: "insurance",
                title: "Seguro Vehicular",
                subtitle: "Pacífico",
                statusLabel: "Activa",
                iconAssetName: "GarageIconInsurance"
            ),
            GarageInfoCard(
                id: "lastVisit",
                title: "Último Ingreso",
                subtitle: "12/12/26",
                statusLabel: nil,
                iconAssetName: "GarageIconCalendar"
            ),
        ]

        return GarageOverview(
            vehicle: vehicle,
            infoCards: cards,
            lastMileageTitle: "Último Kilometraje",
            lastMileageValue: "5000 km"
        )
    }
}
