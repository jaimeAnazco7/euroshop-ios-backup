public protocol StorageProtocol: Sendable {
    func set<T: Codable>(_ value: T, forKey key: String)
    func get<T: Codable>(forKey key: String, as types: T.Type) -> T?
    func remove(forKey key: String)
}
