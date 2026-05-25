import Foundation

final class WorkshopMockDataSource: Sendable {
    func getNearbyWorkshops() async -> [Workshop] {
        try? await Task.sleep(for: .milliseconds(250))
        return [
            Workshop(
                id: "surquillo",
                name: "Euroshop Surquillo",
                address: "Jr. Bolivar Av Jesus Ssacpoo  1234. Lt G2",
                distanceKm: 4.2,
                isPreferredWorkshop: true,
                categories: [.wash, .maintenance, .paint, .plating],
                latitude: -12.1129,
                longitude: -77.0136
            ),
            Workshop(
                id: "inca",
                name: "Euroshop Inca",
                address: "Jr. Bolivar Av Jesus Ssacpoo  1234. Lt G2",
                distanceKm: 2.2,
                isPreferredWorkshop: false,
                categories: [.wash, .maintenance, .plating],
                latitude: -12.0865,
                longitude: -77.0520
            ),
        ]
    }
}
