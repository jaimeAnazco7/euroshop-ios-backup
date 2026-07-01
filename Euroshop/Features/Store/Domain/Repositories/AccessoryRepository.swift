import Foundation

protocol AccessoryRepository: Sendable {
    func fetchAccessories(filter: AccessoryListFilter?) async throws -> [Accessory]
    func fetchAccessory(id: String) async throws -> Accessory
}
