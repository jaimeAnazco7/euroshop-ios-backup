import Foundation

public protocol AppConfigurationProvider {
    var baseUrlApi: URL { get }
    var googleMapsKey: String { get }
}

public final class DefaultAppConfigurationProvider: AppConfigurationProvider {
    public init() {}

    public var baseUrlApi: URL {
        URL(string: value(for: .baseUrlApi))!
    }

    public var googleMapsKey: String {
        value(for: .googleMapsKey)
    }
}

private extension DefaultAppConfigurationProvider {
    func value(for key: AppConfigurationKey) -> String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: key.rawValue) as? String else {
            fatalError("Missing plist key \(key.rawValue)")
        }

        return value
    }
}
