import Foundation

final class AccessoryMockDataSource: @unchecked Sendable {
    func fetchAccessories(filter: AccessoryListFilter?) async -> [Accessory] {
        _ = filter
        return [tireSetAccessory, customWheelsAccessory]
    }

    func fetchAccessory(id: String) async -> Accessory? {
        fetchAccessories(filter: nil).first { $0.id == id }
    }

    private var tireSetAccessory: Accessory {
        Accessory(
            id: "mock-accessory-1",
            name: "Juegos de Neumáticos",
            description: AccessoryMockDefaults.detailDescription,
            price: 150,
            finalPrice: 150,
            stock: 3,
            currencyLabel: "PEN",
            brandLabel: "Euroshop",
            modelLabel: "CX-5",
            imagePath: nil,
            imagePaths: [],
            categoryLabels: ["Llantas"],
            isInStock: true
        )
    }

    private var customWheelsAccessory: Accessory {
        Accessory(
            id: "mock-accessory-2",
            name: "Llantas Personalizadas",
            description: AccessoryMockDefaults.detailDescription,
            price: 200,
            finalPrice: 200,
            stock: 5,
            currencyLabel: "PEN",
            brandLabel: "Euroshop",
            modelLabel: nil,
            imagePath: nil,
            imagePaths: [],
            categoryLabels: ["Llantas"],
            isInStock: true
        )
    }
}
