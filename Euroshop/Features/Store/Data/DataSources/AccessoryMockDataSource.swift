import Foundation

final class AccessoryMockDataSource: @unchecked Sendable {
    func fetchAccessories(filter: AccessoryListFilter?) async -> [Accessory] {
        _ = filter
        return [
            Accessory(
                id: "mock-accessory-1",
                name: "Portaequipaje premium",
                description: "Compatible con SUV y crossover.",
                price: 450,
                finalPrice: 399,
                stock: 3,
                currencyLabel: "PEN",
                brandLabel: "Euroshop",
                modelLabel: "CX-5",
                imageURL: nil,
                categoryLabels: ["Exterior"],
                isInStock: true
            ),
            Accessory(
                id: "mock-accessory-2",
                name: "Alfombras todo clima",
                description: "Protección interior para lluvia y barro.",
                price: 220,
                finalPrice: 220,
                stock: 0,
                currencyLabel: "PEN",
                brandLabel: "Euroshop",
                modelLabel: nil,
                imageURL: nil,
                categoryLabels: ["Interior"],
                isInStock: false
            ),
        ]
    }
}
