import Foundation

public final class UserDefaultsStorage: StorageProtocol, @unchecked Sendable {
    private let defaults: UserDefaults

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    public func set<T>(_ value: T, forKey key: String) where T : Codable {
        if let data: Data = try? JSONEncoder().encode(value) {
            defaults.set(data, forKey: key)
        }
    }

    public func get<T>(forKey key: String, as types: T.Type) -> T? where T : Codable {
        guard let data: Data = defaults.data(forKey: key) else {
            return nil
        }

        return try? JSONDecoder().decode(T.self, from: data)
    }

    public func remove(forKey key: String) {
        defaults.removeObject(forKey: key)
    }
}
